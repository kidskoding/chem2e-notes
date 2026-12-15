"""Draws every figure for the Chapter 11 notes as SVG (run: python3 make_figures.py)."""
import math
import re
import sys
from pathlib import Path

import matplotlib
import matplotlib.patches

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
    "K": ("#8e44ad", 0.38),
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

def level(ax, x0, x1, y, text, color=INK, lw=2.4, side="right", fs=9.5, dy=0.0):
    ax.plot([x0, x1], [y, y], color=color, lw=lw, solid_capstyle="butt", zorder=3)
    if side == "right":
        ax.text(x1 + 0.2, y + dy, text, ha="left", va="center", fontsize=fs, color=INK)
    elif side == "left":
        ax.text(x0 - 0.2, y + dy, text, ha="right", va="center", fontsize=fs, color=INK)
    else:
        ax.text((x0 + x1) / 2, y + 0.22 + dy, text, ha="center", va="bottom", fontsize=fs, color=INK)


def plot_style(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.grid(color=GRID, lw=0.6)
    ax.set_axisbelow(True)


HG = "#a9afba"
HG_DARK = "#7d8390"
GAS = "#d9e9f8"


def gas_dots(ax, x0, y0, w, h, n, seed, color=BLUE, r=0.11, arrows=0.0, gap=None, z=4):
    """Scatter n gas particles in a box, kept apart; optional random motion arrows of length `arrows`."""
    import random
    rnd = random.Random(seed)
    gap = gap or 3.2 * r
    pts, tries = [], 0
    while len(pts) < n and tries < 20000:
        tries += 1
        px, py = x0 + r + rnd.random() * (w - 2 * r), y0 + r + rnd.random() * (h - 2 * r)
        if all((px - a) ** 2 + (py - b) ** 2 > gap ** 2 for a, b in pts):
            pts.append((px, py))
    for px, py in pts:
        if arrows:
            ang = rnd.random() * 2 * math.pi
            ln = arrows * (0.6 + rnd.random() * 0.8)
            ca, sa = math.cos(ang), math.sin(ang)
            arrow(ax, px + r * ca, py + r * sa, px + (r + ln) * ca, py + (r + ln) * sa, color=MUTED, lw=0.8,
                  ms=6, z=z - 1)
        ax.add_patch(Circle((px, py), r, facecolor=color, edgecolor=INK, lw=0.5, zorder=z))
    return pts


def water(ax, x, y, toward, o_first=True, scale=0.62):
    """A water molecule at (x, y) with its O end (or its H end) aimed at the point `toward`."""
    ang = math.degrees(math.atan2(toward[1] - y, toward[0] - x))
    rot = ang - 90 if o_first else ang + 90
    molecule(ax, "H2O", x, y, scale, math.radians(rot))


# ---------------------------------------------------------------- 11.1

def fig_steps():
    fig, axs = plt.subplots(1, 2, figsize=(7.2, 3.6))
    cases = (
        ("exothermic (like NaOH)", -1.2, BLUE, "solution ends up\nlower: ΔH < 0"),
        ("endothermic (like NH₄NO₃)", 0.9, ORANGE, "solution ends up\nhigher: ΔH > 0"),
    )
    for ax, (title, end, color, note) in zip(axs, cases):
        ax.set_xlim(0, 8.2)
        ax.set_ylim(-2.2, 6.2)
        ax.axis("off")
        lv = [0, 2.4, 4.6, end]
        xs = [(0.3, 1.7), (2.1, 3.5), (3.9, 5.3), (5.7, 7.1)]
        labels = ["solute +\nsolvent", "solute\nspread out", "solvent\nspread out too", "solution"]
        for (a, b), y, t in zip(xs, lv, labels):
            ax.plot([a, b], [y, y], color=INK if t != "solution" else color, lw=2.4, solid_capstyle="butt")
            ax.text((a + b) / 2, y + 0.18, t, ha="center", va="bottom", fontsize=7.8, linespacing=1.15)
        arrow(ax, 1.9, 0.1, 1.9, 2.3, color=ORANGE, lw=1.4, ms=9)
        ax.text(2.0, 1.2, "step 1", ha="left", va="center", fontsize=7.6, color=ORANGE)
        arrow(ax, 3.7, 2.5, 3.7, 4.5, color=ORANGE, lw=1.4, ms=9)
        ax.text(3.8, 3.5, "step 2", ha="left", va="center", fontsize=7.6, color=ORANGE)
        arrow(ax, 5.5, 4.5, 5.5, end + 0.1, color=BLUE, lw=1.4, ms=9)
        ax.text(5.42, (4.6 + end) / 2 + 0.3, "step 3\n(solvation)", ha="right", va="center", fontsize=7.6,
                color=BLUE, linespacing=1.1)
        ax.plot([0.3, 7.6], [0, 0], color=MUTED, lw=0.8, ls=":")
        arrow(ax, 7.5, 0, 7.5, end, color=color, lw=1.8, ms=10)
        ax.text(7.25, 2.7, note, ha="center", va="center", fontsize=7.8, color=color,
                linespacing=1.15)
        ax.text(4.1, 6.0, title, ha="center", va="center", fontsize=9.5, fontweight="bold")
        arrow(ax, 0.05, -1.9, 0.05, 5.6, color=MUTED, lw=1.0, ms=8)
        ax.text(-0.1, 1.8, "enthalpy", rotation=90, ha="right", va="center", fontsize=8.5, color=MUTED)
    fig.subplots_adjust(wspace=0.12)
    save(fig, "steps")


# ---------------------------------------------------------------- 11.2

def fig_hydration():
    fig, ax = canvas(7.0, 3.6, (-0.4, 11.6), (-0.6, 5.6))
    for i in range(4):
        for j in range(5):
            x, y = 0.4 + i * 0.78, 0.6 + j * 0.78
            if (i + j) % 2 == 0:
                ion(ax, "K⁺", x, y, ATOM["K"][0], r=0.30, fs=7)
            else:
                ion(ax, "Cl⁻", x, y, ATOM["Cl"][0], r=0.36, fs=7)
    ax.text(1.55, -0.3, "solid KCl", ha="center", va="top", fontsize=9)
    for (cx, cy), lab, col, r, o_first in (((6.0, 3.5), "K⁺", ATOM["K"][0], 0.30, True),
                                          ((9.4, 1.9), "Cl⁻", ATOM["Cl"][0], 0.36, False)):
        ion(ax, lab, cx, cy, col, r=r, fs=8)
        for k in range(6):
            a = math.radians(30 + k * 60)
            d = 0.95 if o_first else 1.15
            water(ax, cx + d * math.cos(a), cy + d * math.sin(a), (cx, cy), o_first=o_first)
    ax.text(6.0, 1.75, "O ends face K⁺", ha="center", va="top", fontsize=8.5, color=INK)
    ax.text(9.4, 0.1, "H ends face Cl⁻", ha="center", va="top", fontsize=8.5, color=INK)
    for k, (x, y) in enumerate(((4.2, 0.9), (4.3, 4.4), (7.9, 4.8), (7.7, 0.5), (11.0, 4.2), (4.5, 2.6))):
        water(ax, x, y, (x + 1, y + (k % 3 - 1)), o_first=True)
    arrow(ax, 3.35, 2.6, 4.9, 3.2, color=MUTED, lw=1.2, ms=10, rad=-0.2)
    save(fig, "hydration")


def bulb(ax, x, y, glow):
    if glow:
        ax.add_patch(Circle((x, y), 0.62 * glow + 0.3, facecolor=YELLOW, alpha=0.22 * glow + 0.1, edgecolor="none",
                            zorder=1))
    ax.add_patch(Circle((x, y), 0.3, facecolor="#fff4c4" if glow else "white", edgecolor=INK, lw=1.0, zorder=3))
    ax.add_patch(Rectangle((x - 0.16, y - 0.52), 0.32, 0.24, facecolor="#9aa1ad", edgecolor=INK, lw=0.8, zorder=3))


def fig_conductivity():
    import random
    fig, ax = canvas(7.2, 3.5, (0, 15), (-1.6, 6.0))
    sets = (
        (0.4, "nonelectrolyte", "ethanol", 0, 0.0),
        (5.4, "weak electrolyte", "acetic acid", 2, 0.4),
        (10.4, "strong electrolyte", "NaCl", 8, 1.0),
    )
    for x0, kind, what, n_ion_pairs, glow in sets:
        w, h = 4.2, 3.2
        beaker(ax, x0, 0, w, h, liquid=0.85)
        rnd = random.Random(int(x0 * 10))
        ex = (x0 + 1.0, x0 + w - 1.0)
        for e in ex:
            ax.add_patch(Rectangle((e - 0.08, 0.5), 0.16, 3.4, facecolor="#9aa1ad", edgecolor=INK, lw=0.8, zorder=4))
        ax.plot([ex[0], ex[0], x0 + w / 2 - 0.12], [3.9, 4.8, 4.8], color=INK, lw=1.0, zorder=2)
        ax.plot([ex[1], ex[1], x0 + w / 2 + 0.12], [3.9, 4.8, 4.8], color=INK, lw=1.0, zorder=2)
        bulb(ax, x0 + w / 2, 5.2, glow)
        pts, tries = [], 0
        while len(pts) < 10 and tries < 20000:
            tries += 1
            p = (x0 + 0.35 + rnd.random() * (w - 0.7), 0.35 + rnd.random() * 2.1)
            if all((p[0] - a) ** 2 + (p[1] - b) ** 2 > 0.4 for a, b in pts) and all(abs(p[0] - e) > 0.35 for e in ex):
                pts.append(p)
        mol = 10 - 2 * n_ion_pairs if n_ion_pairs < 5 else 0
        for i, (px, py) in enumerate(pts):
            if i < mol:
                ax.add_patch(Circle((px, py), 0.17, facecolor=SOFT_GRAY, edgecolor=MUTED, lw=0.8, zorder=3))
                ax.add_patch(Circle((px + 0.2, py + 0.08), 0.12, facecolor=SOFT_GRAY, edgecolor=MUTED, lw=0.8,
                                    zorder=3))
            else:
                plus = (i - mol) % 2 == 0
                ion(ax, "+" if plus else "−", px, py, BLUE if plus else ORANGE, r=0.17, fs=8)
        ax.text(x0 + w / 2, -0.3, kind, ha="center", va="top", fontsize=9, fontweight="bold")
        ax.text(x0 + w / 2, -0.85, what, ha="center", va="top", fontsize=8.5, color=MUTED)
    save(fig, "conductivity")


# ---------------------------------------------------------------- 11.3

GASES = {
    "methane": ([2.51, 1.92, 1.53, 1.27, 1.10, 0.97], AQUA),
    "oxygen": ([2.18, 1.70, 1.38, 1.16, 1.03, 0.93], BLUE),
    "carbon monoxide": ([1.57, 1.24, 1.03, 0.88, 0.78, 0.69], VIOLET),
    "nitrogen": ([1.05, 0.83, 0.69, 0.58, 0.52, 0.46], ORANGE),
    "helium": ([0.43, 0.41, 0.39, 0.38, 0.37, 0.37], MAGENTA),
}


def fig_gas_solubility():
    fig, ax = plt.subplots(figsize=(5.6, 3.2))
    T = [0, 10, 20, 30, 40, 50]
    nudge = {"methane": 0.07, "oxygen": -0.06, "nitrogen": 0.05, "helium": -0.05}
    for name, (vals, c) in GASES.items():
        ax.plot(T, vals, color=c, lw=2, marker="o", ms=3.5, mec=INK, mew=0.5)
        ax.text(51, vals[-1] + nudge.get(name, 0), name, va="center", ha="left", fontsize=8.3, color=c)
    ax.set_xlim(0, 50)
    ax.set_ylim(0, 2.7)
    ax.set_xlabel("temperature (°C)")
    ax.set_ylabel("solubility (10⁻³ mol/L) at 1 atm")
    plot_style(ax)
    save(fig, "gas-solubility")


SOLIDS = {
    "KNO₃": ([0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100],
             [13.3, 20.9, 31.6, 45.8, 63.9, 85.5, 110, 138, 169, 202, 246], BLUE),
    "NaNO₃": ([0, 20, 40, 60, 80, 100], [73, 88, 104, 124, 148, 180], AQUA),
    "KBr": ([0, 20, 40, 60, 80, 100], [53.5, 65.3, 75.4, 85.5, 94.9, 104], VIOLET),
    "KCl": ([0, 20, 40, 60, 80, 100], [28.0, 34.2, 40.1, 45.8, 51.3, 56.3], ORANGE),
    "NaCl": ([0, 20, 40, 60, 80, 100], [35.7, 36.0, 36.6, 37.3, 38.4, 39.8], GREEN),
    "Na₂SO₄": ([0, 10, 20, 32.4, 40, 60, 80, 100], [4.9, 9.1, 19.5, 49.7, 48.8, 45.3, 43.7, 42.5], MAGENTA),
    "Ce₂(SO₄)₃": ([0, 20, 40, 60, 80, 100], [21, 10, 5.7, 3.9, 2.2, 1.0], RED),
}


def fig_solid_solubility():
    fig, ax = plt.subplots(figsize=(6.0, 3.9))
    nudge = {"KCl": 4.0, "NaCl": -2.5}
    for name, (T, sv, c) in SOLIDS.items():
        ax.plot(T, sv, color=c, lw=2)
        if name == "Na₂SO₄":
            ax.annotate(name, xy=(56, 45.8), xytext=(50, 22), fontsize=8.5, color=c, va="center", ha="left",
                        arrowprops=dict(arrowstyle="-", color=c, lw=0.8))
        else:
            ax.text(T[-1] + 1.5, sv[-1] + nudge.get(name, 0), name, va="center", ha="left", fontsize=8.5, color=c)
    ax.scatter([80, 80], [210, 125], s=26, color=INK, zorder=5)
    ax.annotate("above the KNO₃ curve:\nsupersaturated", xy=(80, 210), xytext=(36, 215), fontsize=8.2,
                va="center", arrowprops=dict(arrowstyle="-|>", color=INK, lw=0.8), linespacing=1.15)
    ax.annotate("below the KNO₃ curve:\nunsaturated", xy=(80, 125), xytext=(36, 165), fontsize=8.2,
                va="center", arrowprops=dict(arrowstyle="-|>", color=INK, lw=0.8), linespacing=1.15)
    ax.set_xlim(0, 100)
    ax.set_ylim(0, 250)
    ax.set_xlabel("temperature (°C)")
    ax.set_ylabel("solubility (g per 100 g water)")
    plot_style(ax)
    save(fig, "solid-solubility")


# ---------------------------------------------------------------- 11.4

def fig_vapor():
    import random
    fig, ax = canvas(7.0, 3.3, (0, 14), (-1.0, 5.8))
    for x0, solute, title in ((0.5, False, "pure solvent"), (7.5, True, "solution")):
        w = 6.0
        ax.add_patch(Rectangle((x0, 0), w, 2.4, facecolor="#e9f3fb", edgecolor="none", zorder=1))
        ax.plot([x0, x0, x0 + w, x0 + w], [5.2, 0, 0, 5.2], color=INK, lw=1.6, zorder=5)
        ax.plot([x0, x0 + w], [5.2, 5.2], color=INK, lw=1.6, zorder=5)
        rnd = random.Random(3 if solute else 7)
        surf = [x0 + 0.35 + k * 0.42 for k in range(14)]
        for k, sx in enumerate(surf):
            is_solute = solute and k % 3 == 1
            c = ORANGE if is_solute else BLUE
            ax.add_patch(Circle((sx, 2.2), 0.17, facecolor=c, edgecolor=INK, lw=0.5, zorder=4))
        for k in range(26):
            px, py = x0 + 0.3 + rnd.random() * (w - 0.6), 0.25 + rnd.random() * 1.6
            is_solute = solute and k % 3 == 1
            ax.add_patch(Circle((px, py), 0.17, facecolor=ORANGE if is_solute else BLUE, edgecolor=INK, lw=0.5,
                                zorder=3))
        n_vap = 4 if solute else 8
        for k in range(n_vap):
            px, py = x0 + 0.5 + (k + 0.5) * (w - 1.0) / n_vap, 3.2 + rnd.random() * 1.6
            ax.add_patch(Circle((px, py), 0.17, facecolor=BLUE, edgecolor=INK, lw=0.5, zorder=3))
        for k in range(3 if not solute else 2):
            sx = surf[1 + 4 * k] if not solute else surf[3 + 6 * k]
            arrow(ax, sx, 2.45, sx + 0.2, 3.05, color=MUTED, lw=1.0, ms=7)
        ax.text(x0 + w / 2, -0.25, title, ha="center", va="top", fontsize=9.5, fontweight="bold")
        ax.text(x0 + w / 2, 5.5, "lower vapor pressure" if solute else "higher vapor pressure", ha="center",
                va="center", fontsize=8.8, color=ORANGE if solute else BLUE)
    ax.add_patch(Circle((5.0, -0.85), 0.13, facecolor=BLUE, edgecolor=INK, lw=0.5))
    ax.text(5.25, -0.85, "solvent", va="center", fontsize=8.3)
    ax.add_patch(Circle((7.4, -0.85), 0.13, facecolor=ORANGE, edgecolor=INK, lw=0.5))
    ax.text(7.65, -0.85, "nonvolatile solute", va="center", fontsize=8.3)
    save(fig, "vapor-pressure")


def fig_phase():
    fig, ax = plt.subplots(figsize=(5.8, 3.8))
    k_sg, k_lv, p0, low = 0.9, 0.42, 0.6, 0.72
    tpx = 0.0
    tp2x = math.log(low) / (k_sg - k_lv)
    sg = lambda x: p0 * math.exp(k_sg * x)
    lv = lambda x: p0 * math.exp(k_lv * x)
    lv2 = lambda x: low * p0 * math.exp(k_lv * x)
    top, slope = 4.2, -0.35 / (4.2 - p0)
    sl = lambda x0, y: x0 + slope * (y - sg(x0))
    grid = lambda a, b, n=160: [a + (b - a) * i / n for i in range(n + 1)]
    ax.plot(grid(-3.0, tpx), [sg(x) for x in grid(-3.0, tpx)], color=INK, lw=2)
    ax.plot(grid(tpx, 6.0), [lv(x) for x in grid(tpx, 6.0)], color=INK, lw=2)
    ax.plot([tpx, sl(tpx, top)], [sg(tpx), top], color=INK, lw=2)
    ax.plot(grid(tp2x, 6.0), [lv2(x) for x in grid(tp2x, 6.0)], color=ORANGE, lw=2, ls="--")
    ax.plot([tp2x, sl(tp2x, top)], [sg(tp2x), top], color=ORANGE, lw=2, ls="--")
    one = 1.6
    ax.axhline(one, color=MUTED, lw=0.9, ls=":")
    ax.text(-2.9, one + 0.08, "1 atm", fontsize=8.3, color=MUTED, va="bottom")
    tf, tf2 = sl(tpx, one), sl(tp2x, one)
    tb, tb2 = math.log(one / p0) / k_lv, math.log(one / (low * p0)) / k_lv
    for xv in (tf, tf2, tb, tb2):
        ax.plot([xv, xv], [0, one], color=MUTED, lw=0.7, ls=":")
    for a, b, lab in ((tf2, tf, "ΔT$_f$"), (tb, tb2, "ΔT$_b$")):
        ax.annotate("", xy=(a, 0.15), xytext=(b, 0.15),
                    arrowprops=dict(arrowstyle="<|-|>", color=RED, lw=1.1, shrinkA=0, shrinkB=0))
        ax.text(b + 0.1, 0.15, lab, ha="left", va="center", fontsize=9, color=RED)
    xp = 3.6
    ax.annotate("", xy=(xp, lv2(xp)), xytext=(xp, lv(xp)),
                arrowprops=dict(arrowstyle="<|-|>", color=RED, lw=1.1, shrinkA=0, shrinkB=0))
    ax.text(xp - 0.12, (lv(xp) + lv2(xp)) / 2, "ΔP", ha="right", va="center", fontsize=9, color=RED)
    ax.text(-2.0, 2.9, "solid", fontsize=10, ha="center")
    ax.text(1.4, 3.2, "liquid", fontsize=10, ha="center")
    ax.text(4.6, 0.9, "gas", fontsize=10, ha="center")
    ax.plot([], [], color=INK, lw=2, label="pure solvent")
    ax.plot([], [], color=ORANGE, lw=2, ls="--", label="solution")
    ax.legend(frameon=False, fontsize=8.5, loc="upper left", bbox_to_anchor=(0.77, 0.60))
    ax.set_xlim(-3.0, 6.0)
    ax.set_ylim(0, top)
    ax.set_xticks([])
    ax.set_yticks([])
    ax.set_xlabel("temperature")
    ax.set_ylabel("pressure")
    for sp in ("top", "right"):
        ax.spines[sp].set_visible(False)
    save(fig, "phase-diagram")


def utube(ax, x0, left, right, label):
    w, gap = 1.3, 0.25
    lx0, rx0 = x0, x0 + w + 1.6
    for xa, lev, fill in ((lx0, left, "#e9f3fb"), (rx0, right, "#ffe9d6")):
        ax.add_patch(Rectangle((xa, 1.3), w, lev - 1.3, facecolor=fill, edgecolor="none", zorder=1))
    ax.add_patch(Rectangle((lx0, 0), rx0 + w - lx0, 1.3, facecolor="#e9f3fb", edgecolor="none", zorder=1))
    ax.add_patch(Rectangle((lx0 + w + 0.8, 0), rx0 + w - (lx0 + w + 0.8), 1.3, facecolor="#ffe9d6",
                           edgecolor="none", zorder=1))
    ax.plot([lx0, lx0, rx0 + w, rx0 + w], [5.2, 0, 0, 5.2], color=INK, lw=1.6, zorder=5)
    ax.plot([lx0 + w, lx0 + w, rx0, rx0], [5.2, 1.3, 1.3, 5.2], color=INK, lw=1.6, zorder=5)
    mx = lx0 + w + 0.8
    ax.plot([mx, mx], [0, 1.3], color=VIOLET, lw=2.2, ls=(0, (2, 1.5)), zorder=6)
    ax.text(x0 + (rx0 + w - x0) / 2, -0.3, label, ha="center", va="top", fontsize=9.3, fontweight="bold")
    return lx0, rx0, w, mx


def fig_osmosis():
    fig, ax = canvas(7.0, 3.6, (-0.4, 14.4), (-1.3, 6.1))
    lx0, rx0, w, mx = utube(ax, 0.3, 3.6, 3.6, "(a) at the start")
    ax.text(lx0 + w / 2, 5.55, "pure water", ha="center", fontsize=8.6, color=BLUE)
    ax.text(rx0 + w / 2, 5.55, "solution", ha="center", fontsize=8.6, color=ORANGE)
    ax.annotate("semipermeable\nmembrane", xy=(mx + 0.05, 0.9), xytext=(6.05, 2.6), ha="center", fontsize=8,
                color=VIOLET, arrowprops=dict(arrowstyle="-|>", color=VIOLET, lw=0.9), linespacing=1.1)
    arrow(ax, mx - 0.45, 0.35, mx + 0.45, 0.35, color=BLUE, lw=1.6, ms=10, z=7)
    lx0, rx0, w, mx = utube(ax, 7.6, 2.6, 4.6, "(b) after osmosis stops")
    ax.plot([rx0 - 0.25, rx0 + w + 0.4], [4.6, 4.6], color=MUTED, lw=0.8, ls=":")
    ax.plot([lx0 - 0.3, rx0 - 0.25], [2.6, 2.6], color=MUTED, lw=0.8, ls=":")
    ax.annotate("", xy=(rx0 + w + 0.3, 4.6), xytext=(rx0 + w + 0.3, 2.6),
                arrowprops=dict(arrowstyle="<|-|>", color=RED, lw=1.1, shrinkA=0, shrinkB=0))
    ax.text(rx0 + w + 0.45, 3.6, "h", ha="left", va="center", fontsize=10, color=RED, style="italic")
    ax.text(lx0 + w / 2 + 3.0, 5.65, "the extra height pushes back\nwith a pressure equal to Π", ha="center",
            fontsize=8.2, color=RED, linespacing=1.15)
    save(fig, "osmosis")


def cell(ax, x, y, kind):
    import numpy as np
    t = np.linspace(0, 2 * math.pi, 200)
    if kind == "iso":
        r = 0.95 + 0.0 * t
    elif kind == "hypo":
        r = 1.25 + 0.0 * t
    else:
        r = 0.72 + 0.12 * np.cos(9 * t)
    ax.fill(x + r * np.cos(t), y + r * np.sin(t) * (0.8 if kind == "iso" else 1.0), facecolor="#f3a3a3",
            edgecolor="#b83b3b", lw=1.2, zorder=3)
    if kind == "iso":
        ax.add_patch(matplotlib.patches.Ellipse((x, y), 0.9, 0.6, facecolor="#e88888", edgecolor="none", zorder=4))


def fig_cells():
    fig, ax = canvas(7.0, 2.9, (0, 15), (-1.9, 3.4))
    cases = (
        (2.4, "hypo", "hypotonic", "water rushes in,\ncell swells and can burst", 1),
        (7.5, "iso", "isotonic", "in and out are equal,\ncell stays normal", 0),
        (12.6, "hyper", "hypertonic", "water leaves,\ncell shrivels up", -1),
    )
    for x, kind, name, note, d in cases:
        ax.add_patch(Rectangle((x - 2.3, -0.1 - 1.55), 4.6, 4.6, facecolor="#e9f3fb", edgecolor=MUTED, lw=0.8,
                               zorder=1))
        cell(ax, x, 1.0, kind)
        for a in (0, 90, 180, 270):
            r = math.radians(a + 45)
            ca, sa = math.cos(r), math.sin(r)
            if d == 0:
                arrow(ax, x + 1.25 * ca, 1.0 + 1.25 * sa, x + 1.75 * ca, 1.0 + 1.75 * sa, color=BLUE, lw=1.1,
                      ms=8, style="<|-|>")
            elif d > 0:
                arrow(ax, x + 2.0 * ca, 1.0 + 1.85 * sa, x + 1.45 * ca, 1.0 + 1.35 * sa, color=BLUE, lw=1.3, ms=9)
            else:
                arrow(ax, x + 0.95 * ca, 1.0 + 0.95 * sa, x + 1.55 * ca, 1.0 + 1.55 * sa, color=BLUE, lw=1.3, ms=9)
        ax.text(x, 3.15, name, ha="center", va="center", fontsize=9.5, fontweight="bold")
        ax.text(x, -0.75, note, ha="center", va="center", fontsize=8.2, linespacing=1.15)
    save(fig, "cells")


# ---------------------------------------------------------------- 11.5

def fig_mixtures():
    import random
    fig, ax = canvas(7.2, 3.3, (0, 15), (-1.6, 5.4))
    cases = (
        (0.6, "solution", "saltwater", "particles < 1 nm,\nbeam passes straight through", 0.05, 0),
        (5.6, "colloid", "milk", "particles 1 to 1000 nm,\nscatter the beam (Tyndall effect)", 0.12, 0),
        (10.6, "suspension", "muddy water", "particles > 1000 nm,\nsettle to the bottom", 0.24, 1),
    )
    for x0, name, ex, note, r, settle in cases:
        w, h = 3.8, 3.4
        beaker(ax, x0, 0, w, h, liquid=0.82)
        rnd = random.Random(int(x0))
        n = 70 if r < 0.1 else 32 if r < 0.2 else 14
        pts, tries = [], 0
        while len(pts) < n and tries < 20000:
            tries += 1
            px = x0 + r + 0.05 + rnd.random() * (w - 2 * r - 0.1)
            py = (r + 0.05 + rnd.random() * 0.9) if settle else (r + 0.05 + rnd.random() * (2.7 - 2 * r))
            if all((px - a) ** 2 + (py - b) ** 2 > (2.1 * r) ** 2 for a, b in pts):
                pts.append((px, py))
        for px, py in pts:
            ax.add_patch(Circle((px, py), r, facecolor="#8a6a4a" if settle else BLUE if r < 0.1 else "#c9d4e2",
                                edgecolor=INK if r > 0.1 else "none", lw=0.5, zorder=3))
        if name == "colloid":
            ax.add_patch(Polygon([(x0 - 0.9, 1.55), (x0 + w + 0.2, 1.25), (x0 + w + 0.2, 1.85)], closed=True,
                                 facecolor=YELLOW, alpha=0.45, edgecolor="none", zorder=4))
        elif name == "solution":
            ax.add_patch(Polygon([(x0 - 0.5, 1.55), (x0 + w + 0.4, 1.47), (x0 + w + 0.4, 1.63)], closed=True,
                                 facecolor=YELLOW, alpha=0.18, edgecolor="none", zorder=4))
        ax.text(x0 + w / 2, 4.75, name, ha="center", va="center", fontsize=9.6, fontweight="bold")
        ax.text(x0 + w / 2, 4.15, f"({ex})", ha="center", va="center", fontsize=8.4, color=MUTED)
        ax.text(x0 + w / 2, -0.85, note, ha="center", va="center", fontsize=7.9, linespacing=1.15)
    save(fig, "mixtures")


def soap_molecule(ax, x, y, ang, length=0.9, head=0.16, z=4):
    a = math.radians(ang)
    ca, sa = math.cos(a), math.sin(a)
    n = 6
    pts = []
    for k in range(n + 1):
        t = k / n * length
        off = 0.06 * (1 if k % 2 else -1)
        pts.append((x - t * ca - off * sa, y - t * sa + off * ca))
    ax.plot([p[0] for p in pts], [p[1] for p in pts], color=INK, lw=1.0, zorder=z)
    ax.add_patch(Circle((x, y), head, facecolor=ORANGE, edgecolor=INK, lw=0.7, zorder=z + 1))


def fig_soap():
    fig, ax = canvas(7.0, 3.6, (0, 14), (-0.9, 6.3))
    x0, y0 = 0.6, 4.6
    n = 14
    pts = []
    for k in range(n + 1):
        t = k / n * 5.2
        pts.append((x0 + t, y0 + 0.13 * (1 if k % 2 else -1)))
    ax.plot([p[0] for p in pts], [p[1] for p in pts], color=INK, lw=1.4, zorder=4)
    ax.add_patch(Circle((x0 + 5.6, y0), 0.38, facecolor=ORANGE, edgecolor=INK, lw=0.9, zorder=5))
    ax.text(x0 + 5.6, y0, "−", ha="center", va="center", fontsize=11, color="white", fontweight="bold", zorder=6)
    ax.annotate("nonpolar hydrocarbon tail\n(hydrophobic, sticks in oil)", xy=(x0 + 2.6, y0 - 0.2),
                xytext=(x0 + 2.6, y0 - 1.45), ha="center", va="center", fontsize=8.2, linespacing=1.15,
                arrowprops=dict(arrowstyle="-|>", color=INK, lw=0.8))
    ax.annotate("ionic head\n(hydrophilic)", xy=(x0 + 5.6, y0 + 0.4), xytext=(x0 + 5.6, y0 + 1.25),
                ha="center", va="center", fontsize=8.2, linespacing=1.15,
                arrowprops=dict(arrowstyle="-|>", color=INK, lw=0.8))
    ax.text(x0 + 2.9, 1.6, "a soap molecule\n(like sodium stearate)", ha="center", va="center", fontsize=9,
            fontweight="bold", linespacing=1.2)
    cx, cy, R = 10.4, 2.7, 1.55
    ax.add_patch(Circle((cx, cy), R + 1.6, facecolor="#e9f3fb", edgecolor="none", zorder=0))
    ax.add_patch(Circle((cx, cy), R - 0.1, facecolor="#f8e4a8", edgecolor="none", zorder=1))
    ax.text(cx, cy, "oil", ha="center", va="center", fontsize=10, zorder=6)
    for k in range(16):
        a = 360 / 16 * k
        r = math.radians(a)
        soap_molecule(ax, cx + R * math.cos(r), cy + R * math.sin(r), a, length=0.85)
    for k in range(8):
        r = math.radians(360 / 8 * k + 22.5)
        ion(ax, "+", cx + (R + 0.95) * math.cos(r), cy + (R + 0.95) * math.sin(r), BLUE, r=0.15, fs=7)
    ax.text(cx, -0.45, "oil droplet held in water", ha="center", va="center", fontsize=9, fontweight="bold")
    save(fig, "soap")


ALL = []
if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    fns = ALL or [v for k, v in sorted(globals().items()) if k.startswith("fig_")]
    for f in fns:
        if not only or f.__name__ in only:
            f()
