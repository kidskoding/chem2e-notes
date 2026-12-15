"""Draws every figure for the Chapter 5 notes as SVG (run: python3 make_figures.py)."""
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


# ---------------------------------------------------------------- 5.1

def fig_ke_pe():
    fig, ax = canvas(7.4, 3.0, (-0.6, 15.2), (-0.9, 5.2))
    xs = [i * 0.02 for i in range(0, 421)]
    track = lambda x: 0.6 + 2.6 * (1 - x / 4.2) ** 2
    ax.fill_between(xs, [-0.3] * len(xs), [track(x) for x in xs], color=SOFT_GRAY, lw=0)
    ax.plot(xs, [track(x) for x in xs], color=INK, lw=1.8)
    pts = [("A", 0.25), ("B", 4.2), ("C", 6.9)]
    for name, x in pts:
        y = track(x)
        ax.add_patch(Circle((x, y + 0.32), 0.3, facecolor=ORANGE, edgecolor=INK, lw=0.9, zorder=4))
        ax.text(x, y + 0.95, name, ha="center", va="bottom", fontsize=11, fontweight="bold")
    ax.text(0.65, track(0.25) + 1.05, "at rest", ha="left", va="bottom", fontsize=8.5, color=MUTED)
    ax.text(4.6, track(4.2) + 1.05, "fastest", ha="left", va="bottom", fontsize=8.5, color=MUTED)
    ax.plot([-0.4, 8.6], [0.6, 0.6], color=MUTED, lw=0.8, ls=":")
    ax.text(8.6, 0.32, "lowest point", ha="right", fontsize=8, color=MUTED)
    total = 2.6
    bx0 = 9.6
    for i, (name, x) in enumerate(pts):
        pe = track(x) - 0.6
        ke = total - pe
        bx = bx0 + i * 1.75
        ax.add_patch(Rectangle((bx, 0), 0.9, pe * 1.35, facecolor=ORANGE, edgecolor=INK, lw=0.8))
        ax.add_patch(Rectangle((bx, pe * 1.35), 0.9, ke * 1.35, facecolor=BLUE, edgecolor=INK, lw=0.8))
        ax.text(bx + 0.45, -0.35, name, ha="center", va="top", fontsize=10.5, fontweight="bold")
    ax.plot([bx0 - 0.25, bx0 + 2 * 1.75 + 1.15], [total * 1.35] * 2, color=INK, lw=1, ls="--")
    ax.text(bx0 + 1.75 + 0.45, total * 1.35 + 0.25, "total energy stays the same", ha="center", fontsize=8.5)
    ax.add_patch(Rectangle((9.6, 4.45), 0.35, 0.3, facecolor=ORANGE, edgecolor=INK, lw=0.7))
    ax.text(10.05, 4.6, "potential", va="center", fontsize=8.5)
    ax.add_patch(Rectangle((11.9, 4.45), 0.35, 0.3, facecolor=BLUE, edgecolor=INK, lw=0.7))
    ax.text(12.35, 4.6, "kinetic", va="center", fontsize=8.5)
    save(fig, "ke-pe")


def fig_thermal():
    import random
    rnd = random.Random(7)
    fig, ax = canvas(7.0, 2.9, (0, 15), (-1.0, 5.4))
    for k, (x0, title, color, speed) in enumerate(((0.3, "cold water (10 °C)", BLUE, 0.45),
                                                    (8.0, "hot water (80 °C)", ORANGE, 1.05))):
        ax.add_patch(FancyBboxPatch((x0, 0), 6.7, 4.4, boxstyle="round,pad=0.05,rounding_size=0.2",
                                    facecolor=SOFT_BLUE if k == 0 else SOFT_ORANGE, edgecolor=color, lw=1.4))
        ax.text(x0 + 3.35, 4.75, title, ha="center", fontsize=10, color=color, fontweight="bold")
        placed = []
        while len(placed) < 11:
            px, py = x0 + 0.7 + rnd.random() * 5.3, 0.6 + rnd.random() * 3.2
            if all((px - a) ** 2 + (py - b) ** 2 > 1.1 for a, b in placed):
                placed.append((px, py))
        for px, py in placed:
            ang = rnd.random() * 2 * math.pi
            ln = speed * (0.7 + rnd.random() * 0.6)
            ca, sa = math.cos(ang), math.sin(ang)
            arrow(ax, px + 0.3 * ca, py + 0.3 * sa, px + (0.3 + ln) * ca, py + (0.3 + ln) * sa, color=MUTED,
                  lw=1.0, ms=8, z=5)
            molecule(ax, "H2O", px, py, scale=0.75, rot=rnd.random() * 6.28)
    ax.text(3.65, -0.55, "slow on average: low kinetic energy", ha="center", fontsize=8.8, color=MUTED)
    ax.text(11.35, -0.55, "fast on average: high kinetic energy", ha="center", fontsize=8.8, color=MUTED)
    save(fig, "thermal")


def fig_heat_flow():
    fig, ax = canvas(7.2, 2.4, (0, 16), (-0.6, 4.6))
    def block(x, y, w, h, temp, fc, ec, label):
        ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.03,rounding_size=0.15",
                                    facecolor=fc, edgecolor=ec, lw=1.4))
        ax.text(x + w / 2, y + h / 2 + 0.25, temp, ha="center", va="center", fontsize=11, fontweight="bold", color=ec)
        ax.text(x + w / 2, y + h / 2 - 0.35, label, ha="center", va="center", fontsize=8.5, color=INK)
    block(0.3, 0.8, 2.9, 2.2, "90 °C", "#fde1d3", RED, "hot metal")
    block(3.2, 0.8, 2.9, 2.2, "20 °C", "#dcebfb", BLUE, "cold metal")
    arrow(ax, 2.2, 3.4, 4.6, 3.4, color=RED, lw=2.2, ms=16)
    ax.text(3.4, 3.75, "heat (q) flows hot → cold", ha="center", fontsize=9, color=RED)
    ax.text(3.2, 0.15, "right after they touch", ha="center", fontsize=9, color=MUTED, fontstyle="italic")
    arrow(ax, 6.8, 1.9, 8.6, 1.9, color=MUTED, lw=1.4, ms=12)
    ax.text(7.7, 2.25, "wait", ha="center", fontsize=8.5, color=MUTED)
    block(9.3, 0.8, 2.9, 2.2, "55 °C", "#efe3f5", VIOLET, "was hot")
    block(12.2, 0.8, 2.9, 2.2, "55 °C", "#efe3f5", VIOLET, "was cold")
    ax.text(12.2, 3.4, "no more net heat flow", ha="center", fontsize=9, color=VIOLET)
    ax.text(12.2, 0.15, "thermal equilibrium", ha="center", fontsize=9, color=MUTED, fontstyle="italic")
    save(fig, "heat-flow")


def fig_exo_endo():
    fig, ax = canvas(7.4, 3.1, (0, 16), (-1.2, 5.6))
    for k, (cx, title, inward, color, soft, ex, note) in enumerate((
            (3.9, "Exothermic", False, ORANGE, SOFT_ORANGE, "hand warmer",
             "the surroundings warm up"),
            (12.1, "Endothermic", True, BLUE, SOFT_BLUE, "cold pack",
             "the surroundings cool down"))):
        ax.add_patch(Rectangle((cx - 3.6, 0), 7.2, 4.7, facecolor=soft, edgecolor=color, lw=1.2))
        ax.text(cx - 3.45, 4.45, "surroundings", fontsize=8.5, color=MUTED, va="top", fontstyle="italic")
        ax.add_patch(Circle((cx, 2.35), 1.0, facecolor="white", edgecolor=INK, lw=1.4, zorder=3))
        ax.text(cx, 2.35, "system", ha="center", va="center", fontsize=9.5, zorder=4)
        for ang in (0, 60, 120, 180, 240, 300):
            a = math.radians(ang + 30)
            r0, r1 = (1.15, 2.05) if not inward else (2.05, 1.15)
            arrow(ax, cx + r0 * math.cos(a), 2.35 + r0 * math.sin(a), cx + r1 * math.cos(a),
                  2.35 + r1 * math.sin(a), color=color, lw=1.8, ms=12)
        ax.text(cx, 5.0, title, ha="center", fontsize=11, fontweight="bold", color=color)
        ax.text(cx, -0.35, ("heat leaves the system, q < 0" if not inward else "heat enters the system, q > 0"),
                ha="center", va="top", fontsize=8.8)
        ax.text(cx, -0.85, f"{note}, like a {ex}", ha="center", va="top", fontsize=8, color=MUTED)
    save(fig, "exo-endo")


def fig_qmcdt():
    fig, ax = canvas(6.6, 2.4, (0, 14), (0, 5.4))
    parts = [("q", 1.6, RED, "heat added or\nremoved (J)"), ("=", 3.6, INK, None),
             ("m", 5.2, BLUE, "mass of the\nsample (g)"), ("×", 6.55, INK, None),
             ("c", 7.9, GREEN, "specific heat\nJ/(g·°C)"), ("×", 9.25, INK, None),
             ("ΔT", 11.2, VIOLET, "T(final) − T(initial)\nin °C")]
    for t, x, col, lab in parts:
        ax.text(x, 2.2, t, ha="center", va="center", fontsize=30, color=col, fontstyle="italic" if t in "qmc" else "normal")
        if lab:
            ax.text(x, 4.65, lab, ha="center", va="center", fontsize=8.8, color=col, linespacing=1.2)
            arrow(ax, x, 4.0, x, 3.05, color=col, lw=1.1, ms=10)
    ax.text(7.0, 0.35, "ΔT > 0 means it warmed up (q > 0).  ΔT < 0 means it cooled down (q < 0).",
            ha="center", fontsize=8.6, color=MUTED)
    save(fig, "qmcdt")


SPEC = [("water (l)", 4.184, BLUE), ("aluminum", 0.897, "#8f99a8"), ("iron", 0.449, "#7a5c4e"),
        ("copper", 0.385, ORANGE), ("silver", 0.235, "#b8bcc6"), ("lead", 0.129, "#5b6170")]


def fig_specific_heat():
    fig, ax = plt.subplots(figsize=(6.4, 3.0))
    names = [n for n, _, _ in SPEC]
    dts = [1000 / (100 * c) for _, c, _ in SPEC]
    bars = ax.barh(names[::-1], dts[::-1], color=[c for _, _, c in SPEC][::-1], edgecolor=INK, lw=0.8, height=0.62)
    for b, d in zip(bars, dts[::-1]):
        ax.text(b.get_width() + 1.2, b.get_y() + b.get_height() / 2, f"+{d:.1f} °C", va="center", fontsize=8.8)
    ax.set_xlim(0, 92)
    ax.set_xlabel("temperature rise when 1000 J goes into 100 g (°C)", fontsize=9)
    ax.tick_params(axis="y", labelsize=9)
    plot_style(ax)
    ax.grid(axis="y", visible=False)
    save(fig, "specific-heat")


def fig_metal_id():
    fig, ax = canvas(6.8, 2.2, (0, 14.2), (-2.7, 2.6))
    x = lambda c: 0.6 + c * 13.0
    ax.plot([x(0.1), x(1.0)], [0, 0], color=INK, lw=1.2)
    for t in (0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0):
        ax.plot([x(t)] * 2, [-0.1, 0.1], color=INK, lw=1)
        ax.text(x(t), -0.35, f"{t:.1f}", ha="center", va="top", fontsize=8, color=MUTED)
    marks = [("lead, gold\n0.129", 0.129, 1), ("silver\n0.235", 0.235, 1), ("copper\n0.385", 0.385, 1),
             ("iron\n0.449", 0.449, -1), ("aluminum\n0.897", 0.897, -1)]
    for lab, c, side in marks:
        ax.plot([x(c)], [0], "o", ms=7, color=MUTED, mec="white", mew=1, zorder=4)
        ax.text(x(c), 0.35 if side > 0 else -1.0, lab, ha="center", va="bottom" if side > 0 else "top",
                fontsize=8.2, linespacing=1.15)
    ax.plot([x(0.900)], [0], "D", ms=8, color=ORANGE, mec=INK, mew=0.8, zorder=5)
    ax.annotate("measured: 0.900", xy=(x(0.900), 0.12), xytext=(x(0.70), 1.85), fontsize=9, color=ORANGE,
                fontweight="bold", ha="center", arrowprops=dict(arrowstyle="-|>", color=ORANGE, lw=1.1))
    ax.text(x(0.55), -2.05, "specific heat, J/(g·°C)", ha="center", va="top", fontsize=8.8, color=MUTED)
    save(fig, "metal-id")


# ---------------------------------------------------------------- 5.2

def fig_coffee_cup():
    fig, ax = canvas(5.6, 4.0, (0, 12), (-0.3, 8.6))
    for dx, col in ((0.0, "#f6f6f2"), (0.28, "#ffffff")):
        ax.add_patch(Polygon([(2.2 + dx, 6.2), (7.6 - dx, 6.2), (6.9 - dx, 0.3 + dx), (2.9 + dx, 0.3 + dx)],
                             closed=True, facecolor=col, edgecolor=INK, lw=1.4, zorder=2))
    ax.add_patch(Polygon([(2.67, 4.3), (7.13, 4.3), (6.62, 0.58), (3.18, 0.58)], closed=True,
                         facecolor="#dcebfb", edgecolor="none", zorder=3))
    ax.add_patch(Rectangle((1.9, 6.2), 6.0, 0.45, facecolor="#e6e8ee", edgecolor=INK, lw=1.2, zorder=4))
    ax.add_patch(Rectangle((5.55, 1.1), 0.3, 6.6, facecolor="white", edgecolor=INK, lw=1.1, zorder=5))
    ax.add_patch(Circle((5.7, 1.05), 0.28, facecolor=RED, edgecolor=INK, lw=1, zorder=6))
    ax.add_patch(Rectangle((5.64, 1.05), 0.12, 3.8, facecolor=RED, edgecolor="none", zorder=6))
    ax.plot([3.9, 3.9], [1.2, 7.8], color=MUTED, lw=2.2, zorder=5)
    ax.plot([3.3, 4.5], [1.2, 1.2], color=MUTED, lw=2.2, zorder=5)
    for (px, py) in ((3.5, 2.2), (4.6, 3.1), (4.3, 1.6), (6.2, 2.6), (5.1, 3.6), (3.4, 3.5), (6.3, 1.4)):
        ax.add_patch(Circle((px, py), 0.12, facecolor=BLUE, edgecolor="none", alpha=0.6, zorder=4))
    labels = [("thermometer", (5.85, 7.3), (8.6, 7.6)), ("stirrer", (3.9, 7.4), (0.9, 7.9)),
              ("lid", (2.4, 6.45), (0.5, 6.6)), ("two nested\nfoam cups\n(insulation)", (2.45, 5.2), (0.3, 4.6)),
              ("solution: the\nreaction happens\nin here", (6.7, 3.0), (8.4, 3.2))]
    for t, (x0, y0), (x1, y1) in labels:
        ax.plot([x0, x1 + (0.45 if x1 < x0 else -0.1)], [y0, y1], color=MUTED, lw=0.8, zorder=1)
        ax.text(x1, y1, t, ha="right" if x1 < x0 else "left", va="center", fontsize=8.8, linespacing=1.2)
    save(fig, "coffee-cup")


def fig_bomb():
    fig, ax = canvas(6.2, 4.6, (0, 13), (-0.3, 9.6))
    ax.add_patch(Rectangle((1.8, 0.3), 7.0, 7.4, facecolor="#e6e8ee", edgecolor=INK, lw=1.4, hatch="//", zorder=1))
    ax.add_patch(Rectangle((2.3, 0.8), 6.0, 6.4, facecolor="white", edgecolor=INK, lw=1.2, zorder=2))
    ax.add_patch(Rectangle((2.3, 0.8), 6.0, 5.3, facecolor="#dcebfb", edgecolor="none", zorder=2))
    ax.add_patch(Rectangle((1.6, 7.7), 7.4, 0.45, facecolor="#cfd3dc", edgecolor=INK, lw=1.2, zorder=3))
    ax.add_patch(FancyBboxPatch((3.8, 1.4), 2.8, 3.6, boxstyle="round,pad=0.05,rounding_size=0.35",
                                facecolor="#9aa1ad", edgecolor=INK, lw=1.4, zorder=3))
    ax.add_patch(FancyBboxPatch((4.1, 1.7), 2.2, 3.0, boxstyle="round,pad=0.03,rounding_size=0.25",
                                facecolor="#f7f7f9", edgecolor=INK, lw=0.9, zorder=4))
    ax.add_patch(Polygon([(4.6, 2.3), (5.8, 2.3), (5.6, 1.95), (4.8, 1.95)], closed=True, facecolor="#c49a6c",
                         edgecolor=INK, lw=0.8, zorder=5))
    ax.add_patch(Circle((5.2, 2.55), 0.22, facecolor=YELLOW, edgecolor=INK, lw=0.7, zorder=5))
    for wx in (4.75, 5.65):
        ax.plot([wx, wx, wx], [2.5, 5.0, 8.6], color=RED, lw=1.2, zorder=6)
    ax.plot([4.75, 5.2, 5.65], [2.5, 2.75, 2.5], color=RED, lw=1.0, zorder=6)
    ax.add_patch(Rectangle((7.3, 2.2), 0.28, 7.0, facecolor="white", edgecolor=INK, lw=1.1, zorder=6))
    ax.add_patch(Rectangle((7.38, 2.2), 0.12, 3.4, facecolor=RED, edgecolor="none", zorder=7))
    ax.add_patch(Circle((7.44, 2.1), 0.25, facecolor=RED, edgecolor=INK, lw=1, zorder=7))
    ax.plot([3.0, 3.0], [1.3, 9.0], color=MUTED, lw=2.2, zorder=5)
    ax.plot([2.55, 3.45], [1.3, 1.3], color=MUTED, lw=2.2, zorder=5)
    labels = [("ignition wires", (5.65, 8.6), (9.4, 9.1)), ("thermometer", (7.58, 7.0), (9.4, 7.6)),
              ("insulated jacket", (8.6, 6.8), (9.4, 6.3)), ("known mass\nof water", (8.0, 4.6), (9.4, 4.8)),
              ("steel bomb\n(filled with O₂)", (6.55, 3.3), (9.4, 3.2)), ("sample", (5.85, 2.1), (9.4, 1.6)),
              ("stirrer", (3.0, 8.8), (0.8, 9.1))]
    for t, (x0, y0), (x1, y1) in labels:
        ax.plot([x0, x1 + (0.45 if x1 < x0 else -0.1)], [y0, y1], color=MUTED, lw=0.8, zorder=8)
        ax.text(x1, y1, t, ha="right" if x1 < x0 else "left", va="center", fontsize=8.8, linespacing=1.2)
    save(fig, "bomb")


def fig_cu_water():
    fig, ax = plt.subplots(figsize=(6.4, 3.2))
    ts = [i * 0.05 for i in range(0, 201)]
    tf, ti_cu, ti_w = 39.9, 335.6, 22.6
    k = 1.15
    cu = [tf + (ti_cu - tf) * math.exp(-k * t) for t in ts]
    w = [tf + (ti_w - tf) * math.exp(-k * t) for t in ts]
    ax.plot(ts, cu, color=ORANGE, lw=2.2, label="copper (248 g)")
    ax.plot(ts, w, color=BLUE, lw=2.2, label="water (390 g)")
    ax.axhline(tf, color=MUTED, lw=0.9, ls="--")
    ax.text(8.6, tf + 9, "both end at 39.9 °C", ha="right", fontsize=8.6, color=MUTED)
    ax.annotate("copper drops 295.7 °C", xy=(0.15, 300), xytext=(1.6, 250), fontsize=8.8, color=ORANGE,
                arrowprops=dict(arrowstyle="-", color=ORANGE, lw=0.8))
    ax.annotate("water only rises 17.3 °C", xy=(0.6, 28), xytext=(2.5, 95), fontsize=8.8, color=BLUE,
                arrowprops=dict(arrowstyle="-", color=BLUE, lw=0.8))
    ax.set_xlim(0, 10)
    ax.set_ylim(0, 360)
    ax.set_xticks([])
    ax.set_xlabel("time after dropping the copper in →", fontsize=9)
    ax.set_ylabel("temperature (°C)", fontsize=9)
    ax.legend(frameon=False, fontsize=8.6, loc="upper right")
    plot_style(ax)
    save(fig, "cu-water")


def fig_heat_balance():
    fig, ax = canvas(6.0, 2.6, (0, 13), (-3.6, 3.6))
    ax.plot([0.5, 12.5], [0, 0], color=INK, lw=1.2)
    ax.add_patch(Rectangle((1.9, -2.8), 3.0, 2.8, facecolor=ORANGE, edgecolor=INK, lw=1))
    ax.add_patch(Rectangle((5.7, 0), 3.0, 2.8, facecolor=BLUE, edgecolor=INK, lw=1))
    ax.text(3.4, -1.4, "q(copper)\n−28.2 kJ", ha="center", va="center", fontsize=8.6, color="white", fontweight="bold")
    ax.text(7.2, 1.4, "q(water)\n+28.2 kJ", ha="center", va="center", fontsize=8.6, color="white", fontweight="bold")
    ax.text(3.4, 0.35, "lost heat", ha="center", fontsize=8.6, color=MUTED)
    ax.text(7.2, -0.6, "gained heat", ha="center", fontsize=8.6, color=MUTED)
    ax.text(10.6, 0.35, "sum = 0", ha="center", fontsize=11, fontweight="bold", color=GREEN)
    ax.text(10.6, -0.55, "no heat escapes", ha="center", fontsize=8.4, color=MUTED)
    save(fig, "heat-balance")


def fig_neutral_temp():
    fig, ax = plt.subplots(figsize=(6.0, 2.9))
    ts = [i * 0.02 for i in range(0, 401)]
    def T(t):
        if t < 1.0:
            return 22.0
        rise = 6.9 * (1 - math.exp(-(t - 1.0) * 6))
        return 22.0 + rise - 0.12 * max(0, t - 1.6)
    ax.plot(ts, [T(t) for t in ts], color=RED, lw=2.2)
    ax.axhline(22.0, color=MUTED, lw=0.8, ls=":")
    ax.axhline(28.9, color=MUTED, lw=0.8, ls=":")
    ax.annotate("", xy=(2.2, 28.9), xytext=(2.2, 22.0), arrowprops=dict(arrowstyle="<|-|>", color=INK, lw=1.1))
    ax.text(2.35, 25.4, "ΔT = 6.9 °C", fontsize=9, va="center")
    ax.annotate("mix the acid\nand the base", xy=(1.0, 22.0), xytext=(0.15, 26.6), fontsize=8.6,
                arrowprops=dict(arrowstyle="-|>", color=MUTED, lw=0.8), color=INK)
    ax.text(5.5, 29.3, "max 28.9 °C", fontsize=8.6, color=MUTED, ha="center")
    ax.text(7.9, 22.3, "start 22.0 °C", fontsize=8.6, color=MUTED, ha="right")
    ax.set_xlim(0, 8)
    ax.set_ylim(20.5, 30.5)
    ax.set_xticks([])
    ax.set_xlabel("time →", fontsize=9)
    ax.set_ylabel("temperature (°C)", fontsize=9)
    plot_style(ax)
    save(fig, "neutral-temp")


# ---------------------------------------------------------------- 5.3

def fig_q_w_signs():
    fig, ax = canvas(6.6, 3.2, (0, 14), (-0.6, 6.4))
    ax.add_patch(FancyBboxPatch((4.6, 1.4), 4.8, 3.2, boxstyle="round,pad=0.05,rounding_size=0.25",
                                facecolor=SOFT_GRAY, edgecolor=INK, lw=1.5))
    ax.text(7.0, 3.35, "system", ha="center", va="center", fontsize=11, fontweight="bold")
    ax.text(7.0, 2.55, "ΔU = q + w", ha="center", va="center", fontsize=11, color=VIOLET)
    arrow(ax, 0.9, 4.0, 4.4, 4.0, color=RED, lw=2, ms=14)
    ax.text(2.65, 4.4, "heat in: q > 0", ha="center", fontsize=9, color=RED)
    arrow(ax, 0.9, 2.0, 4.4, 2.0, color=GREEN, lw=2, ms=14)
    ax.text(2.65, 1.45, "work done on the\nsystem: w > 0", ha="center", va="top", fontsize=9, color=GREEN, linespacing=1.2)
    arrow(ax, 9.6, 4.0, 13.1, 4.0, color=RED, lw=2, ms=14, ls="--")
    ax.text(11.35, 4.4, "heat out: q < 0", ha="center", fontsize=9, color=RED)
    arrow(ax, 9.6, 2.0, 13.1, 2.0, color=GREEN, lw=2, ms=14, ls="--")
    ax.text(11.35, 1.45, "work done by the\nsystem: w < 0", ha="center", va="top", fontsize=9, color=GREEN, linespacing=1.2)
    ax.text(7.0, 5.6, "Anything coming IN is positive, anything going OUT is negative", ha="center",
            fontsize=9.2, color=INK)
    save(fig, "q-w-signs")


def fig_piston():
    fig, ax = canvas(6.4, 3.3, (0, 14), (-0.9, 7.0))
    rnd = __import__("random").Random(3)
    for k, (x0, top, title) in enumerate(((1.0, 2.6, "before: V = 2.0 L"), (8.0, 5.0, "after: V = 5.0 L"))):
        ax.plot([x0, x0, x0 + 4.0, x0 + 4.0], [6.2, 0, 0, 6.2], color=INK, lw=1.8)
        ax.add_patch(Rectangle((x0 + 0.05, 0.05), 3.9, top - 0.05, facecolor=SOFT_BLUE, edgecolor="none"))
        ax.add_patch(Rectangle((x0 + 0.05, top), 3.9, 0.45, facecolor="#9aa1ad", edgecolor=INK, lw=1.2))
        for _ in range(9):
            ax.add_patch(Circle((x0 + 0.4 + rnd.random() * 3.2, 0.35 + rnd.random() * (top - 0.7)), 0.13,
                                facecolor=BLUE, edgecolor="none"))
        for dx in (1.0, 2.0, 3.0):
            arrow(ax, x0 + dx, top + 1.4, x0 + dx, top + 0.55, color=MUTED, lw=1.2, ms=10)
        ax.text(x0 + 2.0, top + 1.6, "P(ext) = 1.00 atm", ha="center", fontsize=8.4, color=MUTED)
        ax.text(x0 + 2.0, -0.45, title, ha="center", va="top", fontsize=9.5)
    arrow(ax, 5.4, 3.0, 7.6, 3.0, color=INK, lw=1.6, ms=14)
    ax.text(6.5, 3.4, "gas absorbs\nheat, expands", ha="center", va="bottom", fontsize=8.4, linespacing=1.2)
    ax.annotate("", xy=(12.6, 5.0), xytext=(12.6, 2.6), arrowprops=dict(arrowstyle="<|-|>", color=ORANGE, lw=1.3))
    ax.text(12.8, 3.8, "ΔV = +3.0 L\nw = −PΔV", ha="left", va="center", fontsize=9, color=ORANGE, linespacing=1.3)
    save(fig, "piston")


def fig_state_function():
    fig, ax = canvas(6.8, 3.4, (-1.6, 15), (-0.4, 7.2))
    cx, cy = 5.2, 3.4
    shades = ["#e6f4ea", "#cfe9d6", "#b5ddc1", "#99cfaa", "#7cc193"]
    for k, elev in enumerate((1000, 1300, 1600, 1900, 2200)):
        rx, ry = 4.6 - k * 0.95, 3.2 - k * 0.66
        if k < 4:
            ax.add_patch(matplotlib.patches.Ellipse((cx, cy), 2 * rx, 2 * ry, facecolor=shades[k], edgecolor=GREEN, lw=0.9))
            ax.text(cx + rx * 0.72, cy - ry * 0.72, f"{elev} m", fontsize=7.4, color=GREEN, ha="center", va="center",
                    rotation=40, bbox=dict(facecolor=shades[k], edgecolor="none", pad=0.4))
    sx, sy = cx - 4.6, cy
    ax.add_patch(Circle((sx, sy), 0.16, facecolor=INK, zorder=6))
    ax.add_patch(Polygon([(cx - 0.25, cy - 0.15), (cx + 0.25, cy - 0.15), (cx, cy + 0.3)], closed=True,
                         facecolor=INK, zorder=6))
    ax.text(sx - 0.3, sy, "start\n1000 m", fontsize=8.4, ha="right", va="center", linespacing=1.1)
    ax.text(cx + 0.4, cy + 0.3, "summit\n2200 m", fontsize=8.4, ha="left", va="bottom", linespacing=1.1)
    ax.plot([sx, cx], [sy, cy], color=ORANGE, lw=2.2, zorder=5)
    zig = [(sx, sy), (1.4, 2.0), (2.0, 4.9), (2.8, 2.1), (3.3, 4.6), (4.0, 2.6), (4.4, 4.1), (cx, cy)]
    ax.plot([p[0] for p in zig], [p[1] for p in zig], color=BLUE, lw=1.8, ls="--", zorder=5)
    ax.text(10.3, 5.6, "steep trail: about 4 km of walking", fontsize=8.6, color=ORANGE)
    ax.text(10.3, 4.9, "switchbacks: about 15 km of walking", fontsize=8.6, color=BLUE)
    ax.text(10.3, 3.9, "distance walked depends on the path", fontsize=8.6, color=MUTED)
    ax.text(10.3, 3.4, "(like q and w)", fontsize=8.6, color=MUTED)
    ax.text(10.3, 2.3, "change in height is +1200 m", fontsize=8.6, color=VIOLET, fontweight="bold")
    ax.text(10.3, 1.8, "either way (a state function,", fontsize=8.6, color=VIOLET)
    ax.text(10.3, 1.3, "like U and H)", fontsize=8.6, color=VIOLET)
    save(fig, "state-function")


def fig_enthalpy_levels():
    fig, axes = plt.subplots(1, 2, figsize=(7.2, 3.2))
    for ax, (title, r, p, dh, color, ry, py) in zip(axes, (
            ("Exothermic (ΔH < 0)", "CH₄(g) + 2O₂(g)", "CO₂(g) + 2H₂O(l)", "ΔH = −890.8 kJ", ORANGE, 3.4, 0.6),
            ("Endothermic (ΔH > 0)", "N₂(g) + O₂(g)", "2NO(g)", "ΔH = +180.5 kJ", BLUE, 0.6, 3.4))):
        ax.set_xlim(0, 10)
        ax.set_ylim(-0.4, 4.6)
        ax.axis("off")
        ax.annotate("", xy=(0.4, 4.4), xytext=(0.4, -0.2), arrowprops=dict(arrowstyle="-|>", color=INK, lw=1.2))
        ax.text(0.15, 2.1, "enthalpy, H", rotation=90, ha="center", va="center", fontsize=9)
        ax.plot([1.2, 4.6], [ry, ry], color=INK, lw=2.6)
        ax.text(2.9, ry + 0.2, r, ha="center", va="bottom", fontsize=9)
        ax.text(2.9, ry - 0.2, "reactants", ha="center", va="top", fontsize=8, color=MUTED)
        ax.plot([5.6, 9.4], [py, py], color=INK, lw=2.6)
        ax.text(7.5, py + 0.2, p, ha="center", va="bottom", fontsize=9)
        ax.text(7.5, py - 0.2, "products", ha="center", va="top", fontsize=8, color=MUTED)
        ax.annotate("", xy=(5.1, py), xytext=(5.1, ry), arrowprops=dict(arrowstyle="-|>", color=color, lw=2.2))
        ax.text(5.35 if ry > py else 4.85, 2.0, dh, ha="left" if ry > py else "right", va="center", fontsize=9,
                color=color, fontweight="bold")
        ax.text(5.0, 4.55, title, ha="center", fontsize=10, fontweight="bold", color=color)
    fig.subplots_adjust(wspace=0.12)
    save(fig, "enthalpy-levels")


def fig_manipulate():
    fig, ax = canvas(7.2, 2.9, (0, 17), (-1.6, 5.4))
    panels = [(0.6, "as written", "H₂ + 1/2 O₂ → H₂O", 3.6, 1.0, "−285.8 kJ", ORANGE),
              (6.3, "reversed: flip the sign", "H₂O → H₂ + 1/2 O₂", 1.0, 3.6, "+285.8 kJ", BLUE),
              (12.0, "doubled: double ΔH", "2H₂ + O₂ → 2H₂O", 4.2, 0.0, "−571.6 kJ", ORANGE)]
    for x0, title, eq, y0, y1, dh, col in panels:
        ax.plot([x0, x0 + 1.6], [y0, y0], color=INK, lw=2.4)
        ax.plot([x0 + 2.4, x0 + 4.0], [y1, y1], color=INK, lw=2.4)
        arrow(ax, x0 + 2.0, y0, x0 + 2.0, y1, color=col, lw=2, ms=13)
        ax.text(x0 + 2.2, (y0 + y1) / 2, dh, ha="left", va="center", fontsize=9, color=col, fontweight="bold")
        ax.text(x0 + 2.0, 5.0, title, ha="center", fontsize=9.2, fontweight="bold")
        ax.text(x0 + 2.0, -0.9, eq, ha="center", fontsize=8.8)
    save(fig, "manipulate")


def fig_stoich_map():
    fig, ax = canvas(7.2, 1.8, (0, 19.0), (0, 4.4))
    nodes = [(1.9, "grams of A"), (8.6, "moles of A"), (17.0, "kJ of heat")]
    for i, (x, t) in enumerate(nodes):
        main = i == 1
        rbox(ax, x, 2.0, 3.0, 1.3, t, fc=INK if main else SOFT_BLUE, ec=INK if main else BLUE,
             tc="white" if main else INK, weight="bold" if main else "normal", fs=10)
    arrow(ax, 3.55, 2.0, 6.95, 2.0, color=BLUE, lw=1.8)
    ax.text(5.25, 2.4, "÷ molar mass", ha="center", fontsize=8.8, color=BLUE)
    arrow(ax, 10.25, 2.0, 15.35, 2.0, color=ORANGE, lw=2.2, ms=15)
    ax.text(12.8, 2.4, "× ΔH ÷ coefficient of A", ha="center", fontsize=8.8, color=ORANGE, fontweight="bold")
    ax.text(12.8, 1.6, "(from the thermochemical\nequation)", ha="center", va="top", fontsize=8, color=MUTED,
            linespacing=1.2)
    save(fig, "stoich-map")


def fig_hess_co():
    fig, ax = canvas(6.6, 3.6, (0, 14), (-0.6, 7.6))
    sc = 6.0 / 393.5
    yt, ym, yb = 6.6, 6.6 - 110.5 * sc, 6.6 - 393.5 * sc
    ax.annotate("", xy=(0.5, 7.4), xytext=(0.5, 0.0), arrowprops=dict(arrowstyle="-|>", color=INK, lw=1.2))
    ax.text(0.2, 3.6, "enthalpy, H", rotation=90, ha="center", va="center", fontsize=9)
    level(ax, 1.4, 12.6, yt, "", lw=2.6)
    ax.text(7.0, yt + 0.25, "C(s) + O₂(g)", ha="center", va="bottom", fontsize=9.5)
    level(ax, 7.6, 12.6, ym, "", lw=2.6)
    ax.text(12.8, ym, "CO(g) + 1/2 O₂(g)", ha="left", va="center", fontsize=9.5)
    level(ax, 1.4, 12.6, yb, "", lw=2.6)
    ax.text(7.0, yb - 0.25, "CO₂(g)", ha="center", va="top", fontsize=9.5)
    arrow(ax, 3.0, yt - 0.05, 3.0, yb + 0.05, color=VIOLET, lw=2.2, ms=15)
    ax.text(3.3, (yt + yb) / 2, "one step:\nΔH = −393.5 kJ", ha="left", va="center", fontsize=9, color=VIOLET,
            linespacing=1.3)
    arrow(ax, 8.6, yt - 0.05, 8.6, ym + 0.05, color=ORANGE, lw=2.2, ms=15)
    ax.text(8.85, (yt + ym) / 2, "ΔH = −110.5 kJ (the one we want)", ha="left", va="center", fontsize=8.6,
            color=ORANGE)
    arrow(ax, 11.0, ym - 0.05, 11.0, yb + 0.05, color=BLUE, lw=2.2, ms=15)
    ax.text(11.25, (ym + yb) / 2, "ΔH = −283.0 kJ", ha="left", va="center", fontsize=8.6, color=BLUE)
    save(fig, "hess-co")


def fig_hess_no2():
    fig, ax = canvas(6.4, 3.0, (0, 14), (-0.6, 6.2))
    sc = 4.6 / 180.5
    y0, y1, y2 = 0.4, 0.4 + 180.5 * sc, 0.4 + 66.4 * sc
    ax.annotate("", xy=(0.5, 6.0), xytext=(0.5, -0.2), arrowprops=dict(arrowstyle="-|>", color=INK, lw=1.2))
    ax.text(0.2, 2.9, "enthalpy, H", rotation=90, ha="center", va="center", fontsize=9)
    level(ax, 1.3, 5.3, y0, "", lw=2.6)
    ax.text(3.3, y0 - 0.25, "N₂(g) + 2O₂(g)", ha="center", va="top", fontsize=9.3)
    level(ax, 4.6, 8.6, y1, "", lw=2.6)
    ax.text(6.6, y1 + 0.2, "2NO(g) + O₂(g)", ha="center", va="bottom", fontsize=9.3)
    level(ax, 8.6, 12.6, y2, "", lw=2.6)
    ax.text(10.6, y2 - 0.25, "2NO₂(g)", ha="center", va="top", fontsize=9.3)
    arrow(ax, 4.95, y0 + 0.05, 4.95, y1 - 0.05, color=BLUE, lw=2.2, ms=15)
    ax.text(4.7, (y0 + y1) / 2 + 0.6, "+180.5 kJ", ha="right", va="center", fontsize=9, color=BLUE)
    arrow(ax, 8.6, y1 - 0.05, 8.6, y2 + 0.05, color=ORANGE, lw=2.2, ms=15)
    ax.text(8.85, (y1 + y2) / 2 + 0.3, "−114.1 kJ", ha="left", va="center", fontsize=9, color=ORANGE)
    ax.plot([5.3, 12.6], [y0, y0], color=MUTED, lw=0.7, ls=":")
    arrow(ax, 12.2, y0 + 0.05, 12.2, y2 - 0.05, color=VIOLET, lw=2.2, ms=15)
    ax.text(12.45, (y0 + y2) / 2, "net:\n+66.4 kJ", ha="left", va="center", fontsize=9, color=VIOLET,
            fontweight="bold", linespacing=1.2)
    save(fig, "hess-no2")


def fig_formation_path():
    fig, ax = canvas(7.0, 4.0, (0, 15), (-1.0, 8.4))
    sc = 7.0 / 1644.4
    ye, yr, yp = 7.4, 7.4 - 277.6 * sc, 7.4 - 1644.4 * sc
    ax.annotate("", xy=(0.5, 8.2), xytext=(0.5, -0.6), arrowprops=dict(arrowstyle="-|>", color=INK, lw=1.2))
    ax.text(0.2, 3.8, "enthalpy, H", rotation=90, ha="center", va="center", fontsize=9)
    level(ax, 1.4, 13.6, ye, "", lw=2.6)
    ax.text(7.5, ye + 0.2, "elements: 2C(s) + 3H₂(g) + 7/2 O₂(g)   (H = 0 by definition)", ha="center",
            va="bottom", fontsize=9)
    level(ax, 1.4, 6.0, yr, "", lw=2.6)
    ax.text(3.7, yr - 0.25, "C₂H₅OH(l) + 3O₂(g)\n−277.6 kJ", ha="center", va="top", fontsize=9, linespacing=1.25)
    level(ax, 6.0, 13.6, yp, "", lw=2.6)
    ax.text(9.8, yp - 0.25, "2CO₂(g) + 3H₂O(l)\n2(−393.5) + 3(−285.8) = −1644.4 kJ", ha="center", va="top",
            fontsize=9, linespacing=1.25)
    arrow(ax, 2.4, yr + 0.05, 2.4, ye - 0.05, color=BLUE, lw=2.2, ms=15)
    ax.text(2.7, (yr + ye) / 2, "step 1: reactants → elements, +277.6 kJ", ha="left", va="center",
            fontsize=8.4, color=BLUE)
    arrow(ax, 11.8, ye - 0.05, 11.8, yp + 0.05, color=ORANGE, lw=2.2, ms=15)
    ax.text(12.05, (ye + yp) / 2, "step 2: build\nthe products from\nelements:\n−1644.4 kJ", ha="left", va="center",
            fontsize=8.4, color=ORANGE, linespacing=1.2)
    arrow(ax, 5.2, yr - 0.6, 6.8, yp + 0.05, color=VIOLET, lw=2.4, ms=16)
    ax.text(6.3, (yr + yp) / 2 + 0.2, "net ΔH = −1366.8 kJ", ha="left", va="center", fontsize=9.5,
            color=VIOLET, fontweight="bold")
    save(fig, "formation-path")


def fig_fuels():
    fig, ax = plt.subplots(figsize=(6.4, 3.0))
    data = [("hydrogen, H₂", 141.8, BLUE), ("methane, CH₄", 55.5, AQUA), ("isooctane (gasoline)", 47.8, ORANGE),
            ("carbon (coal)", 32.8, "#5b6170"), ("ethanol", 29.7, VIOLET), ("methanol", 22.7, MAGENTA),
            ("glucose (sugar)", 15.6, YELLOW)]
    names = [d[0] for d in data][::-1]
    vals = [d[1] for d in data][::-1]
    bars = ax.barh(names, vals, color=[d[2] for d in data][::-1], edgecolor=INK, lw=0.8, height=0.62)
    for b, v in zip(bars, vals):
        ax.text(b.get_width() + 2, b.get_y() + b.get_height() / 2, f"{v:.1f}", va="center", fontsize=8.8)
    ax.set_xlim(0, 160)
    ax.set_xlabel("heat released when 1 g burns (kJ/g)", fontsize=9)
    ax.tick_params(axis="y", labelsize=9)
    plot_style(ax)
    ax.grid(axis="y", visible=False)
    save(fig, "fuels")


ALL = [fig_ke_pe, fig_thermal, fig_heat_flow, fig_exo_endo, fig_qmcdt, fig_specific_heat, fig_metal_id,
       fig_coffee_cup, fig_bomb, fig_cu_water, fig_heat_balance, fig_neutral_temp, fig_q_w_signs, fig_piston,
       fig_state_function, fig_enthalpy_levels, fig_manipulate, fig_stoich_map, fig_hess_co, fig_hess_no2,
       fig_formation_path, fig_fuels]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
