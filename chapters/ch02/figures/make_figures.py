"""Draws every figure for the Chapter 2 notes as SVG (run: python3 make_figures.py)."""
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


ATOM.update({"He": ("#d9f2fa", 0.22), "Hg": ("#b8bcc6", 0.34)})
MOLECULES.update({"N2": [("N", -0.24, 0), ("N", 0.24, 0)]})


def panel(ax, x0, y0, w, h, fc=SOFT_GRAY):
    ax.add_patch(FancyBboxPatch((x0, y0), w, h, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=fc, edgecolor=GRID, lw=1, zorder=0))


def legend(ax, items, x, y, step=2.1, scale=0.8, fs=8):
    for i, (el, lab) in enumerate(items):
        atom(ax, el, x + i * step, y, scale)
        ax.text(x + i * step + 0.4, y, lab, va="center", fontsize=fs, color=MUTED)



PT = [
    "H . . . . . . . . . . . . . . . . He",
    "Li Be . . . . . . . . . . B C N O F Ne",
    "Na Mg . . . . . . . . . . Al Si P S Cl Ar",
    "K Ca Sc Ti V Cr Mn Fe Co Ni Cu Zn Ga Ge As Se Br Kr",
    "Rb Sr Y Zr Nb Mo Tc Ru Rh Pd Ag Cd In Sn Sb Te I Xe",
    "Cs Ba * Hf Ta W Re Os Ir Pt Au Hg Tl Pb Bi Po At Rn",
    "Fr Ra ** Rf Db Sg Bh Hs Mt Ds Rg Cn Nh Fl Mc Lv Ts Og",
]
F_BLOCK = ["La Ce Pr Nd Pm Sm Eu Gd Tb Dy Ho Er Tm Yb Lu", "Ac Th Pa U Np Pu Am Cm Bk Cf Es Fm Md No Lr"]
NONMETALS = set("H He C N O F Ne P S Cl Ar Se Br Kr I Xe Rn".split())
METALLOIDS = set("B Si Ge As Sb Te At".split())
UNKNOWN = set("Rf Db Sg Bh Hs Mt Ds Rg Cn Nh Fl Mc Lv Ts Og".split())
GASES = set("H He N O F Ne Cl Ar Kr Xe Rn".split())
LIQUIDS = {"Br", "Hg"}


ATOM.update({"He": ("#d9f2fa", 0.22), "X": (BLUE, 0.30), "Y": (ORANGE, 0.24), "S": ("#f2d23c", 0.34),
             "P": ("#f08a2c", 0.32), "Br": ("#a0322c", 0.36), "I": ("#7a2a8c", 0.38), "Mg": ("#2e9e4f", 0.34)})
MOLECULES.update({
    "N2": [("N", -0.24, 0), ("N", 0.24, 0)],
    "CO": [("C", -0.24, 0), ("O", 0.24, 0)],
    "NO": [("N", -0.24, 0), ("O", 0.24, 0)],
    "N2O": [("N", -0.48, 0), ("N", 0, 0), ("O", 0.48, 0)],
    "NO2": [("O", -0.40, -0.22), ("N", 0, 0.08), ("O", 0.40, -0.22)],
})


def mol(ax, parts, x, y, scale=1.0):
    for el, dx, dy in parts:
        atom(ax, el, x + dx * scale, y + dy * scale, scale)


def clean_axes(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)


# ---------------------------------------------------------------- 2.1

def fig_dalton():
    fig, ax = canvas(7.2, 2.9, (0, 16.2), (-0.9, 5.6))
    for x0 in (0.1, 5.5, 10.9):
        panel(ax, x0, 0.3, 5.2, 4.3)
    titles = ["atoms of an element\nare all the same", "compounds use small\nwhole-number ratios",
              "reactions just\nrearrange atoms"]
    for k, t in enumerate(titles):
        ax.text(2.7 + k * 5.4, 5.15, t, ha="center", va="center", fontsize=8.5, fontweight="bold",
                linespacing=1.15)
    # panel 1
    for i in range(4):
        atom(ax, "X", 1.0 + i * 0.85, 3.4)
        atom(ax, "Y", 1.0 + i * 0.85, 1.9)
    ax.text(4.55, 3.4, "X", va="center", fontsize=9, color=BLUE, fontweight="bold")
    ax.text(4.55, 1.9, "Y", va="center", fontsize=9, color=ORANGE, fontweight="bold")
    ax.text(2.7, 0.85, "same size and mass within\nan element, different between", ha="center", va="center",
            fontsize=7.5, color=MUTED, linespacing=1.15)
    # panel 2
    mol(ax, [("X", -0.25, 0), ("Y", 0.27, 0)], 7.0, 3.4)
    mol(ax, [("Y", -0.52, 0), ("X", 0, 0), ("Y", 0.52, 0)], 9.3, 3.4)
    ax.text(7.0, 2.6, "XY  (1 : 1)", ha="center", fontsize=8.5)
    ax.text(9.3, 2.6, "XY₂  (1 : 2)", ha="center", fontsize=8.5)
    ax.text(8.1, 1.45, "never 1 X : 1.37 Y", ha="center", fontsize=8.5, color=RED)
    ax.text(8.1, 0.85, "(no fractions of atoms)", ha="center", fontsize=7.5, color=MUTED)
    # panel 3
    mol(ax, [("X", -0.25, 0), ("Y", 0.27, 0)], 11.9, 3.75, 0.8)
    mol(ax, [("X", -0.25, 0), ("Y", 0.27, 0)], 11.9, 2.95, 0.8)
    mol(ax, [("Y", -0.2, 0), ("Y", 0.2, 0)], 11.9, 2.15, 0.8)
    arrow(ax, 12.75, 2.95, 13.65, 2.95)
    mol(ax, [("Y", -0.52, 0), ("X", 0, 0), ("Y", 0.52, 0)], 14.85, 3.4, 0.8)
    mol(ax, [("Y", -0.52, 0), ("X", 0, 0), ("Y", 0.52, 0)], 14.85, 2.5, 0.8)
    ax.text(13.5, 1.15, "2 X and 4 Y on both sides", ha="center", fontsize=7.5, color=MUTED)
    ax.text(13.5, 0.7, "(nothing made or destroyed)", ha="center", fontsize=7.5, color=MUTED)
    ax.text(8.1, -0.45, "X and Y are made-up elements, just to show the idea", ha="center", fontsize=7.5,
            color=MUTED, fontstyle="italic")
    save(fig, "dalton")


def fig_definite():
    fig, ax = plt.subplots(figsize=(6.4, 2.5))
    samples = [("sample 1", 3.06, 4.08), ("sample 2", 10.2, 13.6)]
    for i, (name, c, o) in enumerate(samples):
        y = 1 - i
        ax.barh(y, c, color=MUTED, height=0.5, edgecolor=INK, lw=0.6)
        ax.barh(y, o, left=c, color=RED, height=0.5, edgecolor=INK, lw=0.6)
        ax.text(c + o + 0.4, y, f"O : C = {o:.3g} / {c:.3g} = {o / c:.2f}", va="center", fontsize=8.5, color=INK)
    ax.set_yticks([1, 0], [s[0] for s in samples])
    ax.set_xlim(0, 37)
    ax.set_ylim(-0.6, 1.75)
    ax.set_xlabel("mass (g)")
    ax.text(25.5, -0.45, "same ratio → same compound", fontsize=8.5, color=GREEN, ha="center")
    from matplotlib.patches import Patch
    ax.legend(handles=[Patch(facecolor=MUTED, edgecolor=INK, lw=0.6, label="mass of carbon"),
                       Patch(facecolor=RED, edgecolor=INK, lw=0.6, label="mass of oxygen")],
              fontsize=8, frameon=False, loc="upper right")
    clean_axes(ax)
    save(fig, "definite")


def fig_multiple():
    fig = plt.figure(figsize=(7.0, 2.9))
    ax = fig.add_axes([0.0, 0.0, 0.42, 1.0])
    ax.set_xlim(0, 6)
    ax.set_ylim(0, 6)
    ax.set_aspect("equal")
    ax.axis("off")
    rows = [("N₂O", "N2O", 4.8), ("NO", "NO", 3.0), ("NO₂", "NO2", 1.2)]
    for lab, key, y in rows:
        molecule(ax, key, 2.0, y, 1.1)
        ax.text(4.0, y, lab, va="center", fontsize=11)
    legend(ax, (("N", "nitrogen"), ("O", "oxygen")), 0.6, 0.15, step=2.6, scale=0.7, fs=7.5)
    b = fig.add_axes([0.52, 0.2, 0.46, 0.72])
    vals = [16.00 / 28.02, 16.00 / 14.01, 32.00 / 14.01]
    names = ["N₂O", "NO", "NO₂"]
    bars = b.bar(names, vals, color=[BLUE, AQUA, VIOLET], edgecolor=INK, lw=0.6, width=0.6)
    for bar, v, r in zip(bars, vals, ("1", "2", "4")):
        b.text(bar.get_x() + bar.get_width() / 2, v + 0.06, f"{v:.3g} g", ha="center", fontsize=8.5)
        b.text(bar.get_x() + bar.get_width() / 2, v / 2, f"×{r}", ha="center", va="center", fontsize=10,
               color="white", fontweight="bold")
    b.set_ylabel("g of O per 1.00 g of N")
    b.set_ylim(0, 2.75)
    clean_axes(b)
    save(fig, "multiple")


# ---------------------------------------------------------------- 2.2

def fig_cathode():
    fig, ax = canvas(7.0, 2.7, (0, 16), (-0.2, 6.0))
    ax.add_patch(FancyBboxPatch((0.6, 1.2), 14.6, 3.4, boxstyle="round,pad=0,rounding_size=1.6",
                                facecolor="#f4f8fc", edgecolor=MUTED, lw=1.4))
    ax.add_patch(Rectangle((1.3, 2.2), 0.35, 1.4, facecolor=MUTED, edgecolor=INK, lw=0.8))
    ax.text(1.47, 4.95, "cathode (−)", ha="center", fontsize=8.5)
    ax.add_patch(Rectangle((4.0, 1.9), 0.3, 0.75, facecolor=MUTED, edgecolor=INK, lw=0.8))
    ax.add_patch(Rectangle((4.0, 3.15), 0.3, 0.75, facecolor=MUTED, edgecolor=INK, lw=0.8))
    ax.text(4.15, 4.95, "anode (+)", ha="center", fontsize=8.5)
    ax.add_patch(Rectangle((6.6, 3.85), 3.4, 0.22, facecolor=RED, edgecolor=INK, lw=0.7))
    ax.add_patch(Rectangle((6.6, 1.73), 3.4, 0.22, facecolor=BLUE, edgecolor=INK, lw=0.7))
    ax.text(8.3, 5.05, "+ plate", ha="center", fontsize=8.5, color=RED, fontweight="bold")
    ax.text(8.3, 0.75, "− plate", ha="center", fontsize=8.5, color=BLUE, fontweight="bold")
    import numpy as np
    xs = np.linspace(1.65, 14.2, 200)
    ys = np.where(xs < 6.6, 2.9, np.where(xs < 10.0, 2.9 + 0.035 * (xs - 6.6) ** 2, 2.9 + 0.035 * 3.4 ** 2 + 0.238 * (xs - 10.0)))
    ax.plot(xs, ys, color=GREEN, lw=2.2)
    ax.plot([1.65, 14.6], [2.9, 2.9], color=GREEN, lw=1, ls=":")
    ax.add_patch(Rectangle((14.6, 1.6), 0.25, 2.8, facecolor=AQUA, edgecolor=INK, lw=0.7))
    ax.text(14.2, 5.05, "glowing screen", ha="center", fontsize=8)
    ax.text(12.0, 2.7, "where the beam goes\nwith the plates off", ha="center", va="top", fontsize=7.5,
            color=MUTED, linespacing=1.1)
    ax.text(11.9, 4.25, "bends toward +", ha="center", va="center", fontsize=8, color=GREEN)
    ax.text(8.0, -0.05, "the beam is pulled toward the positive plate, so the particles in it are negative (electrons)",
            ha="center", fontsize=8, color=INK)
    save(fig, "cathode")


def fig_millikan():
    fig, ax = canvas(6.6, 3.6, (-0.6, 14), (0, 8.0))
    ax.add_patch(Rectangle((2.0, 3.2), 7.0, 4.2, facecolor="#f4f8fc", edgecolor=MUTED, lw=1.2))
    ax.add_patch(Rectangle((2.0, 3.0), 7.0, 0.25, facecolor=BLUE, edgecolor=INK, lw=0.7))
    ax.add_patch(Rectangle((2.0, 5.15), 3.25, 0.25, facecolor=RED, edgecolor=INK, lw=0.7))
    ax.add_patch(Rectangle((5.75, 5.15), 3.25, 0.25, facecolor=RED, edgecolor=INK, lw=0.7))
    ax.text(9.3, 5.27, "+ plate", va="center", fontsize=8.5, color=RED, fontweight="bold")
    ax.text(9.3, 3.12, "− plate", va="center", fontsize=8.5, color=BLUE, fontweight="bold")
    ax.add_patch(Polygon([(0.4, 6.4), (1.6, 6.7), (1.6, 6.1)], closed=True, facecolor=MUTED, edgecolor=INK))
    ax.add_patch(Circle((0.3, 6.4), 0.35, facecolor=SOFT_GRAY, edgecolor=INK, lw=0.8))
    ax.text(0.9, 7.25, "atomizer", ha="center", fontsize=8)
    import random
    rnd = random.Random(4)
    for _ in range(14):
        ax.add_patch(Circle((rnd.uniform(2.5, 8.5), rnd.uniform(5.8, 7.1)), 0.07, facecolor=YELLOW, edgecolor=INK,
                            lw=0.4))
    ax.text(5.5, 7.65, "oil drops", ha="center", fontsize=8)
    ax.add_patch(Circle((5.5, 4.3), 0.11, facecolor=YELLOW, edgecolor=INK, lw=0.6, zorder=4))
    arrow(ax, 5.5, 4.45, 5.5, 4.95, color=RED, lw=1.2, ms=8)
    arrow(ax, 5.5, 4.15, 5.5, 3.65, color=BLUE, lw=1.2, ms=8)
    ax.text(5.75, 4.75, "electric force", fontsize=7.5, color=RED)
    ax.text(5.75, 3.75, "gravity", fontsize=7.5, color=BLUE)
    arrow(ax, -0.4, 4.3, 2.0, 4.3, color=VIOLET, lw=1.2)
    ax.text(-0.4, 4.05, "X-rays\ncharge\nthe drops", fontsize=7.5, color=VIOLET, va="top", linespacing=1.1)
    ax.add_patch(Rectangle((10.4, 4.05), 2.4, 0.5, facecolor=SOFT_GRAY, edgecolor=INK, lw=0.8))
    ax.add_patch(Rectangle((12.8, 3.95), 0.4, 0.7, facecolor=MUTED, edgecolor=INK, lw=0.8))
    ax.plot([9.0, 10.4], [4.3, 4.3], color=MUTED, lw=0.8, ls=":")
    ax.text(11.8, 3.6, "microscope", ha="center", fontsize=8)
    ax.text(7.0, 1.8, "a drop that hangs still has the electric force up equal to gravity down,", ha="center",
            fontsize=8, color=INK)
    ax.text(7.0, 1.2, "so its charge can be worked out from its weight and the voltage", ha="center", fontsize=8,
            color=INK)
    save(fig, "millikan")


def fig_drops():
    fig, ax = plt.subplots(figsize=(6.2, 2.4))
    e = 1.602
    q = [3.20, 4.81, 8.01, 6.41, 9.61, 1.60, 11.21, 3.21, 4.80, 6.40]
    ys = [0.3, 0.3, 0.3, 0.3, 0.3, 0.3, 0.3, 0.7, 0.7, 0.7]
    for n in range(0, 9):
        ax.axvline(n * e, color=GRID, lw=0.9, zorder=0)
        if n:
            ax.text(n * e, 1.08, f"{n}e", ha="center", fontsize=8, color=MUTED)
    ax.scatter(q, ys, s=60, color=YELLOW, edgecolor=INK, zorder=3)
    ax.set_xlim(-0.3, 13.2)
    ax.set_ylim(0, 1.25)
    ax.set_yticks([])
    ax.set_xlabel("charge on the drop (× 10⁻¹⁹ C)")
    ax.text(13.0, 0.45, "every charge is a whole-number\nmultiple of e = 1.602 × 10⁻¹⁹ C", ha="right",
            fontsize=8, color=GREEN, linespacing=1.15)
    for s in ("top", "right", "left"):
        ax.spines[s].set_visible(False)
    save(fig, "drops")


def fig_goldfoil():
    fig, ax = canvas(6.6, 3.6, (0, 14), (-0.8, 7.4))
    cx, cy, R = 8.6, 3.3, 3.2
    ax.add_patch(Circle((cx, cy), R, facecolor="none", edgecolor=AQUA, lw=5, alpha=0.55))
    ax.add_patch(Rectangle((cx - 0.06, cy - 0.9), 0.12, 1.8, facecolor=YELLOW, edgecolor=INK, lw=0.6, zorder=4))
    ax.text(cx + 0.15, cy - 1.25, "gold foil", fontsize=8, va="top")
    ax.add_patch(Rectangle((0.3, 2.5), 2.0, 1.6, facecolor="#7d8592", edgecolor=INK, lw=0.8))
    ax.add_patch(Circle((1.0, 3.3), 0.22, facecolor=MAGENTA, edgecolor=INK, lw=0.6))
    ax.text(1.3, 1.85, "radioactive source\nin a lead block", ha="center", va="top", fontsize=7.5, linespacing=1.1)
    ax.add_patch(Rectangle((3.6, 2.6), 0.2, 0.5, facecolor="#7d8592", edgecolor=INK, lw=0.6))
    ax.add_patch(Rectangle((3.6, 3.5), 0.2, 0.5, facecolor="#7d8592", edgecolor=INK, lw=0.6))
    for dy in (-0.08, 0.0, 0.08):
        ax.plot([1.2, cx], [cy + dy, cy + dy], color=MAGENTA, lw=0.9)
    ax.text(3.5, 4.45, "alpha particles (+)", fontsize=7.5, color=MAGENTA, ha="center")
    paths = [(0, AQUA), (8, AQUA), (-6, AQUA), (30, ORANGE), (-48, ORANGE), (165, RED)]
    for ang, col in paths:
        a = math.radians(ang)
        ex, ey = cx + (R - 0.15) * math.cos(a), cy + (R - 0.15) * math.sin(a)
        ax.plot([cx, ex], [cy, ey], color=MAGENTA, lw=0.9)
        ax.add_patch(Circle((ex, ey), 0.13, facecolor=col, edgecolor="none", zorder=5))
    ax.text(cx + R + 0.25, cy + 0.2, "most go straight\nthrough", fontsize=7.5, va="center", linespacing=1.1)
    ax.text(cx + 2.0, cy + 2.95, "some get deflected", fontsize=7.5, color=ORANGE)
    ax.text(3.9, 5.55, "a few bounce\nright back!", fontsize=7.5, color=RED, ha="center", linespacing=1.1)
    ax.plot([4.6, 5.55], [5.5, 4.2], color=RED, lw=0.6)
    ax.text(cx, -0.55, "fluorescent screen (flashes where an alpha hits)", ha="center", fontsize=7.5, color=MUTED)
    save(fig, "goldfoil")


def fig_models():
    fig, ax = canvas(7.2, 3.0, (0, 16), (-1.0, 5.8))
    panel(ax, 0.2, 0.0, 7.5, 5.0)
    panel(ax, 8.3, 0.0, 7.5, 5.0)
    ax.text(3.95, 5.4, "Thomson's model predicts", ha="center", fontsize=9, fontweight="bold")
    ax.text(12.05, 5.4, "what Rutherford saw", ha="center", fontsize=9, fontweight="bold")
    cx, cy = 3.95, 2.5
    ax.add_patch(Circle((cx, cy), 1.75, facecolor="#fde3e3", edgecolor=RED, lw=1.1, zorder=1))
    import random
    rnd = random.Random(2)
    for _ in range(9):
        a, r = rnd.uniform(0, 2 * math.pi), rnd.uniform(0.2, 1.4)
        ion(ax, "−", cx + r * math.cos(a), cy + r * math.sin(a), BLUE, r=0.17, fs=8)
    ax.text(cx, cy - 2.15, "+ charge spread out, electrons stuck in it", ha="center", fontsize=7.5, color=MUTED)
    for dy in (-1.2, -0.4, 0.4, 1.2):
        arrow(ax, 0.5, cy + dy, 7.3, cy + dy, color=MAGENTA, lw=1.0, ms=8, z=4)
    ax.text(cx, -0.55, "every alpha should go straight through", ha="center", fontsize=8, color=INK)
    nx, ny = 12.05, 2.5
    ax.add_patch(Circle((nx, ny), 1.75, facecolor="white", edgecolor=GRID, lw=1, ls="--", zorder=1))
    ax.add_patch(Circle((nx, ny), 0.16, facecolor=RED, edgecolor=INK, lw=0.6, zorder=3))
    for a in (40, 150, 260, 330):
        ax.add_patch(Circle((nx + 1.3 * math.cos(math.radians(a)), ny + 1.3 * math.sin(math.radians(a))), 0.08,
                            facecolor=BLUE, edgecolor="none", zorder=3))
    arrow(ax, 8.6, ny + 1.2, 15.5, ny + 1.2, color=MAGENTA, lw=1.0, ms=8, z=4)
    arrow(ax, 8.6, ny - 1.2, 15.5, ny - 1.2, color=MAGENTA, lw=1.0, ms=8, z=4)
    ax.plot([8.6, nx - 0.3], [ny + 0.45, ny + 0.45], color=MAGENTA, lw=1.0)
    arrow(ax, nx - 0.3, ny + 0.45, 15.3, ny + 2.05, color=ORANGE, lw=1.0, ms=8)
    ax.plot([8.6, nx - 0.35], [ny + 0.05, ny + 0.05], color=MAGENTA, lw=1.0)
    arrow(ax, nx - 0.35, ny + 0.05, 8.7, ny - 0.5, color=RED, lw=1.0, ms=8)
    ax.text(nx + 0.3, ny - 0.3, "tiny dense\n+ nucleus", fontsize=7, color=RED, linespacing=1.05)
    ax.text(nx, -0.55, "most go through, a few bounce off the nucleus", ha="center", fontsize=8, color=INK)
    save(fig, "models")


def fig_timeline():
    fig, ax = canvas(7.2, 2.6, (0, 16), (-3.0, 3.0))
    ax.plot([0.4, 15.6], [0, 0], color=INK, lw=1.6)
    events = [("1803", "Dalton", "atoms are tiny\nsolid spheres", BLUE),
              ("1897", "Thomson", "finds the electron\n(cathode rays)", ORANGE),
              ("1904", "Thomson", "plum pudding\nmodel", ORANGE),
              ("1909", "Millikan", "measures the\nelectron's charge", GREEN),
              ("1911", "Rutherford", "finds the\nnucleus", RED),
              ("1932", "Chadwick", "finds the\nneutron", VIOLET)]
    for k, (yr, who, what, col) in enumerate(events):
        x = 1.5 + k * 2.6
        side = 1 if k % 2 == 0 else -1
        ax.plot([x, x], [0, 0.45 * side], color=col, lw=1.2)
        ax.add_patch(Circle((x, 0), 0.16, facecolor=col, edgecolor="none", zorder=3))
        va = "bottom" if side > 0 else "top"
        ax.text(x, 0.6 * side, f"{yr}  {who}", ha="center", va=va, fontsize=8.5, fontweight="bold", color=col)
        ax.text(x, 1.2 * side, what, ha="center", va=va, fontsize=7.5, color=INK, linespacing=1.1)
    ax.text(15.6, -2.75, "(evenly spaced, not to scale)", ha="right", fontsize=7, color=MUTED)
    save(fig, "timeline")


# ---------------------------------------------------------------- 2.3

def nucleus(ax, x, y, p, n, r=0.16, seed=1):
    import random
    rnd = random.Random(seed)
    kinds = ["p"] * p + ["n"] * n
    rnd.shuffle(kinds)
    pts = [(0.0, 0.0)]
    k = 1
    while len(pts) < len(kinds):
        ring = 6 * k
        for i in range(ring):
            if len(pts) >= len(kinds):
                break
            a = 2 * math.pi * i / ring + k * 0.4
            pts.append((k * r * 1.55 * math.cos(a), k * r * 1.55 * math.sin(a)))
        k += 1
    for (dx, dy), kind in zip(pts, kinds):
        ax.add_patch(Circle((x + dx, y + dy), r, facecolor=RED if kind == "p" else "#9aa0ab", edgecolor=INK,
                            lw=0.6, zorder=4))


def fig_atom():
    fig, ax = canvas(6.6, 3.3, (0, 14), (-0.6, 6.6))
    cx, cy = 3.6, 3.0
    for r, a in ((2.9, 0.10), (2.3, 0.14), (1.6, 0.18), (1.0, 0.2)):
        ax.add_patch(Circle((cx, cy), r, facecolor=BLUE, alpha=a, edgecolor="none"))
    for a, r in ((20, 2.2), (140, 1.6), (250, 2.6), (320, 1.3), (80, 2.7), (190, 1.1)):
        ax.add_patch(Circle((cx + r * math.cos(math.radians(a)), cy + r * math.sin(math.radians(a))), 0.09,
                            facecolor=BLUE, edgecolor=INK, lw=0.4, zorder=3))
    nucleus(ax, cx, cy, 3, 3, r=0.13)
    ax.annotate("", (cx + 0.3, cy), (7.6, 4.6), arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.7))
    ax.add_patch(Circle((9.4, 4.6), 1.1, facecolor="white", edgecolor=MUTED, lw=0.8, zorder=2))
    nucleus(ax, 9.4, 4.6, 3, 3, r=0.28)
    ax.text(11.0, 5.35, "nucleus", fontsize=9, fontweight="bold")
    ax.text(11.0, 4.85, "protons (+)", fontsize=8, color=RED)
    ax.text(11.0, 4.4, "neutrons (0)", fontsize=8, color=MUTED)
    ax.text(11.0, 3.95, "almost all the mass", fontsize=7.5, color=INK)
    ax.text(7.0, 2.1, "electrons (−) move around the nucleus", fontsize=8, color=BLUE)
    ax.text(7.0, 1.6, "and take up almost all the space", fontsize=8, color=BLUE)
    ax.plot([cx - 2.9, cx + 2.9], [-0.15, -0.15], color=INK, lw=0.8)
    ax.text(cx, -0.5, "atom ≈ 10⁻¹⁰ m across", ha="center", fontsize=8, va="top")
    ax.text(7.0, 0.7, "nucleus ≈ 10⁻¹⁵ m across, about 100,000 times smaller", fontsize=8, color=RED)
    ax.text(7.0, 0.2, "(not drawn to scale, it would be way too small to see!)", fontsize=7.5, color=MUTED)
    save(fig, "atom")


def fig_symbol():
    fig, ax = canvas(6.2, 2.7, (0, 13), (0, 5.6))
    ax.text(5.6, 2.8, "Al", fontsize=46, ha="center", va="center")
    ax.text(4.35, 3.7, "27", fontsize=18, ha="right", va="center", color=BLUE)
    ax.text(4.35, 1.85, "13", fontsize=18, ha="right", va="center", color=GREEN)
    ax.text(6.85, 3.75, "3+", fontsize=18, ha="left", va="center", color=RED)
    ax.annotate("mass number (A)\n= protons + neutrons", (3.6, 3.8), (0.2, 5.0), fontsize=8.5, color=BLUE,
                va="center", arrowprops=dict(arrowstyle="-", color=BLUE, lw=0.8))
    ax.annotate("atomic number (Z)\n= number of protons", (3.6, 1.75), (0.2, 0.5), fontsize=8.5, color=GREEN,
                va="center", arrowprops=dict(arrowstyle="-", color=GREEN, lw=0.8))
    ax.annotate("charge\n= protons − electrons", (7.75, 3.8), (9.0, 5.0), fontsize=8.5, color=RED,
                va="center", arrowprops=dict(arrowstyle="-", color=RED, lw=0.8))
    ax.annotate("element symbol", (6.2, 2.2), (9.0, 1.0), fontsize=8.5, color=INK, va="center",
                arrowprops=dict(arrowstyle="-", color=INK, lw=0.8))
    ax.text(9.0, 2.9, "13 protons", fontsize=8.5, color=INK)
    ax.text(9.0, 2.45, "27 − 13 = 14 neutrons", fontsize=8.5, color=INK)
    ax.text(9.0, 2.0, "13 − 3 = 10 electrons", fontsize=8.5, color=INK)
    save(fig, "symbol")


def fig_hisotopes():
    fig, ax = canvas(7.0, 2.6, (0, 15), (-1.6, 4.0))
    data = [("protium", "¹H", 1, 0, "99.989%"), ("deuterium", "²H  (D)", 1, 1, "0.0115%"),
            ("tritium", "³H  (T)", 1, 2, "tiny amount, radioactive")]
    for k, (name, sym, p, n, ab) in enumerate(data):
        cx = 2.5 + k * 5.0
        ax.add_patch(Circle((cx, 2.0), 1.4, facecolor=BLUE, alpha=0.1, edgecolor="none"))
        ax.add_patch(Circle((cx, 2.0), 1.4, facecolor="none", edgecolor=BLUE, lw=0.6, ls="--"))
        nucleus(ax, cx, 2.0, p, n, r=0.2, seed=k + 3)
        ax.add_patch(Circle((cx + 1.4 * math.cos(0.7), 2.0 + 1.4 * math.sin(0.7)), 0.11, facecolor=BLUE,
                            edgecolor=INK, lw=0.5, zorder=4))
        ax.text(cx, 3.75, name, ha="center", fontsize=9, fontweight="bold")
        ax.text(cx, -0.05, sym, ha="center", fontsize=10)
        ax.text(cx, -0.6, f"{p} p, {n} n, 1 e⁻", ha="center", fontsize=8, color=MUTED)
        ax.text(cx, -1.15, ab, ha="center", fontsize=8, color=ORANGE)
    save(fig, "hisotopes")


def fig_massspec():
    fig, ax = canvas(7.0, 3.2, (0, 15), (-0.6, 6.6))
    rbox(ax, 1.3, 4.9, 2.0, 0.9, "sample\n(gas)", fc=SOFT_GRAY, ec=MUTED, fs=8)
    rbox(ax, 4.1, 4.9, 2.2, 0.9, "ionize\n(knock off e⁻)", fc=SOFT_ORANGE, ec=ORANGE, fs=8)
    rbox(ax, 7.0, 4.9, 2.2, 0.9, "speed up\nthe ions", fc=SOFT_BLUE, ec=BLUE, fs=8)
    arrow(ax, 2.35, 4.9, 2.95, 4.9)
    arrow(ax, 5.25, 4.9, 5.85, 4.9)
    ax.add_patch(Polygon([(8.6, 5.6), (12.4, 5.6), (12.4, 1.4)], closed=True, facecolor="#e7e1fb",
                         edgecolor=VIOLET, lw=1.0, zorder=0))
    ax.text(11.6, 5.95, "magnet", fontsize=8.5, color=VIOLET, ha="center")
    import numpy as np
    for r, col, lab in ((3.2, RED, "lighter ions\nbend more"), (4.1, BLUE, "heavier ions\nbend less")):
        t = np.linspace(0, math.pi / 2, 60)
        xs = 8.2 + r * np.sin(t)
        ys = 4.9 - r * (1 - np.cos(t))
        ax.plot(xs, ys, color=col, lw=2)
        ax.add_patch(Rectangle((xs[-1] - 0.35, ys[-1] - 0.35), 0.7, 0.3, facecolor=col, edgecolor=INK, lw=0.6))
        if col == RED:
            ax.text(xs[-1] - 0.6, ys[-1] - 0.15, lab, fontsize=7.5, color=col, va="center", ha="right",
                    linespacing=1.1)
        else:
            ax.text(xs[-1] + 0.65, ys[-1] - 0.15, lab, fontsize=7.5, color=col, va="center", linespacing=1.1)
    ax.plot([8.1, 8.2], [4.9, 4.9], color=INK, lw=2)
    ax.text(10.0, -0.35, "detectors count how many ions of each mass hit", ha="center", fontsize=8, color=INK)
    save(fig, "massspec")


def fig_mgspec():
    fig, ax = plt.subplots(figsize=(5.4, 2.9))
    m = [23.98504, 24.98584, 25.98259]
    ab = [78.99, 10.00, 11.01]
    labs = ["²⁴Mg", "²⁵Mg", "²⁶Mg"]
    ax.bar(m, ab, width=0.12, color=[GREEN, AQUA, BLUE], edgecolor=INK, lw=0.6)
    for x, y, l in zip(m, ab, labs):
        ax.text(x, y + 2, f"{l}\n{y:.2f}%", ha="center", fontsize=8.5, linespacing=1.1)
    avg = sum(a * b for a, b in zip(m, ab)) / 100
    ax.axvline(avg, color=RED, lw=1.2, ls="--")
    ax.text(avg + 0.04, 55, f"average atomic mass\n= {avg:.2f} amu", color=RED, fontsize=8.5, linespacing=1.15)
    ax.set_xlim(23.5, 26.5)
    ax.set_ylim(0, 100)
    ax.set_xlabel("mass (amu)")
    ax.set_ylabel("abundance (%)")
    clean_axes(ax)
    save(fig, "mgspec")


def fig_weighted():
    fig, ax = canvas(6.6, 2.4, (34.2, 37.8), (-1.0, 2.2))
    ax.set_aspect("auto")
    ax.plot([34.4, 37.6], [0, 0], color=INK, lw=2.2, solid_capstyle="round")
    for x in (35, 36, 37):
        ax.plot([x, x], [-0.12, 0.12], color=INK, lw=1)
        ax.text(x, -0.35, f"{x}", ha="center", fontsize=8, color=MUTED, va="top")
    ax.plot(34.96885, 0.62, "o", ms=30, color=GREEN, mec=INK, mew=0.8)
    ax.plot(36.96590, 0.36, "o", ms=16, color=AQUA, mec=INK, mew=0.8)
    ax.text(34.96885, 1.45, "³⁵Cl: 34.969 amu, 75.76%", ha="center", fontsize=8.5, color=GREEN)
    ax.text(36.96590, 1.0, "³⁷Cl: 36.966 amu, 24.24%", ha="center", fontsize=8.5, color=AQUA)
    avg = 0.7576 * 34.96885 + 0.2424 * 36.96590
    ax.add_patch(Polygon([(avg - 0.08, -0.55), (avg + 0.08, -0.55), (avg, -0.05)], closed=True, facecolor=RED,
                         edgecolor=INK, lw=0.6))
    ax.text(avg + 0.12, -0.75, f"balance point = average = {avg:.2f} amu", fontsize=8.5, color=RED, va="center")
    save(fig, "weighted")


# ---------------------------------------------------------------- 2.4

def stick(ax, p, q, lw=3.0, z=2):
    ax.plot([p[0], q[0]], [p[1], q[1]], color="#8a8f99", lw=lw, zorder=z, solid_capstyle="round")


def fig_reps():
    fig, ax = canvas(7.2, 3.6, (0, 16.4), (-0.4, 8.0))
    heads = ["molecular\nformula", "structural\nformula", "ball-and-stick\nmodel", "space-filling\nmodel"]
    for k, h in enumerate(heads):
        ax.text(2.6 + k * 3.9, 7.45, h, ha="center", va="center", fontsize=8.5, fontweight="bold", linespacing=1.1)
    ax.text(0.2, 4.9, "water", rotation=90, ha="center", va="center", fontsize=8.5, color=MUTED)
    ax.text(0.2, 1.7, "methane", rotation=90, ha="center", va="center", fontsize=8.5, color=MUTED)
    rows = [
        ("H₂O", 4.9, [("O", 0, 0.12), ("H", -0.62, -0.38), ("H", 0.62, -0.38)], [(0, 1), (0, 2)]),
        ("CH₄", 1.7, [("H", 0.18, 0.62), ("C", 0, 0), ("H", 0, 0.72), ("H", -0.66, -0.34), ("H", 0.66, -0.34),
                      ("H", 0.18, -0.48)][1:], [(0, 1), (0, 2), (0, 3), (0, 4)]),
    ]
    for formula, y, atoms, bonds in rows:
        ax.text(2.6, y, formula, ha="center", va="center", fontsize=15)
        sx = 6.5
        pos = [(sx + dx * 1.35, y + dy * 1.35) for _, dx, dy in atoms]
        if formula == "CH₄":
            pos = [(sx, y), (sx, y + 1.0), (sx - 1.0, y), (sx + 1.0, y), (sx, y - 1.0)]
        for i, j in bonds:
            ax.plot([pos[i][0], pos[j][0]], [pos[i][1], pos[j][1]], color=INK, lw=1.2, zorder=1)
        for (el, _, _), p in zip(atoms, pos):
            ax.add_patch(Circle(p, 0.26, facecolor="white", edgecolor="none", zorder=2))
            ax.text(p[0], p[1], el, ha="center", va="center", fontsize=11, zorder=3)
        bx = 10.4
        bpos = [(bx + dx * 1.45, y + dy * 1.45) for _, dx, dy in atoms]
        for i, j in bonds:
            stick(ax, bpos[i], bpos[j])
        order = sorted(range(len(atoms)), key=lambda i: atoms[i][2] if formula == "CH₄" else 0, reverse=True)
        for i in order:
            atom(ax, atoms[i][0], *bpos[i], scale=0.85, z=3 + (len(atoms) - order.index(i)) * 0.01)
        fx = 14.3
        for i in order:
            el, dx, dy = atoms[i]
            atom(ax, el, fx + dx * 0.95, y + dy * 0.95, scale=1.85, z=3 + (len(atoms) - order.index(i)) * 0.01)
    legend(ax, (("C", "carbon"), ("O", "oxygen"), ("H", "hydrogen")), 5.6, -0.15, step=2.5, scale=0.7, fs=7.5)
    save(fig, "reps")


def fig_empirical():
    fig, ax = canvas(6.8, 2.8, (0, 15), (0, 6.2))
    mols = [("formaldehyde", "CH₂O", "÷ 1"), ("acetic acid (vinegar)", "C₂H₄O₂", "÷ 2"),
            ("glucose (blood sugar)", "C₆H₁₂O₆", "÷ 6")]
    for k, (name, f, d) in enumerate(mols):
        y = 5.0 - k * 1.9
        rbox(ax, 3.0, y, 3.4, 1.15, f"{f}\n", fc=SOFT_BLUE, ec=BLUE, fs=12)
        ax.text(3.0, y - 0.3, name, ha="center", va="center", fontsize=7.5, color=MUTED)
        arrow(ax, 4.85, y, 9.55, 3.1 + (1 - k) * 0.35, color=MUTED, lw=1.1)
        ax.text(6.9, (y + 3.1 + (1 - k) * 0.35) / 2 + 0.3, d, ha="center", fontsize=9, color=ORANGE)
    rbox(ax, 11.6, 3.1, 4.2, 1.5, "CH₂O\n", fc=SOFT_GREEN, ec=GREEN, fs=15, weight="bold")
    ax.text(11.6, 2.75, "same empirical formula", ha="center", fontsize=7.5, color=GREEN)
    ax.text(11.6, 1.2, "1 C : 2 H : 1 O, the smallest\nwhole-number ratio", ha="center", fontsize=8,
            color=INK, linespacing=1.15)
    save(fig, "empirical")


def chain(ax, x0, y, atoms, gap=1.15, fs=12):
    xs = [x0 + i * gap for i in range(len(atoms) + 2)]
    seq = ["H"] + atoms + ["H"]
    for i in range(len(seq) - 1):
        ax.plot([xs[i] + 0.28, xs[i + 1] - 0.28], [y, y], color=INK, lw=1.1)
    for x, s in zip(xs, seq):
        ax.text(x, y, s, ha="center", va="center", fontsize=fs, color=RED if s == "O" else INK)
        if s == "C":
            for dy in (1, -1):
                ax.plot([x, x], [y + dy * 0.3, y + dy * 0.85], color=INK, lw=1.1)
                ax.text(x, y + dy * 1.12, "H", ha="center", va="center", fontsize=fs)
    return xs


def fig_isomers():
    fig, ax = canvas(7.0, 2.6, (0, 16), (-1.3, 4.6))
    panel(ax, 0.2, -1.1, 7.6, 5.3)
    panel(ax, 8.2, -1.1, 7.6, 5.3)
    chain(ax, 1.4, 2.0, ["C", "C", "O"])
    chain(ax, 9.4, 2.0, ["C", "O", "C"])
    ax.text(4.0, 3.75, "ethanol", ha="center", fontsize=9.5, fontweight="bold")
    ax.text(12.0, 3.75, "dimethyl ether", ha="center", fontsize=9.5, fontweight="bold")
    ax.text(4.0, -0.15, "CH₃CH₂OH, boils at 78 °C", ha="center", fontsize=8.5)
    ax.text(12.0, -0.15, "CH₃OCH₃, boils at −24 °C", ha="center", fontsize=8.5)
    ax.text(4.0, -0.7, "liquid you can drink (in moderation)", ha="center", fontsize=7.5, color=MUTED)
    ax.text(12.0, -0.7, "a gas at room temperature", ha="center", fontsize=7.5, color=MUTED)
    save(fig, "isomers")


# ---------------------------------------------------------------- 2.5

def draw_ptable(ax, color_of, label_of=None, fs=6.5, f_block=True, x0=0.6, top=10.0):
    def cell(x, y, sym):
        fc, tc = color_of(sym)
        ax.add_patch(Rectangle((x, y), 0.96, 0.96, facecolor=fc, edgecolor="white", lw=0.8))
        ax.text(x + 0.48, y + 0.46, label_of(sym) if label_of else sym, ha="center", va="center", fontsize=fs,
                color=tc)

    for r, row in enumerate(PT):
        for c, sym in enumerate(row.split()):
            if sym == ".":
                continue
            if sym in ("*", "**"):
                ax.text(c + x0 + 0.48, top - r - 0.95 + 0.46, sym, ha="center", va="center", fontsize=7, color=MUTED)
                continue
            cell(c + x0, top - r - 0.95, sym)
    if f_block:
        for r, row in enumerate(F_BLOCK):
            ax.text(x0 + 1.4, top - 8.05 - r + 0.46, "*" * (r + 1), ha="center", va="center", fontsize=7,
                    color=MUTED)
            for c, sym in enumerate(row.split()):
                cell(x0 + 2.0 + c, top - 8.05 - r, sym)


def fig_diatomic():
    fig, ax = canvas(7.0, 3.2, (0, 19.0), (1.9, 10.4))
    di, other = {"H", "N", "O", "F", "Cl", "Br", "I"}, {"P": "P₄", "S": "S₈"}

    def color_of(s):
        if s in di:
            return BLUE, "white"
        if s in other:
            return ORANGE, "white"
        return "#eef0f4", "#9aa0ab"

    draw_ptable(ax, color_of, lambda s: s + "₂" if s in di else other.get(s, s), f_block=False)
    ax.add_patch(Rectangle((3.6, 8.3), 0.5, 0.5, facecolor=BLUE))
    ax.text(4.3, 8.55, "diatomic: H₂ N₂ O₂ F₂ Cl₂ Br₂ I₂", va="center", fontsize=8)
    ax.add_patch(Rectangle((3.6, 7.45), 0.5, 0.5, facecolor=ORANGE))
    ax.text(4.3, 7.7, "bigger molecules: P₄ and S₈", va="center", fontsize=8)
    ax.text(9.6, 2.35, "N, O, F, Cl, Br and I make a \"7\" shape that starts at element 7 (nitrogen), plus H up top",
            ha="center", fontsize=7.5, color=MUTED)
    save(fig, "diatomic")


FAMILY = {
    "alkali": ("#f6b4b4", "alkali metals"), "alkaline": ("#fbd3a6", "alkaline earth metals"),
    "transition": ("#cfe0f7", "transition metals"), "inner": ("#e2d9f7", "inner transition metals"),
    "main": ("#e6e8ec", "other main-group"), "pnictogen": ("#c7ecd8", "pnictogens"),
    "chalcogen": ("#fff0b3", "chalcogens"), "halogen": ("#bfeef2", "halogens"), "noble": ("#f9cde3", "noble gases"),
}


def family(sym):
    for r, row in enumerate(PT):
        cols = row.split()
        if sym in cols:
            g = cols.index(sym) + 1
            break
    else:
        return "inner"
    if sym == "H":
        return "main"
    return {1: "alkali", 2: "alkaline", 15: "pnictogen", 16: "chalcogen", 17: "halogen", 18: "noble"}.get(
        g, "transition" if 3 <= g <= 12 else "main")


def fig_ptregions():
    fig, ax = canvas(7.4, 5.0, (-0.6, 19.2), (-1.9, 11.2))
    draw_ptable(ax, lambda s: (FAMILY[family(s)][0], INK))
    for g in range(1, 19):
        row = 0 if g in (1, 18) else 1 if g in (2, 13, 14, 15, 16, 17) else 3
        ax.text(g - 1 + 0.6 + 0.48, 10.0 - row + 0.18, str(g), ha="center", va="bottom", fontsize=7, color=BLUE)
    for p in range(1, 8):
        ax.text(0.25, 10.0 - p + 0.05 + 0.46, str(p), ha="center", va="center", fontsize=7, color=ORANGE)
    ax.text(0.25, 10.55, "period", ha="center", fontsize=7, color=ORANGE)
    ax.text(9.6, 10.75, "group", ha="center", fontsize=7, color=BLUE)
    items = list(FAMILY.values())
    for i, (col, lab) in enumerate(items):
        x = 0.6 + (i % 3) * 6.2
        y = -0.85 - (i // 3) * 0.55 + 0.55
        ax.add_patch(Rectangle((x, y - 0.2), 0.45, 0.4, facecolor=col, edgecolor=MUTED, lw=0.5))
        ax.text(x + 0.6, y, lab, va="center", fontsize=7.5)
    save(fig, "ptregions")


def fig_elembox():
    fig, ax = canvas(5.4, 2.4, (0, 11.5), (0, 5.0))
    ax.add_patch(Rectangle((1.0, 0.5), 3.6, 4.0, facecolor=SOFT_BLUE, edgecolor=BLUE, lw=1.4))
    ax.text(2.8, 3.95, "6", ha="center", va="center", fontsize=14)
    ax.text(2.8, 2.65, "C", ha="center", va="center", fontsize=34, fontweight="bold")
    ax.text(2.8, 1.5, "carbon", ha="center", va="center", fontsize=10)
    ax.text(2.8, 0.95, "12.011", ha="center", va="center", fontsize=10)
    for y0, y1, t, col in ((3.95, 4.3, "atomic number (number of protons)", GREEN),
                           (2.65, 3.0, "symbol", INK), (1.5, 1.85, "name", INK),
                           (0.95, 0.75, "average atomic mass (amu)", RED)):
        ax.annotate(t, (3.6, y0), (5.3, y1), fontsize=8.5, color=col, va="center",
                    arrowprops=dict(arrowstyle="-", color=col, lw=0.8))
    save(fig, "elembox")


# ---------------------------------------------------------------- 2.6

def shells(ax, cx, cy, z, counts, color, hl=None, lost=False):
    ax.add_patch(Circle((cx, cy), 0.42, facecolor=color, edgecolor=INK, lw=0.8, zorder=4))
    ax.text(cx, cy, f"{z}+", ha="center", va="center", fontsize=7.5, color="white", fontweight="bold", zorder=5)
    for k, n in enumerate(counts):
        r = 0.75 + 0.42 * k
        ax.add_patch(Circle((cx, cy), r, facecolor="none", edgecolor=GRID, lw=0.9, zorder=2))
        for i in range(n):
            a = 2 * math.pi * i / n + 0.3 * k + math.pi / 2
            special = hl is not None and k == len(counts) - 1 and i == hl
            ax.add_patch(Circle((cx + r * math.cos(a), cy + r * math.sin(a)), 0.1 if not special else 0.13,
                                facecolor=RED if special else BLUE, edgecolor=INK, lw=0.4, zorder=5))


def fig_ions():
    fig, ax = canvas(7.2, 4.4, (0, 16.4), (-0.3, 9.7))
    shells(ax, 2.4, 7.0, 11, (2, 8, 1), "#9b59d0", hl=0)
    shells(ax, 8.6, 7.0, 11, (2, 8), "#9b59d0")
    arrow(ax, 4.6, 7.0, 6.4, 7.0)
    ax.text(5.5, 7.35, "loses 1 e⁻", ha="center", fontsize=8, color=RED)
    ax.text(2.4, 4.85, "Na atom: 11 p, 11 e⁻", ha="center", fontsize=8.5)
    ax.text(8.6, 4.85, "Na⁺ ion: 11 p, 10 e⁻", ha="center", fontsize=8.5, fontweight="bold")
    ax.text(11.5, 7.2, "charge = 11 − 10 = +1", fontsize=8.5, color="#9b59d0")
    ax.text(11.5, 6.6, "same 10 electrons as neon", fontsize=8, color=MUTED)
    shells(ax, 2.4, 2.4, 17, (2, 8, 7), "#3fbf4f")
    shells(ax, 8.6, 2.4, 17, (2, 8, 8), "#3fbf4f", hl=7)
    arrow(ax, 4.6, 2.4, 6.4, 2.4)
    ax.text(5.5, 2.75, "gains 1 e⁻", ha="center", fontsize=8, color=RED)
    ax.text(2.4, 0.05, "Cl atom: 17 p, 17 e⁻", ha="center", fontsize=8.5)
    ax.text(8.6, 0.05, "Cl⁻ ion: 17 p, 18 e⁻", ha="center", fontsize=8.5, fontweight="bold")
    ax.text(11.5, 2.6, "charge = 17 − 18 = −1", fontsize=8.5, color="#2c9a3a")
    ax.text(11.5, 2.0, "same 18 electrons as argon", fontsize=8, color=MUTED)
    save(fig, "ions")


def fig_charges():
    fig, ax = canvas(7.2, 3.8, (-0.4, 19.0), (-0.2, 9.0))
    groups = [1, 2, 13, 14, 15, 16, 17, 18]
    table = {
        1: ["H⁺ / H⁻", "Li⁺", "Na⁺", "K⁺", "Rb⁺", "Cs⁺"],
        2: ["", "", "Mg²⁺", "Ca²⁺", "Sr²⁺", "Ba²⁺"],
        13: ["", "", "Al³⁺", "", "", ""],
        14: ["", "", "", "", "", ""],
        15: ["", "N³⁻", "P³⁻", "", "", ""],
        16: ["", "O²⁻", "S²⁻", "Se²⁻", "", ""],
        17: ["", "F⁻", "Cl⁻", "Br⁻", "I⁻", ""],
        18: ["", "", "", "", "", ""],
    }
    head = {1: ("+1", RED), 2: ("+2", ORANGE), 13: ("+3", YELLOW), 14: ("", MUTED), 15: ("−3", AQUA),
            16: ("−2", BLUE), 17: ("−1", VIOLET), 18: ("no ions", MUTED)}
    xs = {1: 0.4, 2: 2.4, 13: 9.6, 14: 11.6, 15: 13.6, 16: 15.6, 17: 17.6}
    xs[18] = 17.6 + 0.0
    xs = {1: 0.0, 2: 2.0, 13: 8.2, 14: 10.2, 15: 12.2, 16: 14.2, 17: 16.2}
    for g in groups[:-1]:
        x = xs[g]
        lab, col = head[g]
        ax.text(x + 0.9, 8.45, f"group {g}", ha="center", fontsize=7.5, color=MUTED)
        ax.text(x + 0.9, 7.85, lab, ha="center", fontsize=9, color=col, fontweight="bold")
        for r, t in enumerate(table[g]):
            y = 6.6 - r * 1.15
            filled = t != ""
            ax.add_patch(Rectangle((x, y), 1.8, 1.05, facecolor=col if filled else "#f2f3f6",
                                   edgecolor="white", lw=1, alpha=0.9 if filled else 1))
            if filled:
                ax.text(x + 0.9, y + 0.52, t, ha="center", va="center", fontsize=8 if "/" in t else 9,
                        color="white" if col not in (YELLOW,) else INK, fontweight="bold")
    ax.add_patch(Rectangle((4.0, 0.85), 4.0, 5.8, facecolor="#e8eefa", edgecolor="white"))
    ax.text(6.0, 4.4, "transition\nmetals", ha="center", va="center", fontsize=8.5, linespacing=1.15)
    ax.text(6.0, 2.9, "charge varies\n(Fe²⁺ or Fe³⁺)", ha="center", va="center", fontsize=7.5, color=MUTED,
            linespacing=1.15)
    ax.text(11.1, 0.35, "group 14 rarely forms simple ions, and group 18 (noble gases) doesn't at all", ha="center",
            fontsize=7.5, color=MUTED)
    save(fig, "charges")


def fig_chargebal():
    fig, ax = canvas(7.0, 3.2, (0, 15.6), (-0.2, 7.0))
    ax.text(0.2, 6.3, "aluminum oxide", fontsize=9, fontweight="bold")
    for i in range(2):
        ion(ax, "Al³⁺", 1.0 + i * 1.2, 4.8, "#8f8f8f", r=0.5, fs=8)
    for i in range(3):
        ion(ax, "O²⁻", 4.6 + i * 1.2, 4.8, RED, r=0.5, fs=8)
    ax.text(2.1, 3.75, "2 × (+3) = +6", ha="center", fontsize=8.5, color=INK)
    ax.text(5.8, 3.75, "3 × (−2) = −6", ha="center", fontsize=8.5, color=INK)
    ax.text(8.7, 4.8, "+6 − 6 = 0", fontsize=10, va="center", color=GREEN)
    arrow(ax, 11.8, 4.8, 12.6, 4.8)
    ax.text(12.8, 4.8, "Al₂O₃", fontsize=14, va="center")
    ax.text(0.2, 2.6, "calcium phosphate", fontsize=9, fontweight="bold")
    for i in range(3):
        ion(ax, "Ca²⁺", 1.0 + i * 1.2, 1.1, "#6a7480", r=0.5, fs=8)
    for i in range(2):
        ax.add_patch(FancyBboxPatch((5.0 + i * 1.6 - 0.65, 1.1 - 0.45), 1.3, 0.9,
                                    boxstyle="round,pad=0,rounding_size=0.3", facecolor=ORANGE, edgecolor=INK,
                                    lw=0.8, zorder=3))
        ax.text(5.0 + i * 1.6, 1.1, "PO₄³⁻", ha="center", va="center", fontsize=8, color="white",
                fontweight="bold", zorder=4)
    ax.text(2.2, 0.05, "3 × (+2) = +6", ha="center", fontsize=8.5)
    ax.text(5.8, 0.05, "2 × (−3) = −6", ha="center", fontsize=8.5)
    ax.text(8.7, 1.1, "+6 − 6 = 0", fontsize=10, va="center", color=GREEN)
    arrow(ax, 11.8, 1.1, 12.6, 1.1)
    ax.text(12.8, 1.1, "Ca₃(PO₄)₂", fontsize=14, va="center")
    save(fig, "chargebal")


def fig_nacl():
    fig, ax = canvas(6.6, 3.0, (0, 14.4), (-0.4, 6.2))
    for i in range(6):
        for j in range(5):
            x, y = 0.8 + i * 1.05, 0.6 + j * 1.05
            if (i + j) % 2:
                ax.add_patch(Circle((x, y), 0.48, facecolor="#3fbf4f", edgecolor=INK, lw=0.6, zorder=2))
                ax.text(x, y, "Cl⁻", ha="center", va="center", fontsize=6.5, color="white", zorder=3)
            else:
                ax.add_patch(Circle((x, y), 0.3, facecolor="#9b59d0", edgecolor=INK, lw=0.6, zorder=3))
                ax.text(x, y, "Na⁺", ha="center", va="center", fontsize=5.5, color="white", zorder=4)
    ax.add_patch(FancyBboxPatch((2.9 - 0.55, 2.7 - 0.6), 2.2, 1.2, boxstyle="round,pad=0,rounding_size=0.3",
                                facecolor="none", edgecolor=ORANGE, lw=1.6, ls="--", zorder=5))
    ax.text(7.6, 4.75, "dashed box = one formula unit,", fontsize=8.5, color=ORANGE)
    ax.text(7.6, 4.25, "1 Na⁺ for every 1 Cl⁻", fontsize=8.5, color=ORANGE)
    ax.text(7.6, 3.3, "no separate molecules: every ion", fontsize=8.5)
    ax.text(7.6, 2.8, "is surrounded by ions of the", fontsize=8.5)
    ax.text(7.6, 2.3, "opposite charge, so we write", fontsize=8.5)
    ax.text(7.6, 1.8, "the simplest ratio, NaCl", fontsize=8.5)
    ax.text(7.6, 0.6, "(a 2D slice of a 3D crystal)", fontsize=7.5, color=MUTED)
    save(fig, "nacl")


# ---------------------------------------------------------------- 2.7

def fig_naming():
    fig, ax = canvas(7.2, 4.4, (-0.6, 17.4), (0, 10.0))
    L, R = 3.75, 12.65
    rbox(ax, 8.2, 9.3, 2.8, 0.7, "compound", fc="#2b3040", ec="#2b3040", tc="white", weight="bold")
    ax.text(8.2, 8.45, "metal or NH₄⁺ in it?", ha="center", fontsize=8.5, fontstyle="italic", color=MUTED)
    arrow(ax, 7.2, 8.2, L + 0.4, 7.35, color=GREEN)
    arrow(ax, 9.2, 8.2, R - 0.4, 7.35, color=RED)
    ax.text(5.6, 8.0, "yes", fontsize=8, color=GREEN)
    ax.text(10.7, 8.0, "no", fontsize=8, color=RED)
    rbox(ax, L, 6.9, 2.8, 0.7, "ionic", fc=SOFT_BLUE, ec=BLUE, weight="bold")
    rbox(ax, R, 6.9, 2.8, 0.7, "molecular", fc=SOFT_ORANGE, ec=ORANGE, weight="bold")
    for cx, q in ((L, "metal has more than\none possible charge?"), (R, "starts with H and\ndissolved in water?")):
        ax.text(cx, 6.05, q, ha="center", va="center", fontsize=8, fontstyle="italic", color=MUTED, linespacing=1.1)
        arrow(ax, cx - 0.7, 5.5, cx - 1.85, 4.75, color=GREEN)
        arrow(ax, cx + 0.7, 5.5, cx + 1.85, 4.75, color=RED)
        ax.text(cx - 1.5, 5.25, "yes", fontsize=8, color=GREEN, ha="right")
        ax.text(cx + 1.5, 5.25, "no", fontsize=8, color=RED)
    w = 4.1
    rbox(ax, L - 2.15, 3.9, w, 1.35, "Roman numeral\nFeCl₃ = iron(III)\nchloride", fc="white",
         ec=BLUE, fs=7.5)
    rbox(ax, L + 2.15, 3.9, w, 1.35, "just the ion names\nNaCl = sodium\nchloride", fc="white", ec=BLUE,
         fs=7.5)
    rbox(ax, R - 2.15, 3.9, w, 1.35, "acid\nHCl(aq) =\nhydrochloric acid", fc="white", ec=ORANGE, fs=7.5)
    rbox(ax, R + 2.15, 3.9, w, 1.35, "Greek prefixes\nN₂O₄ = dinitrogen\ntetroxide", fc="white", ec=ORANGE,
         fs=7.5)
    rbox(ax, R - 2.15, 1.35, 5.4, 1.55, "-ide  →  hydro- … -ic acid\n-ate  →  -ic acid\n-ite  →  -ous acid",
         fc=SOFT_GRAY, ec=MUTED, fs=8)
    arrow(ax, R - 2.15, 3.15, R - 2.15, 2.2, color=MUTED, lw=1)
    ax.text(L, 1.6, "ionic names never use\nmono-, di-, tri- ...", ha="center", va="center", fontsize=8,
            color=BLUE, linespacing=1.15)
    save(fig, "naming")


def fig_oxyanions():
    fig, ax = canvas(7.2, 3.1, (0, 17.4), (-0.4, 6.8))
    rows = [("ClO₄⁻", "perchlorate", "HClO₄", "perchloric acid", VIOLET),
            ("ClO₃⁻", "chlorate", "HClO₃", "chloric acid", BLUE),
            ("ClO₂⁻", "chlorite", "HClO₂", "chlorous acid", AQUA),
            ("ClO⁻", "hypochlorite", "HClO", "hypochlorous acid", GREEN)]
    heads = ["ion", "ion name", "acid", "acid name"]
    xs = [3.0, 5.7, 9.6, 12.6]
    for x, h in zip(xs, heads):
        ax.text(x, 6.25, h, ha="center", fontsize=8.5, fontweight="bold", color=MUTED)
    for i, (ionf, ionn, acid, an, col) in enumerate(rows):
        y = 5.2 - i * 1.3
        ax.add_patch(FancyBboxPatch((1.9, y - 0.48), 13.0, 0.96, boxstyle="round,pad=0,rounding_size=0.25",
                                    facecolor=col, alpha=0.13, edgecolor="none"))
        ax.text(xs[0], y, ionf, ha="center", va="center", fontsize=11)
        ax.text(xs[1], y, ionn, ha="center", va="center", fontsize=9, color=col, fontweight="bold")
        arrow(ax, 7.4, y, 8.5, y, color=MUTED, lw=1, ms=8)
        ax.text(xs[2], y, acid, ha="center", va="center", fontsize=11)
        ax.text(xs[3], y, an, ha="center", va="center", fontsize=9, color=col, fontweight="bold")
    arrow(ax, 1.0, 1.0, 1.0, 5.6, color=RED, lw=1.6)
    ax.text(0.55, 3.3, "more oxygen", rotation=90, ha="center", va="center", fontsize=8, color=RED)
    ax.text(15.2, 4.55, "-ate → -ic", fontsize=8, color=BLUE, ha="left", va="center")
    ax.text(15.2, 3.25, "-ite → -ous", fontsize=8, color=AQUA, ha="left", va="center")
    save(fig, "oxyanions")


def fig_hydrate():
    fig, ax = canvas(6.6, 2.5, (0, 14.4), (-0.6, 5.0))
    import random
    rnd = random.Random(9)

    def dish(x, fill, n):
        ax.add_patch(Polygon([(x - 1.6, 1.8), (x + 1.6, 1.8), (x + 1.3, 1.1), (x - 1.3, 1.1)], closed=True,
                             facecolor="#f4f5f7", edgecolor=INK, lw=1.2, zorder=2))
        for _ in range(n):
            px, py = rnd.uniform(x - 1.1, x + 1.1), rnd.uniform(1.85, 2.2)
            ax.add_patch(Polygon([(px - 0.18, py), (px, py + 0.22), (px + 0.18, py), (px, py - 0.12)], closed=True,
                                 facecolor=fill, edgecolor=INK, lw=0.4, zorder=3))

    dish(2.6, "#2f7fd8", 16)
    dish(10.6, "#f7f7f2", 16)
    ax.text(2.6, 0.55, "CuSO₄·5H₂O", ha="center", fontsize=10)
    ax.text(2.6, -0.1, "blue, copper(II) sulfate pentahydrate", ha="center", fontsize=7.5, color=MUTED)
    ax.text(10.6, 0.55, "CuSO₄", ha="center", fontsize=10)
    ax.text(10.6, -0.1, "white, anhydrous (no water)", ha="center", fontsize=7.5, color=MUTED)
    arrow(ax, 4.9, 1.8, 8.3, 1.8, lw=1.6)
    ax.text(6.6, 2.15, "heat", ha="center", fontsize=8.5, color=ORANGE)
    for dx in (-0.3, 0.1, 0.5):
        ys = [2.9 + t * 0.15 for t in range(10)]
        ax.plot([10.6 + dx + 0.15 * math.sin(t * 1.2) for t in range(10)], ys, color=MUTED, lw=1)
    ax.text(11.6, 4.1, "5 H₂O(g) leaves", fontsize=8, color=MUTED)
    save(fig, "hydrate")


ALL = [fig_dalton, fig_definite, fig_multiple, fig_cathode, fig_millikan, fig_drops, fig_goldfoil, fig_models,
       fig_timeline, fig_atom, fig_symbol, fig_hisotopes, fig_massspec, fig_mgspec, fig_weighted, fig_reps,
       fig_empirical, fig_isomers, fig_diatomic, fig_ptregions, fig_elembox, fig_ions, fig_charges, fig_chargebal,
       fig_nacl, fig_naming, fig_oxyanions, fig_hydrate]


if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
