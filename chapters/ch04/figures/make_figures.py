"""Draws every figure for the Chapter 4 notes as SVG (run: python3 make_figures.py)."""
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


# ---------------------------------------------------------------- 4.1

def fig_anatomy():
    fig, ax = canvas(7.0, 2.48, (0, 14), (0.75, 6.2))
    y = 2.3
    fig.canvas.draw()
    rend = fig.canvas.get_renderer()
    inv = ax.transData.inverted()

    def run(x, parts):
        for t, c, size, dy, gap in parts:
            tx = ax.text(x, y + dy, t, ha="left", va="baseline", fontsize=size, color=c)
            bb = tx.get_window_extent(rend)
            x = inv.transform((bb.x1, bb.y0))[0] + gap
        return x

    big, sub = 21, 13
    xs = {}
    x = run(0.3, [("CH", INK, big, 0, 0), ("4", INK, sub, -0.25, 0.05), ("(g)", MUTED, sub, -0.25, 0.3),
                  ("+", INK, big, 0, 0.3)])
    xs["c1"] = x
    x = run(x, [("2", ORANGE, big, 0, 0.08), ("O", INK, big, 0, 0), ("2", INK, sub, -0.25, 0.05),
                ("(g)", MUTED, sub, -0.25, 0)])
    xs["r_end"] = x
    x = run(7.6, [("CO", INK, big, 0, 0), ("2", INK, sub, -0.25, 0.05)])
    xs["s1"] = x + 0.3
    x = run(x, [("(g)", MUTED, sub, -0.25, 0.3), ("+", INK, big, 0, 0.3)])
    x = run(x, [("2", ORANGE, big, 0, 0.08), ("H", INK, big, 0, 0)])
    xs["sub"] = x + 0.12
    run(x, [("2", INK, sub, -0.25, 0.05), ("O", INK, big, 0, 0), ("(g)", MUTED, sub, -0.25, 0)])
    y = 2.6 + 0.3
    arrow(ax, xs["r_end"] + 0.25, y, 7.35, y, lw=2.0, ms=18)
    for (a, b, lab) in ((0.3, 5.3, "reactants"), (7.6, 12.9, "products")):
        ax.plot([a, a, b, b], [1.75, 1.55, 1.55, 1.75], color=MUTED, lw=1.2)
        ax.text((a + b) / 2, 1.15, lab, ha="center", va="center", fontsize=10.5, color=MUTED, fontstyle="italic")
    ax.text(xs["c1"] - 0.6, 5.55, "coefficient\n(how many units react)", ha="center", va="center", fontsize=9, color=ORANGE)
    arrow(ax, xs["c1"] + 0.25, 5.0, xs["c1"] + 0.25, 3.3, color=ORANGE, lw=1.1, ms=10)
    ax.text((xs["r_end"] + 7.6) / 2, 4.3, "arrow: 'reacts to give'", ha="center", va="center", fontsize=9, color=INK)
    arrow(ax, (xs["r_end"] + 7.6) / 2, 4.0, (xs["r_end"] + 7.6) / 2, 3.05, color=INK, lw=1.1, ms=10)
    ax.text(xs["s1"], 5.55, "physical state\n(s)  (l)  (g)  (aq)", ha="center", va="center", fontsize=9, color=BLUE)
    arrow(ax, xs["s1"], 5.0, xs["s1"], 2.55, color=BLUE, lw=1.1, ms=10)
    ax.text(xs["sub"] + 0.2, 4.35, "subscript\n(atoms in one formula)", ha="center", va="center", fontsize=9, color=AQUA)
    arrow(ax, xs["sub"], 3.75, xs["sub"], 2.4, color=AQUA, lw=1.1, ms=10)
    save(fig, "anatomy")


def fig_methane_particles():
    fig, ax = canvas(7.2, 3.0, (0, 15), (-1.6, 4.4))
    ax.add_patch(FancyBboxPatch((0.2, 0.3), 6.3, 3.6, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=SOFT_GRAY, edgecolor=GRID, lw=1))
    ax.add_patch(FancyBboxPatch((8.5, 0.3), 6.3, 3.6, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=SOFT_GRAY, edgecolor=GRID, lw=1))
    molecule(ax, "CH4", 1.5, 2.1, 1.25)
    ax.text(2.85, 2.1, "+", fontsize=16, ha="center", va="center")
    molecule(ax, "O2", 4.3, 2.85, 1.25)
    molecule(ax, "O2", 4.3, 1.35, 1.25)
    ax.text(5.65, 2.85, "", fontsize=9)
    molecule(ax, "CO2", 9.9, 2.1, 1.2)
    ax.text(11.45, 2.1, "+", fontsize=16, ha="center", va="center")
    molecule(ax, "H2O", 13.1, 2.85, 1.25)
    molecule(ax, "H2O", 13.1, 1.25, 1.25)
    arrow(ax, 6.9, 2.1, 8.1, 2.1, lw=2, ms=16)
    ax.text(3.35, 4.25, "1 CH₄  +  2 O₂", ha="center", fontsize=10.5)
    ax.text(11.65, 4.25, "1 CO₂  +  2 H₂O", ha="center", fontsize=10.5)
    for cx, lines in ((3.35, ["C: 1", "H: 4", "O: 2 × 2 = 4"]), (11.65, ["C: 1", "H: 2 × 2 = 4", "O: 2 + 2 = 4"])):
        ax.text(cx, -0.25, "     ".join(lines), ha="center", va="center", fontsize=9.5, color=MUTED)
    # legend
    for i, (el, lab) in enumerate((("C", "carbon"), ("H", "hydrogen"), ("O", "oxygen"))):
        atom(ax, el, 0.55 + i * 2.1, -1.15, 0.8)
        ax.text(0.95 + i * 2.1, -1.15, lab, va="center", fontsize=8, color=MUTED)
    save(fig, "methane-particles")


def fig_ionic_beakers():
    fig, ax = canvas(6.6, 3.3, (0, 14.3), (-1.3, 5.6))
    rng = [(0.5, 3.0), (1.3, 1.3), (2.2, 2.6), (0.8, 0.6), (2.6, 0.9), (1.7, 3.6), (0.6, 2.0), (2.5, 1.9),
           (1.5, 0.5), (1.3, 2.3)]
    # left beaker: CaCl2 + AgNO3 just mixed
    beaker(ax, 0.3, 0, 3.4, 4.6, label="CaCl₂(aq) and AgNO₃(aq) solutions")
    spots = [(0.8, 3.1), (1.6, 3.3), (2.5, 3.0), (3.2, 3.3), (0.8, 2.0), (1.6, 1.9), (2.4, 2.1), (3.2, 1.9),
             (0.9, 0.8), (1.7, 0.6), (2.5, 0.9), (3.2, 0.7)]
    kinds = ["Ca", "Cl", "Ag", "NO3", "Cl", "Ag", "NO3", "Cl", "Ag", "NO3", "Cl", "Ca"]
    style = {"Ca": ("Ca²⁺", "#8f8f8f", 0.36), "Cl": ("Cl⁻", "#3fbf4f", 0.33), "Ag": ("Ag⁺", "#9aa0ab", 0.33),
             "NO3": ("NO₃⁻", BLUE, 0.38)}
    for (x, y), k in zip(spots, kinds):
        lab, col, r = style[k]
        ion(ax, lab, x, y, col, r=r, fs=7.5)
    arrow(ax, 4.3, 2.4, 5.7, 2.4, lw=2, ms=16)
    # right beaker: AgCl solid at bottom, spectators still floating
    beaker(ax, 6.3, 0, 3.4, 4.6, label="after mixing")
    for (x, y), k in zip([(6.8, 3.2), (7.7, 3.4), (8.7, 3.1), (9.2, 2.2), (7.2, 2.0), (8.2, 2.3)],
                         ["Ca", "NO3", "NO3", "Ca", "NO3", "NO3"]):
        lab, col, r = style[k]
        ion(ax, lab, x, y, col, r=r, fs=7.5)
    for i in range(6):
        x = 6.75 + i * 0.5
        ax.add_patch(Rectangle((x - 0.2, 0.08), 0.42, 0.42, facecolor="#f4f4f4", edgecolor=INK, lw=0.8, zorder=3))
    ax.text(8.0, 0.95, "AgCl(s) precipitate", ha="center", fontsize=8, color=INK, fontweight="bold")
    ax.text(10.6, 4.1, "spectators: Ca²⁺, NO₃⁻", fontsize=9, color=INK)
    ax.text(10.6, 1.2, "reacted: Ag⁺ + Cl⁻", fontsize=9, color=GREEN, fontweight="bold")
    save(fig, "ionic-beakers")


# ---------------------------------------------------------------- 4.2

def fig_reaction_types():
    fig, ax = canvas(7.2, 3.3, (0, 15), (0, 7))
    rbox(ax, 7.5, 6.2, 6.2, 0.9, "Chemical reactions in Ch. 4", fc=INK, ec=INK, tc="white", weight="bold", fs=10)
    cols = [
        (2.4, "Precipitation", ORANGE, SOFT_ORANGE,
         "two solutions mix and\nan insoluble solid forms", "Ag⁺ + Cl⁻ → AgCl(s)"),
        (7.5, "Acid–base", AQUA, "#e3f6f1",
         "an H⁺ ion moves from\nthe acid to the base", "H₃O⁺ + OH⁻ → 2H₂O"),
        (12.6, "Oxidation–reduction", VIOLET, "#eeeafc",
         "electrons move, so\noxidation numbers change", "Zn + Cu²⁺ → Zn²⁺ + Cu"),
    ]
    for x, name, ec, fc, what, ex in cols:
        arrow(ax, 7.5, 5.7, x, 4.95, color=MUTED, lw=1.1, ms=10, style="-")
        rbox(ax, x, 4.5, 4.3, 0.85, name, fc=fc, ec=ec, weight="bold", fs=10)
        ax.text(x, 3.45, what, ha="center", va="center", fontsize=8.8, color=INK, linespacing=1.3)
        ax.text(x, 2.35, ex, ha="center", va="center", fontsize=9, color=ec, fontweight="bold")
    ax.text(7.5, 1.35, "neutralization:\nacid + base → salt + water", ha="center", fontsize=8.5, color=MUTED,
            va="center", linespacing=1.3)
    ax.text(12.6, 1.35, "includes combustion and\nsingle displacement", ha="center", fontsize=8.5, color=MUTED,
            va="center", linespacing=1.3)
    ax.text(2.4, 1.35, "also called double displacement\nor metathesis", ha="center", fontsize=8.5, color=MUTED,
            va="center", linespacing=1.3)
    save(fig, "reaction-types")


def fig_precip_flow():
    fig, ax = canvas(7.2, 3.9, (0, 15), (0, 8.4))
    rbox(ax, 3.0, 7.4, 5.4, 1.0, "Mix two ionic solutions\nAB(aq) + CD(aq)", fs=9)
    arrow(ax, 3.0, 6.8, 3.0, 6.05)
    rbox(ax, 3.0, 5.1, 5.4, 1.5, "Swap partners\n(cation of one, anion of other)\nmakes AD and CB", fs=8.6)
    arrow(ax, 3.0, 4.25, 3.0, 3.5)
    rbox(ax, 3.0, 2.85, 5.4, 1.0, "Check AD and CB against\nthe solubility rules", fs=8.8)
    arrow(ax, 5.85, 2.95, 8.5, 4.9, color=GREEN)
    arrow(ax, 5.85, 2.75, 8.5, 1.3, color=RED)
    ax.text(7.3, 3.35, "one is insoluble", fontsize=8.3, color=GREEN, ha="left", va="center")
    ax.text(7.3, 2.55, "both are soluble", fontsize=8.3, color=RED, ha="left", va="center")
    rbox(ax, 11.7, 4.9, 5.8, 1.6, "Precipitate forms!\nWrite it as (s) and keep it\ntogether in the net ionic equation",
         fc=SOFT_GREEN, ec=GREEN, fs=8.8)
    rbox(ax, 11.7, 1.3, 5.8, 1.3, "No reaction (NR)\nall four ions just stay dissolved", fc="#fdecec", ec=RED,
         fs=8.8)
    save(fig, "precip-flow")


def fig_neutralization():
    fig, ax = canvas(7.2, 2.7, (0, 15.5), (-0.9, 4.4))
    # left: acid and base ions
    ax.add_patch(FancyBboxPatch((0.2, 0.2), 6.4, 3.6, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=SOFT_GRAY, edgecolor=GRID))
    ax.add_patch(FancyBboxPatch((9.0, 0.2), 6.3, 3.6, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=SOFT_GRAY, edgecolor=GRID))
    ion(ax, "H₃O⁺", 1.3, 2.7, RED, r=0.42, fs=7.5)
    ion(ax, "Cl⁻", 2.8, 2.9, "#3fbf4f", r=0.36, fs=7.5)
    ion(ax, "Na⁺", 4.2, 1.2, VIOLET, r=0.36, fs=7.5)
    ion(ax, "OH⁻", 5.5, 1.4, BLUE, r=0.42, fs=7.5)
    ax.text(1.9, 0.75, "from HCl", fontsize=8, color=MUTED, ha="center")
    ax.text(4.9, 3.25, "from NaOH", fontsize=8, color=MUTED, ha="center")
    arrow(ax, 7.0, 2.0, 8.6, 2.0, lw=2, ms=16)
    molecule(ax, "H2O", 10.4, 2.5, 1.3)
    molecule(ax, "H2O", 11.8, 1.5, 1.3)
    ion(ax, "Cl⁻", 13.3, 2.9, "#3fbf4f", r=0.36, fs=7.5)
    ion(ax, "Na⁺", 14.3, 1.3, VIOLET, r=0.36, fs=7.5)
    ax.text(11.1, 3.35, "2 H₂O(l)", fontsize=8.5, ha="center", color=INK)
    ax.text(13.8, 0.45, "spectators", fontsize=8, ha="center", color=MUTED, fontstyle="italic")
    save(fig, "neutralization")


def fig_oxnum_line():
    fig, ax = plt.subplots(figsize=(7.0, 2.7))
    ax.set_xlim(-3.4, 3.4)
    ax.set_ylim(-1.6, 1.9)
    ax.axis("off")
    ax.plot([-3.0, 3.0], [0, 0], color=INK, lw=1.4)
    for v in range(-3, 4):
        ax.plot([v * 0.9, v * 0.9], [-0.08, 0.08], color=INK, lw=1.2)
        ax.text(v * 0.9, -0.3, f"{v:+d}" if v else "0", ha="center", va="top", fontsize=10, color=INK)
    ax.text(3.15, 0, "oxidation\nnumber", fontsize=8.5, color=MUTED, va="center")
    ax.add_patch(FancyArrowPatch((0, 0.25), (2.7, 0.25), connectionstyle="arc3,rad=-0.45", arrowstyle="-|>",
                                 mutation_scale=14, color=ORANGE, lw=2))
    ax.text(1.35, 1.45, "Fe: 0 → +3   oxidized (loses 3 e⁻)", ha="center", fontsize=9.5, color=ORANGE,
            fontweight="bold")
    ax.add_patch(FancyArrowPatch((0, -0.75), (-1.8, -0.75), connectionstyle="arc3,rad=-0.45", arrowstyle="-|>",
                                 mutation_scale=14, color=BLUE, lw=2))
    ax.text(-0.9, -1.55, "O: 0 → −2   reduced (gains 2 e⁻)", ha="center", fontsize=9.5, color=BLUE,
            fontweight="bold")
    ax.text(-3.35, 1.35, "4Fe(s) + 3O₂(g) → 2Fe₂O₃(s)", fontsize=9.5, color=INK)
    save(fig, "oxnum-line")


# ---------------------------------------------------------------- 4.3

def fig_mole_map():
    fig, ax = canvas(7.4, 4.0, (0, 16), (0, 8.6))
    w, h = 2.8, 1.25
    L, M, R = 1.6, 8.0, 14.4
    nodes = {"gA": (L, 6.6, "grams of A"), "nA": (M, 6.6, "moles of A"), "nB": (M, 2.4, "moles of B"),
             "gB": (R, 2.4, "grams of B"), "vA": (L, 2.4, "liters of\nsolution A"), "pA": (R, 6.6, "particles of A")}
    for k, (x, y, t) in nodes.items():
        main = k in ("nA", "nB")
        rbox(ax, x, y, w, h, t, fc=INK if main else SOFT_BLUE, ec=INK if main else BLUE,
             tc="white" if main else INK, weight="bold" if main else "normal", fs=10)
    a0, a1, b0, b1 = L + w / 2 + 0.15, M - w / 2 - 0.15, M + w / 2 + 0.15, R - w / 2 - 0.15
    arrow(ax, a0, 6.85, a1, 6.85, color=BLUE)
    ax.text((a0 + a1) / 2, 7.3, "÷ molar mass of A", ha="center", fontsize=8.6, color=BLUE)
    arrow(ax, a1, 6.35, a0, 6.35, color=MUTED)
    ax.text((a0 + a1) / 2, 5.75, "× molar mass", ha="center", fontsize=8, color=MUTED)
    arrow(ax, b0, 6.85, b1, 6.85, color=MUTED)
    ax.text((b0 + b1) / 2, 7.3, "× 6.022×10²³", ha="center", fontsize=8.4, color=MUTED)
    arrow(ax, b1, 6.35, b0, 6.35, color=MUTED)
    ax.text((b0 + b1) / 2, 5.75, "÷ 6.022×10²³", ha="center", fontsize=8, color=MUTED)
    arrow(ax, M, 5.85, M, 3.15, color=ORANGE, lw=2.2, ms=16)
    ax.text(M + 0.25, 4.5, "× mole ratio\nfrom the balanced\nequation (B/A)", ha="left", va="center", fontsize=9,
            color=ORANGE, fontweight="bold", linespacing=1.3)
    arrow(ax, b0, 2.4, b1, 2.4, color=BLUE)
    ax.text((b0 + b1) / 2, 2.85, "× molar mass of B", ha="center", fontsize=8.6, color=BLUE)
    arrow(ax, L + w / 2 + 0.15, 2.4, M - w / 2 - 0.15, 6.05, color=MUTED)
    ax.text(4.75, 3.3, "× molarity\n(mol/L)", ha="left", va="center", fontsize=8.4, color=MUTED, linespacing=1.2)
    save(fig, "mole-map")


def fig_mole_ratio():
    fig, ax = canvas(7.0, 2.3, (0, 15), (-0.6, 4.2))
    # 2 Al + 3 I2 -> 2 AlI3 drawn as counted tokens
    def tokens(x0, y, n, color, label):
        for i in range(n):
            ax.add_patch(Circle((x0 + i * 0.75, y), 0.3, facecolor=color, edgecolor=INK, lw=0.8))
        ax.text(x0 + (n - 1) * 0.375, y - 0.75, label, ha="center", fontsize=9, color=INK)
    tokens(0.8, 2.6, 2, "#b8bcc6", "2 mol Al")
    ax.text(2.55, 2.6, "+", fontsize=15, ha="center", va="center")
    tokens(3.4, 2.6, 3, VIOLET, "3 mol I₂")
    arrow(ax, 5.7, 2.6, 7.2, 2.6, lw=2, ms=16)
    tokens(7.9, 2.6, 2, YELLOW, "2 mol AlI₃")
    ax.text(10.1, 3.4, "Stoichiometric factors you can make:", fontsize=8.8, color=INK, fontweight="bold")
    ax.text(10.1, 2.95, "3 mol I₂ / 2 mol Al\n2 mol AlI₃ / 3 mol I₂\n2 mol AlI₃ / 2 mol Al  (and all flipped)",
            fontsize=8.6, color=MUTED, va="top", linespacing=1.45)
    ax.text(7.5, -0.35, "2Al(s) + 3I₂(s) → 2AlI₃(s)", ha="center", fontsize=9.5, color=INK)
    save(fig, "mole-ratio")


# ---------------------------------------------------------------- 4.4

def bread(ax, x, y, s=1.0):
    ax.add_patch(FancyBboxPatch((x - 0.38 * s, y - 0.11 * s), 0.76 * s, 0.22 * s,
                                boxstyle="round,pad=0,rounding_size=0.09", facecolor="#e8c48a", edgecolor="#8a5a1f",
                                lw=0.9))


def cheese(ax, x, y, s=1.0):
    ax.add_patch(Polygon([(x - 0.38 * s, y - 0.07 * s), (x + 0.38 * s, y - 0.07 * s), (x + 0.32 * s, y + 0.09 * s),
                          (x - 0.32 * s, y + 0.09 * s)], closed=True, facecolor=YELLOW, edgecolor="#a06c00", lw=0.9))


def sandwich(ax, x, y):
    bread(ax, x, y - 0.2)
    cheese(ax, x, y)
    bread(ax, x, y + 0.2)


def fig_sandwich():
    fig, ax = canvas(7.2, 3.1, (0, 15), (-0.8, 5.6))
    # recipe row
    ax.text(0.2, 5.1, "Recipe:", fontsize=10, fontweight="bold")
    bread(ax, 2.6, 5.2); bread(ax, 2.6, 4.8)
    ax.text(3.4, 5.0, "+", fontsize=14, va="center", ha="center")
    cheese(ax, 4.2, 5.0)
    ax.text(5.0, 5.0, "→", fontsize=16, va="center", ha="center")
    sandwich(ax, 5.9, 5.0)
    ax.text(6.8, 5.0, "2 bread + 1 cheese → 1 sandwich", fontsize=9.3, va="center", color=MUTED)
    # pantry
    ax.text(0.2, 3.65, "I have:", fontsize=10, fontweight="bold")
    for i in range(10):
        bread(ax, 0.75 + (i % 5) * 0.9, 3.0 - (i // 5) * 0.45)
    for i in range(3):
        cheese(ax, 5.6 + i * 0.9, 2.78)
    ax.text(2.55, 1.85, "10 slices of bread", fontsize=8.8, ha="center", color=MUTED)
    ax.text(6.5, 1.85, "3 slices of cheese", fontsize=8.8, ha="center", color=MUTED)
    arrow(ax, 8.0, 2.8, 9.0, 2.8, lw=2, ms=15)
    ax.text(9.2, 3.65, "I can make:", fontsize=10, fontweight="bold")
    for i in range(3):
        sandwich(ax, 9.75 + i * 0.95, 2.8)
    for i in range(4):
        bread(ax, 12.85 + (i % 2) * 0.9, 3.05 - (i // 2) * 0.45)
    ax.text(10.7, 1.85, "3 sandwiches", fontsize=8.8, ha="center", color=GREEN, fontweight="bold")
    ax.text(13.4, 1.45, "4 bread\nleft over", fontsize=8.8, ha="center", color=ORANGE, linespacing=1.2)
    save(fig, "sandwich")


def fig_h2_cl2():
    fig, ax = canvas(7.2, 3.1, (0, 15.5), (-1.6, 4.4))
    for bx in (0.2, 9.0):
        ax.add_patch(FancyBboxPatch((bx, 0.2), 6.3, 3.7, boxstyle="round,pad=0,rounding_size=0.25",
                                    facecolor=SOFT_GRAY, edgecolor=GRID))
    for (x, y) in ((1.2, 3.0), (2.6, 1.6), (1.3, 1.0)):
        molecule(ax, "H2", x, y, 1.5)
    for (x, y) in ((4.3, 2.9), (5.0, 1.3)):
        molecule(ax, "Cl2", x, y, 1.15)
    ax.text(3.35, 4.2, "3 H₂ + 2 Cl₂ (before)", ha="center", fontsize=9.5)
    arrow(ax, 6.9, 2.05, 8.6, 2.05, lw=2, ms=16)
    for (x, y) in ((10.2, 3.0), (12.0, 3.1), (10.5, 1.4), (12.3, 1.2)):
        molecule(ax, "HCl", x, y, 1.15, rot=0.3)
    molecule(ax, "H2", 14.3, 2.3, 1.5)
    ax.add_patch(Circle((14.3, 2.3), 0.78, facecolor="none", edgecolor=ORANGE, lw=1.6, ls="--"))
    ax.text(14.3, 1.15, "left over", ha="center", fontsize=8.2, color=ORANGE, fontweight="bold")
    ax.text(12.15, 4.2, "4 HCl + 1 H₂ (after)", ha="center", fontsize=9.5)
    ax.text(7.75, -0.6, "H₂(g) + Cl₂(g) → 2HCl(g)", ha="center", fontsize=9.5, color=INK)
    for i, (el, lab) in enumerate((("H", "hydrogen"), ("Cl", "chlorine"))):
        atom(ax, el, 0.55 + i * 2.4, -1.25, 0.75)
        ax.text(0.95 + i * 2.4, -1.25, lab, va="center", fontsize=8, color=MUTED)
    save(fig, "h2-cl2")


def fig_limiting_bars():
    fig, ax = plt.subplots(figsize=(6.6, 2.1))
    labels = ["from 7.10 g BaCl₂", "from 5.45 g AgF"]
    vals = [5.98, 3.77]
    colors = [MUTED, ORANGE]
    ax.barh([1, 0], vals, height=0.5, color=colors, edgecolor="white", linewidth=2)
    for y, v, lab in zip([1, 0], vals, labels):
        ax.text(v + 0.08, y, f"{v:.2f} g BaF₂", va="center", fontsize=9.5, color=INK)
    ax.set_yticks([1, 0], labels, fontsize=9.5)
    ax.set_xlim(0, 8.4)
    ax.set_xlabel("grams of BaF₂ each reactant could make", fontsize=9)
    for s in ("top", "right", "left"):
        ax.spines[s].set_visible(False)
    ax.tick_params(axis="y", length=0)
    ax.grid(axis="x", color=GRID, lw=0.7)
    ax.set_axisbelow(True)
    save(fig, "limiting-bars")


def fig_yield():
    fig, ax = plt.subplots(figsize=(6.2, 2.0))
    theo, act = 3.77, 3.12
    ax.barh([1], [theo], height=0.45, color="#c9cdd6", edgecolor="white", linewidth=2)
    ax.barh([0], [act], height=0.45, color=GREEN, edgecolor="white", linewidth=2)
    ax.set_yticks([1, 0], ["theoretical yield", "actual yield"], fontsize=9.5)
    ax.text(theo + 0.06, 1, f"{theo:.2f} g (calculated)", va="center", fontsize=9)
    ax.text(act + 0.06, 0, f"{act:.2f} g (weighed in lab)", va="center", fontsize=9)
    ax.set_xlim(0, 5.6)
    ax.set_xlabel("grams of BaF₂", fontsize=9)
    for s in ("top", "right", "left"):
        ax.spines[s].set_visible(False)
    ax.tick_params(axis="y", length=0)
    ax.grid(axis="x", color=GRID, lw=0.7)
    ax.set_axisbelow(True)
    save(fig, "yield")


# ---------------------------------------------------------------- 4.5

def fig_titration_setup():
    fig, ax = canvas(5.2, 4.6, (0, 10), (0, 9.2))
    # stand
    ax.add_patch(Rectangle((0.6, 0.2), 4.2, 0.3, facecolor="#c9cdd6", edgecolor=INK, lw=1))
    ax.add_patch(Rectangle((1.0, 0.5), 0.18, 8.3, facecolor="#c9cdd6", edgecolor=INK, lw=1))
    ax.plot([1.18, 2.85], [7.4, 7.4], color=INK, lw=2.2)
    # buret
    bx, bw = 2.85, 0.42
    ax.add_patch(Rectangle((bx, 3.65), bw, 5.1, facecolor="white", edgecolor=INK, lw=1.2, zorder=3))
    ax.add_patch(Rectangle((bx, 3.65), bw, 3.35, facecolor="#cfe3f7", edgecolor="none", zorder=3))
    for i in range(16):
        yy = 4.0 + i * 0.3
        ax.plot([bx, bx + (0.18 if i % 5 else 0.3)], [yy, yy], color=INK, lw=0.7, zorder=4)
    ax.plot([bx + bw / 2, bx + bw / 2], [3.65, 2.95], color=INK, lw=1.6, zorder=4)
    ax.add_patch(Rectangle((bx - 0.25, 3.32), bw + 0.5, 0.18, facecolor=ORANGE, edgecolor=INK, lw=0.8, zorder=5))
    ax.add_patch(Circle((bx + bw / 2, 2.72), 0.07, facecolor="#cfe3f7", edgecolor=BLUE, lw=0.6, zorder=5))
    # flask
    fx = bx + bw / 2
    flask = Polygon([(fx - 0.28, 2.35), (fx + 0.28, 2.35), (fx + 0.28, 1.75), (fx + 1.35, 0.55),
                     (fx - 1.35, 0.55), (fx - 0.28, 1.75)], closed=True, facecolor="white", edgecolor=INK, lw=1.3,
                    zorder=3)
    ax.add_patch(flask)
    liquid = Polygon([(fx - 0.62, 1.38), (fx + 0.62, 1.38), (fx + 1.25, 0.66), (fx - 1.25, 0.66)], closed=True,
                     facecolor="#f8c9dc", edgecolor="none", zorder=4)
    ax.add_patch(liquid)
    labels = [
        (6.0, 7.6, "buret: holds the titrant\n(solution of KNOWN concentration)", (bx + bw + 0.05, 7.2)),
        (6.0, 5.6, "volume read here\n(final − initial = mL added)", (bx + bw + 0.02, 5.5)),
        (6.0, 3.6, "stopcock: controls the\ndrip rate", (bx + bw + 0.3, 3.42)),
        (6.0, 1.6, "flask: analyte (UNKNOWN\nconcentration) + a few\ndrops of indicator", (fx + 1.0, 1.0)),
    ]
    for tx, ty, t, (px, py) in labels:
        ax.text(tx, ty, t, fontsize=8.6, va="center", color=INK, linespacing=1.3)
        ax.plot([tx - 0.12, px], [ty, py], color=MUTED, lw=0.8)
    save(fig, "titration-setup")


def ph_curve(vb, va=50.00, ca=0.176, cb=0.250):
    na, nb = ca * va, cb * vb
    vt = (va + vb) / 1000.0
    if abs(na - nb) < 1e-9:
        return 7.0
    if na > nb:
        h = (na - nb) / 1000.0 / vt
        return -math.log10(h)
    oh = (nb - na) / 1000.0 / vt
    return 14 + math.log10(oh)


def fig_titration_curve():
    fig, ax = plt.subplots(figsize=(6.2, 3.6))
    veq = 50.00 * 0.176 / 0.250
    xs = [i * 0.02 for i in range(0, 3001)]
    ys = [ph_curve(v) for v in xs]
    ax.axhspan(8.2, 10.0, color=MAGENTA, alpha=0.18, lw=0)
    ax.text(50.5, 9.1, "phenolphthalein turns pink\n(pH 8.2–10)", fontsize=7.8, color="#b3477a", va="center",
            ha="center", linespacing=1.1)
    ax.plot(xs, ys, color=BLUE, lw=2)
    ax.axvline(veq, color=MUTED, lw=1, ls="--")
    ax.plot([veq], [7], "o", ms=7, color=ORANGE, mec="white", mew=1.5, zorder=5)
    ax.annotate("equivalence point\n35.2 mL, pH = 7", xy=(veq, 7), xytext=(40.5, 4.0), fontsize=8.6,
                arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.8), color=INK)
    ax.text(5, 2.0, "lots of HCl left,\npH stays low", fontsize=8.3, color=MUTED, linespacing=1.2)
    ax.text(41, 10.9, "extra NaOH, pH high", fontsize=8.3, color=MUTED)
    ax.set_xlim(0, 60)
    ax.set_ylim(0, 14)
    ax.set_xlabel("volume of 0.250 M NaOH added (mL)", fontsize=9)
    ax.set_ylabel("pH of the flask", fontsize=9)
    ax.set_yticks(range(0, 15, 2))
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.grid(color=GRID, lw=0.6)
    ax.set_axisbelow(True)
    save(fig, "titration-curve")


def fig_gravimetric():
    fig, ax = canvas(7.4, 2.2, (0, 16), (0, 4.4))
    steps = [
        ("1", "Weigh the\nsample", "0.4550 g mix"),
        ("2", "Dissolve\nin water", "MgSO₄(aq)"),
        ("3", "Add excess\nBa(NO₃)₂", "BaSO₄(s) forms"),
        ("4", "Filter, wash,\ndry", "keep the solid"),
        ("5", "Weigh the\nprecipitate", "0.6168 g BaSO₄"),
    ]
    for i, (n, t, sub) in enumerate(steps):
        x = 1.6 + i * 3.2
        rbox(ax, x, 2.6, 2.55, 1.45, t, fs=8.8, fc=SOFT_BLUE if i not in (0, 4) else SOFT_GREEN,
             ec=BLUE if i not in (0, 4) else GREEN)
        ax.add_patch(Circle((x - 1.2, 3.35), 0.26, facecolor=INK, edgecolor="white", lw=1, zorder=6))
        ax.text(x - 1.2, 3.35, n, ha="center", va="center", color="white", fontsize=8, fontweight="bold", zorder=7)
        ax.text(x, 1.3, sub, ha="center", fontsize=8.3, color=MUTED)
        if i < len(steps) - 1:
            arrow(ax, x + 1.38, 2.6, x + 1.82, 2.6, ms=10)
    save(fig, "gravimetric")


def fig_combustion():
    fig, ax = canvas(7.4, 2.9, (0, 16), (0, 6.0))
    ax.add_patch(FancyBboxPatch((2.2, 2.0), 5.0, 1.4, boxstyle="round,pad=0,rounding_size=0.3", facecolor="#fde3d6",
                                edgecolor=ORANGE, lw=1.3))
    ax.text(4.7, 3.85, "furnace (sample burns)", ha="center", fontsize=8.6, color=ORANGE)
    ax.add_patch(Rectangle((3.9, 2.35), 1.4, 0.35, facecolor="#c9cdd6", edgecolor=INK, lw=0.8))
    ax.text(4.6, 1.6, "sample (C and H)", ha="center", fontsize=8.4, color=INK)
    arrow(ax, 0.2, 2.7, 2.15, 2.7, color=BLUE, lw=1.8)
    ax.text(1.1, 3.05, "O₂ in", ha="center", fontsize=8.6, color=BLUE)
    ax.plot([7.2, 8.2], [2.7, 2.7], color=INK, lw=1.8)
    ax.add_patch(Rectangle((8.2, 1.8), 2.2, 1.8, facecolor="#e6f0fb", edgecolor=BLUE, lw=1.3))
    ax.text(9.3, 2.7, "H₂O\ntrap", ha="center", va="center", fontsize=9, color=INK, fontweight="bold")
    ax.text(9.3, 4.45, "absorbs H₂O\n(weigh before\nand after)", ha="center", va="center", fontsize=7.8,
            color=MUTED, linespacing=1.2)
    ax.plot([10.4, 11.4], [2.7, 2.7], color=INK, lw=1.8)
    ax.add_patch(Rectangle((11.4, 1.8), 2.2, 1.8, facecolor="#eef7ee", edgecolor=GREEN, lw=1.3))
    ax.text(12.5, 2.7, "CO₂\ntrap", ha="center", va="center", fontsize=9, color=INK, fontweight="bold")
    ax.text(12.5, 4.45, "absorbs CO₂\n(weigh before\nand after)", ha="center", va="center", fontsize=7.8,
            color=MUTED, linespacing=1.2)
    arrow(ax, 13.6, 2.7, 15.4, 2.7, color=MUTED, lw=1.5)
    ax.text(14.5, 3.05, "out", ha="center", fontsize=8.4, color=MUTED)
    save(fig, "combustion")


def fig_combustion_math():
    fig, ax = canvas(7.4, 2.9, (0, 16), (0, 6.2))
    rbox(ax, 2.0, 4.9, 3.2, 1.0, "0.00394 g CO₂", fs=9)
    rbox(ax, 6.6, 4.9, 3.2, 1.0, "mol CO₂", fs=9)
    rbox(ax, 11.2, 4.9, 3.6, 1.0, "8.95×10⁻⁵ mol C", fs=9, fc=INK, ec=INK, tc="white", weight="bold")
    rbox(ax, 2.0, 1.6, 3.2, 1.0, "0.00161 g H₂O", fs=9)
    rbox(ax, 6.6, 1.6, 3.2, 1.0, "mol H₂O", fs=9)
    rbox(ax, 11.2, 1.6, 3.6, 1.0, "1.79×10⁻⁴ mol H", fs=9, fc=INK, ec=INK, tc="white", weight="bold")
    arrow(ax, 3.7, 4.9, 4.9, 4.9); ax.text(4.3, 5.6, "÷ 44.01", ha="center", fontsize=8.2, color=BLUE)
    arrow(ax, 8.3, 4.9, 9.5, 4.9); ax.text(8.9, 5.6, "× 1 C/CO₂", ha="center", fontsize=8.2, color=ORANGE)
    arrow(ax, 3.7, 1.6, 4.9, 1.6); ax.text(4.3, 2.3, "÷ 18.02", ha="center", fontsize=8.2, color=BLUE)
    arrow(ax, 8.3, 1.6, 9.5, 1.6); ax.text(8.9, 2.3, "× 2 H/H₂O", ha="center", fontsize=8.2, color=ORANGE)
    arrow(ax, 12.9, 4.6, 13.9, 3.6, color=MUTED); arrow(ax, 12.9, 1.9, 13.9, 2.9, color=MUTED)
    rbox(ax, 14.9, 3.25, 1.9, 1.5, "H : C\n= 2 : 1\n→ CH₂", fs=9, fc=SOFT_GREEN, ec=GREEN, weight="bold")
    save(fig, "combustion-math")


# ---------------------------------------------------------------- added figures

def panel(ax, x0, y0, w, h):
    ax.add_patch(FancyBboxPatch((x0, y0), w, h, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor="#ffffff", edgecolor=GRID, lw=1))


def fig_phys_chem():
    fig, ax = canvas(7.4, 3.0, (0, 16.4), (-0.9, 5.6))
    ax.text(3.95, 5.15, "Physical change: ice melting", ha="center", fontsize=10, fontweight="bold")
    ax.text(12.45, 5.15, "Chemical change: hydrogen burning", ha="center", fontsize=10, fontweight="bold")
    ax.plot([8.2, 8.2], [-0.6, 5.4], color=GRID, lw=1)
    panel(ax, 0.1, 0.5, 3.1, 4.0)
    panel(ax, 4.7, 0.5, 3.1, 4.0)
    for i in range(3):
        for j in range(3):
            molecule(ax, "H2O", 0.7 + i * 0.95, 1.3 + j * 1.15, 0.8)
    for (x, y, r) in ((5.3, 3.7, 0.4), (6.6, 3.4, -0.6), (5.6, 2.4, 1.1), (7.1, 2.1, 0.2), (5.2, 1.2, -0.3),
                      (6.4, 1.1, 0.8), (6.2, 4.0, 2.0), (7.2, 3.1, 1.5), (5.9, 1.8, -1.2)):
        molecule(ax, "H2O", x, y, 0.95, rot=r)
    arrow(ax, 3.4, 2.5, 4.5, 2.5, lw=1.8, ms=14)
    ax.text(1.65, 0.1, "H₂O(s)", ha="center", fontsize=9)
    ax.text(6.25, 0.1, "H₂O(l)", ha="center", fontsize=9)
    ax.text(3.95, -0.55, "same molecules, just moved apart", ha="center", fontsize=8.6, color=MUTED)
    panel(ax, 8.6, 0.5, 3.1, 4.0)
    panel(ax, 13.2, 0.5, 3.1, 4.0)
    for (x, y) in ((9.3, 3.8), (11.0, 3.8), (9.3, 1.2), (11.0, 1.2)):
        molecule(ax, "H2", x, y, 1.3)
    for (x, y) in ((10.15, 2.95), (10.15, 2.05)):
        molecule(ax, "O2", x, y, 1.1)
    for (x, y) in ((14.0, 3.4), (15.4, 3.0), (14.2, 1.5), (15.5, 1.4)):
        ax.add_patch(Circle((x, y), 0.55, facecolor=SOFT_GREEN, edgecolor="none", zorder=1))
        molecule(ax, "H2O", x, y, 1.25)
    arrow(ax, 11.9, 2.5, 13.0, 2.5, lw=1.8, ms=14)
    ax.text(10.15, 0.1, "4 H₂ + 2 O₂", ha="center", fontsize=9)
    ax.text(14.75, 0.1, "4 H₂O (new substance)", ha="center", fontsize=9)
    ax.text(12.45, -0.55, "bonds break and new molecules form", ha="center", fontsize=8.6, color=MUTED)
    save(fig, "phys-chem")


def fig_strong_weak():
    fig, ax = canvas(7.2, 3.1, (0, 15.4), (-1.3, 5.5))
    beaker(ax, 0.6, 0, 5.0, 4.6, label="HCl(aq): strong acid")
    beaker(ax, 8.6, 0, 5.0, 4.6, label="HF(aq): weak acid")
    spots = [(1.3, 3.1), (2.4, 3.2), (3.5, 3.0), (4.8, 3.2), (1.5, 1.9), (2.7, 2.0), (3.9, 1.8), (4.9, 2.0),
             (1.3, 0.7), (2.4, 0.8), (3.6, 0.6), (4.8, 0.8)]
    for k, (x, y) in enumerate(spots):
        if k % 2 == 0:
            ion(ax, "H₃O⁺", x, y, RED, r=0.42, fs=6.5)
        else:
            ion(ax, "Cl⁻", x, y, "#3fbf4f", r=0.34, fs=6.5)
    for (x, y, r) in ((9.4, 3.2, 0.3), (10.7, 3.4, -0.5), (12.1, 3.1, 1.0), (13.0, 2.1, 0.4), (9.6, 1.9, 2.0),
                      (11.0, 2.2, -1.1), (9.5, 0.7, 0.6), (12.8, 0.8, -0.2), (10.4, 0.6, 1.4)):
        molecule(ax, "HF", x, y, 1.3, rot=r)
    ion(ax, "H₃O⁺", 11.9, 1.6, RED, r=0.42, fs=6.5)
    ion(ax, "F⁻", 11.6, 0.55, "#6fae2a", r=0.32, fs=6.5)
    ax.text(3.1, -1.05, "every HCl split into ions", ha="center", fontsize=8.6, color=MUTED)
    ax.text(11.1, -1.05, "most HF stays as molecules", ha="center", fontsize=8.6, color=MUTED)
    for i, (el, lab) in enumerate((("H", "hydrogen"), ("F", "fluorine"))):
        atom(ax, el, 14.0, 3.9 - i * 0.7, 0.75)
        ax.text(14.35, 3.9 - i * 0.7, lab, va="center", fontsize=8, color=MUTED)
    save(fig, "strong-weak")


def fig_conjugate():
    fig, ax = canvas(6.6, 2.4, (0, 14), (-0.2, 5.0))
    xs = [1.6, 4.6, 8.9, 12.2]
    sp = ["HF", "H₂O", "F⁻", "H₃O⁺"]
    roles = ["acid", "base", "conjugate\nbase", "conjugate\nacid"]
    for x, t, r in zip(xs, sp, roles):
        ax.text(x, 2.5, t, ha="center", va="center", fontsize=17)
        ax.text(x, 1.45, r, ha="center", va="top", fontsize=9, color=MUTED, linespacing=1.15)
    ax.text(3.1, 2.5, "+", ha="center", va="center", fontsize=17)
    ax.text(10.55, 2.5, "+", ha="center", va="center", fontsize=17)
    ax.text(6.75, 2.5, "⇌", ha="center", va="center", fontsize=20)
    ax.plot([xs[0], xs[0], xs[2], xs[2]], [3.0, 3.9, 3.9, 3.0], color=INK, lw=1.1)
    ax.text(5.25, 4.25, "pair 1: HF loses one H⁺ to become F⁻", ha="center", fontsize=9,
            color=ORANGE, fontweight="bold")
    ax.plot([xs[1], xs[1], xs[3], xs[3]], [0.65, 0.15, 0.15, 0.65], color=INK, lw=1.1)
    ax.text(8.4, -0.15, "pair 2: H₂O gains one H⁺ to become H₃O⁺", ha="center", va="top", fontsize=9,
            color=BLUE, fontweight="bold")
    save(fig, "conjugate")


def fig_zn_cu():
    fig, ax = canvas(6.8, 2.9, (0, 14), (-0.4, 5.6))
    ax.add_patch(Circle((2.2, 3.6), 0.75, facecolor="#8f9bb3", edgecolor=INK, lw=1))
    ax.text(2.2, 3.6, "Zn", ha="center", va="center", fontsize=11, color="white")
    ax.add_patch(Circle((8.6, 3.6), 0.6, facecolor="#2f8fd8", edgecolor=INK, lw=1))
    ax.text(8.6, 3.6, "Cu²⁺", ha="center", va="center", fontsize=10, color="white")
    ax.add_patch(FancyArrowPatch((3.0, 4.1), (7.9, 4.1), connectionstyle="arc3,rad=-0.35", arrowstyle="-|>",
                                 mutation_scale=16, color=INK, lw=1.6))
    for dx in (-0.35, 0.35):
        ax.add_patch(Circle((5.45 + dx, 5.05), 0.24, facecolor=YELLOW, edgecolor=INK, lw=0.8, zorder=4))
        ax.text(5.45 + dx, 5.05, "e⁻", ha="center", va="center", fontsize=8, zorder=5)
    ax.text(2.2, 2.4, "loses 2 e⁻\n(oxidized)", ha="center", va="top", fontsize=9, linespacing=1.2, color=ORANGE)
    ax.text(8.6, 2.4, "gains 2 e⁻\n(reduced)", ha="center", va="top", fontsize=9, linespacing=1.2, color=BLUE)
    ax.text(10.4, 4.35, "Zn → Zn²⁺ + 2e⁻", fontsize=9.5)
    ax.text(10.4, 3.45, "Cu²⁺ + 2e⁻ → Cu", fontsize=9.5)
    ax.text(10.4, 2.4, "Zn: 0 → +2", fontsize=9, color=MUTED)
    ax.text(10.4, 1.75, "Cu: +2 → 0", fontsize=9, color=MUTED)
    ax.text(6.9, 0.0, "Zn(s) + Cu²⁺(aq) → Zn²⁺(aq) + Cu(s)", ha="center", fontsize=10)
    save(fig, "zn-cu")


ALL = [fig_anatomy, fig_methane_particles, fig_ionic_beakers, fig_reaction_types, fig_precip_flow,
       fig_neutralization, fig_oxnum_line, fig_mole_map, fig_mole_ratio, fig_sandwich, fig_h2_cl2,
       fig_limiting_bars, fig_yield, fig_titration_setup, fig_titration_curve, fig_gravimetric, fig_combustion,
       fig_combustion_math, fig_phys_chem, fig_strong_weak, fig_conjugate, fig_zn_cu]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
