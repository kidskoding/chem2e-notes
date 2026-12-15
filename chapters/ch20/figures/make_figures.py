"""Draws every figure for the Chapter 20 notes as SVG (run: python3 make_figures.py)."""
import math
import random
import re
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib import font_manager
from matplotlib.patches import Circle, FancyArrowPatch, FancyBboxPatch, Rectangle

OUT = Path(__file__).resolve().parent

# Text stays as text and Typst sets it in New Computer Modern, so lay it out with that font's own metrics.
# DejaVu only stands in for the Unicode sub/superscripts NCM lacks, at about the width fix_svg's tspans print them.
for f in (OUT.parents[2] / "fonts").glob("*.otf"):
    font_manager.fontManager.addfont(str(f))
plt.rcParams.update({
    "font.family": ["NewComputerModern10", "DejaVu Serif"],
    "svg.hashsalt": "chem2e",
    "font.size": 10,
    "svg.fonttype": "none",
    "axes.edgecolor": "#5b6170",
    "axes.labelcolor": "#1f2430",
    "xtick.color": "#5b6170",
    "ytick.color": "#5b6170",
    "text.color": "#1f2430",
})

INK = "#1f2430"
MUTED = "#5b6170"
GRID = "#d9dce3"
BLUE = "#257de0"
ORANGE = "#f47230"
AQUA = "#00b894"
YELLOW = "#f2a600"
GREEN = "#008a17"
VIOLET = "#6a4ce2"
RED = "#ec4647"
SOFT_BLUE = "#eaf1f8"
SOFT_ORANGE = "#fdeee5"
SOFT_GREEN = "#e6f4ea"
SOFT_GRAY = "#f2f3f6"
AG = "#b8bcc6"
CL = "#3fbf4f"

SUB = dict(zip("₀₁₂₃₄₅₆₇₈₉₊₋ₐₛₚ", "0123456789+−asp"))
SUP = dict(zip("⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻", "0123456789+−"))



def scripts(text):
    """Unicode sub/superscripts become tspans, since the book font has no glyphs for them."""
    out, i = [], 0
    while i < len(text):
        kind = "sub" if text[i] in SUB else "sup" if text[i] in SUP else None
        j = i
        while j < len(text) and ("sub" if text[j] in SUB else "sup" if text[j] in SUP else None) == kind:
            j += 1
        seg = text[i:j]
        if kind == "sub":
            out.append('<tspan baseline-shift="-0.25em" font-size="72%">' + "".join(SUB[c] for c in seg) + "</tspan>")
        elif kind == "sup":
            out.append('<tspan baseline-shift="0.4em" font-size="72%">' + "".join(SUP[c] for c in seg) + "</tspan>")
        else:
            out.append(seg)
        i = j
    return "".join(out)


def fix_svg(path):
    svg = re.sub(r"NewComputerModern(10)?", "New Computer Modern", path.read_text())
    svg = re.sub(r"(<text[^>]*>)([^<]*)(</text>)", lambda m: m.group(1) + scripts(m.group(2)) + m.group(3), svg)
    path.write_text(svg)


def drawn_bbox(fig, pad=0.06):
    # bbox_inches="tight" keeps a canvas's empty top and bottom, which shows up in the book as a gap above or below the figure.
    import io

    from matplotlib.transforms import Bbox

    tight = fig.get_tightbbox(fig.canvas.get_renderer())
    buf = io.BytesIO()
    dpi = 200
    fig.savefig(buf, format="png", dpi=dpi, bbox_inches=tight, pad_inches=0, transparent=True)
    buf.seek(0)
    rows = (plt.imread(buf)[..., 3] > 0.02).any(axis=1).nonzero()[0]
    if len(rows) == 0:
        return tight
    top = tight.y1 - rows[0] / dpi
    bottom = tight.y1 - (rows[-1] + 1) / dpi
    return Bbox([[tight.x0 - pad, bottom - pad], [tight.x1 + pad, top + pad]])


def save(fig, name):
    box = drawn_bbox(fig)
    fig.savefig(OUT / f"{name}.svg", bbox_inches=box, transparent=True, metadata={"Date": None})
    fix_svg(OUT / f"{name}.svg")
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
        fig.savefig(OUT / "_preview" / f"{name}.png", bbox_inches=box, dpi=110, facecolor="white")
    plt.close(fig)


def canvas(w, h, xlim, ylim):
    fig, ax = plt.subplots(figsize=(w, h))
    ax.set_xlim(*xlim)
    ax.set_ylim(*ylim)
    ax.set_aspect("equal")
    ax.axis("off")
    return fig, ax


def arrow(ax, x0, y0, x1, y1, color=INK, lw=1.4, style="-|>", ms=12, ls="-", z=2, rad=0.0):
    ax.add_patch(FancyArrowPatch((x0, y0), (x1, y1), arrowstyle=style, mutation_scale=ms, color=color, lw=lw,
                                 linestyle=ls, zorder=z, connectionstyle=f"arc3,rad={rad}", shrinkA=0, shrinkB=0))


def rbox(ax, x, y, w, h, text, fc=SOFT_BLUE, ec=BLUE, fs=9, weight="normal", tc=INK, lw=1.1, pad=0.06, z=2):
    ax.add_patch(FancyBboxPatch((x - w / 2, y - h / 2), w, h, boxstyle=f"round,pad={pad},rounding_size=0.12",
                                facecolor=fc, edgecolor=ec, lw=lw, zorder=z))
    ax.text(x, y, text, ha="center", va="center", fontsize=fs, fontweight=weight, color=tc, zorder=z + 1,
            linespacing=1.25)




def plot_style(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.grid(color=GRID, lw=0.6)
    ax.set_axisbelow(True)


ELEMENT_COLOR = {"O": RED, "N": BLUE, "Cl": GREEN, "Br": ORANGE}


class Mol:
    """Atom labels sit on anchor points; bonds run anchor to anchor, clipped at each label's measured box."""

    def __init__(self, ax, fs=11):
        self.ax, self.fs = ax, fs
        ax.apply_aspect()
        self.r = ax.figure.canvas.get_renderer()
        self.inv = ax.transData.inverted()
        self.pts, self.boxes = [], []

    def _box(self, t):
        bb = t.get_window_extent(self.r)
        (x0, y0), (x1, y1) = self.inv.transform([[bb.x0, bb.y0], [bb.x1, bb.y1]])
        return x0, y0, x1, y1

    def atom(self, x, y, s="", side="right", color=None, fs=None, weight="normal", pad=0.07, z=4):
        """side says where the rest of the label goes: "CH₃" (right) or "H₃C" (left) keeps the C on the point."""
        if not s:
            self.pts.append((x, y))
            self.boxes.append(None)
            return len(self.pts) - 1
        fs = fs or self.fs
        m = re.match(r"^[A-Z][a-z]?", s) if side == "right" else re.search(r"[A-Z][a-z]?$", s)
        key = m.group(0)
        rest = s[len(key):] if side == "right" else s[:-len(key)]
        color = color or ELEMENT_COLOR.get(key, INK)
        kw = dict(va="center_baseline", fontsize=fs, color=color, fontweight=weight, zorder=z)
        t = self.ax.text(x, y, key, ha="center", **kw)
        b = self._box(t)
        if rest:
            t2 = self.ax.text(b[2] if side == "right" else b[0], y, rest, ha="left" if side == "right" else "right", **kw)
            b2 = self._box(t2)
            b = (min(b[0], b2[0]), min(b[1], b2[1]), max(b[2], b2[2]), max(b[3], b2[3]))
        # Glyph boxes run from descender to ascender, so trim the height to where the ink is.
        h = b[3] - b[1]
        b = (b[0] - pad, b[1] + 0.12 * h - pad, b[2] + pad, b[3] - 0.12 * h + pad)
        self.pts.append((x, y))
        self.boxes.append(b)
        return len(self.pts) - 1

    @staticmethod
    def _exit(p, d, b):
        if b is None:
            return 0.0
        ts = []
        for k, (lo, hi) in enumerate(((b[0], b[2]), (b[1], b[3]))):
            if abs(d[k]) > 1e-9:
                ts.append(((hi if d[k] > 0 else lo) - p[k]) / d[k])
        return max(0.0, min(ts))

    def _seg(self, p, q, bp, bq):
        d = (q[0] - p[0], q[1] - p[1])
        t0 = self._exit(p, d, bp)
        t1 = 1 - self._exit(q, (-d[0], -d[1]), bq)
        return (p[0] + d[0] * t0, p[1] + d[1] * t0), (p[0] + d[0] * t1, p[1] + d[1] * t1)

    def bond(self, i, j, order=1, color=INK, lw=1.2, gap=0.075, z=3):
        p, q = self.pts[i], self.pts[j]
        L = math.hypot(q[0] - p[0], q[1] - p[1])
        nx, ny = -(q[1] - p[1]) / L, (q[0] - p[0]) / L
        offs = {1: [0], 2: [-gap, gap], 3: [-1.6 * gap, 0, 1.6 * gap]}[order]
        for o in offs:
            a, b = self._seg((p[0] + nx * o, p[1] + ny * o), (q[0] + nx * o, q[1] + ny * o), self.boxes[i], self.boxes[j])
            self.ax.plot([a[0], b[0]], [a[1], b[1]], color=color, lw=lw, zorder=z, solid_capstyle="round")

    def chain(self, idx, order=None):
        for k in range(len(idx) - 1):
            self.bond(idx[k], idx[k + 1], (order or {}).get(k, 1))

    def lone(self, i, ang, d=0.36, sep=0.075, s=2.4, color=INK):
        x, y = self.pts[i]
        a = math.radians(ang)
        cx, cy = x + d * math.cos(a), y + d * math.sin(a)
        for k in (-1, 1):
            self.ax.plot(cx - k * sep * math.sin(a), cy + k * sep * math.cos(a), "o", ms=s, color=color, zorder=5)


def polar(x, y, L, ang):
    a = math.radians(ang)
    return x + L * math.cos(a), y + L * math.sin(a)


def caption(ax, x, y, title, sub=None, fs=9, sub_fs=8):
    ax.text(x, y, title, ha="center", va="center", fontsize=fs, fontweight="bold", color=INK)
    if sub:
        ax.text(x, y - 0.24, sub, ha="center", va="top", fontsize=sub_fs, color=MUTED, linespacing=1.3)


def panel(ax, x0, y0, w, h, fc=SOFT_GRAY):
    ax.add_patch(FancyBboxPatch((x0, y0), w, h, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=fc, edgecolor="none", zorder=0))


def plus(ax, x, y, fs=13):
    ax.text(x, y, "+", ha="center", va="center_baseline", fontsize=fs, color=INK)


def skeleton(ax, pts, edges, color=INK, lw=1.5, z=3):
    for i, j in edges:
        ax.plot([pts[i][0], pts[j][0]], [pts[i][1], pts[j][1]], color=color, lw=lw, zorder=z,
                solid_capstyle="round", solid_joinstyle="round")


def hexagon(cx, cy, r, start=90):
    return [polar(cx, cy, r, start + 60 * k) for k in range(6)]


def ring(ax, cx, cy, r, doubles=(), circle=False, lw=1.5, color=INK):
    """A benzene-style hexagon; doubles lists the edges (k to k+1) that get an inner second line."""
    pts = hexagon(cx, cy, r)
    skeleton(ax, pts, [(k, (k + 1) % 6) for k in range(6)], color=color, lw=lw)
    for k in doubles:
        p, q = pts[k], pts[(k + 1) % 6]
        s = 0.72
        a = (cx + s * (p[0] - cx), cy + s * (p[1] - cy))
        b = (cx + s * (q[0] - cx), cy + s * (q[1] - cy))
        sh = 0.14
        a = (a[0] + sh * (b[0] - a[0]), a[1] + sh * (b[1] - a[1]))
        b = (b[0] + sh * (a[0] - b[0]), b[1] + sh * (a[1] - b[1]))
        ax.plot([a[0], b[0]], [a[1], b[1]], color=color, lw=lw, zorder=3, solid_capstyle="round")
    if circle:
        ax.add_patch(Circle((cx, cy), 0.55 * r, facecolor="none", edgecolor=color, lw=lw, zorder=3))
    return pts


def methane_like(m, cx, cy, center, subs, L=0.8):
    """A center atom with labeled neighbors at given angles: subs = [(label, angle, side), ...]."""
    c = m.atom(cx, cy, center)
    out = []
    for lab, ang, side in subs:
        x, y = polar(cx, cy, L, ang)
        k = m.atom(x, y, lab, side=side)
        m.bond(c, k)
        out.append(k)
    return c, out


# ---------------------------------------------------------------- 20.1

def fig_reps():
    """2-methylbutane as an expanded structure, a condensed formula and a skeletal structure."""
    fig, ax = canvas(7.0, 2.7, (0, 21), (-2.9, 5.2))
    for x0 in (0.2, 7.2, 14.2):
        panel(ax, x0, -2.7, 6.6, 7.7)
    m = Mol(ax, fs=11)
    s = 1.3
    cs = [m.atom(1.0 + s * (k + 0.55), 0.9, "C") for k in range(4)]
    br = m.atom(1.0 + s * 1.55, 0.9 + s, "C")
    m.chain(cs)
    m.bond(cs[1], br)
    h = 0.82

    def hs(c, angs):
        x, y = m.pts[c]
        for a in angs:
            k = m.atom(*polar(x, y, h, a), "H")
            m.bond(c, k)

    hs(cs[0], (180, 90, 270))
    hs(cs[1], (270,))
    hs(cs[2], (90, 270))
    hs(cs[3], (0, 90, 270))
    hs(br, (180, 0, 90))
    ax.text(10.5, 1.2, "CH₃CH(CH₃)CH₂CH₃", ha="center", va="center", fontsize=12.5)
    ax.text(10.5, 0.1, "or (CH₃)₂CHCH₂CH₃", ha="center", va="center", fontsize=10, color=MUTED)
    pts = [(15.6, 0.4), (16.6, 1.0), (17.6, 0.4), (18.6, 1.0), (16.6, 2.15)]
    skeleton(ax, pts, [(0, 1), (1, 2), (2, 3), (1, 4)], lw=1.8)
    for p in pts:
        ax.plot(*p, "o", ms=3.2, color=BLUE, zorder=4)
    caption(ax, 3.5, -1.6, "expanded structure", "every atom and bond (Lewis)")
    caption(ax, 10.5, -1.6, "condensed formula", "bonds implied by grouping")
    caption(ax, 17.5, -1.6, "skeletal structure", "every end or bend is a C")
    save(fig, "reps")


def fig_butane():
    """n-butane bent three ways is still one molecule; 2-methylpropane is a real isomer."""
    fig, ax = canvas(7.0, 2.9, (0, 21), (-3.1, 5.6))
    panel(ax, 0.2, -2.9, 12.6, 8.3)
    panel(ax, 13.1, -2.9, 7.7, 8.3, fc=SOFT_ORANGE)
    m = Mol(ax, fs=10.5)
    a = m.atom(0.9, 3.6, "CH₃")
    b = m.atom(2.6, 3.6, "CH₂")
    c = m.atom(4.3, 3.6, "CH₂")
    d = m.atom(6.0, 3.6, "CH₃")
    m.chain([a, b, c, d])
    a = m.atom(8.4, 3.6, "CH₃")
    b = m.atom(10.1, 3.6, "CH₂")
    c = m.atom(10.1, 2.0, "CH₂")
    d = m.atom(11.8, 2.0, "CH₃")
    m.chain([a, b, c, d])
    a = m.atom(1.9, 0.0, "H₃C", side="left")
    b = m.atom(2.9, 1.3, "CH₂")
    c = m.atom(4.6, 1.3, "CH₂")
    d = m.atom(5.6, 0.0, "CH₃")
    m.chain([a, b, c, d])
    ax.text(10.0, 0.3, "same atoms, same\nconnections, so\nsame molecule", ha="center", va="center", fontsize=8.5,
            color=MUTED, linespacing=1.3)
    cc = m.atom(16.9, 2.0, "CH")
    for x, y, lab, side in ((15.0, 2.0, "H₃C", "left"), (18.8, 2.0, "CH₃", "right"), (16.9, 3.7, "CH₃", "right")):
        m.bond(cc, m.atom(x, y, lab, side=side))
    caption(ax, 6.5, -1.6, "n-butane, CH₃CH₂CH₂CH₃, drawn three ways", "boils at −0.5 °C")
    caption(ax, 16.95, -1.6, "2-methylpropane (isobutane)", "also C₄H₁₀, boils at −11.7 °C")
    save(fig, "butane")


def fig_naming():
    """4-ethyl-2-methylhexane: the longest chain, its numbering and the branches."""
    fig, ax = canvas(6.6, 2.9, (0, 19), (-3.4, 4.9))
    ax.add_patch(FancyBboxPatch((0.4, 1.05), 10.6, 1.15, boxstyle="round,pad=0,rounding_size=0.5",
                                facecolor=SOFT_BLUE, edgecolor=BLUE, lw=1.0, zorder=0))
    m = Mol(ax, fs=11)
    labs = ["CH₃", "CH", "CH₂", "CH", "CH₂", "CH₃"]
    xs = [1.2 + 1.75 * k for k in range(6)]
    main = [m.atom(x, 1.6, s) for x, s in zip(xs, labs)]
    m.chain(main)
    me = m.atom(xs[1], 3.4, "CH₃", color=ORANGE)
    m.bond(main[1], me, color=ORANGE)
    e1 = m.atom(xs[3], -0.2, "CH₂", color=ORANGE)
    e2 = m.atom(xs[3], -1.9, "CH₃", color=ORANGE)
    m.bond(main[3], e1, color=ORANGE)
    m.bond(e1, e2, color=ORANGE)
    for k, x in enumerate(xs):
        ax.text(x + 0.42, 2.5, str(k + 1), ha="center", va="center", fontsize=9, color=BLUE, fontweight="bold")
    ax.text(xs[1] + 0.95, 3.4, "methyl on C2", ha="left", va="center", fontsize=8.5, color=ORANGE)
    ax.text(xs[3] + 0.95, -1.05, "ethyl on C4", ha="left", va="center", fontsize=8.5, color=ORANGE)
    tx = 12.2
    ax.text(tx, 3.6, "longest chain: 6 C → hexane", ha="left", va="center", fontsize=8.5, color=INK)
    ax.text(tx, 2.6, "numbered from the left:", ha="left", va="center", fontsize=8.5, color=INK)
    ax.text(tx + 0.3, 1.95, "branches on 2 and 4 (lower, so use this)", ha="left", va="center", fontsize=8.5, color=GREEN)
    ax.text(tx, 1.15, "numbered from the right:", ha="left", va="center", fontsize=8.5, color=INK)
    ax.text(tx + 0.3, 0.5, "branches on 3 and 5", ha="left", va="center", fontsize=8.5, color=MUTED)
    ax.text(tx, -0.6, "branches in ABC order:", ha="left", va="center", fontsize=8.5, color=INK)
    ax.text(tx + 0.3, -1.25, "ethyl before methyl", ha="left", va="center", fontsize=8.5, color=INK)
    ax.text(5.6, -2.95, "4-ethyl-2-methylhexane", ha="center", va="center", fontsize=11, fontweight="bold")
    save(fig, "naming")


def ethane_like(m, x, y, left, right, double=False, s=1.1, h=0.8):
    """Two carbons side by side; left/right are (label, angle) lists for what hangs off each."""
    c1 = m.atom(x, y, "C")
    c2 = m.atom(x + s, y, "C")
    m.bond(c1, c2, 2 if double else 1)
    for c, subs in ((c1, left), (c2, right)):
        cx, cy = m.pts[c]
        for lab, ang in subs:
            side = "left" if 90 < ang % 360 < 270 else "right"
            k = m.atom(*polar(cx, cy, h, ang), lab, side=side)
            m.bond(c, k)
    return c1, c2


def fig_sub_add():
    """Substitution on an alkane vs. addition across an alkene's double bond."""
    fig, ax = canvas(7.0, 3.6, (0, 20), (-4.3, 5.9))
    panel(ax, 0.1, 1.15, 19.8, 4.6)
    panel(ax, 0.1, -4.2, 19.8, 4.6, fc=SOFT_BLUE)
    m = Mol(ax, fs=10.5)
    y = 3.1
    ethane_like(m, 1.6, y, [("H", 180), ("H", 90), ("H", 270)], [("H", 0), ("H", 90), ("H", 270)])
    plus(ax, 4.75, y)
    a = m.atom(5.6, y, "Cl")
    b = m.atom(6.75, y, "Cl")
    m.bond(a, b)
    arrow(ax, 7.6, y + 0.1, 9.3, y + 0.1)
    ax.text(8.45, y + 0.6, "light", ha="center", va="center", fontsize=8, color=MUTED)
    ethane_like(m, 10.6, y, [("H", 180), ("H", 90), ("H", 270)], [("Cl", 0), ("H", 90), ("H", 270)])
    plus(ax, 13.75, y)
    a = m.atom(14.6, y, "H")
    b = m.atom(15.6, y, "Cl")
    m.bond(a, b)
    ax.text(17.75, y + 0.45, "substitution", ha="center", va="center", fontsize=9.5, fontweight="bold")
    ax.text(17.75, y - 0.35, "an H is swapped\nfor a Cl", ha="center", va="center", fontsize=8, color=MUTED,
            linespacing=1.25)
    ax.text(2.15, 1.6, "ethane", ha="center", fontsize=8.5, color=MUTED)
    ax.text(11.15, 1.6, "chloroethane", ha="center", fontsize=8.5, color=MUTED)
    y = -1.9
    ethane_like(m, 1.6, y, [("H", 150), ("H", 210)], [("H", 30), ("H", -30)], double=True, h=1.0)
    plus(ax, 4.6, y)
    a = m.atom(5.6, y, "Cl")
    b = m.atom(6.75, y, "Cl")
    m.bond(a, b)
    arrow(ax, 7.6, y + 0.1, 9.3, y + 0.1)
    ethane_like(m, 10.6, y, [("H", 180), ("Cl", 90), ("H", 270)], [("H", 0), ("Cl", 90), ("H", 270)])
    ax.text(17.75, y + 0.45, "addition", ha="center", va="center", fontsize=9.5, fontweight="bold")
    ax.text(17.75, y - 0.35, "the π bond opens and\neach C gains a Cl", ha="center", va="center", fontsize=8,
            color=MUTED, linespacing=1.25)
    ax.text(2.15, -3.75, "ethene", ha="center", fontsize=8.5, color=MUTED)
    ax.text(11.15, -3.75, "1,2-dichloroethane", ha="center", fontsize=8.5, color=MUTED)
    save(fig, "sub-add")


def fig_butenes():
    """1-butene, cis-2-butene and trans-2-butene."""
    fig, ax = canvas(7.0, 2.5, (0, 21), (-2.6, 4.9))
    for x0 in (0.2, 7.2, 14.2):
        panel(ax, x0, -2.4, 6.6, 7.1)
    m = Mol(ax, fs=10.5)
    ethane_like(m, 2.6, 1.8, [("H", 150), ("H", 210)], [("CH₂CH₃", 30), ("H", -30)], double=True, s=1.15, h=1.05)
    ethane_like(m, 9.9, 1.8, [("H₃C", 150), ("H", 210)], [("CH₃", 30), ("H", -30)], double=True, s=1.15, h=1.05)
    ethane_like(m, 16.9, 1.8, [("H₃C", 150), ("H", 210)], [("H", 30), ("CH₃", -30)], double=True, s=1.15, h=1.05)
    for x, t, sub in ((3.5, "1-butene", "C=C on carbon 1\nboils at −6.3 °C"),
                      (10.5, "cis-2-butene", "both CH₃ on the same side\nboils at 3.7 °C"),
                      (17.5, "trans-2-butene", "CH₃ groups on opposite sides\nboils at 0.9 °C")):
        caption(ax, x, -0.55, t, sub)
    save(fig, "butenes")


def fig_benzene():
    """Benzene's two resonance structures and the circle shorthand."""
    fig, ax = canvas(6.4, 2.2, (0, 17), (-2.4, 3.5))
    ring(ax, 2.2, 1.0, 1.25, doubles=(0, 2, 4))
    ax.text(4.55, 1.0, "⟷", ha="center", va="center", fontsize=18, color=INK)
    ring(ax, 6.9, 1.0, 1.25, doubles=(1, 3, 5))
    ax.text(9.3, 1.0, "=", ha="center", va="center", fontsize=16, color=INK)
    ring(ax, 11.7, 1.0, 1.25, circle=True)
    caption(ax, 4.55, -1.0, "two resonance structures", "same atoms, the π electrons just move")
    caption(ax, 11.7, -1.0, "what benzene really is", "6 electrons spread over the ring")
    ax.text(14.2, 2.0, "every C–C bond:", ha="left", va="center", fontsize=8.5, color=INK)
    ax.text(14.2, 1.35, "139 pm", ha="left", va="center", fontsize=8.5, color=BLUE, fontweight="bold")
    ax.text(14.2, 0.55, "single C–C: 154 pm", ha="left", va="center", fontsize=8, color=MUTED)
    ax.text(14.2, -0.05, "double C=C: 134 pm", ha="left", va="center", fontsize=8, color=MUTED)
    save(fig, "benzene")


def fig_omp():
    """The three dibromobenzenes: ortho, meta and para."""
    fig, ax = canvas(6.4, 2.5, (0, 18), (-2.8, 4.3))
    for k, (x, pos, t, sub) in enumerate(((3.0, (0, 1), "1,2-dibromobenzene", "ortho (o-): next door"),
                                          (9.0, (0, 2), "1,3-dibromobenzene", "meta (m-): one C between"),
                                          (15.0, (0, 3), "1,4-dibromobenzene", "para (p-): straight across"))):
        pts = ring(ax, x, 1.4, 1.05, circle=True)
        for p in pos:
            q = polar(x, 1.4, 1.05 + 0.75, 90 + 60 * p)
            ax.plot([pts[p][0], q[0] - 0.0], [pts[p][1], q[1]], color=INK, lw=1.5, zorder=3)
        for p in pos:
            q = polar(x, 1.4, 1.05 + 1.1, 90 + 60 * p)
            ax.text(q[0], q[1], "Br", ha="center", va="center", fontsize=10, color=ORANGE, zorder=4)
        caption(ax, x, -1.55, t, sub)
    save(fig, "omp")


# ---------------------------------------------------------------- 20.3

def fig_oxladder():
    """Carbon gets oxidized step by step as C–H bonds become C–O bonds."""
    fig, ax = canvas(7.0, 2.5, (0, 22), (-3.6, 3.9))
    m = Mol(ax, fs=10.5)
    y = 2.2
    methane_like(m, 2.0, y, "C", [("H", 0, "right"), ("H", 90, "right"), ("H", 180, "left"), ("H", 270, "right")])
    c, _ = methane_like(m, 6.0, y, "C", [("H", 90, "right"), ("H", 180, "left"), ("H", 270, "right")])
    o = m.atom(7.0, y, "O")
    hh = m.atom(7.9, y, "H")
    m.bond(c, o)
    m.bond(o, hh)
    c = m.atom(11.0, y, "C")
    for ang in (150, 210):
        m.bond(c, m.atom(*polar(11.0, y, 1.0, ang), "H"))
    m.bond(c, m.atom(12.15, y, "O"), 2)
    c = m.atom(15.0, y, "C")
    m.bond(c, m.atom(*polar(15.0, y, 0.85, 180), "H"))
    m.bond(c, m.atom(*polar(15.0, y, 1.0, 60), "O"), 2)
    o = m.atom(*polar(15.0, y, 1.0, -60), "O")
    m.bond(c, o)
    m.bond(o, m.atom(16.4, m.pts[o][1], "H"))
    c = m.atom(19.6, y, "C")
    m.bond(c, m.atom(18.45, y, "O"), 2)
    m.bond(c, m.atom(20.75, y, "O"), 2)
    rows = (("methane", "CH₄", "−4"), ("methanol", "CH₃OH", "−2"), ("formaldehyde", "HCHO", "0"),
            ("formic acid", "HCOOH", "+2"), ("carbon dioxide", "CO₂", "+4"))
    for k, (name, f, ox) in enumerate(rows):
        x = (2.0, 6.6, 11.4, 15.4, 19.6)[k]
        ax.text(x, -0.05, name, ha="center", va="center", fontsize=8.5, fontweight="bold")
        ax.text(x, -0.65, f, ha="center", va="center", fontsize=8.5, color=MUTED)
        rbox(ax, x, -1.55, 1.1, 0.6, ox, fc=SOFT_ORANGE, ec=ORANGE, fs=9.5, weight="bold")
    arrow(ax, 1.0, -2.65, 21.0, -2.65, color=ORANGE, lw=1.6)
    ax.text(11.0, -3.2, "oxidation of carbon: each step trades a C–H bond for a C–O bond",
            ha="center", va="center", fontsize=8.5, color=ORANGE)
    save(fig, "oxladder")


def carbonyl(m, x, y, left, right, h=1.0, hl=None):
    """C=O pointing up with two groups hanging down-left and down-right."""
    c = m.atom(x, y, "C")
    m.bond(c, m.atom(x, y + 1.05, "O"), 2)
    out = []
    for lab, ang in ((left, 210), (right, -30)):
        if isinstance(lab, tuple):
            first, second = lab
            k = m.atom(*polar(x, y, h, ang), first)
            m.bond(c, k)
            k2 = m.atom(m.pts[k][0] + 0.95, m.pts[k][1], second, color=hl)
            m.bond(k, k2, color=hl or INK)
            out.append((k, k2))
        else:
            side = "left" if ang == 210 else "right"
            k = m.atom(*polar(x, y, h, ang), lab, side=side, color=hl if ang == -30 else None)
            m.bond(c, k, color=(hl if ang == -30 else None) or INK)
            out.append(k)
    return c, out


def fig_carbonyl():
    """The carbonyl group and the four families built on it."""
    fig, ax = canvas(7.0, 2.9, (0, 23), (-3.3, 6.2))
    panel(ax, 0.2, -3.1, 5.8, 9.1, fc=SOFT_BLUE)
    m = Mol(ax, fs=11)
    x, y = 3.1, 1.5
    c = m.atom(x, y, "C", fs=13)
    o = m.atom(x, y + 1.6, "O", fs=13)
    m.bond(c, o, 2, lw=1.4)
    m.lone(o, 50, d=0.55)
    m.lone(o, 130, d=0.55)
    for ang in (210, -30):
        m.bond(c, m.atom(*polar(x, y, 1.3, ang), "", ))
    ax.text(x + 0.55, y + 0.05, "δ+", fontsize=10, color=BLUE, va="center")
    ax.text(x + 0.7, y + 1.5, "δ−", fontsize=10, color=RED, va="center")
    ax.text(x, y - 1.45, "120°, trigonal planar", ha="center", va="center", fontsize=8, color=MUTED)
    caption(ax, x, -2.1, "carbonyl group", "polar C=O, sp² carbon")
    fams = (("aldehyde", "R", "H", "-al", 7.9), ("ketone", "R", "R′", "-one", 11.9),
            ("carboxylic acid", "R", ("O", "H"), "-oic acid", 16.0), ("ester", "R", ("O", "R′"), "-oate", 20.6))
    for name, left, right, end, fx in fams:
        carbonyl(m, fx, 1.6, left, right, hl=ORANGE)
        caption(ax, fx + (0.3 if isinstance(right, tuple) else 0), -0.6, name, f"ends in {end}")
    ax.text(14.6, 4.0, "the orange part is what sets each family apart", ha="center", va="center", fontsize=8.5,
            color=ORANGE)
    save(fig, "carbonyl")


def fig_ester():
    """Acetic acid + ethanol -> ethyl acetate + water; the water comes from the acid's OH and the alcohol's H."""
    fig, ax = canvas(7.0, 2.6, (0, 23), (-2.9, 5.5))
    m = Mol(ax, fs=10.5)
    y = 1.4
    c = m.atom(2.2, y, "C")
    m.bond(c, m.atom(1.0, y, "H₃C", side="left"))
    m.bond(c, m.atom(2.2, y + 1.1, "O"), 2)
    o1 = m.atom(3.3, y, "O")
    h1 = m.atom(4.2, y, "H")
    m.bond(c, o1)
    m.bond(o1, h1)
    plus(ax, 5.25, y)
    h2 = m.atom(6.3, y, "H")
    o2 = m.atom(7.2, y, "O")
    r2 = m.atom(8.3, y, "CH₂CH₃")
    m.bond(h2, o2)
    m.bond(o2, r2)
    for x0, x1 in ((2.85, 4.55), (5.95, 7.6)):
        ax.add_patch(FancyBboxPatch((x0, y - 0.45), x1 - x0, 0.95, boxstyle="round,pad=0,rounding_size=0.2",
                                    facecolor="none", edgecolor=ORANGE, lw=1.2, ls="--", zorder=2))
    arrow(ax, 10.5, y + 0.1, 12.0, y + 0.1)
    ax.text(11.25, y + 0.65, "H⁺", ha="center", va="center", fontsize=8.5, color=MUTED)
    c = m.atom(14.4, y, "C")
    m.bond(c, m.atom(13.2, y, "H₃C", side="left"))
    m.bond(c, m.atom(14.4, y + 1.1, "O"), 2)
    o = m.atom(15.5, y, "O", color=VIOLET)
    m.bond(c, o)
    m.bond(o, m.atom(16.6, y, "CH₂CH₃"))
    plus(ax, 19.4, y)
    ax.text(20.7, y, "H₂O", ha="center", va="center_baseline", fontsize=10.5, color=ORANGE)
    for x, t in ((2.4, "acetic acid"), (7.6, "ethanol"), (15.5, "ethyl acetate"), (20.7, "water")):
        ax.text(x, -0.4, t, ha="center", va="center", fontsize=8.5, fontweight="bold")
    ax.text(11.5, -1.9, "the acid loses OH, the alcohol loses H, and those make the water;\n"
            "the ester's single-bonded O (purple) comes from the alcohol",
            ha="center", va="center", fontsize=8.2, color=MUTED, linespacing=1.35)
    save(fig, "ester")


def acetate(m, x, y, minus_on):
    c = m.atom(x, y, "C")
    m.bond(c, m.atom(x - 1.2, y, "H₃C", side="left"))
    top = m.atom(*polar(x, y, 1.05, 60), "O")
    bot = m.atom(*polar(x, y, 1.05, -60), "O")
    m.bond(c, top, 2 if minus_on == "bot" else 1)
    m.bond(c, bot, 2 if minus_on == "top" else 1)
    k = top if minus_on == "top" else bot
    kx, ky = m.pts[k]
    m.ax.text(kx + 0.35, ky + 0.25, "−", fontsize=11, color=RED, ha="center", va="center")


def fig_carboxylate():
    """Acetate's two resonance structures share the negative charge between both oxygens."""
    fig, ax = canvas(5.8, 2.0, (0, 16), (-2.4, 3.2))
    m = Mol(ax, fs=11)
    acetate(m, 2.4, 0.6, "bot")
    ax.text(4.95, 0.6, "⟷", ha="center", va="center", fontsize=18)
    acetate(m, 8.1, 0.6, "top")
    caption(ax, 5.0, -1.6, "acetate ion, CH₃COO⁻", "two resonance structures")
    ax.text(11.0, 1.6, "each C–O bond is", ha="left", va="center", fontsize=8.5)
    ax.text(11.0, 1.0, "really 1½ bonds", ha="left", va="center", fontsize=8.5)
    ax.text(11.0, 0.2, "each O carries ½ of", ha="left", va="center", fontsize=8.5, color=RED)
    ax.text(11.0, -0.4, "the −1 charge", ha="left", va="center", fontsize=8.5, color=RED)
    save(fig, "carboxylate")


# ---------------------------------------------------------------- 20.4

def fig_amines():
    """Ammonia and the methylamines: swap H's on NH3 for carbon groups."""
    fig, ax = canvas(7.0, 2.3, (0, 22), (-2.7, 4.6))
    for x0 in (0.2, 5.7, 11.2, 16.7):
        panel(ax, x0, -2.5, 5.1, 6.9)
    m = Mol(ax, fs=10.5)
    sets = (("H", "H", "H"), ("CH₃", "H", "H"), ("CH₃", "CH₃", "H"), ("CH₃", "CH₃", "CH₃"))
    names = (("ammonia", "NH₃"), ("methylamine", "1° amine"), ("dimethylamine", "2° amine"),
             ("trimethylamine", "3° amine"))
    for k, subs in enumerate(sets):
        x, y = 2.75 + 5.5 * k, 1.6
        n = m.atom(x, y, "N")
        m.lone(n, 90, d=0.42)
        for lab, ang in zip(subs, (-30, 210, 270)):
            d = 1.0 if lab != "H" else 0.85
            side = "left" if ang == 210 else "right"
            k2 = m.atom(*polar(x, y, d, ang), lab if lab == "H" or side == "right" else "H₃C", side=side,
                        color=ORANGE if lab != "H" else None)
            m.bond(n, k2)
        caption(ax, x, -1.55, names[k][0], names[k][1])
    save(fig, "amines")


def fig_peptide():
    """Two amino acids join into a dipeptide; the new C–N bond is an amide (peptide) bond."""
    fig, ax = canvas(7.0, 3.6, (0, 22), (-6.0, 4.7))
    m = Mol(ax, fs=10.5)
    y = 2.2

    def amino_acid(x, side, left_h=True, hl_oh=False, hl_h=False):
        n = m.atom(x, y, "N")
        m.bond(n, m.atom(x - 0.95, y, "H", color=ORANGE if hl_h else None))
        m.bond(n, m.atom(x, y - 0.95, "H"))
        ca = m.atom(x + 1.2, y, "C")
        m.bond(n, ca)
        m.bond(ca, m.atom(x + 1.2, y + 0.95, "H"))
        m.bond(ca, m.atom(x + 1.2, y - 1.05, side, color=VIOLET))
        c = m.atom(x + 2.4, y, "C")
        m.bond(ca, c)
        m.bond(c, m.atom(x + 2.4, y + 1.05, "O"), 2)
        o = m.atom(x + 3.5, y, "O", color=ORANGE if hl_oh else None)
        m.bond(c, o)
        m.bond(o, m.atom(x + 4.4, y, "H", color=ORANGE if hl_oh else None))

    amino_acid(1.4, "H", hl_oh=True)
    plus(ax, 7.6, y)
    amino_acid(9.8, "CH₃", hl_h=True)
    for x0, x1 in ((4.55, 6.15), (8.4, 9.3)):
        ax.add_patch(FancyBboxPatch((x0, y - 0.45), x1 - x0, 0.95, boxstyle="round,pad=0,rounding_size=0.2",
                                    facecolor="none", edgecolor=ORANGE, lw=1.2, ls="--", zorder=2))
    ax.text(3.6, 4.2, "glycine (Gly)", ha="center", va="center", fontsize=8.5, fontweight="bold")
    ax.text(12.0, 4.2, "alanine (Ala)", ha="center", va="center", fontsize=8.5, fontweight="bold")
    ax.text(17.2, y + 0.3, "side chains (purple)\nmake each amino\nacid different", ha="left", va="center",
            fontsize=8, color=VIOLET, linespacing=1.3)
    arrow(ax, 6.0, -0.3, 6.0, -1.4)
    y = -3.4
    x = 1.4
    n = m.atom(x, y, "N")
    m.bond(n, m.atom(x - 0.95, y, "H"))
    m.bond(n, m.atom(x, y - 0.95, "H"))
    ca = m.atom(x + 1.2, y, "C")
    m.bond(n, ca)
    m.bond(ca, m.atom(x + 1.2, y + 0.95, "H"))
    m.bond(ca, m.atom(x + 1.2, y - 1.05, "H", color=VIOLET))
    c = m.atom(x + 2.4, y, "C", color=GREEN)
    m.bond(ca, c)
    m.bond(c, m.atom(x + 2.4, y + 1.05, "O"), 2)
    n2 = m.atom(x + 3.6, y, "N", color=GREEN)
    m.bond(c, n2, color=GREEN, lw=2.6)
    m.bond(n2, m.atom(x + 3.6, y - 0.95, "H"))
    ca = m.atom(x + 4.8, y, "C")
    m.bond(n2, ca)
    m.bond(ca, m.atom(x + 4.8, y + 0.95, "H"))
    m.bond(ca, m.atom(x + 4.8, y - 1.05, "CH₃", color=VIOLET))
    c = m.atom(x + 6.0, y, "C")
    m.bond(ca, c)
    m.bond(c, m.atom(x + 6.0, y + 1.05, "O"), 2)
    o = m.atom(x + 7.1, y, "O")
    m.bond(c, o)
    m.bond(o, m.atom(x + 8.0, y, "H"))
    plus(ax, 10.6, y)
    ax.text(11.9, y, "H₂O", ha="center", va="center_baseline", fontsize=10.5, color=ORANGE)
    ax.text(5.0, y - 2.05, "Gly-Ala (a dipeptide)", ha="center", va="center", fontsize=8.5, fontweight="bold")
    ax.text(14.0, y + 0.5, "the new C–N bond (green) is an", ha="left", va="center", fontsize=8, color=GREEN)
    ax.text(14.0, y - 0.1, "amide bond, called a peptide", ha="left", va="center", fontsize=8, color=GREEN)
    ax.text(14.0, y - 0.7, "bond in proteins", ha="left", va="center", fontsize=8, color=GREEN)
    save(fig, "peptide")


if __name__ == "__main__":
    fig_reps()
    fig_butane()
    fig_naming()
    fig_sub_add()
    fig_butenes()
    fig_benzene()
    fig_omp()
    fig_oxladder()
    fig_carbonyl()
    fig_ester()
    fig_carboxylate()
    fig_amines()
    fig_peptide()
