"""Draws every figure for the Chapter 14 notes as SVG (run: python3 make_figures.py)."""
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
    "P": ("#f08a24", 0.34),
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
    "H3O": [("O", 0, 0), ("H", 0, 0.38), ("H", -0.34, -0.22), ("H", 0.34, -0.22)],
    "OH": [("O", 0.08, 0), ("H", -0.32, 0.08)],
    "NH3": [("N", 0, 0.04), ("H", -0.34, -0.20), ("H", 0.34, -0.20), ("H", 0, 0.40)],
}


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
    for el, dx, dy in order[::-1] if name in ("CH4", "H2O", "HCl", "H3O", "OH", "NH3") else parts:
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




def panel(ax, x0, y0, w, h, fc="#ffffff", ec=GRID):
    ax.add_patch(FancyBboxPatch((x0, y0), w, h, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=fc, edgecolor=ec, lw=1))


def plot_style(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.grid(color=GRID, lw=0.6)
    ax.set_axisbelow(True)


KW = 1.0e-14


def solve_h(g):
    """Bisection on log[H3O+] for a charge balance g(h) that increases with h."""
    lo, hi = -15.0, 1.0
    for _ in range(80):
        mid = (lo + hi) / 2
        if g(10 ** mid) > 0:
            hi = mid
        else:
            lo = mid
    return 10 ** ((lo + hi) / 2)


def ph_acid_titration(vb, ca=0.100, va=25.00, cb=0.100, ka=None):
    ct = ca * va / (va + vb)
    na = cb * vb / (va + vb)

    def g(h):
        a = ct if ka is None else ct * ka / (ka + h)
        return h + na - a - KW / h
    return -math.log10(solve_h(g))


def ph_base_titration(va_add, cb=0.100, vb=25.00, ca=0.100, ka_bh=5.6e-10):
    bt = cb * vb / (vb + va_add)
    cl = ca * va_add / (vb + va_add)

    def g(h):
        return h + bt * h / (h + ka_bh) - cl - KW / h
    return -math.log10(solve_h(g))


# ---------------------------------------------------------------- 14.1

def fig_definitions():
    fig, ax = canvas(7.0, 3.3, (0, 14), (0, 6.6))
    ax.add_patch(FancyBboxPatch((0.2, 0.2), 13.6, 6.2, boxstyle="round,pad=0,rounding_size=0.5",
                                facecolor=SOFT_GRAY, edgecolor=VIOLET, lw=1.4))
    ax.add_patch(FancyBboxPatch((0.7, 0.7), 9.2, 4.6, boxstyle="round,pad=0,rounding_size=0.45",
                                facecolor=SOFT_BLUE, edgecolor=BLUE, lw=1.4))
    ax.add_patch(FancyBboxPatch((1.1, 1.2), 4.5, 2.9, boxstyle="round,pad=0,rounding_size=0.4",
                                facecolor=SOFT_ORANGE, edgecolor=ORANGE, lw=1.4))
    ax.text(3.35, 3.55, "Arrhenius", ha="center", fontsize=11, fontweight="bold", color=ORANGE)
    ax.text(3.35, 2.45, "acid: makes H⁺ in water\nbase: makes OH⁻ in water", ha="center", va="center", fontsize=8.6,
            linespacing=1.35)
    ax.text(3.35, 1.5, "HCl, NaOH", ha="center", fontsize=8.4, color=MUTED, fontstyle="italic")
    ax.text(7.75, 4.75, "Brønsted–Lowry", ha="center", fontsize=11, fontweight="bold", color=BLUE)
    ax.text(7.75, 3.35, "acid: H⁺ donor\nbase: H⁺ acceptor", ha="center", va="center", fontsize=8.6,
            linespacing=1.35)
    ax.text(7.75, 2.05, "adds NH₃ and\nreactions with no water", ha="center", va="center", fontsize=8.4,
            color=MUTED, fontstyle="italic", linespacing=1.25)
    ax.text(11.7, 5.75, "Lewis", ha="center", fontsize=11, fontweight="bold", color=VIOLET)
    ax.text(11.7, 3.7, "acid: e⁻ pair\nacceptor\n\nbase: e⁻ pair\ndonor", ha="center", va="center", fontsize=8.6,
            linespacing=1.35)
    ax.text(11.7, 1.4, "widest one\n(Chapter 15)", ha="center", va="center", fontsize=8.4, color=MUTED,
            fontstyle="italic", linespacing=1.25)
    save(fig, "definitions")


def species_row(ax, y, items, fs=16):
    """items: (x, text, label, color). Draws formulas with role labels under them."""
    for x, t, lab, c in items:
        ax.text(x, y, t, ha="center", va="center", fontsize=fs, color=c)
        if lab:
            ax.text(x, y - 0.75, lab, ha="center", va="top", fontsize=8.6, color=c if c != INK else MUTED,
                    linespacing=1.15)


def fig_water_both():
    fig, ax = canvas(6.8, 3.4, (0, 14), (-0.6, 6.4))
    ax.text(0.1, 5.85, "water as a base", fontsize=10, fontweight="bold", color=BLUE)
    species_row(ax, 4.6, [(1.6, "HCl", "acid", INK), (3.1, "+", "", INK), (4.6, "H₂O", "base", BLUE),
                          (6.9, "→", "", INK), (9.0, "H₃O⁺", "conjugate\nacid", BLUE), (10.6, "+", "", INK),
                          (12.0, "Cl⁻", "conjugate\nbase", INK)])
    ax.text(0.1, 2.35, "water as an acid", fontsize=10, fontweight="bold", color=ORANGE)
    species_row(ax, 1.1, [(1.6, "NH₃", "base", INK), (3.1, "+", "", INK), (4.6, "H₂O", "acid", ORANGE),
                          (6.9, "⇌", "", INK), (9.0, "NH₄⁺", "conjugate\nacid", INK), (10.6, "+", "", INK),
                          (12.0, "OH⁻", "conjugate\nbase", ORANGE)])
    ax.plot([4.6, 4.6, 9.0, 9.0], [5.15, 5.55, 5.55, 5.15], color=BLUE, lw=1.1)
    ax.text(6.8, 5.65, "gains one H⁺", ha="center", va="bottom", fontsize=8.4, color=BLUE)
    ax.plot([4.6, 4.6, 12.0, 12.0], [1.65, 2.05, 2.05, 1.65], color=ORANGE, lw=1.1)
    ax.text(8.3, 2.15, "loses one H⁺", ha="center", va="bottom", fontsize=8.4, color=ORANGE)
    save(fig, "water-both-ways")


def fig_autoionization():
    fig, ax = canvas(6.6, 2.4, (0, 14), (-0.9, 4.2))
    molecule(ax, "H2O", 1.4, 1.9, 1.6)
    ax.text(2.75, 1.9, "+", fontsize=16, ha="center", va="center")
    molecule(ax, "H2O", 4.1, 1.9, 1.6)
    ax.text(6.4, 1.9, "⇌", fontsize=20, ha="center", va="center")
    molecule(ax, "H3O", 8.6, 1.85, 1.6)
    ax.text(9.45, 2.65, "+", fontsize=12, color=RED, fontweight="bold")
    ax.text(10.4, 1.9, "+", fontsize=16, ha="center", va="center")
    molecule(ax, "OH", 12.2, 1.9, 1.6)
    ax.text(12.85, 2.55, "−", fontsize=13, color=BLUE, fontweight="bold")
    ax.add_patch(FancyArrowPatch((1.95, 1.45), (3.55, 1.6), connectionstyle="arc3,rad=0.55", arrowstyle="-|>",
                                 mutation_scale=11, color=ORANGE, lw=1.3, zorder=6))
    ax.text(2.75, 0.55, "H⁺ moves", ha="center", fontsize=8.4, color=ORANGE)
    for x, t in ((1.4, "acid"), (4.1, "base"), (8.6, "hydronium"), (12.2, "hydroxide")):
        ax.text(x, -0.55, t, ha="center", fontsize=8.8, color=MUTED)
    ax.text(7.0, 3.85, "only about 2 in every billion water molecules do this at 25 °C", ha="center", fontsize=8.6,
            color=MUTED, fontstyle="italic")
    save(fig, "autoionization")


# ---------------------------------------------------------------- 14.2

def fig_ph_scale():
    fig, ax = plt.subplots(figsize=(7.2, 3.1))
    ax.set_xlim(-1.6, 14.6)
    ax.set_ylim(-3.1, 3.75)
    ax.axis("off")
    cmap = matplotlib.colors.LinearSegmentedColormap.from_list(
        "ph", ["#d7263d", "#f47230", "#f2a600", "#9ccc3c", "#2fa84f", "#1fa6a0", "#257de0", "#3b4cc0", "#6a4ce2"])
    import numpy as np
    grad = np.linspace(0, 1, 400).reshape(1, -1)
    ax.imshow(grad, extent=(0, 14, 0, 0.9), aspect="auto", cmap=cmap, zorder=1)
    ax.add_patch(Rectangle((0, 0), 14, 0.9, fill=False, edgecolor=INK, lw=0.9, zorder=2))
    for v in range(15):
        ax.plot([v, v], [0, -0.18], color=INK, lw=0.8)
        ax.text(v, -0.5, str(v), ha="center", va="center", fontsize=8.6)
    ax.text(-0.75, -0.5, "pH", ha="right", va="center", fontsize=8.6, fontweight="bold")
    ax.text(-0.75, -1.25, "pOH", ha="right", va="center", fontsize=8.6, fontweight="bold", color=MUTED)
    for v in range(15):
        ax.text(v, -1.25, str(14 - v), ha="center", va="center", fontsize=8.2, color=MUTED)
    for v in (0, 2, 4, 6, 7, 8, 10, 12, 14):
        ax.text(v, -2.05, f"10⁻{v}" if v else "1", ha="center", va="center", fontsize=8.0, color=MUTED)
    ax.text(7, -2.75, "[H₃O⁺] in M", ha="center", va="center", fontsize=8.4, color=MUTED)
    ax.text(3.0, 0.45, "acidic", ha="center", va="center", fontsize=9, color="white", fontweight="bold", zorder=3)
    ax.text(7.0, 0.45, "neutral", ha="center", va="center", fontsize=9, color="white", fontweight="bold", zorder=3)
    ax.text(11.0, 0.45, "basic", ha="center", va="center", fontsize=9, color="white", fontweight="bold", zorder=3)
    # (pH, label, label x, row): labels sit in two rows and slanted leaders keep every line clear of the labels below it.
    stuff = [(0.0, "1 M HCl", 0.0, 1), (1.5, "stomach acid", 1.2, 2), (2.3, "lemon juice", 2.5, 3), (2.9, "vinegar", 3.0, 1),
             (5.0, "black coffee", 5.0, 1), (6.6, "milk", 6.45, 1), (7.0, "pure water", 6.8, 2), (7.4, "blood", 7.5, 1),
             (8.1, "seawater", 8.5, 2), (8.3, "baking soda", 9.4, 1), (11.6, "ammonia cleaner", 11.4, 2),
             (12.6, "bleach", 12.65, 1), (14.0, "1 M NaOH", 13.9, 1)]
    rows = {1: 1.45, 2: 2.3, 3: 3.15}
    for v, lab, lx, row in stuff:
        lv = rows[row]
        ax.plot([v, lx], [0.9, lv - 0.12], color=MUTED, lw=0.6, zorder=0)
        ax.plot([v], [0.9], "o", ms=3, color=INK, zorder=3)
        ax.text(lx, lv, lab, ha="center", va="bottom", fontsize=7.8, color=INK)
    save(fig, "ph-scale")


def fig_ph_map():
    fig, ax = canvas(6.4, 3.3, (0, 13), (0, 6.6))
    rbox(ax, 2.2, 5.0, 3.0, 1.1, "[H₃O⁺]", fs=13, fc=SOFT_ORANGE, ec=ORANGE)
    rbox(ax, 10.8, 5.0, 3.0, 1.1, "pH", fs=13, fc=SOFT_ORANGE, ec=ORANGE)
    rbox(ax, 2.2, 1.5, 3.0, 1.1, "[OH⁻]", fs=13, fc=SOFT_BLUE, ec=BLUE)
    rbox(ax, 10.8, 1.5, 3.0, 1.1, "pOH", fs=13, fc=SOFT_BLUE, ec=BLUE)
    arrow(ax, 3.9, 5.25, 9.1, 5.25)
    arrow(ax, 9.1, 4.75, 3.9, 4.75)
    ax.text(6.5, 5.55, "pH = −log[H₃O⁺]", ha="center", va="bottom", fontsize=9.2)
    ax.text(6.5, 4.45, "[H₃O⁺] = 10⁻ᵖᴴ", ha="center", va="top", fontsize=9.2)
    arrow(ax, 3.9, 1.75, 9.1, 1.75)
    arrow(ax, 9.1, 1.25, 3.9, 1.25)
    ax.text(6.5, 2.05, "pOH = −log[OH⁻]", ha="center", va="bottom", fontsize=9.2)
    ax.text(6.5, 0.95, "[OH⁻] = 10⁻ᵖᴼᴴ", ha="center", va="top", fontsize=9.2)
    arrow(ax, 2.2, 4.3, 2.2, 2.2, style="<|-|>")
    ax.text(2.5, 3.25, "[H₃O⁺][OH⁻] = 1.0 × 10⁻¹⁴", ha="left", va="center", fontsize=8.8, color=VIOLET)
    arrow(ax, 10.8, 4.3, 10.8, 2.2, style="<|-|>")
    ax.text(10.5, 3.25, "pH + pOH = 14", ha="right", va="center", fontsize=8.8, color=VIOLET)
    save(fig, "ph-map")


# ---------------------------------------------------------------- 14.3

def fig_strength_ladder():
    fig, ax = canvas(7.0, 4.6, (0, 14), (-0.6, 9.4))
    acids = [("HCl", "strong"), ("HSO₄⁻", "1.92"), ("HF", "3.17"), ("HNO₂", "3.34"), ("CH₃COOH", "4.74"),
             ("H₂CO₃", "6.37"), ("NH₄⁺", "9.25"), ("HCO₃⁻", "10.33"), ("H₂O", "14.00")]
    bases = [("Cl⁻", "none"), ("SO₄²⁻", "12.08"), ("F⁻", "10.83"), ("NO₂⁻", "10.66"), ("CH₃COO⁻", "9.26"),
             ("HCO₃⁻", "7.63"), ("NH₃", "4.75"), ("CO₃²⁻", "3.67"), ("OH⁻", "strong")]
    ax.text(3.6, 8.95, "acid", ha="center", fontsize=9.5, fontweight="bold")
    ax.text(5.6, 8.95, "pKₐ", ha="center", fontsize=9.5, fontweight="bold")
    ax.text(8.4, 8.95, "conjugate base", ha="center", fontsize=9.5, fontweight="bold")
    ax.text(10.6, 8.95, "pKb", ha="center", fontsize=9.5, fontweight="bold")
    for i, ((a, pa), (b, pb)) in enumerate(zip(acids, bases)):
        y = 8.1 - i * 0.92
        if i % 2 == 0:
            ax.add_patch(Rectangle((2.3, y - 0.42), 9.4, 0.84, facecolor=SOFT_GRAY, edgecolor="none", zorder=0))
        ax.text(3.6, y, a, ha="center", va="center", fontsize=10)
        ax.text(5.6, y, pa, ha="center", va="center", fontsize=9, color=MUTED)
        ax.text(7.0, y, "⇌", ha="center", va="center", fontsize=11, color=MUTED)
        ax.text(8.4, y, b, ha="center", va="center", fontsize=10)
        ax.text(10.6, y, pb, ha="center", va="center", fontsize=9, color=MUTED)
    arrow(ax, 1.3, 0.2, 1.3, 8.4, color=ORANGE, lw=3.0, ms=18)
    ax.text(0.65, 4.3, "stronger acid", rotation=90, ha="center", va="center", fontsize=9.5, color=ORANGE,
            fontweight="bold")
    arrow(ax, 12.7, 8.4, 12.7, 0.2, color=BLUE, lw=3.0, ms=18)
    ax.text(13.35, 4.3, "stronger base", rotation=270, ha="center", va="center", fontsize=9.5, color=BLUE,
            fontweight="bold")
    save(fig, "strength-ladder")


def fig_percent_ionization():
    import numpy as np
    ka = 1.8e-5
    cs = np.logspace(-3, 0, 200)
    pct = [((-ka + math.sqrt(ka * ka + 4 * ka * c)) / 2) / c * 100 for c in cs]
    fig, ax = plt.subplots(figsize=(6.0, 3.2))
    ax.plot(cs, pct, color=BLUE, lw=2)
    for c in (1.0, 0.10, 0.010):
        p = ((-ka + math.sqrt(ka * ka + 4 * ka * c)) / 2) / c * 100
        ax.plot([c], [p], "o", ms=6, color=ORANGE, mec="white", mew=1.2, zorder=5)
        off = {1.0: (-40, 16), 0.10: (6, 12), 0.010: (8, 6)}[c]
        ax.annotate(f"{c:.3g} M: {p:.2g}%", xy=(c, p), xytext=off, textcoords="offset points", fontsize=8.5)
    ax.set_xscale("log")
    ax.set_xlim(1e-3, 1.3)
    ax.set_ylim(0, 14)
    ax.set_xlabel("starting concentration of acetic acid (M)", fontsize=9)
    ax.set_ylabel("percent ionization (%)", fontsize=9)
    ax.text(0.0016, 2.0, "more dilute → bigger\nfraction ionized", fontsize=8.5, color=MUTED, linespacing=1.2)
    plot_style(ax)
    save(fig, "percent-ionization")


def bond(ax, x0, y0, x1, y1, double=False, color=INK, lw=1.4, off=0.09):
    if double:
        dx, dy = x1 - x0, y1 - y0
        n = math.hypot(dx, dy)
        px, py = -dy / n * off, dx / n * off
        ax.plot([x0 + px, x1 + px], [y0 + py, y1 + py], color=color, lw=lw)
        ax.plot([x0 - px, x1 - px], [y0 - py, y1 - py], color=color, lw=lw)
    else:
        ax.plot([x0, x1], [y0, y1], color=color, lw=lw)


def carboxyl(ax, x, y, top="O", top_double=True, right="O", right_h=False, charge_top=False, charge_right=False,
             right_double=False):
    """R-C(=O)-O skeleton at carbon position (x, y)."""
    ax.text(x - 1.3, y, "R", ha="center", va="center", fontsize=13, color=VIOLET)
    bond(ax, x - 1.0, y, x - 0.22, y)
    ax.text(x, y, "C", ha="center", va="center", fontsize=13)
    bond(ax, x, y + 0.3, x, y + 1.05, double=top_double)
    ax.text(x, y + 1.35, top, ha="center", va="center", fontsize=13, color=RED)
    bond(ax, x + 0.22, y, x + 0.95, y, double=right_double)
    ax.text(x + 1.2, y, right, ha="center", va="center", fontsize=13, color=RED)
    if charge_top:
        ax.text(x + 0.35, y + 1.6, "−", fontsize=12, color=RED, fontweight="bold")
    if charge_right:
        ax.text(x + 1.45, y + 0.25, "−", fontsize=12, color=RED, fontweight="bold")
    if right_h:
        bond(ax, x + 1.45, y, x + 2.05, y)
        ax.text(x + 2.3, y, "H", ha="center", va="center", fontsize=13, color=ORANGE, fontweight="bold")


def fig_carboxylic():
    fig, ax = canvas(7.2, 2.6, (0, 15.5), (-1.1, 4.3))
    carboxyl(ax, 2.0, 1.4, right_h=True)
    ax.text(2.6, -0.6, "carboxylic acid\n(the H on O is the acidic one)", ha="center", va="center", fontsize=8.5,
            color=MUTED, linespacing=1.2)
    arrow(ax, 5.2, 1.4, 6.6, 1.4, lw=1.6)
    ax.text(5.9, 1.85, "− H⁺", ha="center", fontsize=9.5, color=ORANGE)
    carboxyl(ax, 8.6, 1.4, charge_right=True)
    arrow(ax, 10.35, 1.4, 11.15, 1.4, lw=1.4, style="<|-|>", ms=10)
    carboxyl(ax, 13.2, 1.4, top_double=False, charge_top=True, right_double=True)
    ax.text(11.2, -0.6, "carboxylate ion: the − charge is shared\nby both O atoms (resonance)",
            ha="center", va="center", fontsize=8.5, color=MUTED)
    save(fig, "carboxylic")


# ---------------------------------------------------------------- 14.4

def fig_salt_grid():
    fig, ax = canvas(7.0, 3.6, (0, 14), (0, 7.4))
    ax.text(8.6, 7.0, "anion comes from a ...", ha="center", fontsize=9.5, color=MUTED, fontstyle="italic")
    ax.text(0.9, 3.0, "cation comes from a ...", rotation=90, ha="center", va="center", fontsize=9.5,
            color=MUTED, fontstyle="italic")
    rbox(ax, 5.9, 6.2, 4.9, 0.8, "strong acid  (Cl⁻, NO₃⁻)", fc=SOFT_GRAY, ec=GRID, fs=9)
    rbox(ax, 11.3, 6.2, 4.9, 0.8, "weak acid  (F⁻, CH₃COO⁻)", fc=SOFT_GRAY, ec=GRID, fs=9)
    rbox(ax, 2.3, 4.4, 2.1, 1.9, "strong\nbase\n(Na⁺, K⁺)", fc=SOFT_GRAY, ec=GRID, fs=8.6)
    rbox(ax, 2.3, 1.6, 2.1, 1.9, "weak\nbase\n(NH₄⁺)", fc=SOFT_GRAY, ec=GRID, fs=8.6)
    cells = [(5.9, 4.4, "NEUTRAL\nNaCl, KNO₃", SOFT_GREEN, GREEN),
             (11.3, 4.4, "BASIC\nNaF, CH₃COONa\n(anion grabs H⁺ from water)", SOFT_BLUE, BLUE),
             (5.9, 1.6, "ACIDIC\nNH₄Cl\n(cation gives H⁺ to water)", SOFT_ORANGE, ORANGE),
             (11.3, 1.6, "DEPENDS\nNH₄F: compare Kₐ and Kb\n(bigger one wins)", "#f0ecfc", VIOLET)]
    for x, y, t, fc, ec in cells:
        rbox(ax, x, y, 4.9, 2.2, t, fc=fc, ec=ec, fs=9)
    save(fig, "salt-grid")


# ---------------------------------------------------------------- 14.5

def fig_polyprotic():
    fig, ax = canvas(7.2, 2.1, (0, 15.4), (0.4, 4.6))
    sp = ["H₃PO₄", "H₂PO₄⁻", "HPO₄²⁻", "PO₄³⁻"]
    kas = ["Kₐ₁ = 7.5 × 10⁻³", "Kₐ₂ = 6.2 × 10⁻⁸", "Kₐ₃ = 4.2 × 10⁻¹³"]
    xs = [1.5, 5.6, 9.7, 13.8]
    cols = [RED, ORANGE, YELLOW, GREEN]
    for x, t, c in zip(xs, sp, cols):
        rbox(ax, x, 3.7, 2.6, 1.0, t, fs=12, fc="#ffffff", ec=c, lw=1.6)
    for i in range(3):
        arrow(ax, xs[i] + 1.45, 3.7, xs[i + 1] - 1.45, 3.7, lw=1.5)
        ax.text((xs[i] + xs[i + 1]) / 2, 4.15, "− H⁺", ha="center", fontsize=9, color=MUTED)
        ax.text((xs[i] + xs[i + 1]) / 2, 2.85, kas[i], ha="center", va="top", fontsize=8.6)
    ax.text(7.7, 1.2, "each Kₐ is about 100,000 times smaller than the one before,\nso every H⁺ is harder to pull off than the last",
            ha="center", va="center", fontsize=8.8, color=MUTED, fontstyle="italic", linespacing=1.3)
    save(fig, "polyprotic")


# ---------------------------------------------------------------- 14.6

def fig_buffer_action():
    fig, ax = canvas(7.4, 3.2, (0, 16.6), (-1.6, 5.4))
    setups = [(0.3, 6, 4, "after a little\nstrong acid", "A⁻ + H₃O⁺ → HA + H₂O"),
              (6.1, 5, 5, "buffer\n(HA and A⁻)", "pH ≈ pKₐ"),
              (11.9, 4, 6, "after a little\nstrong base", "HA + OH⁻ → A⁻ + H₂O")]
    import random
    rnd = random.Random(4)
    for x0, nha, na, title, eq in setups:
        beaker(ax, x0, 0, 4.4, 3.6)
        spots = [(x0 + 0.65 + (k % 4) * 1.05 + rnd.uniform(-0.12, 0.12), 0.55 + (k // 4) * 0.95
                  + rnd.uniform(-0.1, 0.1)) for k in range(12)]
        rnd.shuffle(spots)
        for k in range(nha):
            ion(ax, "HA", *spots[k], BLUE, r=0.36, fs=7)
        for k in range(na):
            ion(ax, "A⁻", *spots[nha + k], ORANGE, r=0.36, fs=7)
        ax.text(x0 + 2.2, 4.55, title, ha="center", va="center", fontsize=9, fontweight="bold", linespacing=1.15)
        ax.text(x0 + 2.2, -0.75, eq, ha="center", va="center", fontsize=8.5, color=MUTED)
    arrow(ax, 5.95, 1.8, 4.95, 1.8, color=RED, lw=1.8, ms=14)
    arrow(ax, 10.65, 1.8, 11.65, 1.8, color=BLUE, lw=1.8, ms=14)
    ax.text(5.45, 2.2, "H₃O⁺", ha="center", fontsize=8, color=RED)
    ax.text(11.15, 2.2, "OH⁻", ha="center", fontsize=8, color=BLUE)
    save(fig, "buffer-action")


def fig_buffer_compare():
    import numpy as np
    pka = -math.log10(1.8e-5)
    vs = np.linspace(0, 10, 201)
    buf, water = [], []
    for v in vs:
        n = 0.10 * v / 1000
        vt = (100 + v) / 1000
        ct, na = 0.0200 / vt, (0.0100 + n) / vt

        def g(h):
            return h + na - ct * 1.8e-5 / (1.8e-5 + h) - KW / h
        buf.append(-math.log10(solve_h(g)))
        oh = n / vt
        water.append(7.0 if n == 0 else 14 + math.log10((oh + math.sqrt(oh * oh + 4e-14)) / 2))
    fig, ax = plt.subplots(figsize=(6.0, 3.2))
    ax.plot(vs, water, color=RED, lw=2, label="100 mL pure water")
    ax.plot(vs, buf, color=BLUE, lw=2, label="100 mL acetate buffer (0.10 M / 0.10 M)")
    ax.set_xlim(0, 10)
    ax.set_ylim(2, 13)
    ax.set_xlabel("volume of 0.10 M NaOH added (mL)", fontsize=9)
    ax.set_ylabel("pH", fontsize=9)
    ax.annotate("1.0 mL: pH 7.00 → 11.00", xy=(1.0, water[20]), xytext=(2.3, 9.0), fontsize=8.5,
                arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.8))
    ax.annotate("1.0 mL: pH 4.74 → 4.75", xy=(1.0, buf[20]), xytext=(2.3, 6.4), fontsize=8.5,
                arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.8))
    ax.legend(fontsize=8.3, frameon=False, loc="lower right")
    plot_style(ax)
    save(fig, "buffer-compare")


def fig_hh_range():
    import numpy as np
    pka = 4.74
    r = np.logspace(-2, 2, 200)
    fig, ax = plt.subplots(figsize=(6.0, 3.2))
    ax.axvspan(0.1, 10, color=AQUA, alpha=0.14, lw=0)
    ax.plot(r, pka + np.log10(r), color=BLUE, lw=2)
    ax.plot([1], [pka], "o", ms=7, color=ORANGE, mec="white", mew=1.4, zorder=5)
    ax.annotate("[A⁻] = [HA]\npH = pKₐ = 4.74", xy=(1, pka), xytext=(0.025, 4.45), fontsize=8.5,
                arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.8))
    ax.text(1.0, 6.3, "good buffer range\npKₐ ± 1", ha="center", fontsize=8.6, color="#00795f", linespacing=1.2)
    ax.text(0.012, 5.6, "more HA than A⁻\n(pH below pKₐ)", fontsize=8.3, color=MUTED, linespacing=1.2)
    ax.text(11, 3.2, "more A⁻ than HA\n(pH above pKₐ)", fontsize=8.3, color=MUTED, linespacing=1.2)
    ax.set_xscale("log")
    ax.set_xlim(0.01, 100)
    ax.set_ylim(2.5, 7.0)
    ax.set_xlabel("ratio [A⁻] / [HA]", fontsize=9)
    ax.set_ylabel("pH of an acetic acid buffer", fontsize=9)
    plot_style(ax)
    save(fig, "hh-range")


def fig_hf_naoh():
    fig, ax = canvas(7.2, 2.9, (0, 15.4), (-1.4, 5.0))
    panel(ax, 0.2, 0, 6.2, 4.2, fc=SOFT_GRAY)
    panel(ax, 9.0, 0, 6.2, 4.2, fc=SOFT_GRAY)
    import random
    rnd = random.Random(7)
    grid = [(0.9 + (k % 5) * 1.2, 0.7 + (k // 5) * 1.2) for k in range(15)]
    for k, (x, y) in enumerate(grid):
        if k < 10:
            molecule(ax, "HF", x, y + rnd.uniform(-0.1, 0.1), 1.0, rot=rnd.uniform(-1.2, 1.2))
        else:
            ion(ax, "OH⁻", x, y, BLUE, r=0.36, fs=6.8)
    grid2 = [(9.7 + (k % 5) * 1.2, 0.7 + (k // 5) * 1.2) for k in range(15)]
    for k, (x, y) in enumerate(grid2):
        if k < 5:
            molecule(ax, "HF", x, y + rnd.uniform(-0.1, 0.1), 1.0, rot=rnd.uniform(-1.2, 1.2))
        elif k < 10:
            ion(ax, "F⁻", x, y, "#6fae2a", r=0.34, fs=6.8)
        else:
            molecule(ax, "H2O", x, y, 0.85)
    arrow(ax, 6.7, 2.1, 8.7, 2.1, lw=1.8, ms=15)
    ax.text(7.7, 2.5, "reacts", ha="center", fontsize=8.6)
    ax.text(3.3, 4.55, "10 HF + 5 OH⁻ (2 : 1)", ha="center", fontsize=9.2, fontweight="bold")
    ax.text(12.1, 4.55, "5 HF + 5 F⁻ + 5 H₂O", ha="center", fontsize=9.2, fontweight="bold")
    ax.text(3.3, -0.65, "weak acid + half as much strong base", ha="center", fontsize=8.5, color=MUTED)
    ax.text(12.1, -0.65, "HF and F⁻ in a 1 : 1 ratio = buffer", ha="center", fontsize=8.5, color=MUTED)
    save(fig, "hf-naoh")


def fig_capacity():
    import numpy as np
    ka = 6.8e-4
    ns = np.linspace(0, 0.75, 301)
    fig, ax = plt.subplots(figsize=(6.0, 3.2))
    for c, col, lab in ((0.69, BLUE, "buffer 1: 0.69 M HF / 0.69 M NaF"), (0.50, ORANGE, "buffer 2: 0.50 M HF / 0.50 M NaF")):
        ys = []
        for n in ns:
            na = c + n

            def g(h, c=c, na=na):
                return h + na - 2 * c * ka / (ka + h) - KW / h
            ys.append(-math.log10(solve_h(g)))
        ax.plot(ns, ys, color=col, lw=2, label=lab)
        ax.axvline(c, color=col, lw=0.9, ls="--")
    ax.text(0.49, 8.6, "buffer 2\nruns out", ha="right", fontsize=8.3, color=ORANGE, linespacing=1.15)
    ax.text(0.68, 8.6, "buffer 1\nruns out", ha="right", fontsize=8.3, color=BLUE, linespacing=1.15)
    ax.set_xlim(0, 0.75)
    ax.set_ylim(2, 14)
    ax.set_xlabel("moles of NaOH added to 1.0 L", fontsize=9)
    ax.set_ylabel("pH", fontsize=9)
    ax.legend(fontsize=8.2, frameon=False, loc="upper left")
    plot_style(ax)
    save(fig, "capacity")


# ---------------------------------------------------------------- 14.7

def fig_three_curves():
    import numpy as np
    vs = np.linspace(0, 50, 1001)
    curves = [
        ("strong acid + strong base", "HCl titrated with NaOH", [ph_acid_titration(v) for v in vs], 7.00, BLUE),
        ("weak acid + strong base", "CH₃COOH titrated with NaOH",
         [ph_acid_titration(v, ka=1.8e-5) for v in vs], ph_acid_titration(25.0, ka=1.8e-5), ORANGE),
        ("strong acid + weak base", "NH₃ titrated with HCl", [ph_base_titration(v) for v in vs],
         ph_base_titration(25.0), GREEN),
    ]
    fig, axes = plt.subplots(1, 3, figsize=(7.4, 2.8), sharey=True)
    for ax, (title, sub, ys, peq, col) in zip(axes, curves):
        ax.axhline(7, color=MUTED, lw=0.8, ls=":")
        ax.plot(vs, ys, color=col, lw=2)
        ax.plot([25], [peq], "o", ms=6, color=INK, mec="white", mew=1.2, zorder=5)
        rel = "=" if abs(peq - 7) < 0.05 else (">" if peq > 7 else "<")
        ax.text(27, peq + (0.6 if peq <= 7 else -1.3), f"eq. pt.\npH {rel} 7", fontsize=7.8, linespacing=1.1)
        if "weak" in title:
            ax.plot([12.5], [ys[250]], "s", ms=5, color=VIOLET, zorder=5)
        ax.set_title(title, fontsize=8.8, fontweight="bold", pad=14)
        ax.text(25, 14.6, sub, ha="center", fontsize=7.6, color=MUTED)
        ax.set_xlim(0, 50)
        ax.set_ylim(0, 14)
        ax.set_xticks([0, 25, 50])
        ax.set_xlabel("titrant added (mL)", fontsize=8.2)
        ax.tick_params(labelsize=7.8)
        plot_style(ax)
    axes[0].set_ylabel("pH of the flask", fontsize=8.5)
    axes[0].set_yticks(range(0, 15, 2))
    save(fig, "three-curves")


def fig_weak_acid_curve():
    import numpy as np
    vs = np.linspace(0, 50, 1001)
    ys = [ph_acid_titration(v, ka=1.8e-5) for v in vs]
    strong = [ph_acid_titration(v) for v in vs]
    fig, ax = plt.subplots(figsize=(6.2, 3.6))
    ax.axvspan(2.5, 22.5, color=AQUA, alpha=0.12, lw=0)
    ax.text(12.5, 12.0, "buffer region\n(HA and A⁻ both here)", ha="center", fontsize=8.4, color="#00795f",
            linespacing=1.2)
    ax.plot(vs, strong, color=MUTED, lw=1.2, ls="--", label="0.100 M HCl (for comparison)")
    ax.plot(vs, ys, color=ORANGE, lw=2.2, label="0.100 M CH₃COOH")
    pts = [(0.0, ph_acid_titration(0.0, ka=1.8e-5), "start: pH 2.87", (4.0, 1.95)),
           (12.5, ph_acid_titration(12.5, ka=1.8e-5), "half-equivalence\n12.50 mL, pH = pKₐ = 4.74", (3.5, 8.0)),
           (25.0, ph_acid_titration(25.0, ka=1.8e-5), "equivalence point\n25.00 mL, pH 8.72", (30.0, 6.4)),
           (37.5, ph_acid_titration(37.5, ka=1.8e-5), "extra OH⁻: pH 12.30", (33.0, 13.3))]
    for x, y, t, xt in pts:
        ax.plot([x], [y], "o", ms=6, color=INK, mec="white", mew=1.2, zorder=5)
        ax.annotate(t, xy=(x, y), xytext=xt, fontsize=8.3, linespacing=1.15,
                    arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.8))
    ax.set_xlim(0, 50)
    ax.set_ylim(0, 14)
    ax.set_yticks(range(0, 15, 2))
    ax.set_xlabel("volume of 0.100 M NaOH added (mL)", fontsize=9)
    ax.set_ylabel("pH of the flask", fontsize=9)
    ax.legend(fontsize=8.2, frameon=False, loc="lower right")
    plot_style(ax)
    save(fig, "weak-acid-curve")


def fig_indicators():
    import numpy as np
    inds = [("methyl orange", 3.1, 4.4, "#e8413c", "#f2c400"),
            ("methyl red", 4.2, 6.2, "#e8413c", "#f2c400"),
            ("litmus", 5.0, 8.0, "#e8413c", "#3b6fd8"),
            ("bromothymol blue", 6.0, 7.6, "#e3c900", "#2a62c9"),
            ("phenolphthalein", 8.2, 10.0, "#ffffff", "#e0559a"),
            ("thymolphthalein", 9.4, 10.6, "#ffffff", "#2a62c9")]
    fig, ax = plt.subplots(figsize=(6.4, 3.6))
    for i, (name, lo, hi, c0, c1) in enumerate(inds):
        y = len(inds) - 1 - i
        ax.add_patch(Rectangle((0, y - 0.3), lo, 0.6, facecolor=c0, edgecolor="none"))
        ax.add_patch(Rectangle((hi, y - 0.3), 14 - hi, 0.6, facecolor=c1, edgecolor="none"))
        cmap = matplotlib.colors.LinearSegmentedColormap.from_list("i", [c0, c1])
        n = 60
        for k in range(n):
            ax.add_patch(Rectangle((lo + (hi - lo) * k / n, y - 0.3), (hi - lo) / n * 1.05, 0.6,
                                   facecolor=cmap(k / (n - 1)), edgecolor="none", zorder=1))
        ax.add_patch(Rectangle((0, y - 0.3), 14, 0.6, fill=False, edgecolor=MUTED, lw=0.6, zorder=2))
        ax.text(-0.25, y + 0.14, name, ha="right", va="center", fontsize=10.5)
        ax.text(-0.25, y - 0.24, f"pH {lo:g}–{hi:g}", ha="right", va="center", fontsize=9, color=MUTED)
    ax.set_xlim(0, 14)
    ax.set_ylim(-0.6, len(inds) - 0.2)
    ax.set_yticks([])
    ax.set_xticks(range(0, 15))
    ax.tick_params(axis="x", labelsize=10)
    ax.set_xlabel("pH", fontsize=10.5)
    for s in ("top", "right", "left"):
        ax.spines[s].set_visible(False)
    save(fig, "indicators")


ALL = [fig_definitions, fig_water_both, fig_autoionization, fig_ph_scale, fig_ph_map, fig_strength_ladder,
       fig_percent_ionization, fig_carboxylic, fig_salt_grid, fig_polyprotic, fig_buffer_action,
       fig_buffer_compare, fig_hh_range, fig_hf_naoh, fig_capacity, fig_three_curves, fig_weak_acid_curve,
       fig_indicators]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
