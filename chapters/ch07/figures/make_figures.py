"""Draws every figure for the Chapter 7 notes as SVG (run: python3 make_figures.py)."""
import math
import re
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib import font_manager
from matplotlib.patches import Circle, Ellipse, FancyArrowPatch, FancyBboxPatch, Rectangle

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
MAGENTA = "#ee7fac"
GREEN = "#008a17"
VIOLET = "#6a4ce2"
RED = "#ec4647"
SOFT_BLUE = "#eaf1f8"
SOFT_ORANGE = "#fdeee5"
SOFT_GREEN = "#e6f4ea"
SOFT_GRAY = "#f2f3f6"
SOFT_YELLOW = "#fdf3d8"
SOFT_VIOLET = "#efebfc"

# CPK-style atom colors so the ball-and-stick pictures read like the textbook's.
ATOM = {
    "H": ("#ffffff", 0.20),
    "C": ("#3d3d3d", 0.28),
    "O": ("#e8413c", 0.28),
    "N": ("#3b6fd8", 0.28),
    "F": ("#9ad94f", 0.26),
    "Cl": ("#3fbf4f", 0.32),
    "B": ("#f4a7a0", 0.28),
    "S": ("#f2c230", 0.32),
    "P": ("#f08a24", 0.32),
    "Xe": ("#3fb6c4", 0.34),
    "Na": ("#9b59d0", 0.30),
    "A": (BLUE, 0.30),
    "X": ("#f2f3f6", 0.24),
}

SUB = dict(zip("₀₁₂₃₄₅₆₇₈₉₊₋", "0123456789+−"))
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
        fig.savefig(OUT / "_preview" / f"{name}.png", bbox_inches=box, dpi=110, facecolor="white")
    plt.close(fig)


def canvas(w, h, xlim, ylim):
    fig, ax = plt.subplots(figsize=(w, h))
    ax.set_xlim(*xlim)
    ax.set_ylim(*ylim)
    ax.set_aspect("equal")
    ax.axis("off")
    return fig, ax


def ucanvas(xlim, ylim, ipu=0.42):
    """Canvas where one data unit is always `ipu` inches, so Lewis structures come out the same size everywhere."""
    fig = plt.figure(figsize=((xlim[1] - xlim[0]) * ipu, (ylim[1] - ylim[0]) * ipu))
    ax = fig.add_axes([0, 0, 1, 1])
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


def panel(ax, x0, y0, w, h, fc=SOFT_GRAY, ec=GRID):
    ax.add_patch(FancyBboxPatch((x0, y0), w, h, boxstyle="round,pad=0,rounding_size=0.25", facecolor=fc,
                                edgecolor=ec, lw=1, zorder=0))


def clean_axes(ax, keep=("bottom", "left")):
    for s in ("top", "right", "bottom", "left"):
        ax.spines[s].set_visible(s in keep)


# ---------------------------------------------------------------- Lewis structures

LFS = 14  # atom symbol size in Lewis structures


def _width(label):
    w = 0.0
    for ch in label:
        w += 0.55 if ch in SUB or ch in SUP else 1.0
    return w


def _halfsize(label):
    return 0.15 * _width(label) + 0.03, 0.2


def _edge(label, ang):
    hw, hh = _halfsize(label)
    c, s = math.cos(ang), math.sin(ang)
    # a rounded rectangle, so dots on a diagonal clear the corners of the letters
    return 1.0 / ((abs(c) / hw) ** 4 + (abs(s) / hh) ** 4) ** 0.25


class Lewis:
    """A Lewis structure: atom symbols, bond lines, lone-pair dots, charges."""

    def __init__(self, ax, fs=LFS, color=INK):
        self.ax, self.fs, self.color, self.at = ax, fs, color, {}

    def atom(self, key, label, x, y, color=None, weight="normal"):
        self.at[key] = (label, x, y)
        self.ax.text(x, y, label, ha="center", va="center", fontsize=self.fs, color=color or self.color,
                     zorder=5, fontweight=weight)
        return self

    def bond(self, a, b, order=1, color=None, dashed_extra=False, lw=1.5):
        la, xa, ya = self.at[a]
        lb, xb, yb = self.at[b]
        ang = math.atan2(yb - ya, xb - xa)
        ra, rb = _edge(la, ang) + 0.05, _edge(lb, ang + math.pi) + 0.05
        x0, y0 = xa + ra * math.cos(ang), ya + ra * math.sin(ang)
        x1, y1 = xb - rb * math.cos(ang), yb - rb * math.sin(ang)
        px, py = -math.sin(ang), math.cos(ang)
        offs = {1: [0], 2: [-0.065, 0.065], 3: [-0.11, 0, 0.11]}[order]
        if dashed_extra:
            offs = [-0.065, 0.065]
        for k, o in enumerate(offs):
            ls = (0, (2.2, 1.6)) if dashed_extra and k == 1 else "-"
            self.ax.plot([x0 + o * px, x1 + o * px], [y0 + o * py, y1 + o * py], color=color or self.color, lw=lw,
                         solid_capstyle="butt", linestyle=ls, zorder=4)
        return self

    def lp(self, key, *angles, n=2, color=None, extra=0.0):
        label, x, y = self.at[key]
        for a in angles:
            ang = math.radians(a)
            r = _edge(label, ang) + 0.1 + extra
            cx, cy = x + r * math.cos(ang), y + r * math.sin(ang)
            px, py = -math.sin(ang), math.cos(ang)
            offs = [-0.075, 0.075] if n == 2 else [0]
            for o in offs:
                self.ax.add_patch(Circle((cx + o * px, cy + o * py), 0.038, facecolor=color or self.color,
                                         edgecolor="none", zorder=5))
        return self

    def tag(self, key, text, ang, dist=0.42, color=ORANGE, fs=9):
        label, x, y = self.at[key]
        a = math.radians(ang)
        r = _edge(label, a) + dist
        self.ax.text(x + r * math.cos(a), y + r * math.sin(a), text, ha="center", va="center", fontsize=fs,
                     color=color, zorder=6)
        return self


def brackets(ax, x0, x1, y0, y1, charge, fs=12, color=INK):
    t = 0.12
    ax.plot([x0 + t, x0, x0, x0 + t], [y1, y1, y0, y0], color=color, lw=1.3)
    ax.plot([x1 - t, x1, x1, x1 - t], [y1, y1, y0, y0], color=color, lw=1.3)
    ax.text(x1 + 0.08, y1, charge, ha="left", va="center", fontsize=fs, color=color)


def resonance_arrow(ax, x0, x1, y, color=INK):
    ax.add_patch(FancyArrowPatch((x0, y), (x1, y), arrowstyle="<|-|>", mutation_scale=13, color=color, lw=1.3))


# ---------------------------------------------------------------- 3D ball-and-stick

def rotmat(elev, azim):
    a, e = math.radians(azim), math.radians(elev)
    ry = np.array([[math.cos(a), 0, math.sin(a)], [0, 1, 0], [-math.sin(a), 0, math.cos(a)]])
    rx = np.array([[1, 0, 0], [0, math.cos(e), -math.sin(e)], [0, math.sin(e), math.cos(e)]])
    return rx @ ry


def norm(v):
    v = np.array(v, dtype=float)
    return v / np.linalg.norm(v)


TET = [norm((0, 1, 0))] + [norm((math.sqrt(8) / 3 * math.cos(math.radians(t)), -1 / 3,
                                 math.sqrt(8) / 3 * math.sin(math.radians(t)))) for t in (90, 210, 330)]
TBP_AX = [norm((0, 1, 0)), norm((0, -1, 0))]
TBP_EQ = [norm((math.cos(math.radians(t)), 0, math.sin(math.radians(t)))) for t in (-90, 30, 150)]
OCT = [norm(v) for v in ((0, 1, 0), (0, -1, 0), (1, 0, 0), (-1, 0, 0), (0, 0, 1), (0, 0, -1))]
TRI = [norm((math.cos(math.radians(t)), math.sin(math.radians(t)), 0)) for t in (90, 210, 330)]
LIN = [norm((1, 0, 0)), norm((-1, 0, 0))]


def ball_stick(ax, cx, cy, center, ligands, lone=(), elev=12, azim=28, L=1.0, s=1.0, arcs=(), arc_fs=8,
               center_label=None, lig_labels=False, bond_color="#8d93a0", lobe=YELLOW, zbase=10):
    """Draws a molecule around (cx, cy). ligands: list of (element, 3D direction). lone: list of 3D directions."""
    R = rotmat(elev, azim)
    items = []

    def p(v, k=1.0):
        w = R @ (np.array(v) * k * L)
        return cx + w[0], cy + w[1], w[2]

    for el, v in ligands:
        x, y, z = p(v)
        items.append((z - 0.05 * L, "bond", (x, y)))
        items.append((z, "atom", (el, x, y)))
    for v in lone:
        items.append((p(v, 0.5)[2], "lobe", v))
    items.append((0.0, "center", None))
    items.sort(key=lambda t: t[0])
    for k, (z, kind, data) in enumerate(items):
        zo = zbase + k
        if kind == "bond":
            ax.plot([cx, data[0]], [cy, data[1]], color=bond_color, lw=3.4 * s, solid_capstyle="round", zorder=zo)
        elif kind == "atom":
            el, x, y = data
            col, r = ATOM[el]
            ax.add_patch(Circle((x, y), r * s, facecolor=col, edgecolor=INK, lw=0.8, zorder=zo))
            if lig_labels:
                ax.text(x, y, el, ha="center", va="center", fontsize=7.5 * s,
                        color="white" if el in ("C", "N", "O", "Xe", "P", "Cl", "A") else INK, zorder=zo)
        elif kind == "lobe":
            v = data
            x2, y2, _ = p(v, 0.62)
            dx, dy = x2 - cx, y2 - cy
            ln = math.hypot(dx, dy)
            ang = math.degrees(math.atan2(dy, dx)) if ln > 1e-6 else 0
            width = max(0.42, 1.05 * ln) * s
            ell = Ellipse((cx + dx * 0.95, cy + dy * 0.95), width, 0.42 * s, angle=ang, facecolor=lobe, alpha=0.38,
                          edgecolor=lobe, lw=1.0, zorder=zo)
            ax.add_patch(ell)
            ux, uy = (dx / ln, dy / ln) if ln > 1e-6 else (1, 0)
            mx, my = cx + dx * 1.15, cy + dy * 1.15
            for o in (-0.07, 0.07):
                ax.add_patch(Circle((mx - uy * o * s, my + ux * o * s), 0.035 * s, facecolor=INK, edgecolor="none",
                                    zorder=zo))
        else:
            col, r = ATOM[center]
            ax.add_patch(Circle((cx, cy), r * s * 1.12, facecolor=col, edgecolor=INK, lw=0.9, zorder=zo))
            if center_label:
                ax.text(cx, cy, center_label, ha="center", va="center", fontsize=7.5 * s, color="white", zorder=zo)
    for (i, j, text, rr, tr) in arcs:
        v1, v2 = ligands[i][1], ligands[j][1]
        om = math.acos(max(-1, min(1, float(np.dot(v1, v2)))))
        pts = []
        for t in np.linspace(0, 1, 30):
            v = (math.sin((1 - t) * om) * np.array(v1) + math.sin(t * om) * np.array(v2)) / math.sin(om)
            pts.append(p(v, rr))
        ax.plot([q[0] for q in pts], [q[1] for q in pts], color=ORANGE, lw=1.0, ls=(0, (2, 1.5)), zorder=zbase + 40)
        sm = np.array(v1) + np.array(v2)
        vm = norm(sm) if np.linalg.norm(sm) > 1e-6 else np.array([0.0, 1.0, 0.0])
        x, y, _ = p(vm, tr)
        ax.text(x, y, text, ha="center", va="center", fontsize=arc_fs, color=ORANGE, zorder=zbase + 41)
    return R


def proj2(R, v, L=1.0):
    w = R @ (np.array(v) * L)
    return w[0], w[1]


# ---------------------------------------------------------------- 7.1 Ionic bonding

def shells(ax, x, y, counts, label, colors=None, r0=0.55, dr=0.42, nuc="#9b59d0"):
    ax.add_patch(Circle((x, y), 0.36, facecolor=nuc, edgecolor=INK, lw=0.9, zorder=3))
    ax.text(x, y, label, ha="center", va="center", fontsize=9, color="white", zorder=4)
    for k, n in enumerate(counts):
        r = r0 + k * dr
        ax.add_patch(Circle((x, y), r, facecolor="none", edgecolor=GRID, lw=1.0, zorder=1))
        for i in range(n):
            a = math.radians(90 + 360 * i / max(n, 1) + (22 if n == 8 else 0))
            col = colors[k][i] if colors and colors[k] and i < len(colors[k]) and colors[k][i] else INK
            ax.add_patch(Circle((x + r * math.cos(a), y + r * math.sin(a)), 0.085, facecolor=col, edgecolor="none",
                                zorder=3))


def fig_transfer():
    fig, ax = canvas(7.2, 3.2, (0, 17.4), (-1.4, 6.3))
    shells(ax, 2.0, 3.0, [2, 8, 1], "Na", colors=[None, None, [ORANGE]])
    shells(ax, 6.6, 3.0, [2, 8, 7], "Cl", nuc="#3fbf4f")
    ax.add_patch(FancyArrowPatch((2.0, 4.42), (6.2, 4.95), connectionstyle="arc3,rad=-0.35", arrowstyle="-|>",
                                 mutation_scale=13, color=ORANGE, lw=1.4, zorder=5))
    ax.text(4.3, 5.85, "1 e⁻ moves from Na to Cl", ha="center", fontsize=9, color=ORANGE)
    ax.text(2.0, 0.85, "Na atom\n2, 8, 1", ha="center", va="top", fontsize=9, linespacing=1.3)
    ax.text(6.6, 0.85, "Cl atom\n2, 8, 7", ha="center", va="top", fontsize=9, linespacing=1.3)
    arrow(ax, 8.8, 3.0, 9.9, 3.0, lw=2, ms=16)
    shells(ax, 11.6, 3.0, [2, 8], "Na⁺")
    shells(ax, 15.4, 3.0, [2, 8, 8], "Cl⁻", colors=[None, None, [None] * 7 + [ORANGE]], nuc="#3fbf4f")
    ax.text(11.6, 0.85, "Na⁺ ion\n2, 8 (like Ne)", ha="center", va="top", fontsize=9, linespacing=1.3)
    ax.text(15.4, 0.85, "Cl⁻ ion\n2, 8, 8 (like Ar)", ha="center", va="top", fontsize=9, linespacing=1.3)
    ax.text(13.5, 5.85, "opposite charges attract = ionic bond", ha="center", fontsize=9, color=BLUE)
    save(fig, "transfer")


def fig_lattice():
    fig, ax = canvas(6.4, 3.4, (-3.4, 9.8), (-3.2, 3.8))
    R = rotmat(-16, 24)
    pts = []
    n = 3
    for i in range(n):
        for j in range(n):
            for k in range(n):
                v = np.array([i - 1, j - 1, k - 1], dtype=float) * 1.6
                w = R @ v
                pts.append((w[2], w[0], w[1], (i + j + k) % 2, (i, j, k)))
    # grid lines along x, y, z
    for a in range(n):
        for b in range(n):
            for axis in range(3):
                p0 = [0, 0, 0]
                p1 = [0, 0, 0]
                o = [x for x in range(3) if x != axis]
                p0[o[0]] = p1[o[0]] = a - 1
                p0[o[1]] = p1[o[1]] = b - 1
                p0[axis], p1[axis] = -1, 1
                w0 = R @ (np.array(p0, float) * 1.6)
                w1 = R @ (np.array(p1, float) * 1.6)
                ax.plot([w0[0], w1[0]], [w0[1], w1[1]], color="#9aa0ab", lw=1.0, zorder=1)
    pts.sort()
    for z, x, y, kind, idx in pts:
        if kind == 0:
            ax.add_patch(Circle((x, y), 0.40, facecolor="#3fbf4f", edgecolor=INK, lw=0.8, zorder=10 + z))
        else:
            ax.add_patch(Circle((x, y), 0.23, facecolor="#9b59d0", edgecolor=INK, lw=0.8, zorder=10 + z))
    ax.add_patch(Circle((5.0, 2.4), 0.23, facecolor="#9b59d0", edgecolor=INK, lw=0.8))
    ax.text(5.5, 2.4, "Na⁺  (smaller, lost an electron)", va="center", fontsize=9)
    ax.add_patch(Circle((5.0, 1.3), 0.40, facecolor="#3fbf4f", edgecolor=INK, lw=0.8))
    ax.text(5.5, 1.3, "Cl⁻  (bigger, gained an electron)", va="center", fontsize=9)
    ax.text(4.7, -0.1, "every Na⁺ touches 6 Cl⁻\nevery Cl⁻ touches 6 Na⁺\nno single \"NaCl molecule\"",
            va="top", fontsize=9, color=MUTED, linespacing=1.4)
    save(fig, "lattice")


def orbital_box(ax, x, y, e, w=0.62, h=0.62, color=INK, removed=0, ghost=()):
    ax.add_patch(Rectangle((x, y), w, h, facecolor="white", edgecolor=INK, lw=1.0, zorder=2))
    marks = []
    if e >= 1:
        marks.append(("up", x + w * 0.33))
    if e >= 2:
        marks.append(("down", x + w * 0.67))
    if e == 1:
        marks = [("up", x + w * 0.5)]
    for kind, mx in marks:
        y0, y1 = (y + 0.1, y + h - 0.1) if kind == "up" else (y + h - 0.1, y + 0.1)
        ax.add_patch(FancyArrowPatch((mx, y0), (mx, y1), arrowstyle="-|>", mutation_scale=8, color=color, lw=1.2,
                                     zorder=3, shrinkA=0, shrinkB=0))
    for kind, fx in ghost:
        mx = x + w * fx
        y0, y1 = (y + 0.1, y + h - 0.1) if kind == "up" else (y + h - 0.1, y + 0.1)
        ax.add_patch(FancyArrowPatch((mx, y0), (mx, y1), arrowstyle="-|>", mutation_scale=8, color=ORANGE, lw=1.0,
                                     zorder=3, shrinkA=0, shrinkB=0, linestyle=(0, (1.5, 1.2)), alpha=0.8))


def fig_fe_boxes():
    fig, ax = canvas(7.0, 3.1, (0, 15.0), (-0.4, 6.4))
    rows = [
        ("Fe", "[Ar] 3d⁶ 4s²", 2, [2, 1, 1, 1, 1], 0, None),
        ("Fe²⁺", "[Ar] 3d⁶", 0, [2, 1, 1, 1, 1], 2, None),
        ("Fe³⁺", "[Ar] 3d⁵", 0, [1, 1, 1, 1, 1], 2, 0),
    ]
    for r, (name, cfg, s4, d3, s_removed, d_removed) in enumerate(rows):
        y = 5.0 - r * 2.0
        ax.text(0.2, y + 0.31, name, va="center", fontsize=11, fontweight="bold")
        ax.text(1.65, y + 0.31, cfg, va="center", fontsize=9.5, color=MUTED)
        x0 = 5.0
        for i, e in enumerate(d3):
            g = (("down", 0.67),) if d_removed is not None and i == 0 else ()
            if g:
                orbital_box(ax, x0 + i * 0.62, y, 0, ghost=g)
                ax.add_patch(FancyArrowPatch((x0 + 0.62 * 0.33, y + 0.1), (x0 + 0.62 * 0.33, y + 0.52),
                                             arrowstyle="-|>", mutation_scale=8, color=INK, lw=1.2, zorder=3,
                                             shrinkA=0, shrinkB=0))
            else:
                orbital_box(ax, x0 + i * 0.62, y, e)
        orbital_box(ax, 9.0, y, s4, ghost=(("up", 0.33), ("down", 0.67)) if r == 1 else ())
        if r == 0:
            ax.text(x0 + 1.55, y + 1.05, "3d", ha="center", fontsize=9.5, color=MUTED)
            ax.text(9.31, y + 1.05, "4s", ha="center", fontsize=9.5, color=MUTED)
    ax.text(10.1, 3.31, "lose both 4s electrons first", va="center", fontsize=9, color=ORANGE)
    ax.text(10.1, 1.31, "then one 3d electron", va="center", fontsize=9, color=ORANGE)
    for (y0, y1) in ((4.85, 3.75), (2.85, 1.75)):
        arrow(ax, 0.55, y0, 0.55, y1, color=MUTED, lw=1.0, ms=9)
    ax.text(0.85, 4.3, "− 2e⁻", va="center", fontsize=8.5, color=MUTED)
    ax.text(0.85, 2.3, "− 1e⁻", va="center", fontsize=8.5, color=MUTED)
    save(fig, "fe-boxes")


def fig_h2_curve():
    fig, ax = plt.subplots(figsize=(6.6, 3.4))
    De, re0, a = 436.0, 74.0, 0.0194
    r = np.linspace(42, 320, 400)
    E = De * (1 - np.exp(-a * (r - re0))) ** 2 - De
    ax.plot(r, E, color=BLUE, lw=2.2)
    ax.axhline(0, color=MUTED, lw=0.9, ls=(0, (3, 2)))
    ax.set_xlim(30, 330)
    ax.set_ylim(-520, 330)
    ax.set_xlabel("distance between the two H nuclei (pm)", fontsize=9)
    ax.set_ylabel("potential energy (kJ/mol)", fontsize=9)
    clean_axes(ax)
    ax.plot([re0, re0], [-436, -500], color=ORANGE, lw=1.0, ls=(0, (2, 1.5)))
    ax.text(re0 + 4, -505, "bond length = 74 pm", fontsize=8.5, color=ORANGE, va="center")
    ax.annotate("", xy=(re0, 0), xytext=(re0, -436),
                arrowprops=dict(arrowstyle="<|-|>", color=GREEN, lw=1.2, mutation_scale=10, shrinkA=0, shrinkB=0))
    ax.text(re0 + 6, -95, "bond energy\n436 kJ/mol", fontsize=8.5, color=GREEN, va="center")
    ax.plot([re0], [-436], "o", color=ORANGE, ms=5, zorder=5)

    def pair(x, y, d, label, lx, ly):
        for dx in (-d / 2, d / 2):
            ax.plot([x + dx], [y], "o", ms=15, mfc=SOFT_BLUE, mec=BLUE, mew=0.9, alpha=0.9)
            ax.plot([x + dx], [y], "o", color=INK, ms=2.5)
        ax.text(lx, ly, label, fontsize=8, color=MUTED, ha="center", va="top", linespacing=1.25)

    pair(280, 190, 50, "far apart:\nno attraction yet", 280, 150)
    pair(200, -300, 30, "attraction wins,\nenergy drops", 200, -335)
    pair(55, 240, 14, "too close:\nnuclei repel", 105, 270)
    save(fig, "h2-curve")


EN = {
    1: [("H", 2.1, 1)],
    2: [("Li", 1.0, 1), ("Be", 1.5, 2), ("B", 2.0, 13), ("C", 2.5, 14), ("N", 3.0, 15), ("O", 3.5, 16), ("F", 4.0, 17)],
    3: [("Na", 0.9, 1), ("Mg", 1.2, 2), ("Al", 1.5, 13), ("Si", 1.8, 14), ("P", 2.1, 15), ("S", 2.5, 16),
        ("Cl", 3.0, 17)],
    4: [("K", 0.8, 1), ("Ca", 1.0, 2), ("Ga", 1.6, 13), ("Ge", 1.8, 14), ("As", 2.0, 15), ("Se", 2.4, 16),
        ("Br", 2.8, 17)],
    5: [("Rb", 0.8, 1), ("Sr", 1.0, 2), ("In", 1.7, 13), ("Sn", 1.8, 14), ("Sb", 1.9, 15), ("Te", 2.1, 16),
        ("I", 2.5, 17)],
    6: [("Cs", 0.7, 1), ("Ba", 0.9, 2), ("Tl", 1.8, 13), ("Pb", 1.8, 14), ("Bi", 1.9, 15), ("Po", 2.0, 16),
        ("At", 2.2, 17)],
}


def fig_en_table():
    fig, ax = canvas(7.0, 3.6, (0, 18.2), (-1.7, 7.6))
    cmap = matplotlib.colors.LinearSegmentedColormap.from_list("en", ["#eaf1f8", "#8fbbef", "#257de0", "#123f80"])
    col_x = {1: 0, 2: 1, 13: 2.9, 14: 3.9, 15: 4.9, 16: 5.9, 17: 6.9}
    cw = 1.95
    for period, row in EN.items():
        y = 7.0 - period * 1.0
        for sym, v, g in row:
            x = col_x[g] * cw + 0.1
            if period == 1:
                x = 0.1
            c = cmap((v - 0.7) / 3.3)
            ax.add_patch(Rectangle((x, y), cw - 0.12, 0.88, facecolor=c, edgecolor="white", lw=1))
            dark = v >= 2.6
            ax.text(x + 0.18, y + 0.44, sym, va="center", fontsize=9, fontweight="bold",
                    color="white" if dark else INK)
            ax.text(x + cw - 0.3, y + 0.44, f"{v:.1f}", va="center", ha="right", fontsize=8.5,
                    color="white" if dark else INK)
    ax.add_patch(Rectangle((2 * cw + 0.1, 0.0), 0.85 * cw, 3.88, facecolor=SOFT_GRAY, edgecolor="none"))
    ax.text(2 * cw + 0.1 + 0.42 * cw, 1.94, "transition\nmetals\n1.1 – 2.4", ha="center", va="center", fontsize=7.5,
            color=MUTED, linespacing=1.3)
    arrow(ax, 0.2, -0.55, 15.4, -0.55, color=ORANGE, lw=1.4, ms=11)
    ax.text(7.8, -0.8, "increases across a period (left to right)", ha="center", va="top", fontsize=8.5,
            color=ORANGE)
    arrow(ax, 16.0, 0.2, 16.0, 6.6, color=ORANGE, lw=1.4, ms=11)
    ax.text(16.35, 3.4, "increases\ngoing up\na group", va="center", fontsize=8.5, color=ORANGE, linespacing=1.3)
    ax.text(2.2, 6.4, "F is the most electronegative (4.0)", fontsize=8.5, color=MUTED, va="center")
    save(fig, "en-table")


def cloud(ax, x, y, w, h, color, alpha=0.25, n=5):
    for k in range(n):
        f = 1 - k / n
        ax.add_patch(Ellipse((x, y), w * f, h * f, facecolor=color, edgecolor="none", alpha=alpha))


def fig_density():
    fig, ax = canvas(7.2, 2.6, (0, 18.4), (-1.6, 4.7))
    # H2: shared evenly
    cloud(ax, 3.0, 2.0, 4.3, 2.6, BLUE, alpha=0.16)
    for x in (2.25, 3.75):
        ax.add_patch(Circle((x, 2.0), 0.12, facecolor=INK))
        ax.text(x, 1.55, "H", ha="center", va="top", fontsize=10)
    ax.text(3.0, 4.3, "H–H: shared equally", ha="center", fontsize=9.5, fontweight="bold")
    ax.text(3.0, -0.5, "nonpolar covalent\nΔEN = 0", ha="center", va="top", fontsize=8.5, color=MUTED,
            linespacing=1.3)
    # HCl: pulled toward Cl
    cloud(ax, 9.65, 2.0, 4.4, 2.7, BLUE, alpha=0.16)
    cloud(ax, 10.15, 2.0, 2.4, 2.2, BLUE, alpha=0.14)
    ax.add_patch(Circle((8.25, 2.0), 0.12, facecolor=INK))
    ax.add_patch(Circle((10.15, 2.0), 0.16, facecolor=INK))
    ax.text(8.25, 1.55, "H", ha="center", va="top", fontsize=10)
    ax.text(10.15, 1.5, "Cl", ha="center", va="top", fontsize=10)
    ax.text(8.0, 3.3, "δ+", ha="center", fontsize=10.5, color=BLUE)
    ax.text(10.6, 3.45, "δ−", ha="center", fontsize=10.5, color=ORANGE)
    ax.text(9.4, 4.3, "H–Cl: pulled toward Cl", ha="center", fontsize=9.5, fontweight="bold")
    ax.text(9.4, -0.5, "polar covalent\nΔEN = 3.0 − 2.1 = 0.9", ha="center", va="top", fontsize=8.5, color=MUTED,
            linespacing=1.3)
    # NaCl: transferred
    cloud(ax, 14.25, 2.0, 1.2, 1.2, BLUE, alpha=0.14)
    cloud(ax, 16.6, 2.0, 2.4, 2.4, ORANGE, alpha=0.16)
    ax.add_patch(Circle((14.25, 2.0), 0.14, facecolor=INK))
    ax.add_patch(Circle((16.6, 2.0), 0.16, facecolor=INK))
    ax.text(14.25, 1.45, "Na⁺", ha="center", va="top", fontsize=10)
    ax.text(16.6, 1.5, "Cl⁻", ha="center", va="top", fontsize=10)
    ax.text(15.45, 4.3, "Na⁺ Cl⁻: transferred", ha="center", fontsize=9.5, fontweight="bold")
    ax.text(15.45, -0.5, "ionic\nΔEN = 3.0 − 0.9 = 2.1", ha="center", va="top", fontsize=8.5, color=MUTED,
            linespacing=1.3)
    save(fig, "density")


SIDES = [90, 0, 270, 180]


def lewis_symbol(ax, x, y, sym, n, fs=15):
    L = Lewis(ax, fs=fs)
    L.atom("a", sym, x, y)
    singles = min(n, 4)
    pairs = max(0, n - 4)
    for i in range(4):
        ang = SIDES[i]
        if i < pairs:
            L.lp("a", ang, n=2)
        elif i < singles:
            L.lp("a", ang, n=1)
    return L


def fig_lewis_symbols():
    fig, ax = ucanvas((0, 17.2), (-0.7, 4.6), ipu=0.41)
    groups = ["1", "2", "13", "14", "15", "16", "17", "18"]
    p2 = [("Li", 1), ("Be", 2), ("B", 3), ("C", 4), ("N", 5), ("O", 6), ("F", 7), ("Ne", 8)]
    p3 = [("Na", 1), ("Mg", 2), ("Al", 3), ("Si", 4), ("P", 5), ("S", 6), ("Cl", 7), ("Ar", 8)]
    for i, g in enumerate(groups):
        x = 1.8 + i * 2.05
        ax.text(x, 4.25, f"group {g}", ha="center", fontsize=8.5, color=MUTED)
        lewis_symbol(ax, x, 2.95, *p2[i])
        lewis_symbol(ax, x, 1.0, *p3[i])
        ax.text(x, -0.45, f"{p2[i][1]} e⁻", ha="center", fontsize=8.5, color=BLUE)
    ax.text(0.0, 2.95, "2", va="center", fontsize=8.5, color=MUTED)
    ax.text(0.0, 1.0, "3", va="center", fontsize=8.5, color=MUTED)
    ax.text(0.0, 3.6, "period", va="center", fontsize=7.5, color=MUTED)
    save(fig, "lewis-symbols")


def fig_ionic_lewis():
    fig, ax = ucanvas((0, 18.2), (0.35, 4.3), ipu=0.38)
    y = 2.6
    lewis_symbol(ax, 0.8, y, "Na", 1)
    ax.text(1.85, y, "+", ha="center", va="center", fontsize=14)
    L = lewis_symbol(ax, 3.05, y, "Cl", 7)
    ax.add_patch(FancyArrowPatch((1.15, y + 0.35), (2.5, y + 0.25), connectionstyle="arc3,rad=-0.6",
                                 arrowstyle="-|>", mutation_scale=10, color=ORANGE, lw=1.2))
    arrow(ax, 4.2, y, 5.4, y, lw=1.8, ms=14)
    ax.text(6.4, y, "Na⁺", ha="center", va="center", fontsize=LFS)
    L = Lewis(ax).atom("c", "Cl", 8.35, y)
    L.lp("c", 90, 0, 270, 180)
    brackets(ax, 7.65, 9.05, y - 0.62, y + 0.62, "−")
    ax.text(4.8, 0.7, "Na loses 1 e⁻, Cl gains it: both end up with a full octet", ha="center", fontsize=8.5,
            color=MUTED)
    # Ca + 2F
    x0 = 11.1
    L = lewis_symbol(ax, x0, y + 0.9, "F", 7, fs=13)
    lewis_symbol(ax, x0 + 1.7, y, "Ca", 2, fs=13)
    lewis_symbol(ax, x0, y - 0.9, "F", 7, fs=13)
    arrow(ax, x0 + 2.75, y, x0 + 3.65, y, lw=1.8, ms=14)
    ax.text(x0 + 4.45, y, "Ca²⁺", ha="center", va="center", fontsize=13)
    for k, yy in enumerate((y + 0.9, y - 0.9)):
        L = Lewis(ax, fs=13).atom("f", "F", x0 + 5.95, yy)
        L.lp("f", 90, 0, 270, 180)
        brackets(ax, x0 + 5.35, x0 + 6.55, yy - 0.55, yy + 0.55, "−", fs=11)
    ax.text(x0 + 3.2, 0.7, "Ca gives one e⁻ to each F, so the formula is CaF₂", ha="center", fontsize=8.5,
            color=MUTED)
    save(fig, "ionic-lewis")


def co2_panel(ax, x, y, stage):
    L = Lewis(ax, fs=13)
    L.atom("o1", "O", x - 1.15, y).atom("c", "C", x, y).atom("o2", "O", x + 1.15, y)
    if stage == 1:
        L.bond("o1", "c").bond("c", "o2")
    elif stage == 2:
        L.bond("o1", "c").bond("c", "o2")
        L.lp("o1", 90, 180, 270).lp("o2", 90, 0, 270)
    elif stage == 3:
        L.bond("o1", "c").bond("c", "o2")
        L.lp("o1", 90, 180).lp("o2", 90, 0)
        L.lp("o1", 270, color=ORANGE).lp("o2", 270, color=ORANGE)
        for sx, ex in ((x - 1.15, x - 0.6), (x + 1.15, x + 0.6)):
            ax.add_patch(FancyArrowPatch((sx, y - 0.48), (ex, y - 0.12),
                                         connectionstyle=f"arc3,rad={0.5 if sx < x else -0.5}", arrowstyle="-|>",
                                         mutation_scale=9, color=ORANGE, lw=1.1, zorder=6))
    else:
        L.bond("o1", "c", 2).bond("c", "o2", 2)
        L.lp("o1", 135, 225).lp("o2", 45, 315)
    return L


def fig_lewis_steps():
    fig, ax = ucanvas((0, 17.6), (-1.6, 3.0), ipu=0.40)
    titles = ["1. skeleton", "2. fill the O octets", "3. C has only 4", "4. share two pairs"]
    notes = ["16 − 4 = 12 left", "12 − 12 = 0 left", "move 1 pair from each O", "every atom has 8"]
    for i in range(4):
        x = 2.05 + i * 4.45
        panel(ax, x - 2.0, -1.4, 4.0, 4.1)
        co2_panel(ax, x, 0.95, i + 1)
        ax.text(x, 2.3, titles[i], ha="center", fontsize=8.5, fontweight="bold")
        ax.text(x, -0.9, notes[i], ha="center", fontsize=8.5, color=ORANGE if i == 2 else MUTED)
    save(fig, "lewis-steps")


def fig_lewis_examples():
    fig, ax = ucanvas((0, 18.4), (-2.0, 2.6), ipu=0.38)
    # OF2
    L = Lewis(ax, fs=13)
    L.atom("o", "O", 1.9, 0.9).atom("f1", "F", 0.75, 0.15).atom("f2", "F", 3.05, 0.15)
    L.bond("o", "f1").bond("o", "f2")
    L.lp("o", 60, 120, color=ORANGE)
    L.lp("f1", 120, 205, 290).lp("f2", 60, 335, 250)
    ax.text(1.9, -1.55, "OF₂  (20 e⁻)", ha="center", fontsize=9.5)
    # HCN
    L = Lewis(ax, fs=13)
    L.atom("h", "H", 5.1, 0.6).atom("c", "C", 6.25, 0.6).atom("n", "N", 7.5, 0.6)
    L.bond("h", "c").bond("c", "n", 3).lp("n", 0)
    ax.text(6.3, -1.55, "HCN  (10 e⁻)", ha="center", fontsize=9.5)
    # HCCH
    L = Lewis(ax, fs=13)
    L.atom("h1", "H", 9.6, 0.6).atom("c1", "C", 10.75, 0.6).atom("c2", "C", 12.0, 0.6).atom("h2", "H", 13.15, 0.6)
    L.bond("h1", "c1").bond("c1", "c2", 3).bond("c2", "h2")
    ax.text(11.4, -1.55, "HCCH, acetylene  (10 e⁻)", ha="center", fontsize=9.5)
    # NO+
    L = Lewis(ax, fs=13)
    L.atom("n", "N", 15.6, 0.6).atom("o", "O", 16.85, 0.6).bond("n", "o", 3).lp("n", 180).lp("o", 0)
    brackets(ax, 14.95, 17.5, 0.0, 1.2, "+")
    ax.text(16.2, -1.55, "NO⁺  (10 e⁻)", ha="center", fontsize=9.5)
    save(fig, "lewis-examples")


def fig_exceptions():
    fig, ax = ucanvas((0, 19.6), (-2.8, 3.1), ipu=0.36)
    # NO
    L = Lewis(ax, fs=13)
    L.atom("n", "N", 0.9, 0.4).atom("o", "O", 2.2, 0.4).bond("n", "o", 2)
    L.lp("n", 135, 225).lp("n", 270, n=1, color=ORANGE).lp("o", 45, 315)
    ax.text(1.55, -2.0, "NO: 11 e⁻\nodd electron", ha="center", fontsize=8.5, linespacing=1.3)
    # BF3
    L = Lewis(ax, fs=13)
    bx, by = 5.2, 0.25
    L.atom("b", "B", bx, by).atom("f1", "F", bx, by + 1.25).atom("f2", "F", bx - 1.1, by - 0.65)
    L.atom("f3", "F", bx + 1.1, by - 0.65)
    L.bond("b", "f1").bond("b", "f2").bond("b", "f3")
    L.lp("f1", 0, 90, 180).lp("f2", 90, 210, 300).lp("f3", 90, 330, 240)
    ax.text(bx, -2.0, "BF₃: B has only 6\nelectron deficient", ha="center", fontsize=8.5, linespacing=1.3)
    # PCl5
    L = Lewis(ax, fs=12)
    px, py = 9.4, 0.3
    L.atom("p", "P", px, py)
    angs = [90, 18, -54, -126, 162]
    for k, a in enumerate(angs):
        r = 1.3
        L.atom(f"c{k}", "Cl", px + r * math.cos(math.radians(a)), py + r * math.sin(math.radians(a)))
        L.bond("p", f"c{k}")
        L.lp(f"c{k}", a - 90, a, a + 90)
    ax.text(px, -2.0, "PCl₅: P has 10", ha="center", fontsize=8.5)
    # SF6
    L = Lewis(ax, fs=12)
    sx, sy = 13.6, 0.3
    L.atom("s", "S", sx, sy)
    for k, a in enumerate((90, 30, -30, -90, -150, 150)):
        r = 1.25
        L.atom(f"f{k}", "F", sx + r * math.cos(math.radians(a)), sy + r * math.sin(math.radians(a)))
        L.bond("s", f"f{k}")
        L.lp(f"f{k}", a - 90, a, a + 90)
    ax.text(sx, -2.0, "SF₆: S has 12", ha="center", fontsize=8.5)
    # XeF2
    L = Lewis(ax, fs=12)
    xx, xy = 17.55, 0.3
    L.atom("x", "Xe", xx, xy)
    for k, a in enumerate((180, 0)):
        r = 1.45
        L.atom(f"f{k}", "F", xx + r * math.cos(math.radians(a)), xy + r * math.sin(math.radians(a)))
        L.bond("x", f"f{k}")
        L.lp(f"f{k}", a - 90, a, a + 90)
    L.lp("x", 40, 140, 270, color=ORANGE)
    ax.text(xx, -2.0, "XeF₂: Xe has 10", ha="center", fontsize=8.5)
    ax.text(11.55, 2.75, "hypervalent molecules (period 3 and below)", ha="center", fontsize=9, color=BLUE)
    ax.plot([7.9, 19.3], [2.5, 2.5], color=BLUE, lw=0.9)
    save(fig, "exceptions")


# ---------------------------------------------------------------- 7.4 Formal charges and resonance

def fc_color(t):
    return MUTED if t == "0" else BLUE if t.startswith("+") else ORANGE


def fig_fc_ownership():
    fig, ax = ucanvas((0, 19.2), (-1.5, 2.6), ipu=0.38)
    L = Lewis(ax, fs=14)
    cx, cy = 2.1, 0.55
    L.atom("n", "N", cx, cy)
    for k, (dx, dy) in zip("abcd", ((0, 1.3), (0, -1.3), (-1.3, 0), (1.3, 0))):
        L.atom(k, "H", cx + dx, cy + dy).bond("n", k)
    brackets(ax, cx - 1.75, cx + 1.75, cy - 1.75, cy + 1.75, "+")
    ax.add_patch(Circle((cx, cy), 0.68, facecolor=SOFT_BLUE, edgecolor=BLUE, lw=1.2, ls=(0, (3, 2)), zorder=1))
    ax.text(4.6, 1.35, "NH₄⁺: N keeps half of each bond", fontsize=9)
    ax.text(4.6, 0.65, "0 lone pair e⁻ + ½(8) = 4", fontsize=9, color=MUTED)
    ax.text(4.6, -0.1, "FC = 5 − 0 − 4 = +1", fontsize=10, color=BLUE)
    L = Lewis(ax, fs=14)
    ox, oy = 11.6, 0.55
    L.atom("o", "O", ox, oy).atom("h", "H", ox + 1.3, oy).bond("o", "h").lp("o", 90, 180, 270)
    brackets(ax, ox - 1.0, ox + 1.75, oy - 0.95, oy + 0.95, "−")
    ax.add_patch(Circle((ox, oy), 0.68, facecolor=SOFT_ORANGE, edgecolor=ORANGE, lw=1.2, ls=(0, (3, 2)), zorder=1))
    ax.text(14.0, 1.35, "OH⁻: O keeps its lone pairs", fontsize=9)
    ax.text(14.0, 0.65, "6 lone pair e⁻ + ½(2) = 7", fontsize=9, color=MUTED)
    ax.text(14.0, -0.1, "FC = 6 − 6 − 1 = −1", fontsize=10, color=ORANGE)
    save(fig, "fc-ownership")


def fig_n2o():
    fig, ax = ucanvas((0, 17.0), (-1.9, 2.5), ipu=0.40)
    structs = [
        ("A", [("N", "−1"), ("N", "+1"), ("O", "0")], (2, 2), [(135, 225), (), (45, 315)], "okay", MUTED),
        ("B", [("N", "0"), ("N", "+1"), ("O", "−1")], (3, 1), [(180,), (), (90, 0, 270)], "best: − on O", GREEN),
        ("C", [("N", "−1"), ("O", "+2"), ("N", "−1")], (2, 2), [(135, 225), (), (45, 315)], "worst: +2", RED),
    ]
    for i, (name, atoms, orders, lps, verdict, vc) in enumerate(structs):
        x0 = 1.4 + i * 5.6
        L = Lewis(ax, fs=14)
        for k, (el, fc) in enumerate(atoms):
            L.atom(k, el, x0 + k * 1.3, 0.5)
            L.tag(k, fc, 90, dist=0.55, color=fc_color(fc), fs=9.5)
        L.bond(0, 1, orders[0]).bond(1, 2, orders[1])
        for k in range(3):
            if lps[k]:
                L.lp(k, *lps[k])
        ax.text(x0 + 1.3, -0.9, f"{name}:  {verdict}", ha="center", fontsize=9.5, color=vc)
        ax.text(x0 + 1.3, -1.55, "sum = 0", ha="center", fontsize=8, color=MUTED)
    save(fig, "n2o")


def nitrite(ax, x, y, left_double=True, hybrid=False):
    L = Lewis(ax, fs=14)
    L.atom("n", "N", x, y + 0.35).atom("l", "O", x - 1.1, y - 0.35).atom("r", "O", x + 1.1, y - 0.35)
    if hybrid:
        L.bond("n", "l", dashed_extra=True).bond("n", "r", dashed_extra=True)
        L.tag("l", "−½", 270, dist=0.2, fs=9.5).tag("r", "−½", 270, dist=0.2, fs=9.5)
        brackets(ax, x - 2.0, x + 2.0, y - 1.15, y + 1.1, "−")
        return
    L.lp("n", 90)
    d, s = ("l", "r") if left_double else ("r", "l")
    L.bond("n", d, 2).bond("n", s, 1)
    da = 33.7 if d == "l" else 146.3
    sa = 146.3 if s == "r" else 33.7
    L.lp(d, da + 120, da + 240)
    L.lp(s, sa + 90, sa + 180, sa + 270)
    brackets(ax, x - 2.0, x + 2.0, y - 1.15, y + 1.15, "−")


def fig_nitrite():
    fig, ax = ucanvas((0, 18.6), (-1.9, 1.9), ipu=0.38)
    nitrite(ax, 2.3, 0.15, True)
    resonance_arrow(ax, 4.85, 5.95, 0.15)
    nitrite(ax, 8.5, 0.15, False)
    ax.text(11.95, 0.15, "=", ha="center", va="center", fontsize=16)
    nitrite(ax, 15.4, 0.15, hybrid=True)
    ax.text(5.4, -1.6, "two resonance forms", ha="center", fontsize=9, color=MUTED)
    ax.text(15.4, -1.6, "the real ion: the hybrid", ha="center", fontsize=9, color=BLUE)
    save(fig, "nitrite")


def carbonate(ax, x, y, double=0, hybrid=False):
    L = Lewis(ax, fs=13)
    pos = [(0, 1.15), (-1.0, -0.6), (1.0, -0.6)]
    L.atom("c", "C", x, y)
    for k, (dx, dy) in enumerate(pos):
        L.atom(k, "O", x + dx, y + dy)
    for k, (dx, dy) in enumerate(pos):
        ang = math.degrees(math.atan2(-dy, -dx))
        if hybrid:
            L.bond("c", k, dashed_extra=True)
            L.tag(k, "−⅔", 90 if dy > 0 else 270, dist=0.15 if dy > 0 else 0.2, fs=8.5)
        elif k == double:
            L.bond("c", k, 2)
            L.lp(k, ang + 120, ang + 240)
        else:
            L.bond("c", k, 1)
            L.lp(k, ang + 90, ang + 180, ang + 270)
    brackets(ax, x - 1.75, x + 1.75, y - 1.4, y + 1.9, "2−", fs=10)


def fig_carbonate():
    fig, ax = ucanvas((0, 22.4), (-2.3, 2.6), ipu=0.31)
    for i in range(3):
        carbonate(ax, 2.0 + i * 5.2, 0.15, double=i)
        if i < 2:
            resonance_arrow(ax, 4.45 + i * 5.2, 5.35 + i * 5.2, 0.15)
    ax.text(17.85, 0.15, "=", ha="center", va="center", fontsize=16)
    carbonate(ax, 20.1, 0.15, hybrid=True)
    ax.text(7.2, -2.0, "three resonance forms (the double bond moves around)", ha="center", fontsize=9,
            color=MUTED)
    ax.text(20.1, -2.0, "hybrid: each C–O bond is 1⅓", ha="center", fontsize=9, color=BLUE)
    save(fig, "carbonate")


def acetate(ax, x, y, top_double=True):
    L = Lewis(ax, fs=13)
    L.atom("m", "H₃C", x - 1.35, y).atom("c", "C", x, y).atom("t", "O", x + 0.75, y + 1.0)
    L.atom("b", "O", x + 0.75, y - 1.0)
    L.bond("m", "c")
    d, s = ("t", "b") if top_double else ("b", "t")
    L.bond("c", d, 2).bond("c", s, 1)
    da = 53.1 if d == "t" else -53.1
    sa = 53.1 if s == "t" else -53.1
    L.lp(d, da - 60, da + 60)
    L.lp(s, sa - 90, sa, sa + 90)
    L.tag(s, "−", 15 if sa > 0 else -15, dist=0.75, fs=12)


def fig_bond_order():
    fig, (a1, a2) = plt.subplots(1, 2, figsize=(6.8, 2.8))
    order = [1, 2, 3]
    a1.plot(order, [154, 134, 120], "o-", color=BLUE, lw=2, label="C–C")
    a1.plot(order, [143, 123, 113], "s-", color=ORANGE, lw=2, label="C–O")
    a1.set_ylabel("bond length (pm)", fontsize=9)
    a1.set_ylim(100, 165)
    for y, t in ((154, "C–C 154"), (134, "C=C 134"), (120, "C≡C 120")):
        pass
    a2.plot(order, [345, 611, 837], "o-", color=BLUE, lw=2, label="C–C")
    a2.plot(order, [290, 615, 891], "^-", color=AQUA, lw=2, label="C–N")
    a2.plot(order, [350, 741, 1080], "s-", color=ORANGE, lw=2, label="C–O")
    a2.set_ylabel("bond energy (kJ/mol)", fontsize=9)
    a2.set_ylim(200, 1150)
    for a, title in ((a1, "shorter as bonds are added"), (a2, "stronger as bonds are added")):
        a.set_xticks(order, ["single", "double", "triple"], fontsize=9)
        a.set_xlim(0.7, 3.3)
        a.grid(axis="y", color=GRID, lw=0.7)
        a.set_axisbelow(True)
        clean_axes(a)
        a.set_title(title, fontsize=9.5)
        a.legend(frameon=False, fontsize=8.5)
    fig.tight_layout(w_pad=2.5)
    save(fig, "bond-order")


def level(ax, x0, x1, y, label, color=INK, side="right", fs=9):
    ax.plot([x0, x1], [y, y], color=color, lw=2.2, solid_capstyle="butt")
    if side == "right":
        ax.text(x1 + 0.15, y, label, va="center", fontsize=fs, color=color)
    elif side == "left":
        ax.text(x0 - 0.15, y, label, va="center", ha="right", fontsize=fs, color=color)
    else:
        ax.text((x0 + x1) / 2, y + 0.18, label, va="bottom", ha="center", fontsize=fs, color=color)


def fig_bond_enthalpy():
    fig, ax = plt.subplots(figsize=(6.4, 3.4))
    ax.set_xlim(0, 12)
    ax.set_ylim(-320, 820)
    ax.axis("off")
    level(ax, 0.6, 3.2, 0, "H₂ + Cl₂", side="top")
    level(ax, 4.2, 6.8, 679, "2H + 2Cl (separate atoms)", side="top")
    level(ax, 7.8, 10.4, -185, "2HCl", side="top")
    arrow(ax, 3.4, 0, 4.0, 679, color=ORANGE, lw=1.6, ms=12)
    ax.text(2.0, 430, "break bonds\n(energy in, +)\n436 + 243 = +679 kJ", ha="center", fontsize=8.5, color=ORANGE,
            linespacing=1.3)
    arrow(ax, 7.0, 679, 7.6, -185, color=BLUE, lw=1.6, ms=12)
    ax.text(9.9, 380, "form bonds\n(energy out, −)\n2(432) = −864 kJ", ha="center", fontsize=8.5, color=BLUE,
            linespacing=1.3)
    ax.plot([1.9, 9.1], [-270, -270], color=GREEN, lw=1.0, ls=(0, (3, 2)))
    ax.text(5.5, -255, "ΔH = 679 − 864 = −185 kJ (exothermic)", ha="center", va="bottom", fontsize=9, color=GREEN)
    ax.annotate("", xy=(9.1, -185), xytext=(9.1, -270), arrowprops=dict(arrowstyle="-", color=GREEN, lw=1))
    ax.annotate("", xy=(1.9, 0), xytext=(1.9, -270), arrowprops=dict(arrowstyle="-", color=GREEN, lw=1))
    save(fig, "bond-enthalpy")


def fig_born_haber():
    fig, ax = plt.subplots(figsize=(6.8, 5.0))
    ax.set_xlim(-0.6, 11.6)
    ax.set_ylim(-640, 600)
    ax.axis("off")
    right = 8.0
    levels = [(-0.3, 0.0, "Cs(s) + ½F₂(g)", INK), (0.7, 76.5, "Cs(g) + ½F₂(g)", INK),
              (1.7, 155.9, "Cs(g) + F(g)", INK), (2.7, 531.6, "Cs⁺(g) + e⁻ + F(g)", INK),
              (3.7, 203.4, "Cs⁺(g) + F⁻(g)", INK), (-0.3, -553.5, "CsF(s)", GREEN)]
    for x, y, lab, col in levels:
        ax.plot([x, right], [y, y], color=col, lw=2.0 if col == INK else 2.4)
        ax.text(right + 0.15, y, lab, ha="left", va="center", fontsize=8.4, color=col)
    box = dict(facecolor="white", edgecolor="none", pad=0.6)
    hops = [(1.0, 0, 76.5, "sublimation +76.5", ORANGE, "right", 38),
            (2.0, 76.5, 155.9, "½ F–F bond +79.4", ORANGE, "right", 116),
            (3.0, 155.9, 531.6, "ionization\nenergy\n+375.7", ORANGE, "left", 345),
            (4.0, 531.6, 203.4, "electron\naffinity\n−328.2", BLUE, "right", 370),
            (5.5, 203.4, -553.5, "ions come together\n−ΔH(lattice) = −756.9", VIOLET, "right", -175),
            (0.0, 0.0, -553.5, "ΔH°f = −553.5\n(one step)", GREEN, "right", -300)]
    for x, y0, y1, lab, col, side, ty in hops:
        arrow(ax, x, y0, x, y1, color=col, lw=1.5, ms=10, ls=(0, (3, 2)) if col == GREEN else "-")
        tx = x + 0.15 if side == "right" else x - 0.15
        ax.text(tx, ty, lab, ha="left" if side == "right" else "right", va="center", fontsize=7.8, color=col,
                linespacing=1.15, bbox=box)
    ax.text(11.5, 570, "all values in kJ/mol", ha="right", fontsize=8, color=MUTED)
    save(fig, "born-haber")


def fig_lattice_trend():
    fig, (a1, a2) = plt.subplots(1, 2, figsize=(6.8, 2.7), gridspec_kw={"width_ratios": [4, 2.4]})
    n1 = ["NaF", "NaCl", "NaBr", "NaI"]
    v1 = [923, 787, 747, 704]
    a1.bar(range(4), v1, width=0.55, color=[BLUE, "#4f95e6", "#79adeb", "#a5c8f1"])
    for i, v in enumerate(v1):
        a1.text(i, v + 25, str(v), ha="center", fontsize=8.5)
    a1.set_xticks(range(4), n1, fontsize=9)
    a1.set_ylim(0, 1100)
    a1.set_title("bigger anion → weaker", fontsize=9.5)
    n2 = ["NaF\n(+1, −1)", "MgO\n(+2, −2)"]
    v2 = [923, 3791]
    a2.bar(range(2), v2, width=0.55, color=[BLUE, ORANGE])
    for i, v in enumerate(v2):
        a2.text(i, v + 90, str(v), ha="center", fontsize=8.5)
    a2.set_xticks(range(2), n2, fontsize=9)
    a2.set_ylim(0, 4400)
    a2.set_title("bigger charges → much stronger", fontsize=9.5)
    for a in (a1, a2):
        clean_axes(a)
        a.grid(axis="y", color=GRID, lw=0.7)
        a.set_axisbelow(True)
    a1.set_ylabel("lattice energy (kJ/mol)", fontsize=9)
    fig.tight_layout(w_pad=2)
    save(fig, "lattice-trend")


# ---------------------------------------------------------------- 7.6 Molecular structure and polarity

def fig_vsepr_geoms():
    fig, ax = canvas(7.2, 2.6, (0, 18.0), (-2.6, 3.8))
    X = "X"
    data = [
        ("linear", "2 regions", [(X, v) for v in LIN], [], 0, 28),
        ("trigonal planar", "3 regions", [(X, v) for v in TRI], [(1, 2, "120°", 0.45, 0.75)], 0, 28),
        ("tetrahedral", "4 regions", [(X, v) for v in TET], [(0, 2, "109.5°", 0.5, 1.12)], 12, 28),
        ("trigonal\nbipyramidal", "5 regions", [(X, v) for v in TBP_AX + TBP_EQ],
         [(0, 3, "90°", 0.42, 0.8), (3, 4, "", 0.5, 1.0)], 15, 10),
        ("octahedral", "6 regions", [(X, v) for v in OCT], [(0, 2, "90°", 0.45, 0.82)], 22, 22),
    ]
    for i, (name, reg, ligs, arcs, elev, azim) in enumerate(data):
        cx = 1.8 + i * 3.6
        ball_stick(ax, cx, 1.1, "A", ligs, elev=elev, azim=azim, L=1.25, s=1.0, arcs=arcs, arc_fs=8.5)
        if name.startswith("trigonal\n"):
            ax.text(cx + 0.62, 0.35, "120°", ha="left", va="center", fontsize=8.5, color=ORANGE)
        if not arcs:
            ax.plot([cx - 0.55, cx + 0.55], [1.55, 1.55], color=ORANGE, lw=0.9, ls=(0, (2, 1.5)))
            ax.text(cx, 1.72, "180°", ha="center", va="bottom", fontsize=8.5, color=ORANGE)
        ax.text(cx, -1.2, name, ha="center", va="top", fontsize=9, fontweight="bold", linespacing=1.15)
        ax.text(cx, -2.45, reg, ha="center", fontsize=8.5, color=MUTED)
    save(fig, "vsepr-geoms")


SHAPES = {
    (2, 0): ("linear", "CO₂, BeCl₂", LIN, []),
    (3, 0): ("trigonal planar", "BF₃, CO₃²⁻", TRI, []),
    (3, 1): ("bent", "NO₂⁻, O₃", TRI[1:], TRI[:1]),
    (4, 0): ("tetrahedral", "CH₄, NH₄⁺", TET, []),
    (4, 1): ("trigonal pyramidal", "NH₃, H₃O⁺", TET[1:], TET[:1]),
    (4, 2): ("bent", "H₂O", TET[2:], TET[:2]),
    (5, 0): ("trigonal bipyramidal", "PCl₅", TBP_AX + TBP_EQ, []),
    (5, 1): ("seesaw", "SF₄", TBP_AX + [TBP_EQ[0], TBP_EQ[2]], [TBP_EQ[1]]),
    (5, 2): ("T-shaped", "ClF₃", TBP_AX + [TBP_EQ[2]], TBP_EQ[:2]),
    (5, 3): ("linear", "XeF₂, I₃⁻", TBP_AX, TBP_EQ),
    (6, 0): ("octahedral", "SF₆", OCT, []),
    (6, 1): ("square pyramidal", "BrF₅", [OCT[0]] + OCT[2:], [OCT[1]]),
    (6, 2): ("square planar", "XeF₄", OCT[2:], OCT[:2]),
}


def fig_shapes():
    cw, ch = 3.0, 3.0
    fig, ax = canvas(6.8, 6.8 * (5 * ch + 0.9) / (1.9 + 4 * cw), (0, 1.9 + 4 * cw), (0, 5 * ch + 0.9))
    for j in range(4):
        ax.text(1.9 + j * cw + cw / 2, 5 * ch + 0.45, f"{j} lone pair{'s' if j != 1 else ''}", ha="center",
                fontsize=9, fontweight="bold", color=YELLOW if j else INK)
    for i, n in enumerate(range(2, 7)):
        y0 = (4 - i) * ch
        ax.text(0.85, y0 + ch / 2 + 0.2, f"{n}", ha="center", va="center", fontsize=13, fontweight="bold",
                color=BLUE)
        ax.text(0.85, y0 + ch / 2 - 0.35, "regions", ha="center", va="center", fontsize=8, color=MUTED)
        ax.plot([0.15, 1.9 + 4 * cw], [y0, y0], color=GRID, lw=0.8)
        for j in range(4):
            x0 = 1.9 + j * cw
            key = (n, j)
            if key not in SHAPES:
                ax.add_patch(Rectangle((x0 + 0.08, y0 + 0.08), cw - 0.16, ch - 0.16, facecolor=SOFT_GRAY,
                                       edgecolor="none"))
                continue
            name, ex, ligs, lone = SHAPES[key]
            elev = 0 if n == 2 or (n == 3) else 12
            ball_stick(ax, x0 + cw / 2, y0 + ch / 2 + 0.45, "A", [("X", v) for v in ligs], lone=lone, elev=elev,
                       azim=28, L=0.8, s=0.72)
            ax.text(x0 + cw / 2, y0 + 0.5, name, ha="center", fontsize=8, fontweight="bold")
            ax.text(x0 + cw / 2, y0 + 0.17, ex, ha="center", fontsize=7.5, color=MUTED)
    save(fig, "shapes")


def fig_angles():
    fig, ax = canvas(6.6, 2.6, (0, 15.0), (-2.4, 3.2))

    def frame(theta):
        h = math.radians(theta / 2)
        b1, b2 = (-math.sin(h), -math.cos(h), 0.0), (math.sin(h), -math.cos(h), 0.0)
        up = []
        for sgn in (1, -1):
            v = np.array([0.0, math.cos(math.radians(54.75)), sgn * math.sin(math.radians(54.75))])
            up.append(rotmat(0, 32) @ v)
        return b1, b2, up

    data = [("CH₄", "C", 109.5, 0, "109.5°", "no lone pairs"), ("NH₃", "N", 106.8, 1, "106.8°", "1 lone pair"),
            ("H₂O", "O", 104.5, 2, "104.5°", "2 lone pairs")]
    for i, (name, c, th, nl, ang, note) in enumerate(data):
        cx = 2.5 + i * 5.0
        b1, b2, up = frame(th)
        ligs = [("H", b1), ("H", b2)] + [("H", v) for v in up[nl:]]
        ball_stick(ax, cx, 1.0, c, ligs, lone=up[:nl], elev=0, azim=0, L=1.3, s=1.05,
                   arcs=[(0, 1, ang, 0.5, 0.95)], arc_fs=9)
        ax.text(cx, -1.55, name, ha="center", fontsize=10, fontweight="bold")
        ax.text(cx, -2.15, note, ha="center", fontsize=8.5, color=MUTED)
    arrow(ax, 1.0, 2.95, 13.8, 2.95, color=ORANGE, lw=1.1, ms=10)
    ax.text(7.4, 3.1, "more lone pairs squeeze the bonds closer together", ha="center", va="bottom", fontsize=8.5,
            color=ORANGE)
    save(fig, "angles")


def fig_tbp_lone():
    fig, ax = canvas(6.4, 2.6, (0, 14.0), (-2.2, 3.4))
    ax_l = [TBP_AX[1]] + TBP_EQ
    ball_stick(ax, 3.0, 0.8, "A", [("X", v) for v in ax_l], lone=[TBP_AX[0]], elev=12, azim=28, L=1.3)
    eq_l = TBP_AX + [TBP_EQ[0], TBP_EQ[2]]
    ball_stick(ax, 10.2, 0.8, "A", [("X", v) for v in eq_l], lone=[TBP_EQ[1]], elev=12, azim=28, L=1.3)
    ax.text(3.0, -1.35, "lone pair axial", ha="center", fontsize=9.5, fontweight="bold", color=RED)
    ax.text(3.0, -1.95, "3 bonds at 90° to it: more crowded", ha="center", fontsize=8.5, color=MUTED)
    ax.text(10.2, -1.35, "lone pair equatorial (seesaw)", ha="center", fontsize=9.5, fontweight="bold", color=GREEN)
    ax.text(10.2, -1.95, "only 2 bonds at 90° to it: this one wins", ha="center", fontsize=8.5, color=MUTED)
    save(fig, "tbp-lone")


def dipole_arrow(ax, x0, y0, x1, y1, color, lw=1.4, ms=10, z=80):
    ax.add_patch(FancyArrowPatch((x0, y0), (x1, y1), arrowstyle="-|>", mutation_scale=ms, color=color, lw=lw,
                                 zorder=z, shrinkA=0, shrinkB=0))
    # the small cross at the tail marks the positive end
    dx, dy = x1 - x0, y1 - y0
    ln = math.hypot(dx, dy)
    ux, uy = dx / ln, dy / ln
    tx, ty = x0 + ux * 0.12, y0 + uy * 0.12
    ax.plot([tx - uy * 0.09, tx + uy * 0.09], [ty + ux * 0.09, ty - ux * 0.09], color=color, lw=lw, zorder=z)


def fig_dipoles():
    fig, ax = ucanvas((0, 18.6), (-4.4, 6.0), ipu=0.38)

    def pol(r, deg):
        return r * math.cos(math.radians(deg)), r * math.sin(math.radians(deg))

    L = 1.4
    mols = [
        ("CO₂", "C", [("O", pol(L, 180)), ("O", pol(L, 0))], [], 1, False, "nonpolar: dipoles cancel"),
        ("H₂O", "O", [("H", pol(1.2, 232)), ("H", pol(1.2, 308))], [125, 55], -1, True, "polar"),
        ("BF₃", "B", [("F", pol(L, a)) for a in (90, 210, 330)], [], 1, False, "nonpolar: dipoles cancel"),
        ("NH₃", "N", [("H", pol(1.2, a)) for a in (205, 335)] + [("H", (0.0, -1.0))], [90], -1, True, "polar"),
        ("CCl₄", "C", [("Cl", pol(L, a)) for a in (90, 205, 335)] + [("Cl", (0.0, -1.15))], [], 1, False,
         "nonpolar: dipoles cancel"),
        ("CH₃Cl", "C", [("Cl", pol(L, 90))] + [("H", pol(1.2, a)) for a in (205, 335)] + [("H", (0.0, -1.0))],
         [], None, True, "polar"),
    ]
    for i, (name, c, ligs, lone, sign, net, verdict) in enumerate(mols):
        cx = 2.6 + (i % 3) * 6.6
        cy = 3.3 if i < 3 else -1.4
        for ang in lone:
            a = math.radians(ang)
            ux, uy = math.cos(a), math.sin(a)
            ax.add_patch(Ellipse((cx + ux * 0.62, cy + uy * 0.62), 0.72, 0.4, angle=ang, facecolor=YELLOW,
                                 alpha=0.38, edgecolor=YELLOW, lw=1.0, zorder=2))
            for o in (-0.07, 0.07):
                ax.add_patch(Circle((cx + ux * 0.78 - uy * o, cy + uy * 0.78 + ux * o), 0.035, facecolor=INK,
                                    edgecolor="none", zorder=3))
        for el, (px, py) in ligs:
            ax.plot([cx, cx + px], [cy, cy + py], color="#8d93a0", lw=3.2, solid_capstyle="round", zorder=4)
            col, r = ATOM[el]
            ax.add_patch(Circle((cx + px, cy + py), r * 0.95, facecolor=col, edgecolor=INK, lw=0.8, zorder=6))
            ax.text(cx + px, cy + py, el, ha="center", va="center", fontsize=7,
                    color="white" if el in ("O", "Cl") else INK, zorder=7)
            ln = math.hypot(px, py)
            ux, uy = px / ln, py / ln
            ox, oy = -uy * 0.3, ux * 0.3
            out = sign if sign is not None else (1 if el == "Cl" else -1)
            a, b = (0.3, 0.8) if out == 1 else (0.8, 0.3)
            dipole_arrow(ax, cx + px * a + ox, cy + py * a + oy, cx + px * b + ox, cy + py * b + oy, ORANGE,
                         lw=1.1, ms=8)
        ccol, cr = ATOM[c]
        ax.add_patch(Circle((cx, cy), cr * 1.05, facecolor=ccol, edgecolor=INK, lw=0.9, zorder=6))
        ax.text(cx, cy, c, ha="center", va="center", fontsize=7.5, color="white" if c != "B" else INK, zorder=7)
        if net:
            dipole_arrow(ax, cx + 2.15, cy - 0.8, cx + 2.15, cy + 0.8, BLUE, lw=2.2, ms=13)
            ax.text(cx + 2.4, cy, "net\ndipole", va="center", fontsize=8, color=BLUE, linespacing=1.2)
        ax.text(cx, cy - 2.05, name, ha="center", fontsize=10, fontweight="bold")
        ax.text(cx, cy - 2.6, verdict, ha="center", fontsize=8.5, color=BLUE if net else MUTED)
    save(fig, "dipoles")


def fig_acetic():
    fig, ax = ucanvas((0, 15.5), (-2.6, 3.2), ipu=0.40)
    L = Lewis(ax, fs=14)
    L.atom("c1", "C", 3.0, 0.3).atom("c2", "C", 5.0, 0.3).atom("o1", "O", 5.9, 1.7).atom("o2", "O", 6.6, -0.6)
    L.atom("h", "H", 8.1, -0.6)
    L.atom("ha", "H", 3.0, 1.75).atom("hb", "H", 3.0, -1.15).atom("hc", "H", 1.55, 0.3)
    L.bond("c1", "c2").bond("c2", "o1", 2).bond("c2", "o2").bond("o2", "h")
    for k in ("ha", "hb", "hc"):
        L.bond("c1", k)
    L.lp("o1", 0, 120).lp("o2", 90, 270)
    for (x, y, col) in ((3.0, 0.3, BLUE), (5.0, 0.3, GREEN), (6.6, -0.6, ORANGE)):
        ax.add_patch(Circle((x, y), 0.48, facecolor="none", edgecolor=col, lw=1.6, zorder=6))
    ax.text(10.0, 2.2, "CH₃ carbon: 4 regions, 0 lone pairs", fontsize=9, color=BLUE)
    ax.text(10.0, 1.7, "→ tetrahedral, 109.5°", fontsize=9, color=BLUE)
    ax.text(10.0, 0.7, "C=O carbon: 3 regions, 0 lone pairs", fontsize=9, color=GREEN)
    ax.text(10.0, 0.2, "→ trigonal planar, 120°", fontsize=9, color=GREEN)
    ax.text(10.0, -0.8, "O–H oxygen: 4 regions, 2 lone pairs", fontsize=9, color=ORANGE)
    ax.text(10.0, -1.3, "→ bent", fontsize=9, color=ORANGE)
    ax.text(4.8, -2.3, "acetic acid, CH₃COOH", ha="center", fontsize=9.5)
    save(fig, "acetic")


ALL = [fig_transfer, fig_lattice, fig_fe_boxes, fig_h2_curve, fig_en_table, fig_density,
       fig_lewis_symbols, fig_ionic_lewis, fig_lewis_steps, fig_lewis_examples, fig_exceptions,
       fig_fc_ownership, fig_n2o, fig_nitrite, fig_carbonate, fig_bond_order,
       fig_bond_enthalpy, fig_born_haber, fig_lattice_trend, fig_vsepr_geoms, fig_shapes, fig_angles, fig_tbp_lone,
       fig_dipoles, fig_acetic]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
