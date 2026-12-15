"""Draws every figure for the Chapter 19 notes as SVG (run: python3 make_figures.py)."""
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
        "S": ("#f2c230", 0.32),
    "P": ("#f08a24", 0.32),
    "Na": ("#9b59d0", 0.30),
    "A": (BLUE, 0.30),
    "X": ("#f2f3f6", 0.24),
    "M": ("#8a6fd6", 0.34),
    "Co": ("#e06ab0", 0.34),
    "Pt": ("#a9b0bd", 0.34),
}

SUB = dict(zip("₀₁₂₃₄₅₆₇₈₉₊₋ₒₜₓₑ", "0123456789+−otxe"))
# Private-use stand-ins for the subscript letters Unicode lacks (g, c, y, z), written out by fix_svg.
SUB.update({"\ue000": "g", "\ue001": "c", "\ue002": "y", "\ue003": "z"})
EG, T2G = "e\ue000", "t₂\ue000"
DOCT, DTET = "Δₒ\ue001ₜ", "Δₜₑₜ"
DZ2, DX2Y2, DXY, DXZ, DYZ = "d\ue003²", "dₓ²₋\ue002²", "dₓ\ue002", "dₓ\ue003", "d\ue002\ue003"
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


def lig_labels(ax, R, cx, cy, ligs, texts, L, out=1.55, fs=8.5, color=INK):
    """Writes a label just past each ligand atom, along the line from the metal."""
    for (_, v), t in zip(ligs, texts):
        if not t:
            continue
        x, y = proj2(R, v, L)
        d = math.hypot(x, y)
        ux, uy = (x / d, y / d) if d > 1e-6 else (0, 1)
        k = out if d > 0.35 * L else out * 0.8
        ax.text(cx + x + ux * (k - 1) * L * 0.62, cy + y + uy * (k - 1) * L * 0.62, t, ha="center", va="center",
                fontsize=fs, color=color, zorder=60)


def bracket_pair(ax, x0, x1, y0, y1, charge, fs=11, color=INK, lw=1.3, t=0.16):
    ax.plot([x0 + t, x0, x0, x0 + t], [y1, y1, y0, y0], color=color, lw=lw)
    ax.plot([x1 - t, x1, x1, x1 - t], [y1, y1, y0, y0], color=color, lw=lw)
    if charge:
        ax.text(x1 + 0.06, y1 - 0.05, charge, ha="left", va="top", fontsize=fs, color=color)


# ---------------------------------------------------------------- 19.1 Properties


def fig_ox_states():
    els = ["Sc", "Ti", "V", "Cr", "Mn", "Fe", "Co", "Ni", "Cu", "Zn"]
    seen = {"Sc": [3], "Ti": [2, 3, 4], "V": [2, 3, 4, 5], "Cr": [2, 3, 4, 5, 6], "Mn": [2, 3, 4, 5, 6, 7],
            "Fe": [2, 3, 4, 5, 6], "Co": [2, 3, 4], "Ni": [2, 3, 4], "Cu": [1, 2], "Zn": [2]}
    common = {"Sc": [3], "Ti": [4], "V": [4, 5], "Cr": [3, 6], "Mn": [2, 4, 7], "Fe": [2, 3], "Co": [2, 3],
              "Ni": [2], "Cu": [1, 2], "Zn": [2]}
    fig, ax = plt.subplots(figsize=(6.2, 3.1))
    for i, e in enumerate(els):
        ox = seen[e]
        ax.plot([i, i], [min(ox), max(ox)], color=GRID, lw=5, solid_capstyle="round", zorder=1)
        for o in ox:
            c = o in common[e]
            ax.scatter([i], [o], s=70 if c else 34, color=BLUE if c else "white", edgecolor=BLUE, lw=1.3, zorder=3)
    ax.plot(range(5), [3, 4, 5, 6, 7], color=ORANGE, lw=1.2, ls=(0, (3, 2)), zorder=2)
    ax.text(1.55, 6.35, "highest = lose every\n4s and 3d electron", color=ORANGE, fontsize=8.5, ha="center",
            linespacing=1.15)
    ax.set_xticks(range(len(els)))
    ax.set_xticklabels(els, fontsize=10)
    ax.set_yticks(range(0, 8))
    ax.set_yticklabels([f"+{k}" if k else "0" for k in range(8)], fontsize=9)
    ax.set_ylim(0.3, 7.7)
    ax.set_xlim(-0.6, 9.6)
    ax.set_ylabel("oxidation state", fontsize=9)
    ax.scatter([6.9], [6.9], s=70, color=BLUE, edgecolor=BLUE, lw=1.3)
    ax.text(7.15, 6.9, "common", va="center", fontsize=8.5)
    ax.scatter([6.9], [6.2], s=34, color="white", edgecolor=BLUE, lw=1.3)
    ax.text(7.15, 6.2, "less common", va="center", fontsize=8.5)
    plot_style = ax
    for s in ("top", "right"):
        plot_style.spines[s].set_visible(False)
    ax.grid(axis="y", color=GRID, lw=0.6)
    ax.set_axisbelow(True)
    save(fig, "ox-states")


# ---------------------------------------------------------------- 19.1 Preparation


def fig_blast():
    fig, ax = canvas(7.0, 4.75, (-0.4, 14.0), (-0.1, 10.5))
    # furnace body: narrow top, wide belly, narrower hearth
    left = [(2.2, 8.6), (1.3, 4.6), (1.0, 3.4), (1.3, 0.4)]
    right = [(5.8, 8.6), (6.7, 4.6), (7.0, 3.4), (6.7, 0.4)]
    body = left + right[::-1]
    from matplotlib.patches import Polygon
    ax.add_patch(Polygon(body, closed=True, facecolor="#fbfbfd", edgecolor=INK, lw=1.8, zorder=1))
    # warm gradient toward the bottom
    ax.add_patch(Polygon([(1.3, 0.4), (6.7, 0.4), (6.83, 1.05), (1.17, 1.05)], closed=True, facecolor="#f8a05f",
                         edgecolor="none", zorder=2))
    ax.add_patch(Polygon([(1.17, 1.05), (6.83, 1.05), (6.95, 1.6), (1.05, 1.6)], closed=True, facecolor=SOFT_YELLOW,
                         edgecolor="none", zorder=2))
    ax.text(4.0, 0.72, "molten iron", ha="center", va="center", fontsize=8.5, zorder=3)
    ax.text(4.0, 1.32, "slag (CaSiO₃)", ha="center", va="center", fontsize=8.5, zorder=3)
    ax.add_patch(Polygon(body, closed=True, facecolor="none", edgecolor=INK, lw=1.8, zorder=4))
    # charge and gas at the top
    arrow(ax, 4.0, 9.85, 4.0, 8.75, color=INK, lw=1.4)
    ax.text(4.0, 9.95, "iron ore + coke + limestone", ha="center", va="bottom", fontsize=9, fontweight="bold")
    arrow(ax, 5.4, 8.75, 6.6, 9.7, color=MUTED, lw=1.1, ms=10)
    ax.text(6.7, 9.75, "waste gas out\n(CO, CO₂, N₂)", ha="left", va="center", fontsize=8, color=MUTED,
            linespacing=1.15)
    # hot air blast
    for sx, ex, ha_ in ((-0.3, 1.0, "left"), (8.3, 7.0, "right")):
        arrow(ax, sx, 2.2, ex, 2.2, color=RED, lw=1.6)
    ax.text(-0.3, 2.45, "hot air", ha="left", va="bottom", fontsize=8.5, color=RED)
    # taps
    arrow(ax, 1.05, 1.32, 0.1, 1.32, color=MUTED, lw=1.1, ms=9)
    ax.text(0.05, 1.05, "slag out", ha="left", va="top", fontsize=8, color=MUTED)
    arrow(ax, 6.72, 0.7, 7.7, 0.7, color=ORANGE, lw=1.3, ms=10)
    ax.text(7.8, 0.7, "iron out", ha="left", va="center", fontsize=8, color=ORANGE)
    # rising gas
    for gx in (2.9, 4.0, 5.1):
        arrow(ax, gx, 2.4, gx, 7.3, color=BLUE, lw=0.9, ms=8, ls=(0, (3, 2.5)), z=3)
    ax.text(4.0, 7.75, "CO rises", ha="center", fontsize=8, color=BLUE, zorder=5)
    # zones
    zones = [
        (8.0, "about 500 °C", "3Fe₂O₃ + CO → 2Fe₃O₄ + CO₂"),
        (6.75, "about 850 °C", "Fe₃O₄ + CO → 3FeO + CO₂\nCaCO₃ → CaO + CO₂"),
        (5.05, "about 1000 °C", "FeO + CO → Fe + CO₂\nCO₂ + C → 2CO"),
        (3.35, "about 1300 °C", "CaO + SiO₂ → CaSiO₃ (slag)"),
        (2.2, "about 1900 °C", "C + O₂ → CO₂ (coke burns)"),
    ]
    for y, temp, rx in zones:
        xr = 5.8 + (8.6 - y) * 0.225 if y > 4.6 else 6.7 + (4.6 - y) * 0.25 if y > 3.4 else 7.0 - (3.4 - y) * 0.1
        ax.plot([xr + 0.08, 8.55], [y, y], color=GRID, lw=0.9, zorder=0)
        ax.text(8.7, y + 0.08, temp, ha="left", va="bottom", fontsize=8, color=ORANGE)
        ax.text(8.7, y - 0.02, rx, ha="left", va="top", fontsize=8.5, linespacing=1.25)
    save(fig, "blast-furnace")


# ---------------------------------------------------------------- 19.2 Coordination chemistry

OCTX = [norm(v) for v in ((0, 1, 0), (0, -1, 0), (1, 0, 0), (-1, 0, 0), (0, 0, 1), (0, 0, -1))]
SQ = [norm(v) for v in ((1, 0, 0), (0, 1, 0), (-1, 0, 0), (0, -1, 0))]


def fig_anatomy():
    fig, ax = canvas(6.8, 3.3, (-3.4, 11.2), (-3.4, 3.7))
    ligs = [("N", v) for v in OCTX]
    L = 1.45
    R = ball_stick(ax, 0, 0.1, "Co", ligs, elev=20, azim=36, L=L, s=1.0)
    lig_labels(ax, R, 0, 0.1, ligs, ["NH₃"] * 6, L, out=1.75, fs=8.5)
    bracket_pair(ax, -2.75, 2.75, -2.7, 2.95, "3+", fs=12, lw=1.5)
    ax.text(3.95, 0.1, "3 Cl⁻", ha="center", va="center", fontsize=12, color=GREEN)
    rows = [
        (ATOM["Co"][0], "Co³⁺: the central metal ion", "Lewis acid, takes the electron pairs"),
        (ATOM["N"][0], "NH₃: the ligands", "Lewis bases, each gives the lone pair on N"),
        (None, "3 Cl⁻: the counter ions", "outside the brackets, just balance the charge"),
        ("bracket", "[ ]: the coordination sphere", "6 donor atoms, so coordination number 6"),
    ]
    for k, (col, head, sub) in enumerate(rows):
        y = 2.55 - k * 1.55
        if col == "bracket":
            bracket_pair(ax, 5.25, 5.75, y - 0.3, y + 0.3, "", lw=1.2, t=0.1)
        elif col is None:
            ax.text(5.5, y, "Cl⁻", ha="center", va="center", fontsize=10, color=GREEN)
        else:
            ax.add_patch(Circle((5.5, y), 0.27, facecolor=col, edgecolor=INK, lw=0.8))
        ax.text(6.1, y + 0.2, head, va="center", fontsize=9, fontweight="bold")
        ax.text(6.1, y - 0.32, sub, va="center", fontsize=8.5, color=MUTED)
    save(fig, "anatomy")


def fig_dentate():
    fig, ax = canvas(7.0, 2.7, (0, 16.6), (-2.8, 3.6))

    def metal(x, y, r=0.42, label="M"):
        ax.add_patch(Circle((x, y), r, facecolor=ATOM["M"][0], edgecolor=INK, lw=0.9, zorder=5))
        ax.text(x, y, label, ha="center", va="center", fontsize=9, color="white", zorder=6)

    # (a) monodentate
    metal(1.3, 0.5)
    ax.text(3.15, 0.5, "NH₃", ha="center", va="center", fontsize=11)
    for o in (-0.07, 0.07):
        ax.add_patch(Circle((2.62, 0.5 + o), 0.035, facecolor=INK, edgecolor="none"))
    arrow(ax, 2.45, 0.5, 1.8, 0.5, color=BLUE, lw=1.4, ms=10)
    ax.text(2.0, 3.2, "(a) monodentate", ha="center", fontsize=9, fontweight="bold")
    ax.text(2.0, -1.55, "1 donor atom", ha="center", fontsize=8.5, color=MUTED)

    # (b) bidentate en: five-membered ring
    mx, my = 5.6, 0.5
    metal(mx, my)
    n1, n2 = (7.0, 1.55), (7.0, -0.55)
    c1, c2 = (8.5, 1.2), (8.5, -0.2)
    ax.text(*n1, "H₂N", ha="center", va="center", fontsize=10)
    ax.text(*n2, "H₂N", ha="center", va="center", fontsize=10)
    ax.text(*c1, "CH₂", ha="center", va="center", fontsize=10)
    ax.text(*c2, "CH₂", ha="center", va="center", fontsize=10)
    arrow(ax, 6.55, 1.3, 6.0, 0.8, color=BLUE, lw=1.4, ms=10)
    arrow(ax, 6.55, -0.3, 6.0, 0.2, color=BLUE, lw=1.4, ms=10)
    ax.plot([7.42, 8.05], [1.45, 1.3], color=INK, lw=1.2)
    ax.plot([7.42, 8.05], [-0.45, -0.3], color=INK, lw=1.2)
    ax.plot([8.5, 8.5], [0.95, 0.05], color=INK, lw=1.2)
    ax.text(6.9, 3.2, "(b) bidentate (en)", ha="center", fontsize=9, fontweight="bold")
    ax.text(6.9, -1.55, "2 donor atoms, makes\na 5-membered ring", ha="center", va="top", fontsize=8.5,
            color=MUTED, linespacing=1.15)

    # (c) hexadentate EDTA
    cx, cy = 13.2, 0.5
    metal(cx, cy, r=0.45)
    donors = [(150, "N"), (210, "N"), (90, "O"), (30, "O"), (270, "O"), (330, "O")]
    pos = {}
    for ang, el in donors:
        a = math.radians(ang)
        x, y = cx + 1.45 * math.cos(a), cy + 1.45 * math.sin(a)
        pos[ang] = (x, y)
        ax.plot([cx + 0.47 * math.cos(a), x - 0.28 * math.cos(a)], [cy + 0.47 * math.sin(a), y - 0.28 * math.sin(a)],
                color=BLUE, lw=1.3, zorder=3)
        col, _ = ATOM[el]
        ax.add_patch(Circle((x, y), 0.26, facecolor=col, edgecolor=INK, lw=0.8, zorder=5))
        ax.text(x, y, el, ha="center", va="center", fontsize=7.5, color="white", zorder=6)

    def backbone(a0, a1, r):
        ts = np.linspace(math.radians(a0), math.radians(a1), 40)
        x0, y0 = pos[a0]
        x1, y1 = pos[a1]
        rr = r + 0 * ts
        xs = cx + rr * np.cos(ts)
        ys = cy + rr * np.sin(ts)
        xs[0], ys[0], xs[-1], ys[-1] = x0, y0, x1, y1
        ax.plot(xs, ys, color="#8d93a0", lw=2.2, zorder=2, solid_capstyle="round")

    backbone(150, 210, 1.95)
    backbone(150, 90, 1.95)
    backbone(210, 270, 1.95)
    backbone(90, 30, 1.95)
    backbone(270, 330, 1.95)
    ax.text(13.2, 3.2, "(c) hexadentate (EDTA⁴⁻)", ha="center", fontsize=9, fontweight="bold")
    ax.text(13.2, -1.75, "6 donor atoms (2 N, 4 O)\nwrap around the metal", ha="center", va="top", fontsize=8.5,
            color=MUTED, linespacing=1.15)
    save(fig, "dentate")


def fig_geoms():
    fig, ax = canvas(7.2, 2.7, (0, 16.0), (-2.9, 3.4))
    data = [
        ("linear", "CN 2", "[Ag(NH₃)₂]⁺", LIN, [], 0, 0),
        ("tetrahedral", "CN 4", "[CoCl₄]²⁻", TET, [(0, 2, "109.5°", 0.5, 1.12)], 12, 28),
        ("square planar", "CN 4", "[Ni(CN)₄]²⁻", SQ, [(0, 1, "90°", 0.45, 0.8)], 50, 30),
        ("octahedral", "CN 6", "[Co(H₂O)₆]²⁺", OCTX, [(0, 2, "90°", 0.45, 0.82)], 22, 22),
    ]
    for i, (name, cn, ex, vecs, arcs, elev, azim) in enumerate(data):
        cx = 2.0 + i * 4.0
        ball_stick(ax, cx, 1.0, "M", [("X", v) for v in vecs], elev=elev, azim=azim, L=1.3, s=1.0, arcs=arcs,
                   arc_fs=8.5)
        if not arcs:
            ax.plot([cx - 0.62, cx + 0.62], [1.55, 1.55], color=ORANGE, lw=0.9, ls=(0, (2, 1.5)))
            ax.text(cx, 1.72, "180°", ha="center", va="bottom", fontsize=8.5, color=ORANGE)
        ax.text(cx, -1.05, name, ha="center", va="top", fontsize=9, fontweight="bold")
        ax.text(cx, -1.75, cn, ha="center", va="top", fontsize=8.5, color=MUTED)
        ax.text(cx, -2.35, ex, ha="center", va="top", fontsize=8.5)
    save(fig, "geometries")


def fig_cistrans():
    fig, ax = canvas(7.2, 3.0, (-0.6, 17.4), (-3.1, 3.9))
    Cl, N = "Cl", "N"
    panels = [
        ("cis", "cisplatin\n(anticancer drug)", "Pt", [(Cl, SQ[0]), (Cl, SQ[1]), (N, SQ[2]), (N, SQ[3])], 0, 0),
        ("trans", "transplatin\n(no use on cancer)", "Pt", [(Cl, SQ[0]), (N, SQ[1]), (Cl, SQ[2]), (N, SQ[3])],
         0, 0),
        ("cis", "violet", "Co", [(Cl, OCTX[0]), (Cl, OCTX[2]), (N, OCTX[1]), (N, OCTX[3]), (N, OCTX[4]),
                                  (N, OCTX[5])], 18, 24),
        ("trans", "green", "Co", [(Cl, OCTX[0]), (Cl, OCTX[1]), (N, OCTX[2]), (N, OCTX[3]), (N, OCTX[4]),
                                   (N, OCTX[5])], 18, 24),
    ]
    for i, (kind, note, metal, ligs, elev, azim) in enumerate(panels):
        cx = [2.0, 6.45, 11.1, 15.4][i]
        L = 1.05 if metal == "Pt" else 1.25
        R = ball_stick(ax, cx, 1.0, metal, ligs, elev=elev, azim=azim, L=L, s=0.95, center_label=metal)
        lig_labels(ax, R, cx, 1.0, ligs, ["Cl" if e == Cl else "NH₃" for e, _ in ligs], L,
                   out=2.15 if metal == "Pt" else 2.0, fs=8)
        name = f"{kind}-[Pt(NH₃)₂Cl₂]" if metal == "Pt" else f"{kind}-[Co(NH₃)₄Cl₂]⁺"
        ax.text(cx, -1.35, name, ha="center", va="top", fontsize=8.5, fontweight="bold")
        col = {"violet": VIOLET, "green": GREEN}.get(note, MUTED)
        ax.text(cx, -2.0, note, ha="center", va="top", fontsize=8.5, color=col, linespacing=1.15)
    ax.plot([8.75, 8.75], [-2.9, 3.6], color=GRID, lw=1)
    ax.text(4.15, 3.55, "square planar", ha="center", fontsize=9, color=MUTED)
    ax.text(13.25, 3.55, "octahedral", ha="center", fontsize=9, color=MUTED)
    save(fig, "cis-trans")


def fig_optical():
    fig, ax = canvas(6.4, 3.0, (-3.2, 11.2), (-3.0, 3.6))
    L = 1.45
    for k, (cx, mirror) in enumerate(((0.9, 1), (7.1, -1))):
        vec = [norm((mirror * v[0], v[1], v[2])) for v in OCTX]
        ligs = [("N", v) for v in vec]
        R = ball_stick(ax, cx, 0.4, "Co", ligs, elev=20, azim=34, L=L, s=0.95)
        for a, b in ((0, 2), (4, 1), (3, 5)):
            x0, y0 = proj2(R, vec[a], L)
            x1, y1 = proj2(R, vec[b], L)
            mx, my = proj2(R, norm(np.array(vec[a]) + np.array(vec[b])), L * 1.5)
            ts = np.linspace(0, 1, 40)
            bx = (1 - ts) ** 2 * x0 + 2 * (1 - ts) * ts * mx + ts ** 2 * x1
            by = (1 - ts) ** 2 * y0 + 2 * (1 - ts) * ts * my + ts ** 2 * y1
            ax.plot(cx + bx, 0.4 + by, color=AQUA, lw=3.2, solid_capstyle="round", zorder=5, alpha=0.9)
    ax.plot([4.0, 4.0], [-2.3, 3.0], color=MUTED, lw=1.2, ls=(0, (4, 3)))
    ax.text(4.0, 3.15, "mirror", ha="center", va="bottom", fontsize=8.5, color=MUTED)
    ax.text(0.9, -2.55, "one enantiomer", ha="center", va="center", fontsize=8.5)
    ax.text(7.1, -2.55, "its mirror image", ha="center", va="center", fontsize=8.5)
    ax.plot([8.9, 9.5], [2.75, 2.75], color=AQUA, lw=3.2, solid_capstyle="round")
    ax.text(9.65, 2.75, "en", va="center", fontsize=8.5)
    save(fig, "optical")


# ---------------------------------------------------------------- 19.3 Crystal field theory


def lobe(ax, x, y, ang, length=1.05, width=0.5, color=BLUE, alpha=0.35):
    ax.add_patch(Ellipse((x, y), length, width, angle=ang, facecolor=color, alpha=alpha, edgecolor=color, lw=1.1,
                         zorder=2))


def fig_dorb():
    fig, ax = canvas(6.4, 3.0, (-3.2, 11.2), (-3.0, 3.6))
    for k, (cx, name, angles, col, note) in enumerate((
        (0.0, "d", (0, 90, 180, 270), ORANGE, f"points right at the ligands:\npushed UP in energy ({EG})"),
        (8.0, "d", (45, 135, 225, 315), BLUE, f"points between the ligands:\nlower in energy ({T2G})"),
    )):
        ax.plot([cx - 2.5, cx + 2.5], [0.4, 0.4], color=GRID, lw=0.9, zorder=0)
        ax.plot([cx, cx], [-2.1, 2.9], color=GRID, lw=0.9, zorder=0)
        ax.text(cx + 2.55, 0.4, "x", va="center", fontsize=8.5, color=MUTED)
        ax.text(cx, 2.95, "y", ha="center", va="bottom", fontsize=8.5, color=MUTED)
        for a in angles:
            r = math.radians(a)
            lobe(ax, cx + 0.62 * math.cos(r), 0.4 + 0.62 * math.sin(r), a, color=col)
        for a in (0, 90, 180, 270):
            r = math.radians(a)
            x, y = cx + 1.9 * math.cos(r), 0.4 + 1.9 * math.sin(r)
            ax.add_patch(Circle((x, y), 0.24, facecolor=SOFT_GRAY, edgecolor=INK, lw=0.9, zorder=4))
            ax.text(x, y, "−", ha="center", va="center", fontsize=10, zorder=5)
        ax.text(cx, -2.45, note, ha="center", va="top", fontsize=8.5, color=col, linespacing=1.2)
    ax.text(-3.1, 3.25, f"(a) {DX2Y2}", fontsize=9.5, fontweight="bold")
    ax.text(4.9, 3.25, f"(b) {DXY}", fontsize=9.5, fontweight="bold")
    save(fig, "d-orbitals")


def levels(ax, xc, y, n, w=0.55, gap=0.18, color=INK, lw=1.8):
    """n degenerate orbital lines centered at xc, returns their x centers."""
    total = n * w + (n - 1) * gap
    xs = []
    for i in range(n):
        x0 = xc - total / 2 + i * (w + gap)
        ax.plot([x0, x0 + w], [y, y], color=color, lw=lw, solid_capstyle="butt")
        xs.append(x0 + w / 2)
    return xs


def electrons(ax, xs, y, fill, color=INK):
    """fill: per-orbital count (0, 1, 2)."""
    for x, e in zip(xs, fill):
        spots = [(x, 1)] if e == 1 else [(x - 0.1, 1), (x + 0.1, -1)] if e == 2 else []
        for sx, d in spots:
            y0, y1 = (y - 0.22, y + 0.3) if d > 0 else (y + 0.3, y - 0.22)
            ax.add_patch(FancyArrowPatch((sx, y0), (sx, y1), arrowstyle="-|>", mutation_scale=7, color=color,
                                         lw=1.1, shrinkA=0, shrinkB=0, zorder=4))


def fig_split():
    fig, ax = canvas(6.6, 3.4, (0, 15.0), (-0.4, 7.4))
    xs0 = levels(ax, 2.2, 2.6, 5, w=0.5, gap=0.14)
    xs1 = levels(ax, 6.7, 3.6, 5, w=0.5, gap=0.14)
    eg = levels(ax, 11.6, 5.4, 2, color=ORANGE)
    t2g = levels(ax, 11.6, 2.4, 3, color=BLUE)
    ax.plot([4.05, 4.85], [2.6, 3.6], color=GRID, lw=1, ls=(0, (3, 2)))
    ax.plot([8.55, 10.75], [3.6, 5.4], color=GRID, lw=1, ls=(0, (3, 2)))
    ax.plot([8.55, 10.4], [3.6, 2.4], color=GRID, lw=1, ls=(0, (3, 2)))
    arrow(ax, 13.6, 2.4, 13.6, 5.4, color=INK, lw=1.2, style="<|-|>", ms=10)
    ax.text(13.8, 3.9, DOCT, fontsize=11, va="center")
    ax.text(12.55, 5.75, f"{EG}: {DZ2}, {DX2Y2}", fontsize=8.5, color=ORANGE, va="bottom", ha="center")
    ax.text(12.0, 2.0, f"{T2G}: {DXY}, {DXZ}, {DYZ}", fontsize=8.5, color=BLUE, va="top", ha="center")
    ax.text(2.2, 1.95, "free metal ion\n(all 5 d orbitals\nthe same energy)", ha="center", va="top", fontsize=8.5,
            color=MUTED, linespacing=1.15)
    ax.text(6.7, 2.95, "ligands all around\n(every d orbital\npushed up the same)", ha="center", va="top",
            fontsize=8.5, color=MUTED, linespacing=1.15)
    ax.text(11.6, 7.15, "octahedral field", ha="center", va="top", fontsize=9, fontweight="bold")
    arrow(ax, 0.3, 0.3, 0.3, 6.6, color=MUTED, lw=1.0, ms=9)
    ax.text(0.45, 6.6, "energy", fontsize=8.5, color=MUTED, va="top")
    save(fig, "oct-split")


def fig_spin():
    fig, ax = canvas(6.6, 3.0, (0, 15.2), (-1.6, 5.8))
    for k, (cx, d_eg, title, sub, t2, eg, n, col) in enumerate((
        (3.4, 1.6, "[Fe(H₂O)₆]²⁺", "weak-field ligand: small Δ, Δ < P", [2, 1, 1], [1, 1], "4 unpaired: high spin",
         ORANGE),
        (11.2, 3.6, "[Fe(CN)₆]⁴⁻", "strong-field ligand: big Δ, Δ > P", [2, 2, 2], [0, 0], "0 unpaired: low spin",
         BLUE),
    )):
        yb = 0.5
        t = levels(ax, cx, yb, 3, w=0.6, gap=0.22)
        e = levels(ax, cx, yb + d_eg, 2, w=0.6, gap=0.22)
        electrons(ax, t, yb, t2)
        electrons(ax, e, yb + d_eg, eg)
        ax.text(cx + 1.6, yb, T2G, va="center", fontsize=9, color=MUTED)
        ax.text(cx + 1.2, yb + d_eg, EG, va="center", fontsize=9, color=MUTED)
        arrow(ax, cx - 1.75, yb, cx - 1.75, yb + d_eg, color=INK, lw=1.0, style="<|-|>", ms=8)
        ax.text(cx - 1.9, yb + d_eg / 2, DOCT, ha="right", va="center", fontsize=9)
        ax.text(cx, 5.55, title, ha="center", va="top", fontsize=10, fontweight="bold")
        ax.text(cx, 4.85, sub, ha="center", va="top", fontsize=8.5, color=MUTED)
        ax.text(cx, -0.35, n, ha="center", va="top", fontsize=9, color=col, fontweight="bold")
    ax.plot([7.6, 7.6], [-1.4, 5.6], color=GRID, lw=1)
    save(fig, "spin")


def fig_geom_split():
    fig, ax = canvas(7.0, 3.3, (0, 17.0), (-1.4, 6.8))
    # tetrahedral
    t_e = levels(ax, 2.4, 2.4, 2, color=BLUE)
    t_t2 = levels(ax, 2.4, 3.6, 3, color=ORANGE)
    arrow(ax, 0.55, 2.4, 0.55, 3.6, color=INK, lw=1.0, style="<|-|>", ms=8)
    ax.text(0.45, 3.0, DTET, ha="right", va="center", fontsize=9)
    ax.text(3.7, 3.6, "t₂", va="center", fontsize=9, color=ORANGE)
    ax.text(3.7, 2.4, "e", va="center", fontsize=9, color=BLUE)
    ax.text(2.4, 6.5, "tetrahedral", ha="center", va="top", fontsize=9.5, fontweight="bold")
    ax.text(2.4, 1.6, f"small split,\n{DTET} = (4/9){DOCT}\nalmost always\nhigh spin", ha="center", va="top", fontsize=8.5,
            color=MUTED, linespacing=1.15)
    # octahedral
    o_t = levels(ax, 8.2, 1.4, 3, color=BLUE)
    o_e = levels(ax, 8.2, 4.4, 2, color=ORANGE)
    arrow(ax, 6.1, 1.4, 6.1, 4.4, color=INK, lw=1.0, style="<|-|>", ms=8)
    ax.text(6.0, 2.9, DOCT, ha="right", va="center", fontsize=9)
    ax.text(9.55, 4.4, EG, va="center", fontsize=9, color=ORANGE)
    ax.text(9.55, 1.4, T2G, va="center", fontsize=9, color=BLUE)
    ax.text(8.2, 6.5, "octahedral", ha="center", va="top", fontsize=9.5, fontweight="bold")
    ax.text(8.2, 0.75, "flipped from\ntetrahedral", ha="center", va="top", fontsize=8.5, color=MUTED,
            linespacing=1.15)
    # square planar
    sp = [(0.6, 2, "d", f"{DXZ}, {DYZ}"), (1.6, 1, "d", DZ2), (2.9, 1, "d", DXY), (5.4, 1, "d", DX2Y2)]
    for y, n, _, lab in sp:
        levels(ax, 13.6, y, n, color=VIOLET if y < 5 else ORANGE)
        ax.text(14.6 if n == 2 else 14.2, y, lab, va="center", fontsize=8.5, color=MUTED)
    ax.text(13.9, 6.5, "square planar", ha="center", va="top", fontsize=9.5, fontweight="bold")
    ax.text(15.1, 4.15, "big gap: d⁸ fills\neverything below\n(low spin)", ha="left", va="center",
            fontsize=8.5, color=MUTED, linespacing=1.15)
    ax.plot([5.0, 5.0], [-1.2, 6.6], color=GRID, lw=1)
    ax.plot([11.2, 11.2], [-1.2, 6.6], color=GRID, lw=1)
    save(fig, "geom-split")


def fig_color_wheel():
    from matplotlib.patches import Wedge
    fig, ax = canvas(6.4, 3.1, (-3.3, 10.2), (-3.2, 3.3))
    wheel = [("red", "620–750 nm", "#e8413c"), ("orange", "590–620 nm", "#f5913a"),
             ("yellow", "560–590 nm", "#f2cf2a"), ("green", "490–560 nm", "#3fae49"),
             ("blue", "430–490 nm", "#2f7fdc"), ("violet", "400–430 nm", "#7d4fc9")]
    for i, (name, rng, col) in enumerate(wheel):
        a0 = 90 - 30 - i * 60
        ax.add_patch(Wedge((0, 0), 2.8, a0, a0 + 60, facecolor=col, edgecolor="white", lw=2, alpha=0.9))
        mid = math.radians(a0 + 30)
        tc = INK if name in ("yellow", "orange") else "white"
        ax.text(1.85 * math.cos(mid), 1.85 * math.sin(mid) + 0.18, name, ha="center", va="center", fontsize=9,
                fontweight="bold", color=tc)
        ax.text(1.85 * math.cos(mid), 1.85 * math.sin(mid) - 0.22, rng, ha="center", va="center", fontsize=7,
                color=tc)
    ax.add_patch(Circle((0, 0), 1.0, facecolor="white", edgecolor="none"))
    ax.text(0, 0, "opposite\ncolors are\ncomplements", ha="center", va="center", fontsize=7, color=MUTED,
            linespacing=1.1)
    ax.text(3.6, 2.4, "absorbs one color → you see\nthe one across the wheel", fontsize=9, va="top",
            fontweight="bold", linespacing=1.2)
    rows = [("absorbs red", "looks green"), ("absorbs orange", "looks blue"), ("absorbs yellow", "looks violet")]
    for k, (a, b) in enumerate(rows):
        y = 0.9 - k * 0.75
        ax.text(3.6, y, a, va="center", fontsize=9)
        arrow(ax, 6.45, y, 7.15, y, color=MUTED, lw=1.0, ms=8)
        ax.text(7.35, y, b, va="center", fontsize=9)
    ax.text(3.6, -1.75, "[Cu(NH₃)₄]²⁺ absorbs orange-red\nlight, so the solution is deep blue", va="top",
            fontsize=8.5, color=BLUE, linespacing=1.2)
    save(fig, "color-wheel")


ALL = [fig_ox_states, fig_blast, fig_anatomy, fig_dentate, fig_geoms, fig_cistrans, fig_optical, fig_dorb,
       fig_split, fig_spin, fig_geom_split, fig_color_wheel]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
