"""Draws every figure for the Chapter 17 notes as SVG (run: python3 make_figures.py)."""
import re
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager
from matplotlib.patches import Circle, Ellipse, FancyArrowPatch, FancyBboxPatch, Polygon, Rectangle

OUT = Path(__file__).resolve().parent

# Text stays as text and Typst sets it in New Computer Modern, so lay it out with that font's own metrics.
# Otherwise multi-line labels, which matplotlib places line by line, land off-center or spill out of their boxes.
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



SUB = dict(zip("₀₁₂₃₄₅₆₇₈₉₊₋ₐ", "0123456789+−a"))
SUP = dict(zip("⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻ᵖᴴᴼ", "0123456789+−pHO"))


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



def arrow(ax, x0, y0, x1, y1, color=INK, lw=1.4, style="-|>", ms=12, ls="-", z=2, rad=0.0):
    ax.add_patch(FancyArrowPatch((x0, y0), (x1, y1), arrowstyle=style, mutation_scale=ms, color=color, lw=lw,
                                 linestyle=ls, zorder=z, connectionstyle=f"arc3,rad={rad}", shrinkA=0, shrinkB=0))


def rbox(ax, x, y, w, h, text, fc=SOFT_BLUE, ec=BLUE, fs=9, weight="normal", tc=INK, lw=1.1, pad=0.06, z=2):
    ax.add_patch(FancyBboxPatch((x - w / 2, y - h / 2), w, h, boxstyle=f"round,pad={pad},rounding_size=0.12",
                                facecolor=fc, edgecolor=ec, lw=lw, zorder=z))
    ax.text(x, y, text, ha="center", va="center", fontsize=fs, fontweight=weight, color=tc, zorder=z + 1,
            linespacing=1.25)


def beaker(ax, x0, y0, w, h, liquid=0.72, color="#e9f3fb"):
    ax.add_patch(Rectangle((x0, y0), w, h * liquid, facecolor=color, edgecolor="none", zorder=1))
    ax.plot([x0, x0, x0 + w, x0 + w], [y0 + h, y0, y0, y0 + h], color=INK, lw=1.6, zorder=5,
            solid_capstyle="round")
    ax.plot([x0 - 0.12, x0], [y0 + h + 0.08, y0 + h], color=INK, lw=1.6, zorder=5)


def electron(ax, x, y, r=0.2, z=6):
    ax.add_patch(Circle((x, y), r, facecolor=YELLOW, edgecolor=INK, lw=0.8, zorder=z))
    ax.text(x, y - 0.01, "e⁻", ha="center", va="center", fontsize=7.5, zorder=z + 1)


def ion(ax, label, x, y, color, r=0.27, fs=7.5):
    ax.add_patch(Circle((x, y), r, facecolor=color, edgecolor=INK, lw=0.7, zorder=3))
    ax.text(x, y, label, ha="center", va="center", fontsize=fs, color="white", zorder=4)


# ---------------------------------------------------------------- 17.2

def fig_galvanic():
    fig, ax = canvas(7.0, 4.3, (-0.3, 14.3), (-2.15, 7.0))
    # beakers
    beaker(ax, 0.6, 0, 4.2, 3.6, color="#dcebf8")
    beaker(ax, 9.2, 0, 4.2, 3.6, color="#f1f2f5")
    # electrodes
    ax.add_patch(Rectangle((2.25, 0.55), 0.55, 4.2, facecolor="#c8763c", edgecolor=INK, lw=1.1, zorder=4))
    ax.add_patch(Rectangle((10.85, 0.55), 0.55, 4.2, facecolor="#c3c7cf", edgecolor=INK, lw=1.1, zorder=4))
    ax.text(2.52, 0.95, "Cu", ha="center", fontsize=9, color="white", zorder=5)
    ax.text(11.12, 0.95, "Ag", ha="center", fontsize=9, color=INK, zorder=5)
    # salt bridge (an upside-down U)
    bx0, bx1, top = 3.6, 10.4, 4.6
    w = 0.55
    for xx in (bx0, bx1 - w):
        ax.add_patch(Rectangle((xx, 1.3), w, top - 1.3, facecolor="#fdf3d9", edgecolor=INK, lw=1.1, zorder=3))
    ax.add_patch(Rectangle((bx0, top - w), bx1 - bx0, w, facecolor="#fdf3d9", edgecolor=INK, lw=1.1, zorder=3))
    ax.add_patch(Rectangle((bx0 + 0.04, top - w + 0.03), w - 0.08, 0.6, facecolor="#fdf3d9", edgecolor="none",
                           zorder=4))
    ax.add_patch(Rectangle((bx1 - w + 0.04, top - w + 0.03), w - 0.08, 0.6, facecolor="#fdf3d9", edgecolor="none",
                           zorder=4))
    ax.text(7.0, top - w / 2, "salt bridge (KNO₃)", ha="center", va="center", fontsize=8.5, zorder=5)
    # ions moving through the bridge
    ion(ax, "NO₃⁻", 5.3, 3.45, ORANGE, r=0.36, fs=7)
    arrow(ax, 4.85, 3.45, 4.35, 3.45, color=ORANGE, lw=1.4, ms=10)
    ion(ax, "K⁺", 8.7, 3.45, VIOLET, r=0.3, fs=7.5)
    arrow(ax, 9.1, 3.45, 9.6, 3.45, color=VIOLET, lw=1.4, ms=10)
    # wire and voltmeter
    ax.plot([2.52, 2.52, 6.35], [4.75, 6.2, 6.2], color=INK, lw=1.4, zorder=2)
    ax.plot([7.65, 11.12, 11.12], [6.2, 6.2, 4.75], color=INK, lw=1.4, zorder=2)
    ax.add_patch(Circle((7.0, 6.2), 0.65, facecolor="white", edgecolor=INK, lw=1.4, zorder=4))
    ax.text(7.0, 6.2, "0.46 V", ha="center", va="center", fontsize=8.5, zorder=5)
    electron(ax, 4.1, 6.2)
    arrow(ax, 4.45, 6.55, 5.6, 6.55, color=INK, lw=1.2, ms=9)
    electron(ax, 9.5, 6.2)
    arrow(ax, 8.6, 6.55, 9.75, 6.55, color=INK, lw=1.2, ms=9)
    ax.text(7.0, 7.0, "electrons flow through the wire", ha="center", va="bottom", fontsize=8.5, color=MUTED)
    # ions in each beaker
    for (x, y) in ((1.1, 0.8), (1.3, 1.9), (3.3, 0.55), (4.35, 0.75)):
        ion(ax, "Cu²⁺", x, y, BLUE, r=0.3, fs=6.5)
    for (x, y) in ((9.65, 0.75), (10.45, 0.5), (12.3, 0.75), (12.75, 1.8)):
        ion(ax, "Ag⁺", x, y, MUTED, r=0.27, fs=6.5)
    arrow(ax, 2.2, 2.3, 1.75, 2.75, color=BLUE, lw=1.1, ms=8)
    arrow(ax, 12.0, 1.55, 11.5, 1.85, color=MUTED, lw=1.1, ms=8)
    # labels under the beakers
    ax.text(2.7, -0.3, "anode (−): oxidation", ha="center", va="top", fontsize=9.5, color=ORANGE, fontweight="bold")
    ax.text(2.7, -0.95, "Cu(s) → Cu²⁺(aq) + 2e⁻", ha="center", va="top", fontsize=9)
    ax.text(2.7, -1.5, "1 M Cu(NO₃)₂", ha="center", va="top", fontsize=8.5, color=MUTED)
    ax.text(11.3, -0.3, "cathode (+): reduction", ha="center", va="top", fontsize=9.5, color=BLUE, fontweight="bold")
    ax.text(11.3, -0.95, "Ag⁺(aq) + e⁻ → Ag(s)", ha="center", va="top", fontsize=9)
    ax.text(11.3, -1.5, "1 M AgNO₃", ha="center", va="top", fontsize=8.5, color=MUTED)
    save(fig, "galvanic")


# ---------------------------------------------------------------- 17.3

def fig_she():
    fig, ax = canvas(6.4, 3.7, (-0.2, 12.6), (-0.6, 6.8))
    beaker(ax, 0.6, 0, 4.4, 3.6, color="#e9f3fb")
    # glass tube around the Pt
    tx0, tx1 = 2.1, 3.5
    ax.plot([tx0, tx0], [0.9, 5.6], color=INK, lw=1.3, zorder=6)
    ax.plot([tx1, tx1], [0.9, 4.8], color=INK, lw=1.3, zorder=6)
    ax.plot([tx1, 4.6], [4.8, 4.8], color=INK, lw=1.3, zorder=6)
    ax.plot([tx1, 4.6], [5.25, 5.25], color=INK, lw=1.3, zorder=6)
    ax.plot([tx0, tx1 - 0.0], [5.6, 5.6], color=INK, lw=1.3, zorder=6)
    ax.plot([tx1, tx1], [5.25, 5.6], color=INK, lw=1.3, zorder=6)
    ax.add_patch(Rectangle((tx0, 0.9), tx1 - tx0, 2.6 - 0.9 + 0.1, facecolor="#e9f3fb", edgecolor="none", zorder=2))
    arrow(ax, 5.3, 5.02, 4.0, 5.02, color=MUTED, lw=1.4, ms=10, z=7)
    # Pt wire and foil
    ax.plot([2.8, 2.8], [1.9, 6.4], color="#8a8f99", lw=2.2, zorder=7)
    ax.add_patch(Rectangle((2.45, 1.1), 0.7, 0.85, facecolor="#4b4f58", edgecolor=INK, lw=1, zorder=7))
    # H2 bubbles at the foil
    for (x, y, r) in ((2.3, 1.35, 0.1), (3.3, 1.55, 0.12), (2.35, 2.1, 0.09), (3.25, 2.35, 0.1), (2.55, 2.6, 0.08)):
        ax.add_patch(Circle((x, y), r, facecolor="white", edgecolor=MUTED, lw=0.7, zorder=8))
    for (x, y) in ((1.2, 0.7), (4.2, 0.9), (1.4, 1.9), (4.3, 2.3)):
        ion(ax, "H⁺", x, y, BLUE, r=0.26, fs=7)
    # labels
    lab = dict(fontsize=9, va="center", ha="left")
    ax.plot([5.45, 6.4], [5.02, 5.02], color=MUTED, lw=0.7)
    ax.text(6.5, 5.02, "H₂ gas in, at 1 atm", **lab)
    ax.plot([2.95, 6.4], [6.1, 6.1], color=MUTED, lw=0.7)
    ax.text(6.5, 6.1, "platinum wire to the circuit", **lab)
    ax.plot([3.2, 6.4], [1.5, 1.5], color=MUTED, lw=0.7)
    ax.text(6.5, 1.5, "Pt electrode (inert)", **lab)
    ax.plot([4.75, 6.4], [0.45, 0.45], color=MUTED, lw=0.7)
    ax.text(6.5, 0.45, "1 M H⁺ (like 1 M HCl), 25 °C", **lab)
    rbox(ax, 9.1, 3.35, 5.7, 1.25, "2H⁺(aq) + 2e⁻ → H₂(g)\nE° = 0.00 V (defined)", fc=SOFT_GREEN, ec=GREEN,
         fs=9.5)
    save(fig, "she")


def fig_ladder():
    couples = [
        (2.866, "F₂ + 2e⁻ → 2F⁻"),
        (1.358, "Cl₂ + 2e⁻ → 2Cl⁻"),
        (0.7996, "Ag⁺ + e⁻ → Ag"),
        (0.34, "Cu²⁺ + 2e⁻ → Cu"),
        (0.00, "2H⁺ + 2e⁻ → H₂"),
        (-0.447, "Fe²⁺ + 2e⁻ → Fe"),
        (-0.7618, "Zn²⁺ + 2e⁻ → Zn"),
        (-1.662, "Al³⁺ + 3e⁻ → Al"),
        (-3.04, "Li⁺ + e⁻ → Li"),
    ]
    fig, ax = plt.subplots(figsize=(6.6, 5.0))
    ax.set_xlim(0, 10.6)
    ax.set_ylim(-3.45, 3.3)
    ax.axis("off")
    axis_x = 3.6
    ax.plot([axis_x, axis_x], [-3.3, 3.15], color=INK, lw=1.5)
    for e, txt in couples:
        col = GREEN if e == 0 else INK
        ax.plot([axis_x - 0.12, axis_x + 0.12], [e, e], color=col, lw=1.5)
        ax.text(axis_x - 0.25, e, f"{e:+.2f} V".replace("+0.00", "0.00").replace("-", "−"), ha="right",
                va="center", fontsize=9, color=col)
        ax.text(axis_x + 0.3, e, txt, ha="left", va="center", fontsize=9, color=col)
    ax.text(axis_x, 3.25, "E° (V)", ha="center", va="bottom", fontsize=9, color=MUTED)
    # oxidizing / reducing agent arrows
    arrow(ax, 0.75, -2.6, 0.75, 2.6, color=BLUE, lw=2, ms=15)
    ax.text(0.45, 0, "left side: stronger oxidizing agent going up", rotation=90, ha="center", va="center",
            fontsize=9, color=BLUE)
    arrow(ax, 10.15, 2.6, 10.15, -2.6, color=ORANGE, lw=2, ms=15)
    ax.text(10.45, 0, "right side: stronger reducing agent going down", rotation=270, ha="center", va="center",
            fontsize=9, color=ORANGE)
    # Zn/Cu cell gap
    gx = 6.9
    arrow(ax, gx, -0.7618, gx, 0.34, color=VIOLET, lw=1.4, style="<|-|>", ms=10)
    ax.plot([6.55, gx + 0.15], [0.34, 0.34], color=VIOLET, lw=0.8, ls=":")
    ax.plot([6.55, gx + 0.15], [-0.7618, -0.7618], color=VIOLET, lw=0.8, ls=":")
    ax.text(gx + 0.2, -0.21, "Zn/Cu cell:\nE°cell = 1.10 V", ha="left", va="center", fontsize=8.5, color=VIOLET,
            linespacing=1.2)
    save(fig, "ladder")


# ---------------------------------------------------------------- 17.4

def fig_triangle():
    fig, ax = canvas(6.4, 3.7, (-0.2, 12.2), (-0.7, 6.4))
    top, left, right = (6.0, 5.3), (1.6, 0.6), (10.4, 0.6)
    rbox(ax, *top, 1.9, 0.8, "ΔG°", fs=12, fc=SOFT_ORANGE, ec=ORANGE)
    rbox(ax, *left, 1.9, 0.8, "E°cell", fs=12)
    rbox(ax, *right, 1.9, 0.8, "K", fs=12, fc=SOFT_GREEN, ec=GREEN)
    arrow(ax, 2.2, 1.15, 5.25, 4.85, color=INK, lw=1.3, style="<|-|>", ms=11)
    arrow(ax, 9.8, 1.15, 6.75, 4.85, color=INK, lw=1.3, style="<|-|>", ms=11)
    arrow(ax, 2.75, 0.6, 9.25, 0.6, color=INK, lw=1.3, style="<|-|>", ms=11)
    ax.text(3.35, 3.3, "ΔG° = −nFE°cell", ha="right", va="center", fontsize=10)
    ax.text(8.65, 3.3, "ΔG° = −RT ln K", ha="left", va="center", fontsize=10)
    ax.text(6.0, 0.15, "E°cell = (0.0592 V / n) log K   (at 25 °C)", ha="center", va="top", fontsize=10)
    save(fig, "triangle")


# ---------------------------------------------------------------- 17.6

def fig_rust():
    import numpy as np
    fig, ax = canvas(6.8, 3.5, (-0.2, 13.2), (-2.1, 4.6))
    # iron slab with a pit under the middle of the drop
    xs = np.linspace(0.3, 12.7, 400)
    surf = np.where(np.abs(xs - 6.5) < 1.0, -0.45 * np.cos((xs - 6.5) / 1.0 * np.pi / 2) ** 2, 0.0)
    ax.fill_between(xs, -1.3, surf, color="#b9bec8", zorder=1)
    ax.plot(xs, surf, color=INK, lw=1.2, zorder=2)
    ax.text(0.8, -0.75, "iron", fontsize=10, color=INK)
    # water drop
    t = np.linspace(0, np.pi, 200)
    dx, dy = 6.5 + 4.6 * np.cos(t), 2.0 * np.sin(t)
    ax.fill(np.concatenate([dx, [1.9]]), np.concatenate([dy, [0]]), color="#e2f0fb", zorder=0.5)
    ax.plot(dx, dy, color=BLUE, lw=1.2, zorder=3)
    ax.text(6.5, 1.45, "water drop", ha="center", fontsize=9, color=BLUE)
    # anode in the middle
    ion(ax, "Fe²⁺", 6.5, 0.55, ORANGE, r=0.33, fs=7)
    arrow(ax, 6.85, 0.6, 9.3, 0.6, color=ORANGE, lw=1.1, ms=9)
    ax.text(6.5, -0.55, "anode", ha="center", va="top", fontsize=9, color=ORANGE, fontweight="bold", zorder=4)
    # electrons through the metal to the edge
    electron(ax, 8.5, -1.02)
    arrow(ax, 7.2, -1.02, 8.25, -1.02, color=INK, lw=1.0, ms=8, z=5)
    arrow(ax, 8.75, -1.02, 10.5, -1.02, color=INK, lw=1.0, ms=8, z=5)
    ax.text(8.5, -0.72, "through the iron", ha="center", va="bottom", fontsize=8, color=INK, zorder=5)
    # cathodes at the edges
    for cx in (2.5, 10.5):
        ax.add_patch(Rectangle((cx - 0.45, -0.02), 0.9, 0.2, facecolor="#a5512b", edgecolor="none", zorder=4))
    ax.text(10.5, -0.2, "cathode", ha="center", va="top", fontsize=9, color=BLUE, fontweight="bold", zorder=4)
    arrow(ax, 11.6, 2.4, 10.75, 0.55, color=BLUE, lw=1.2, ms=10, rad=0.2)
    ax.text(11.7, 2.5, "O₂ from the air", ha="left", va="bottom", fontsize=9, color=BLUE)
    ax.text(10.5, 2.15, "rust forms\nnear the edge", ha="center", va="bottom", fontsize=8.5, color="#a5512b",
            linespacing=1.15)
    ax.plot([10.5, 10.5], [0.25, 2.05], color="#a5512b", lw=0.7)
    ax.text(0.3, 4.1, "anode: Fe(s) → Fe²⁺(aq) + 2e⁻", fontsize=9, color=ORANGE)
    ax.text(0.3, 3.45, "cathode: O₂(g) + 4H⁺(aq) + 4e⁻ → 2H₂O(l)", fontsize=9, color=BLUE)
    ax.text(0.3, -1.5, "the iron dissolves into a pit under the middle of the drop, where there's the least O₂",
            fontsize=8.5, color=MUTED, va="top")
    save(fig, "rust")


# ---------------------------------------------------------------- 17.7

def fig_electrolytic():
    fig, ax = canvas(6.6, 4.1, (-0.4, 12.8), (-1.6, 6.4))
    # container of molten salt
    ax.add_patch(Rectangle((2.2, 0), 7.6, 2.9, facecolor="#fdeee0", edgecolor="none", zorder=1))
    ax.plot([2.2, 2.2, 9.8, 9.8], [3.7, 0, 0, 3.7], color=INK, lw=1.6, zorder=5)
    ax.text(6.0, 0.25, "molten NaCl (about 801 °C)", ha="center", fontsize=8.5, color=MUTED, zorder=6)
    # electrodes
    for ex in (3.6, 8.4):
        ax.add_patch(Rectangle((ex - 0.28, 0.75), 0.56, 3.9, facecolor="#4b4f58", edgecolor=INK, lw=1, zorder=4))
    # power supply
    ax.plot([3.6, 3.6, 5.55], [4.65, 5.7, 5.7], color=INK, lw=1.4)
    ax.plot([6.45, 8.4, 8.4], [5.7, 5.7, 4.65], color=INK, lw=1.4)
    ax.plot([5.55, 5.55], [5.45, 5.95], color=INK, lw=3.2)
    ax.plot([5.85, 5.85], [5.3, 6.1], color=INK, lw=1.4)
    ax.plot([6.15, 6.15], [5.45, 5.95], color=INK, lw=3.2)
    ax.plot([6.45, 6.45], [5.3, 6.1], color=INK, lw=1.4)
    ax.text(5.3, 5.2, "−", ha="center", va="center", fontsize=11)
    ax.text(6.7, 5.2, "+", ha="center", va="center", fontsize=11)
    ax.text(6.0, 6.3, "power supply", ha="center", va="bottom", fontsize=8.5, color=MUTED)
    electron(ax, 4.5, 5.7)
    arrow(ax, 5.2, 6.05, 4.0, 6.05, color=INK, lw=1.1, ms=8)
    electron(ax, 7.5, 5.7)
    arrow(ax, 8.1, 6.05, 6.9, 6.05, color=INK, lw=1.1, ms=8)
    # ions drifting to the electrodes
    for (x, y) in ((4.8, 1.25), (5.4, 2.2)):
        ion(ax, "Na⁺", x, y, VIOLET, r=0.32, fs=7)
        arrow(ax, x - 0.38, y, x - 0.85, y, color=VIOLET, lw=1.1, ms=8)
    for (x, y) in ((7.1, 1.1), (6.6, 2.15)):
        ion(ax, "Cl⁻", x, y, GREEN, r=0.32, fs=7)
        arrow(ax, x + 0.38, y, x + 0.85, y, color=GREEN, lw=1.1, ms=8)
    # Cl2 bubbles at the anode
    for (x, y, r) in ((8.95, 1.6, 0.13), (8.85, 2.3, 0.11), (9.1, 2.75, 0.09), (7.95, 2.0, 0.1)):
        ax.add_patch(Circle((x, y), r, facecolor="#e2f5d6", edgecolor=GREEN, lw=0.8, zorder=6))
    # labels
    ax.text(3.6, -0.3, "cathode (−): reduction", ha="center", va="top", fontsize=9.5, color=BLUE, fontweight="bold")
    ax.text(3.6, -0.95, "Na⁺(l) + e⁻ → Na(l)", ha="center", va="top", fontsize=9)
    ax.text(8.4, -0.3, "anode (+): oxidation", ha="center", va="top", fontsize=9.5, color=ORANGE, fontweight="bold")
    ax.text(8.4, -0.95, "2Cl⁻(l) → Cl₂(g) + 2e⁻", ha="center", va="top", fontsize=9)
    save(fig, "electrolytic")


def fig_road():
    fig, ax = canvas(7.0, 2.0, (-0.1, 15.1), (-0.9, 3.4))
    boxes = [(1.15, 2.0, "current (A)\nand time (s)"), (4.5, 1.7, "charge\n(C)"), (7.85, 1.7, "mol e⁻"),
             (11.2, 1.7, "mol metal"), (14.0, 1.7, "grams")]
    for x, w, t in boxes:
        rbox(ax, x, 0.8, w, 1.05, t, fs=9.5)
    steps = [(2.25, 3.6, "Q = I × t"), (5.4, 6.95, "÷ F\n(96,485 C/mol e⁻)"),
             (8.75, 10.3, "e⁻ per atom\n(from the half-reaction)"), (12.1, 13.1, "× molar mass")]
    for x0, x1, t in steps:
        arrow(ax, x0, 0.8, x1, 0.8, color=INK, lw=1.3, ms=11)
        ax.plot([(x0 + x1) / 2] * 2, [0.85, 1.75], color=GRID, lw=0.8, zorder=0)
        ax.text((x0 + x1) / 2, 1.85, t, ha="center", va="bottom", fontsize=8.5, color=BLUE, linespacing=1.15)
    ax.text(7.5, -0.45, "going backwards (grams → time) is the same path in reverse", ha="center", va="center",
            fontsize=8.5, color=MUTED)
    save(fig, "road")


ALL = [fig_galvanic, fig_she, fig_ladder, fig_triangle, fig_rust, fig_electrolytic, fig_road]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
