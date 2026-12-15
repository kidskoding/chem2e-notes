"""Draws every figure for the Chapter 3 notes as SVG (run: python3 make_figures.py)."""
import math
import re
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager
from matplotlib.patches import Circle, FancyArrowPatch, FancyBboxPatch, Polygon, Rectangle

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

# CPK-style atom colors so the particle pictures read like the textbook's.
ATOM = {
    "H": ("#ffffff", 0.20),
    "C": ("#3d3d3d", 0.30),
    "O": ("#e8413c", 0.30),
    "N": ("#3b6fd8", 0.30),
    "F": ("#9ad94f", 0.28),
    "Cl": ("#3fbf4f", 0.36),
    "Na": ("#9b59d0", 0.34),
    "Ag": ("#b8bcc6", 0.34),
    "Ca": ("#8f8f8f", 0.34),
}

MOLECULES = {
    "CH4": [("C", 0, 0), ("H", -0.30, 0.30), ("H", 0.30, 0.30), ("H", -0.30, -0.30), ("H", 0.30, -0.30)],
    "O2": [("O", -0.24, 0), ("O", 0.24, 0)],
    "CO2": [("O", -0.48, 0), ("C", 0, 0), ("O", 0.48, 0)],
    "H2O": [("O", 0, 0.05), ("H", -0.32, -0.20), ("H", 0.32, -0.20)],
    "H2": [("H", -0.16, 0), ("H", 0.16, 0)],
    "Cl2": [("Cl", -0.30, 0), ("Cl", 0.30, 0)],
    "HCl": [("Cl", 0.12, 0), ("H", -0.36, 0)],
    "HF": [("F", 0.10, 0), ("H", -0.34, 0)],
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


def save(fig, name):
    fig.savefig(OUT / f"{name}.svg", bbox_inches="tight", pad_inches=0.04, transparent=True, metadata={"Date": None})
    fix_svg(OUT / f"{name}.svg")
    if "--png" in sys.argv:
        fig.savefig(OUT / "_preview" / f"{name}.png", bbox_inches="tight", dpi=110, facecolor="white")
    plt.close(fig)


def canvas(w, h, xlim, ylim):
    fig, ax = plt.subplots(figsize=(w, h))
    ax.set_xlim(*xlim)
    ax.set_ylim(*ylim)
    ax.set_aspect("equal")
    ax.axis("off")
    return fig, ax


def atom(ax, el, x, y, scale=1.0, z=3):
    color, r = ATOM[el]
    ax.add_patch(Circle((x, y), r * scale, facecolor=color, edgecolor=INK, lw=0.8, zorder=z))


def molecule(ax, name, x, y, scale=1.0, rot=0.0):
    c, s = math.cos(rot), math.sin(rot)
    parts = MOLECULES[name]
    order = sorted(parts, key=lambda p: ATOM[p[0]][1])
    for el, dx, dy in order[::-1] if name in ("CH4", "H2O", "HCl") else parts:
        rx, ry = dx * c - dy * s, dx * s + dy * c
        atom(ax, el, x + rx * scale, y + ry * scale, scale)


def ion(ax, label, x, y, color, r=0.30, text_color="white", fs=8):
    ax.add_patch(Circle((x, y), r, facecolor=color, edgecolor=INK, lw=0.8, zorder=3))
    ax.text(x, y, label, ha="center", va="center", fontsize=fs, color=text_color, zorder=4, fontweight="bold")


def arrow(ax, x0, y0, x1, y1, color=INK, lw=1.4, style="-|>", ms=12, ls="-", z=2, rad=0.0):
    ax.add_patch(FancyArrowPatch((x0, y0), (x1, y1), arrowstyle=style, mutation_scale=ms, color=color, lw=lw,
                                 linestyle=ls, zorder=z, connectionstyle=f"arc3,rad={rad}", shrinkA=0, shrinkB=0))


def rbox(ax, x, y, w, h, text, fc=SOFT_BLUE, ec=BLUE, fs=9, weight="normal", tc=INK, lw=1.1, pad=0.06, z=2):
    ax.add_patch(FancyBboxPatch((x - w / 2, y - h / 2), w, h, boxstyle=f"round,pad={pad},rounding_size=0.12",
                                facecolor=fc, edgecolor=ec, lw=lw, zorder=z))
    ax.text(x, y, text, ha="center", va="center", fontsize=fs, fontweight=weight, color=tc, zorder=z + 1,
            linespacing=1.25)


def beaker(ax, x0, y0, w, h, liquid=0.78, label=None):
    ax.add_patch(Rectangle((x0, y0), w, h * liquid, facecolor="#e9f3fb", edgecolor="none", zorder=1))
    ax.plot([x0, x0, x0 + w, x0 + w], [y0 + h, y0, y0, y0 + h], color=INK, lw=1.6, zorder=5,
            solid_capstyle="round")
    ax.plot([x0 - 0.12, x0], [y0 + h + 0.08, y0 + h], color=INK, lw=1.6, zorder=5)
    if label:
        ax.text(x0 + w / 2, y0 - 0.32, label, ha="center", va="top", fontsize=9, color=INK)


def panel(ax, x0, y0, w, h, fc=SOFT_GRAY):
    ax.add_patch(FancyBboxPatch((x0, y0), w, h, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=fc, edgecolor=GRID, lw=1, zorder=0))


def legend(ax, items, x, y, step=2.1, scale=0.8, fs=8):
    for i, (el, lab) in enumerate(items):
        atom(ax, el, x + i * step, y, scale)
        ax.text(x + i * step + 0.4, y, lab, va="center", fontsize=fs, color=MUTED)



ATOM.update({"Fe": ("#e0803c", 0.34)})
ION_NA = "#9b59d0"
ION_CL = "#3fbf4f"
ION_CA = "#8f8f8f"
SOLUTE = VIOLET


def scatter_points(n, x0, y0, w, h, seed, gap=0.36):
    """Random but evenly spread points inside a box, so particle pictures don't clump."""
    import random
    rng = random.Random(seed)
    pts = []
    tries = 0
    while len(pts) < n and tries < 20000:
        tries += 1
        p = (x0 + rng.random() * w, y0 + rng.random() * h)
        if all((p[0] - q[0]) ** 2 + (p[1] - q[1]) ** 2 > gap ** 2 for q in pts):
            pts.append(p)
    return pts


def vol_flask(ax, cx, y0, r=0.85, neck_w=0.34, neck_h=1.5, fill=0.0, mark=True, label=None, fill_neck=False):
    """Volumetric flask: round bulb, long thin neck with a fill line."""
    bulb_c = (cx, y0 + r * 0.92)
    if fill > 0:
        liquid = Circle(bulb_c, r, facecolor="#e9f3fb", edgecolor="none", zorder=1)
        ax.add_patch(liquid)
        clip = Rectangle((cx - r - 0.1, y0 - 0.1), 2 * r + 0.2, 0.1 + r * 0.92 * 2 * fill, transform=ax.transData)
        liquid.set_clip_path(clip)
    if fill_neck:
        ax.add_patch(Rectangle((cx - neck_w / 2, bulb_c[1] + r * 0.9), neck_w, neck_h * 0.62,
                               facecolor="#e9f3fb", edgecolor="none", zorder=1))
    ax.add_patch(Circle(bulb_c, r, facecolor="none", edgecolor=INK, lw=1.6, zorder=5))
    ax.add_patch(Rectangle((cx - r * 0.55, y0 - 0.02), r * 1.1, 0.2, facecolor="white", edgecolor="none", zorder=4))
    ax.plot([cx - r * 0.62, cx + r * 0.62], [y0 + 0.1, y0 + 0.1], color=INK, lw=1.6, zorder=6, solid_capstyle="round")
    top = bulb_c[1] + r * 0.9
    ax.add_patch(Rectangle((cx - neck_w / 2 + 0.02, top - 0.12), neck_w - 0.04, 0.2, facecolor="white", edgecolor="none", zorder=5.5))
    ax.plot([cx - neck_w / 2, cx - neck_w / 2], [top - 0.05, top + neck_h], color=INK, lw=1.6, zorder=6)
    ax.plot([cx + neck_w / 2, cx + neck_w / 2], [top - 0.05, top + neck_h], color=INK, lw=1.6, zorder=6)
    mark_y = top + neck_h * 0.62
    if mark:
        ax.plot([cx - neck_w / 2, cx + neck_w / 2], [mark_y, mark_y], color=RED, lw=1.4, zorder=7)
    if label:
        ax.text(cx, y0 - 0.3, label, ha="center", va="top", fontsize=9, color=INK, linespacing=1.3)
    return mark_y


def step_num(ax, x, y, n, color=BLUE):
    ax.add_patch(Circle((x, y), 0.24, facecolor=color, edgecolor="none", zorder=6))
    ax.text(x, y, str(n), ha="center", va="center", fontsize=9, color="white", fontweight="bold", zorder=7)


def clean_axes(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)


# ---------------------------------------------------------------- 3.1

def fig_formula_mass():
    fig, ax = canvas(7.0, 2.7, (0, 14), (0, 5.4))
    c = (2.4, 2.9)
    spots = [("H", 2.4, 4.15), ("Cl", 1.05, 2.15), ("Cl", 3.75, 2.15), ("Cl", 2.4, 1.55)]
    for el, x, y in spots:
        ax.plot([c[0], x], [c[1], y], color=INK, lw=2.2, zorder=1)
    for el, x, y in spots[1:]:
        atom(ax, el, x, y, 1.55)
    atom(ax, "C", *c, 1.55, z=4)
    atom(ax, "H", *spots[0][1:], 1.55, z=4)
    ax.text(2.4, 0.45, "CHCl₃ (chloroform)", ha="center", va="center", fontsize=10, color=INK)
    rows = [("1 C", "12.01 amu", "12.01 amu", "#3d3d3d"), ("1 H", "1.008 amu", "1.008 amu", MUTED),
            ("3 Cl", "35.45 amu", "106.35 amu", "#2f9a3c")]
    y = 4.35
    for n, each, tot, col in rows:
        ax.text(6.25, y, n, ha="right", va="center", fontsize=11, color=col, fontweight="bold")
        ax.text(6.75, y, "×", ha="center", va="center", fontsize=11, color=MUTED)
        ax.text(9.6, y, each, ha="right", va="center", fontsize=11, color=INK)
        ax.text(10.0, y, "=", ha="center", va="center", fontsize=11, color=MUTED)
        ax.text(12.9, y, tot, ha="right", va="center", fontsize=11, color=INK)
        y -= 0.85
    ax.plot([10.4, 13.0], [y + 0.42, y + 0.42], color=INK, lw=1.0)
    ax.text(9.6, y - 0.15, "formula mass", ha="right", va="center", fontsize=11, color=GREEN, fontweight="bold")
    ax.text(10.0, y - 0.15, "=", ha="center", va="center", fontsize=11, color=MUTED)
    ax.text(12.9, y - 0.15, "119.37 amu", ha="right", va="center", fontsize=11, color=GREEN, fontweight="bold")
    ax.text(9.7, 0.45, "(number of atoms) × (average atomic mass), added up", ha="center", va="center",
            fontsize=8.5, color=MUTED, fontstyle="italic")
    save(fig, "formula-mass")


def fig_formula_unit():
    fig, ax = canvas(7.0, 2.85, (0, 14), (0, 5.7))
    panel(ax, 0.2, 0.2, 4.6, 5.3)
    panel(ax, 5.2, 0.2, 8.6, 5.3)
    ax.text(2.5, 5.05, "covalent: H₂O", ha="center", va="center", fontsize=10, color=INK, fontweight="bold")
    molecule(ax, "H2O", 2.5, 2.95, scale=2.6)
    ax.text(2.5, 1.2, "one molecule is a real,\nseparate particle", ha="center", va="center", fontsize=8.8,
            color=MUTED, linespacing=1.3)
    ax.text(9.5, 5.05, "ionic: NaCl", ha="center", va="center", fontsize=10, color=INK, fontweight="bold")
    x0, y0, dx, dy = 5.9, 1.6, 0.78, 0.78
    for i in range(6):
        for j in range(4):
            na = (i + j) % 2 == 0
            ion(ax, "Na⁺" if na else "Cl⁻", x0 + i * dx, y0 + j * dy, ION_NA if na else ION_CL,
                r=0.3 if na else 0.36, fs=6.5)
    bx, by = x0 + 4 * dx, y0 + 1 * dy
    ax.add_patch(FancyBboxPatch((bx - 0.48, by - 0.48), dx + 0.96, 0.96, boxstyle="round,pad=0,rounding_size=0.3",
                                facecolor="none", edgecolor=ORANGE, lw=2.0, ls="--", zorder=6))
    ax.text(12.45, by, "one formula unit\n= 1 Na⁺ + 1 Cl⁻", ha="center", va="center", fontsize=8.2,
            color=ORANGE, linespacing=1.3)
    arrow(ax, 11.05, by, bx + dx + 0.5, by, color=ORANGE, lw=1.1, ms=9)
    ax.text(9.5, 0.65, "no separate molecules, just ions in a 1 : 1 ratio", ha="center", va="center",
            fontsize=8.8, color=MUTED)
    save(fig, "formula-unit")


def fig_counting_units():
    fig, ax = canvas(7.0, 2.35, (0, 14), (0, 4.7))
    boxes = [(1.6, "1 pair", "= 2"), (5.0, "1 dozen", "= 12"), (8.4, "1 ream", "= 500 sheets"),
             (11.9, "1 mole", "= 6.022 × 10²³")]
    for i, (x, name, n) in enumerate(boxes):
        mole = i == 3
        ax.add_patch(FancyBboxPatch((x - 1.4, 0.3), 2.8, 3.95, boxstyle="round,pad=0,rounding_size=0.25",
                                    facecolor=SOFT_ORANGE if mole else SOFT_BLUE, edgecolor=ORANGE if mole else BLUE,
                                    lw=1.2, zorder=0))
        ax.text(x, 1.15, name, ha="center", va="center", fontsize=10.5, fontweight="bold", color=INK)
        ax.text(x, 0.68, n, ha="center", va="center", fontsize=9, color=ORANGE if mole else MUTED)
    for k in range(2):
        ax.add_patch(Circle((1.6 - 0.35 + k * 0.7, 2.75), 0.28, facecolor="#f6e6c8", edgecolor=INK, lw=0.8))
    for r in range(2):
        for k in range(6):
            ax.add_patch(Circle((5.0 - 1.0 + k * 0.4, 2.45 + r * 0.55), 0.17, facecolor="#f6e6c8",
                                edgecolor=INK, lw=0.7))
    for k in range(9):
        ax.add_patch(Rectangle((8.4 - 0.85, 1.8 + k * 0.17), 1.7, 0.11, facecolor="white", edgecolor=MUTED, lw=0.6))
    pts = scatter_points(70, 10.75, 1.65, 2.3, 2.35, seed=4, gap=0.2)
    for (px, py) in pts:
        ax.add_patch(Circle((px, py), 0.06, facecolor=ORANGE, edgecolor="none"))
    ax.text(11.9, 3.5, "too many to draw", ha="center", va="center", fontsize=8, color=INK, fontstyle="italic",
            bbox=dict(boxstyle="round,pad=0.25", facecolor="white", edgecolor="none"))
    save(fig, "counting-units")


def fig_avogadro_scale():
    fig, ax = plt.subplots(figsize=(6.8, 1.9))
    ax.set_xscale("log")
    ax.set_xlim(1, 1e25)
    ax.set_ylim(-1.2, 1.4)
    ax.yaxis.set_visible(False)
    for s in ("top", "right", "left"):
        ax.spines[s].set_visible(False)
    ax.spines["bottom"].set_position(("data", 0))
    ax.set_xticks([10.0 ** k for k in range(0, 26, 5)])
    ax.set_xticklabels(["1", "10⁵", "10¹⁰", "10¹⁵", "10²⁰", "10²⁵"])
    marks = [(12, "a dozen\n12", BLUE, 0.75), (3.16e7, "seconds in a year\n3.2 × 10⁷", AQUA, -0.75),
             (8e9, "people on Earth\nabout 8 × 10⁹", VIOLET, 0.75),
             (4.4e17, "seconds since the Big Bang\nabout 4.4 × 10¹⁷", YELLOW, -0.75),
             (6.022e23, "one mole\n6.022 × 10²³", ORANGE, 0.75)]
    for x, lab, col, dy in marks:
        ax.plot([x], [0], "o", color=col, ms=8, zorder=4, markeredgecolor=INK, markeredgewidth=0.6)
        ax.plot([x, x], [0, dy * 0.55], color=col, lw=1.2)
        ax.text(x, dy, lab, ha="center", va="center", fontsize=8.5, color=INK, linespacing=1.2,
                fontweight="bold" if col == ORANGE else "normal")
    save(fig, "avogadro-scale")


def fig_mole_samples():
    fig, ax = plt.subplots(figsize=(6.4, 2.8))
    items = [("C", "carbon", 12.01, "#3d3d3d"), ("H₂O", "water", 18.02, BLUE), ("NaCl", "table salt", 58.44, VIOLET),
             ("Cu", "copper", 63.55, ORANGE), ("C₆H₁₂O₆", "glucose", 180.16, AQUA),
             ("C₁₂H₂₂O₁₁", "sucrose", 342.30, MAGENTA)]
    xs = range(len(items))
    ax.bar(xs, [v for *_, v, _ in items], color=[c for *_, c in items], width=0.62, edgecolor=INK, lw=0.6)
    for i, (f, name, v, c) in enumerate(items):
        ax.text(i, v + 8, f"{v:.2f} g", ha="center", va="bottom", fontsize=8.5, color=INK)
    ax.set_xticks(list(xs))
    ax.set_xticklabels([f"{f}\n{n}" for f, n, *_ in items], fontsize=8.5)
    ax.set_ylabel("mass of 1 mol (g)")
    ax.set_ylim(0, 400)
    clean_axes(ax)
    ax.text(-0.3, 375, "every bar is 6.022 × 10²³ particles", ha="left", va="center", fontsize=8.5,
            color=MUTED, fontstyle="italic")
    save(fig, "mole-samples")


def fig_amu_bridge():
    fig, ax = canvas(7.0, 2.7, (0, 14), (0, 5.4))
    panel(ax, 0.2, 0.2, 4.4, 5.0, fc=SOFT_BLUE)
    panel(ax, 8.6, 0.2, 5.2, 5.0, fc=SOFT_ORANGE)
    molecule(ax, "H2O", 2.4, 3.1, scale=2.2)
    ax.text(2.4, 1.35, "one H₂O molecule", ha="center", va="center", fontsize=9.5, color=INK)
    ax.text(2.4, 0.8, "18.02 amu", ha="center", va="center", fontsize=11, color=BLUE, fontweight="bold")
    arrow(ax, 4.9, 3.0, 8.3, 3.0, color=ORANGE, lw=2.0, ms=16)
    ax.text(6.6, 3.55, "× 6.022 × 10²³", ha="center", va="center", fontsize=10, color=ORANGE, fontweight="bold")
    ax.text(6.6, 2.4, "same number,\nnew unit", ha="center", va="center", fontsize=8.5, color=MUTED,
            linespacing=1.3)
    beaker(ax, 9.9, 1.75, 2.6, 2.9, liquid=0.72)
    for k, (px, py) in enumerate(scatter_points(9, 10.3, 2.05, 1.8, 1.55, seed=11, gap=0.66)):
        molecule(ax, "H2O", px, py, scale=0.55, rot=k * 0.9)
    ax.text(11.2, 1.2, "one mole of H₂O", ha="center", va="center", fontsize=9.5, color=INK)
    ax.text(11.2, 0.65, "18.02 g (about 18 mL)", ha="center", va="center", fontsize=11, color=ORANGE,
            fontweight="bold")
    save(fig, "amu-bridge")


def fig_mole_map():
    fig, ax = canvas(7.0, 2.2, (0, 14), (0, 4.4))
    boxes = [(1.3, 2.1, "grams", SOFT_BLUE, BLUE, INK), (5.0, 2.0, "moles", INK, INK, "white"),
             (8.85, 2.8, "particles\n(molecules or\nformula units)", SOFT_BLUE, BLUE, INK),
             (12.75, 2.3, "atoms of\none element", SOFT_BLUE, BLUE, INK)]
    for x, w, t, fc, ec, tc in boxes:
        rbox(ax, x, 2.2, w, 1.4, t, fc=fc, ec=ec, tc=tc, fs=9, weight="bold" if t == "moles" else "normal")
    pairs = [(1.3 + 1.15, 5.0 - 1.1, "÷ molar mass", "× molar mass", BLUE),
             (5.0 + 1.1, 8.85 - 1.5, "× 6.022 × 10²³", "÷ 6.022 × 10²³", ORANGE),
             (8.85 + 1.5, 12.75 - 1.25, "× subscript", "÷ subscript", AQUA)]
    for a, b, top, bot, col in pairs:
        arrow(ax, a, 2.45, b, 2.45, color=col, lw=1.4, ms=11)
        arrow(ax, b, 1.95, a, 1.95, color=MUTED, lw=1.1, ms=9)
        ax.text((a + b) / 2, 3.2, top, ha="center", va="center", fontsize=8.6, color=col)
        ax.text((a + b) / 2, 1.2, bot, ha="center", va="center", fontsize=8, color=MUTED)
    ax.text(7.0, 0.3, "every conversion goes through moles", ha="center", va="center", fontsize=8.5,
            color=MUTED, fontstyle="italic")
    save(fig, "mole-map")



# ---------------------------------------------------------------- 3.2

def fig_mass_vs_atoms():
    fig, axes = plt.subplots(1, 2, figsize=(6.2, 2.7))
    data = [("by number of atoms", [2, 1], ["H  66.7%", "O  33.3%"]),
            ("by mass", [2.016, 16.00], ["H  11.19%", "O  88.81%"])]
    for ax, (title, vals, labs) in zip(axes, data):
        wedges, _ = ax.pie(vals, colors=[BLUE, RED], startangle=90, counterclock=False,
                           wedgeprops=dict(width=0.38, edgecolor="white", lw=2))
        ax.text(0, 0, "H₂O", ha="center", va="center", fontsize=12, fontweight="bold", color=INK)
        ax.set_title(title, fontsize=10, color=INK, pad=4)
        for k, (lab, col) in enumerate(zip(labs, [BLUE, RED])):
            ax.text(-0.55 + k * 1.1, -1.4, lab, ha="center", va="center", fontsize=9, color=col, fontweight="bold")
        ax.set_xlim(-1.4, 1.4)
        ax.set_ylim(-1.65, 1.15)
    save(fig, "mass-vs-atoms")


def fig_same_percent():
    fig, ax = plt.subplots(figsize=(6.6, 2.4))
    rows = [("CH₂O\nformaldehyde", "× 1", "30.03 g/mol"), ("C₂H₄O₂\nacetic acid", "× 2", "60.05 g/mol"),
            ("C₆H₁₂O₆\nglucose", "× 6", "180.16 g/mol")]
    parts = [(40.00, "#3d3d3d", "C 40.00%", "white"), (6.71, "#9fc3ef", "H", INK), (53.29, RED, "O 53.29%", "white")]
    for k, (name, mult, mm) in enumerate(rows):
        y = 2 - k
        left = 0
        for w, col, lab, tc in parts:
            ax.barh(y, w, left=left, color=col, height=0.6, edgecolor="white", lw=1.5)
            ax.text(left + w / 2, y, lab, ha="center", va="center", fontsize=8.5, color=tc, fontweight="bold")
            left += w
        ax.text(-2, y, name, ha="right", va="center", fontsize=9, color=INK, linespacing=1.2)
        ax.text(102, y, f"(CH₂O){mult}   {mm}", ha="left", va="center", fontsize=8.8, color=MUTED)
    ax.set_xlim(0, 100)
    ax.set_ylim(-0.6, 2.6)
    ax.axis("off")
    ax.text(50, -0.62, "H is 6.71% in all three", ha="center", va="top", fontsize=8.5, color=MUTED,
            fontstyle="italic")
    save(fig, "same-percent")


def fig_empirical_flow():
    fig, ax = canvas(7.0, 3.0, (0, 14), (0, 6.0))
    top = [(1.1, "percent\nby mass"), (3.9, "grams"), (6.7, "moles"), (9.5, "mole\nratio"), (12.5, "empirical\nformula")]
    steps = ["assume\n100 g", "÷ molar\nmass", "÷ the\nsmallest", "× until\nwhole"]
    y = 4.3
    for k, (x, t) in enumerate(top):
        last = k == len(top) - 1
        rbox(ax, x, y, 1.9 if not last else 2.1, 1.2, t, fc=SOFT_GREEN if last else SOFT_BLUE,
             ec=GREEN if last else BLUE, fs=9.2, weight="bold" if last else "normal")
    for k, lab in enumerate(steps):
        a = top[k][0] + 1.0
        b = top[k + 1][0] - (1.0 if k < 3 else 1.1)
        arrow(ax, a, y, b, y, color=ORANGE, lw=1.4, ms=11)
        ax.text((a + b) / 2, y + 1.05, lab, ha="center", va="center", fontsize=8, color=ORANGE, linespacing=1.15)
    arrow(ax, 12.5, y - 0.7, 12.5, 2.05, color=VIOLET, lw=1.4, ms=11)
    ax.text(12.35, 2.85, "only if you know\nthe molar mass", ha="right", va="center", fontsize=8, color=VIOLET,
            linespacing=1.2)
    rbox(ax, 12.5, 1.35, 2.3, 1.2, "molecular\nformula", fc=SOFT_ORANGE, ec=VIOLET, fs=9.2, weight="bold")
    rbox(ax, 5.6, 1.35, 7.8, 1.2, "n = (molar mass) ÷ (empirical formula mass)\nthen multiply every subscript by n",
         fc=SOFT_GRAY, ec=GRID, fs=8.8)
    arrow(ax, 9.65, 1.35, 11.25, 1.35, color=VIOLET, lw=1.2, ms=10)
    save(fig, "empirical-flow")


def fig_fe_ratio():
    fig, ax = plt.subplots(figsize=(6.0, 2.6))
    groups = ["moles in 100 g", "÷ the smallest (1.296)", "× 3"]
    fe = [1.296, 1.000, 3]
    o = [1.728, 1.333, 4]
    xs = range(3)
    w = 0.34
    ax.bar([x - w / 2 for x in xs], fe, width=w, color=ATOM["Fe"][0], edgecolor=INK, lw=0.6, label="Fe")
    ax.bar([x + w / 2 for x in xs], o, width=w, color=RED, edgecolor=INK, lw=0.6, label="O")
    labs_fe = ["1.296", "1.000", "3"]
    labs_o = ["1.728", "1.333", "4"]
    for x, a, b, la, lb in zip(xs, fe, o, labs_fe, labs_o):
        ax.text(x - w / 2, a + 0.08, la, ha="center", va="bottom", fontsize=8.5, color=INK)
        ax.text(x + w / 2, b + 0.08, lb, ha="center", va="bottom", fontsize=8.5, color=INK,
                fontweight="bold" if lb == "1.333" else "normal")
    ax.set_xticks(list(xs))
    ax.set_xticklabels(groups, fontsize=9)
    ax.set_ylabel("moles (relative)")
    ax.set_ylim(0, 5.1)
    clean_axes(ax)
    ax.legend(frameon=False, fontsize=9, loc="upper left")
    ax.annotate("1.333 isn't whole,\nso multiply by 3", (1 + w / 2, 1.5), (1.25, 2.9), fontsize=8.5, color=ORANGE,
                ha="center", arrowprops=dict(arrowstyle="-|>", color=ORANGE, lw=1.0))
    ax.text(2, 4.85, "Fe₃O₄", ha="center", va="center", fontsize=11, color=GREEN, fontweight="bold")
    save(fig, "fe-ratio")


def fig_vitc():
    fig, ax = canvas(6.6, 1.9, (0, 14), (0, 4.0))
    unit = 5.2
    ax.add_patch(FancyBboxPatch((1.0, 2.5), unit, 0.95, boxstyle="round,pad=0,rounding_size=0.15",
                                facecolor=SOFT_BLUE, edgecolor=BLUE, lw=1.2))
    ax.text(1.0 + unit / 2, 2.97, "C₃H₄O₃   88.06 g/mol", ha="center", va="center", fontsize=9.5, color=INK)
    ax.text(0.8, 2.97, "empirical", ha="right", va="center", fontsize=9, color=BLUE)
    for k in range(2):
        ax.add_patch(FancyBboxPatch((1.0 + k * unit, 0.85), unit, 0.95, boxstyle="round,pad=0,rounding_size=0.15",
                                    facecolor=SOFT_ORANGE, edgecolor=ORANGE, lw=1.2))
        ax.text(1.0 + k * unit + unit / 2, 1.32, "C₃H₄O₃", ha="center", va="center", fontsize=9.5, color=INK)
    ax.text(0.8, 1.32, "molecular", ha="right", va="center", fontsize=9, color=ORANGE)
    ax.text(1.0 + unit, 0.4, "C₆H₈O₆   176.12 g/mol", ha="center", va="center", fontsize=9.5, color=ORANGE,
            fontweight="bold")
    ax.text(12.0, 2.15, "n = 176.12 ÷ 88.06\n= 2.000", ha="left", va="center", fontsize=9.5, color=GREEN,
            linespacing=1.3)
    save(fig, "vitc")


# ---------------------------------------------------------------- 3.3

def ion_dot(ax, x, y, kind, r=None):
    if kind == "Na":
        ion(ax, "+", x, y, ION_NA, r=r or 0.2, fs=7)
    else:
        ion(ax, "−", x, y, ION_CL, r=r or 0.25, fs=7)


def fig_solution():
    fig, ax = canvas(7.0, 2.6, (0, 14), (0, 5.2))
    panel(ax, 0.2, 0.2, 3.5, 4.8)
    panel(ax, 4.7, 0.2, 3.5, 4.8)
    panel(ax, 9.2, 0.2, 4.6, 4.8, fc=SOFT_BLUE)
    ax.text(1.95, 4.55, "solute", ha="center", va="center", fontsize=10, fontweight="bold", color=VIOLET)
    for i in range(4):
        for j in range(4):
            ion_dot(ax, 1.2 + i * 0.5, 1.8 + j * 0.5, "Na" if (i + j) % 2 == 0 else "Cl")
    ax.text(1.95, 0.8, "NaCl(s)", ha="center", va="center", fontsize=9.5, color=INK)
    ax.text(4.2, 2.6, "+", ha="center", va="center", fontsize=18, color=INK)
    ax.text(6.45, 4.55, "solvent", ha="center", va="center", fontsize=10, fontweight="bold", color=BLUE)
    for k, (px, py) in enumerate(scatter_points(9, 5.25, 1.5, 2.4, 2.45, seed=2, gap=0.72)):
        molecule(ax, "H2O", px, py, scale=0.62, rot=k * 1.1)
    ax.text(6.45, 0.8, "H₂O(l)", ha="center", va="center", fontsize=9.5, color=INK)
    arrow(ax, 8.4, 2.6, 9.0, 2.6, color=INK, lw=1.6, ms=13)
    ax.text(11.5, 4.55, "solution", ha="center", va="center", fontsize=10, fontweight="bold", color=INK)
    pts = scatter_points(22, 9.65, 1.45, 3.7, 2.65, seed=7, gap=0.55)
    for k, (px, py) in enumerate(pts):
        if k < 4:
            ion_dot(ax, px, py, "Na")
        elif k < 8:
            ion_dot(ax, px, py, "Cl")
        else:
            molecule(ax, "H2O", px, py, scale=0.5, rot=k * 0.8)
    ax.text(11.5, 0.8, "NaCl(aq)", ha="center", va="center", fontsize=9.5, color=INK)
    save(fig, "solution")


def balance(ax, cx, y0):
    ax.add_patch(FancyBboxPatch((cx - 1.15, y0), 2.3, 0.55, boxstyle="round,pad=0,rounding_size=0.1",
                                facecolor=SOFT_GRAY, edgecolor=INK, lw=1.2))
    ax.add_patch(Rectangle((cx - 0.8, y0 + 0.1), 1.05, 0.34, facecolor="#dff3e4", edgecolor=INK, lw=0.7))
    ax.text(cx - 0.28, y0 + 0.27, "7.31 g", ha="center", va="center", fontsize=7, color=GREEN)
    ax.plot([cx - 0.8, cx + 0.8], [y0 + 0.62, y0 + 0.62], color=INK, lw=1.6)
    ax.add_patch(Polygon([(cx - 0.45, y0 + 0.66), (cx + 0.45, y0 + 0.66), (cx, y0 + 1.05)], closed=True,
                         facecolor="white", edgecolor=MUTED, lw=0.8))


def fig_flask_prep():
    fig, ax = canvas(7.0, 2.4, (0, 14), (-0.4, 4.4))
    balance(ax, 2.1, 0.9)
    ax.text(2.1, 0.45, "weigh out 7.31 g NaCl", ha="center", va="top", fontsize=8.8, color=INK)
    step_num(ax, 0.9, 2.3, 1)
    vol_flask(ax, 6.9, 0.55, fill=0.55, label="dissolve it in about\nhalf the water")
    rng = scatter_points(9, 6.4, 0.85, 1.0, 0.55, seed=5, gap=0.2)
    for px, py in rng:
        ax.add_patch(Circle((px, py), 0.06, facecolor=VIOLET, edgecolor="none", zorder=3))
    step_num(ax, 5.6, 3.6, 2)
    mark = vol_flask(ax, 11.7, 0.55, fill=1.0, fill_neck=True, label="add water up to the\n250.0 mL line, then mix")
    for px, py in scatter_points(9, 11.0, 0.85, 1.4, 1.35, seed=8, gap=0.3):
        ax.add_patch(Circle((px, py), 0.06, facecolor=VIOLET, edgecolor="none", zorder=3))
    ax.text(12.5, mark, "250.0 mL", ha="left", va="center", fontsize=8.5, color=RED)
    step_num(ax, 10.4, 3.6, 3)
    arrow(ax, 3.6, 2.2, 5.6, 2.2, color=MUTED, lw=1.2, ms=10)
    arrow(ax, 8.2, 2.2, 10.4, 2.2, color=MUTED, lw=1.2, ms=10)
    save(fig, "flask-prep")


def fig_concentrations():
    fig, ax = canvas(7.0, 2.35, (0, 14), (-0.2, 4.5))
    for k, (n, lab) in enumerate([(4, "0.50 M"), (8, "1.0 M"), (16, "2.0 M")]):
        x0 = 1.2 + k * 4.4
        beaker(ax, x0, 0.9, 2.8, 3.0, liquid=0.8)
        for px, py in scatter_points(n, x0 + 0.25, 1.1, 2.3, 2.0, seed=k + 20, gap=0.42):
            ax.add_patch(Circle((px, py), 0.13, facecolor=VIOLET, edgecolor=INK, lw=0.5, zorder=3))
        ax.text(x0 + 1.4, 0.35, lab, ha="center", va="center", fontsize=10.5, fontweight="bold", color=VIOLET)
    ax.text(7.0, 4.3, "same volume of solution, more and more solute", ha="center", va="center", fontsize=8.5,
            color=MUTED, fontstyle="italic")
    save(fig, "concentrations")


def fig_dilution():
    fig, ax = canvas(7.2, 2.9, (0, 14.4), (-0.6, 5.2))
    beaker(ax, 1.4, 0.9, 1.8, 2.0, liquid=0.7)
    pts = scatter_points(8, 1.6, 1.05, 1.4, 1.1, seed=3, gap=0.32)
    for px, py in pts:
        ax.add_patch(Circle((px, py), 0.12, facecolor=VIOLET, edgecolor=INK, lw=0.5, zorder=3))
    ax.text(2.3, 0.45, "M₁ = 1.50 M\nV₁ = 25.0 mL", ha="center", va="top", fontsize=9, color=INK, linespacing=1.3)
    arrow(ax, 3.9, 2.0, 7.0, 2.0, color=BLUE, lw=1.6, ms=13)
    ax.text(5.45, 2.55, "add water", ha="center", va="center", fontsize=9, color=BLUE)
    ax.text(5.45, 1.45, "moles of solute\ndon't change", ha="center", va="center", fontsize=8, color=MUTED,
            linespacing=1.2)
    beaker(ax, 7.7, 0.9, 3.6, 3.8, liquid=0.85)
    for px, py in scatter_points(8, 7.95, 1.1, 3.1, 2.9, seed=9, gap=0.7):
        ax.add_patch(Circle((px, py), 0.12, facecolor=VIOLET, edgecolor=INK, lw=0.5, zorder=3))
    ax.text(9.5, 0.45, "M₂ = 0.375 M\nV₂ = 100.0 mL", ha="center", va="top", fontsize=9, color=INK, linespacing=1.3)
    rbox(ax, 12.9, 2.6, 2.5, 1.5, "M₁V₁ = M₂V₂\n0.0375 mol\nboth times", fc=SOFT_GREEN, ec=GREEN, fs=8.5)
    save(fig, "dilution")


def fig_dilution_curve():
    fig, ax = plt.subplots(figsize=(6.0, 2.7))
    LAB = {25: "1.50", 50: "0.750", 100: "0.375", 200: "0.188"}
    v = [25 + k for k in range(0, 226)]
    ax.plot(v, [37.5 / x for x in v], color=BLUE, lw=2)
    for x in (25, 50, 100, 200):
        y = 37.5 / x
        ax.plot([x], [y], "o", color=ORANGE, ms=6, markeredgecolor=INK, markeredgewidth=0.5, zorder=4)
        ax.annotate(f"{x} mL, {LAB[x]} M", (x, y), (x + 9, y + 0.13), fontsize=8.5, color=INK)
    ax.set_xlabel("final volume, V₂ (mL)")
    ax.set_ylabel("concentration, M₂ (M)")
    ax.set_xlim(0, 260)
    ax.set_ylim(0, 1.75)
    clean_axes(ax)
    ax.text(250, 1.55, "same 0.0375 mol of solute the whole time:\ndouble the volume, half the concentration",
            ha="right", va="center", fontsize=8.5, color=MUTED, fontstyle="italic", linespacing=1.3)
    save(fig, "dilution-curve")


def fig_ion_conc():
    fig = plt.figure(figsize=(6.6, 2.5))
    ax = fig.add_axes([0.0, 0.0, 0.55, 1.0])
    ax.set_xlim(0, 7.6)
    ax.set_ylim(0, 3.6)
    ax.set_aspect("equal")
    ax.axis("off")
    ion(ax, "Ca²⁺", 1.05, 2.1, ION_CA, r=0.36, fs=7)
    ion(ax, "Cl⁻", 1.05 - 0.68, 2.1, ION_CL, r=0.3, fs=6.5)
    ion(ax, "Cl⁻", 1.05 + 0.68, 2.1, ION_CL, r=0.3, fs=6.5)
    ax.text(1.05, 1.25, "1 CaCl₂", ha="center", va="center", fontsize=9, color=INK)
    arrow(ax, 2.1, 2.1, 3.3, 2.1, color=INK, lw=1.4, ms=11)
    ax.text(2.7, 2.55, "in water", ha="center", va="center", fontsize=8, color=MUTED)
    ion(ax, "Ca²⁺", 4.1, 2.1, ION_CA, r=0.36, fs=7)
    ax.text(4.1, 1.25, "1 Ca²⁺", ha="center", va="center", fontsize=9, color=INK)
    ax.text(5.0, 2.1, "+", ha="center", va="center", fontsize=13, color=INK)
    ion(ax, "Cl⁻", 5.9, 2.5, ION_CL, r=0.3, fs=6.5)
    ion(ax, "Cl⁻", 6.5, 1.85, ION_CL, r=0.3, fs=6.5)
    ax.text(6.2, 1.25, "2 Cl⁻", ha="center", va="center", fontsize=9, color=INK)
    ax2 = fig.add_axes([0.63, 0.2, 0.35, 0.72])
    names = ["CaCl₂\n(as made)", "Ca²⁺", "Cl⁻"]
    vals = [0.25, 0.25, 0.50]
    ax2.bar(range(3), vals, color=[MUTED, ION_CA, ION_CL], edgecolor=INK, lw=0.6, width=0.6)
    for k, v in enumerate(vals):
        ax2.text(k, v + 0.015, f"{v:.2f} M", ha="center", va="bottom", fontsize=8.5, color=INK)
    ax2.set_xticks(range(3))
    ax2.set_xticklabels(names, fontsize=8.5)
    ax2.set_ylim(0, 0.62)
    ax2.set_yticks([0, 0.25, 0.5])
    ax2.set_ylabel("concentration (M)", fontsize=8.5)
    clean_axes(ax2)
    save(fig, "ion-conc")


# ---------------------------------------------------------------- 3.4

def fig_ppm_scale():
    fig, ax = plt.subplots(figsize=(6.6, 2.1))
    ax.set_xscale("log")
    ax.set_xlim(1e-10, 1)
    ax.set_ylim(-1.3, 1.5)
    ax.yaxis.set_visible(False)
    for s in ("top", "right", "left"):
        ax.spines[s].set_visible(False)
    ax.spines["bottom"].set_position(("data", 0))
    ax.set_xticks([1e-9, 1e-6, 1e-3, 1e-2, 1])
    ax.set_xticklabels(["10⁻⁹", "10⁻⁶", "10⁻³", "10⁻²", "1"])
    ax.text(3e-11, -0.55, "fraction of\nthe mass", ha="center", va="center", fontsize=8, color=MUTED, linespacing=1.2)
    marks = [(1e-2, "1 percent (%)\n1 part per hundred\n10 g in 1 kg", BLUE),
             (1e-6, "1 ppm\n1 part per million\n1 mg in 1 kg", ORANGE),
             (1e-9, "1 ppb\n1 part per billion\n1 µg in 1 kg", VIOLET)]
    for x, lab, col in marks:
        ax.plot([x], [0], "o", color=col, ms=8, markeredgecolor=INK, markeredgewidth=0.6, zorder=4)
        ax.plot([x, x], [0, 0.45], color=col, lw=1.2)
        ax.text(x, 0.95, lab, ha="center", va="center", fontsize=8.3, color=INK, linespacing=1.2)
    ax.text(1e-4, -0.9, "for dilute water solutions, 1 kg is about 1 L, so 1 ppm ≈ 1 mg/L and 1 ppb ≈ 1 µg/L",
            ha="center", va="center", fontsize=8.2, color=MUTED, fontstyle="italic")
    save(fig, "ppm-scale")


def fig_molarity_molality():
    fig, ax = canvas(7.0, 3.0, (0, 14), (-0.4, 5.6))
    panel(ax, 0.2, -0.3, 6.5, 5.7, fc=SOFT_BLUE)
    panel(ax, 7.3, -0.3, 6.5, 5.7, fc=SOFT_ORANGE)
    ax.text(3.45, 5.0, "molarity (M)", ha="center", va="center", fontsize=10.5, fontweight="bold", color=BLUE)
    mark = vol_flask(ax, 2.2, 0.9, r=0.95, neck_h=1.6, fill=1.0, fill_neck=True)
    ax.text(2.55, mark, "1.00 L", ha="left", va="center", fontsize=8.5, color=RED)
    for px, py in scatter_points(8, 1.65, 1.25, 1.1, 1.15, seed=12, gap=0.3):
        ax.add_patch(Circle((px, py), 0.08, facecolor=VIOLET, edgecolor="none", zorder=3))
    ax.text(5.0, 2.6, "1.00 mol solute\n+ water up to\n1.00 L of solution\n\n= 1.00 M", ha="center", va="center",
            fontsize=9, color=INK, linespacing=1.3)
    ax.text(3.45, 0.15, "per liter of SOLUTION", ha="center", va="center", fontsize=8.8, color=BLUE,
            fontweight="bold")
    ax.text(10.55, 5.0, "molality (m)", ha="center", va="center", fontsize=10.5, fontweight="bold", color=ORANGE)
    beaker(ax, 7.9, 1.0, 2.5, 3.1, liquid=0.82)
    for px, py in scatter_points(10, 8.1, 1.2, 2.1, 2.1, seed=13, gap=0.35):
        ax.add_patch(Circle((px, py), 0.08, facecolor=VIOLET, edgecolor="none", zorder=3))
    ax.text(12.15, 2.6, "1.00 mol solute\n+ 1.00 kg water\n(the solvent)\n\n= 1.00 m", ha="center", va="center",
            fontsize=9, color=INK, linespacing=1.3)
    ax.text(10.55, 0.15, "per kilogram of SOLVENT", ha="center", va="center", fontsize=8.8, color=ORANGE,
            fontweight="bold")
    save(fig, "molarity-molality")

ALL = [fig_formula_mass, fig_formula_unit, fig_counting_units, fig_avogadro_scale, fig_mole_samples, fig_amu_bridge,
       fig_mole_map, fig_mass_vs_atoms, fig_same_percent, fig_empirical_flow, fig_fe_ratio, fig_vitc, fig_solution,
       fig_flask_prep, fig_concentrations, fig_dilution, fig_dilution_curve, fig_ion_conc, fig_ppm_scale,
       fig_molarity_molality]


if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
