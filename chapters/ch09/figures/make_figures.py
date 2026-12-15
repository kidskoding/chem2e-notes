"""Draws every figure for the Chapter 9 notes as SVG (run: python3 make_figures.py)."""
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


def piston(ax, x0, w, top, h_wall, n, seed, color=BLUE, arrows=0.0, label=None, weight=None):
    ax.plot([x0, x0, x0 + w, x0 + w], [h_wall, 0, 0, h_wall], color=INK, lw=1.8, zorder=5)
    ax.add_patch(Rectangle((x0 + 0.04, 0.04), w - 0.08, top - 0.04, facecolor=SOFT_BLUE, edgecolor="none"))
    ax.add_patch(Rectangle((x0 + 0.04, top), w - 0.08, 0.4, facecolor="#9aa1ad", edgecolor=INK, lw=1.1, zorder=5))
    ax.add_patch(Rectangle((x0 + w / 2 - 0.12, top + 0.4), 0.24, 0.6, facecolor="#9aa1ad", edgecolor=INK, lw=1.0,
                           zorder=5))
    if weight:
        rbox(ax, x0 + w / 2, top + 1.35, 1.4, 0.55, weight, fc=SOFT_GRAY, ec=MUTED, fs=8.5)
    gas_dots(ax, x0 + 0.1, 0.1, w - 0.2, top - 0.2, n, seed, color=color, arrows=arrows)
    if label:
        ax.text(x0 + w / 2, -0.35, label, ha="center", va="top", fontsize=9.2, linespacing=1.3)


# ---------------------------------------------------------------- 9.1

def fig_collisions():
    fig, ax = canvas(7.0, 3.1, (0, 15.5), (-0.7, 6.0))
    ax.add_patch(FancyBboxPatch((0.3, 0.3), 6.6, 5.0, boxstyle="round,pad=0,rounding_size=0.15",
                                facecolor=SOFT_BLUE, edgecolor=INK, lw=1.8))
    pts = gas_dots(ax, 0.6, 0.6, 6.0, 4.4, 16, 11, r=0.13, arrows=0.55)
    for (x, y) in ((0.3, 1.6), (0.3, 3.9), (6.9, 2.4), (6.9, 4.5), (2.2, 5.3), (4.9, 5.3), (3.6, 0.3), (5.8, 0.3)):
        for k in range(8):
            a = k * math.pi / 4
            ax.plot([x + 0.12 * math.cos(a), x + 0.28 * math.cos(a)], [y + 0.12 * math.sin(a), y + 0.28 * math.sin(a)],
                    color=ORANGE, lw=1.1, zorder=6)
    ax.text(3.6, -0.15, "every hit on a wall (orange) is a tiny push", ha="center", va="top", fontsize=9)
    # zoom: one molecule bouncing
    zx = 9.0
    ax.add_patch(Rectangle((zx + 5.0, 0.6), 0.35, 4.6, facecolor="#c7ccd6", edgecolor=INK, lw=1.2))
    ax.plot([zx + 0.4, zx + 4.75], [1.2, 2.9], color=BLUE, lw=1.1, ls=(0, (3, 2)))
    ax.plot([zx + 4.75, zx + 0.4], [2.9, 4.6], color=BLUE, lw=1.1, ls=(0, (3, 2)))
    ax.add_patch(Circle((zx + 4.75, 2.9), 0.25, facecolor=BLUE, edgecolor=INK, lw=0.8, zorder=4))
    arrow(ax, zx + 1.6, 1.67, zx + 2.6, 2.06, color=INK, lw=1.3, ms=10)
    arrow(ax, zx + 2.6, 3.74, zx + 1.6, 4.13, color=INK, lw=1.3, ms=10)
    arrow(ax, zx + 5.4, 2.9, zx + 6.3, 2.9, color=ORANGE, lw=2.0, ms=13)
    ax.text(zx + 6.35, 3.35, "force\non wall", ha="left", va="bottom", fontsize=8.8, color=ORANGE, linespacing=1.2)
    ax.text(zx + 2.7, 5.6, "zoomed in: one molecule", ha="center", fontsize=9, color=MUTED)
    ax.text(zx + 2.7, 0.2, "it bounces off and pushes the wall", ha="center", va="top", fontsize=8.8)
    ax.add_patch(Rectangle((6.65, 2.25), 0.5, 0.5, facecolor="none", edgecolor=MUTED, lw=0.8, ls="--"))
    ax.plot([7.15, zx + 0.3], [2.5, 2.9], color=MUTED, lw=0.7, ls="--")
    save(fig, "collisions")


def fig_barometer():
    fig, ax = canvas(5.6, 4.0, (-1.5, 12.5), (-0.6, 9.4))
    # dish of mercury
    ax.add_patch(Rectangle((0.6, 0.3), 6.8, 1.15, facecolor=HG, edgecolor="none"))
    ax.plot([0.4, 0.4, 7.6, 7.6], [2.2, 0.1, 0.1, 2.2], color=INK, lw=1.6, zorder=5)
    # tube
    tx0, tx1 = 3.3, 4.7
    ax.add_patch(Rectangle((tx0, 0.6), tx1 - tx0, 6.6, facecolor=HG, edgecolor="none", zorder=2))
    ax.add_patch(Rectangle((tx0, 7.2), tx1 - tx0, 1.2, facecolor="white", edgecolor="none", zorder=2))
    ax.plot([tx0, tx0], [0.6, 8.4], color=INK, lw=1.5, zorder=5)
    ax.plot([tx1, tx1], [0.6, 8.4], color=INK, lw=1.5, zorder=5)
    ax.add_patch(matplotlib.patches.Arc((4.0, 8.4), 1.4, 1.0, theta1=0, theta2=180, color=INK, lw=1.5, zorder=5))
    ax.text(4.0, 7.75, "vacuum", ha="center", va="center", fontsize=7.6, color=MUTED, zorder=6)
    ax.annotate("", xy=(5.3, 1.45), xytext=(5.3, 7.2), arrowprops=dict(arrowstyle="<|-|>", color=INK, lw=1.0))
    ax.plot([4.6, 5.6], [7.2, 7.2], color=INK, lw=0.7, ls=":")
    ax.plot([4.6, 5.6], [1.45, 1.45], color=INK, lw=0.7, ls=":")
    ax.text(5.6, 4.3, "h = 760 mm\nat sea level", ha="left", va="center", fontsize=9.5, linespacing=1.3)
    for xx in (1.2, 2.3, 5.9, 7.0):
        arrow(ax, xx, 3.1, xx, 1.6, color=ORANGE, lw=1.6, ms=11)
    ax.text(1.75, 3.3, "air pushes\ndown on dish", ha="center", va="bottom", fontsize=8.6, color=ORANGE, linespacing=1.2)
    ax.text(4.0, -0.15, "mercury (Hg)", ha="center", va="top", fontsize=9)
    arrow(ax, 8.1, 4.3, 9.4, 4.3, color=MUTED, lw=1.0, ms=9)
    ax.text(9.6, 4.3, "column weight\nbalances the\nair pressure", ha="left", va="center", fontsize=8.6,
            color=MUTED, linespacing=1.2)
    save(fig, "barometer")


def fig_manometers():
    fig, ax = canvas(7.4, 3.2, (0, 21), (-2.4, 7.0))

    def mano(x0, left_level, right_level, closed, title, eq, eqc):
        # bulb with gas
        ax.add_patch(Circle((x0 + 0.9, 3.7), 0.95, facecolor=GAS, edgecolor=INK, lw=1.4, zorder=3))
        ax.text(x0 + 0.9, 3.7, "gas", ha="center", va="center", fontsize=8.5, zorder=4)
        lx, rx, w = x0 + 2.2, x0 + 4.6, 0.42
        ax.add_patch(Rectangle((x0 + 1.8, 3.55), 0.4 + w, 0.3, facecolor=GAS, edgecolor="none", zorder=1))
        ax.plot([x0 + 1.82, lx + w], [3.85, 3.85], color=INK, lw=1.2, zorder=3)
        ax.plot([x0 + 1.82, lx], [3.55, 3.55], color=INK, lw=1.2, zorder=3)
        # U tube fill
        bottom = 0.6
        ax.add_patch(Rectangle((lx, bottom), w, left_level - bottom, facecolor=HG, edgecolor="none"))
        ax.add_patch(Rectangle((rx, bottom), w, right_level - bottom, facecolor=HG, edgecolor="none"))
        ax.add_patch(Rectangle((lx, bottom - w), rx + w - lx, w, facecolor=HG, edgecolor="none"))
        ax.add_patch(Rectangle((lx, left_level), w, 3.55 - left_level, facecolor=GAS, edgecolor="none"))
        top = 6.0
        ax.plot([lx, lx], [bottom - w, 3.55], color=INK, lw=1.2)
        ax.plot([lx + w, lx + w], [bottom, 3.85], color=INK, lw=1.2)
        ax.plot([lx + w, lx + w], [3.85, top], color=INK, lw=0) if False else None
        ax.plot([lx, lx, lx + w, lx + w], [3.85, top, top, 3.85], color=INK, lw=1.2) if False else None
        ax.plot([rx, rx], [bottom, top], color=INK, lw=1.2)
        ax.plot([rx + w, rx + w], [bottom - w, top], color=INK, lw=1.2)
        ax.plot([lx, rx + w], [bottom - w, bottom - w], color=INK, lw=1.2)
        ax.plot([lx + w, rx], [bottom, bottom], color=INK, lw=1.2)
        if closed:
            ax.plot([rx, rx + w], [top, top], color=INK, lw=1.2)
            ax.text(rx + w / 2, top - 0.35, "vac", ha="center", va="top", fontsize=6.5, color=MUTED, rotation=90)
        else:
            arrow(ax, rx + w / 2, top + 0.9, rx + w / 2, top + 0.1, color=ORANGE, lw=1.4, ms=10)
            ax.text(rx + w / 2, top + 0.95, "P(atm)", ha="center", va="bottom", fontsize=8, color=ORANGE)
        lo, hi = sorted((left_level, right_level))
        ax.plot([lx - 0.1, rx + w + 0.6], [lo, lo], color=INK, lw=0.6, ls=":")
        ax.plot([lx - 0.1, rx + w + 0.6], [hi, hi], color=INK, lw=0.6, ls=":")
        ax.annotate("", xy=(rx + w + 0.45, lo), xytext=(rx + w + 0.45, hi),
                    arrowprops=dict(arrowstyle="<|-|>", color=INK, lw=0.9, shrinkA=0, shrinkB=0))
        ax.text(rx + w + 0.6, (lo + hi) / 2, "h", ha="left", va="center", fontsize=10, style="italic")
        ax.text(x0 + 3.0, -0.35, title, ha="center", va="top", fontsize=9, linespacing=1.25)
        ax.text(x0 + 3.0, -1.45, eq, ha="center", va="top", fontsize=9.6, color=eqc, fontweight="bold")

    mano(0.0, 1.4, 5.0, True, "(a) closed-end", "P(gas) = h", BLUE)
    mano(7.0, 1.6, 4.4, False, "(b) open-end,\ngas pushes harder", "P(gas) = P(atm) + h", ORANGE)
    mano(14.0, 3.6, 1.4, False, "(c) open-end,\nair pushes harder", "P(gas) = P(atm) − h", VIOLET)
    save(fig, "manometers")


# ---------------------------------------------------------------- 9.2

def fig_amontons():
    fig, axs = plt.subplots(1, 2, figsize=(7.0, 2.7))
    ax = axs[0]
    T = [-50, 0, 50, 100]
    P = [(t + 273.15) / 273.15 for t in T]
    ax.plot([-273.15, 100], [0, 373.15 / 273.15], color=BLUE, lw=1.2, ls="--")
    ax.plot(T, P, color=BLUE, lw=2)
    ax.scatter(T, P, color=BLUE, edgecolor=INK, zorder=4, s=28)
    ax.scatter([-273.15], [0], color=ORANGE, edgecolor=INK, zorder=5, s=36)
    ax.annotate("−273.15 °C", xy=(-273.15, 0), xytext=(-240, 0.55), fontsize=8.5, color=ORANGE,
                arrowprops=dict(arrowstyle="-|>", color=ORANGE, lw=0.9))
    ax.set_xlim(-300, 120)
    ax.set_ylim(0, 1.55)
    ax.set_xlabel("temperature (°C)")
    ax.set_ylabel("pressure (atm)")
    ax.set_title("in °C: line misses the origin", fontsize=9.5)
    plot_style(ax)
    ax = axs[1]
    Tk = [t + 273.15 for t in T]
    ax.plot([0, 373.15], [0, 373.15 / 273.15], color=GREEN, lw=1.2, ls="--")
    ax.plot(Tk, P, color=GREEN, lw=2)
    ax.scatter(Tk, P, color=GREEN, edgecolor=INK, zorder=4, s=28)
    ax.annotate("0 K", xy=(0, 0), xytext=(40, 0.5), fontsize=8.5, color=ORANGE,
                arrowprops=dict(arrowstyle="-|>", color=ORANGE, lw=0.9))
    ax.set_xlim(0, 400)
    ax.set_ylim(0, 1.55)
    ax.set_xlabel("temperature (K)")
    ax.set_title("in K: straight through (0, 0)", fontsize=9.5)
    plot_style(ax)
    fig.tight_layout(w_pad=2.0)
    save(fig, "amontons")


def fig_charles():
    fig, ax = plt.subplots(figsize=(6.0, 3.0))
    for n, c, name in ((1.0, BLUE, "1.0 mol"), (0.75, AQUA, "0.75 mol"), (0.5, ORANGE, "0.50 mol")):
        Ts = [-50, 0, 50, 100, 150]
        V = [n * 0.08206 * (t + 273.15) for t in Ts]
        ax.plot([-273.15, -50], [0, n * 0.08206 * 223.15], color=c, lw=1.1, ls="--")
        ax.plot(Ts, V, color=c, lw=2, label=name)
        ax.scatter(Ts, V, color=c, edgecolor=INK, s=22, zorder=4)
    ax.axvspan(-273.15, -200, color=SOFT_GRAY, zorder=0)
    ax.text(-236, 20, "real gases\nturn liquid\nbefore\ngetting\nhere", ha="center", fontsize=7.8, color=MUTED,
            linespacing=1.2)
    ax.scatter([-273.15], [0], color=INK, s=30, zorder=5)
    ax.annotate("all lines meet at −273.15 °C (0 K)", xy=(-273.15, 0), xytext=(-150, 1.6), fontsize=8.5,
                arrowprops=dict(arrowstyle="-|>", color=INK, lw=0.9))
    ax.set_xlim(-290, 170)
    ax.set_ylim(0, 37)
    ax.set_xlabel("temperature (°C)")
    ax.set_ylabel("volume (L) at 1 atm")
    ax.legend(frameon=False, fontsize=8.5, loc="upper left", bbox_to_anchor=(0.2, 1.0))
    plot_style(ax)
    save(fig, "charles")


def fig_boyle_syringe():
    fig, ax = canvas(6.6, 3.4, (0, 14), (-1.3, 7.0))
    piston(ax, 0.8, 4.0, 4.4, 6.0, 12, 5, arrows=0.35, label="V = 2.0 L,  P = 1.0 atm")
    piston(ax, 8.4, 4.0, 2.2, 6.0, 12, 8, arrows=0.35, label="V = 1.0 L,  P = 2.0 atm")
    arrow(ax, 10.4, 5.6, 10.4, 3.8, color=ORANGE, lw=2.0, ms=14)
    ax.text(10.65, 4.7, "push", ha="left", va="center", fontsize=9, color=ORANGE)
    arrow(ax, 5.3, 2.5, 7.9, 2.5, color=INK, lw=1.4, ms=12)
    ax.text(6.6, 2.85, "halve V", ha="center", va="bottom", fontsize=9)
    ax.text(6.6, 2.15, "same molecules,\nsame speed", ha="center", va="top", fontsize=8, color=MUTED, linespacing=1.2)
    save(fig, "boyle-syringe")


def fig_boyle_plots():
    fig, axs = plt.subplots(1, 2, figsize=(7.0, 2.7))
    k = 22.41
    V = [5 + i * 0.25 for i in range(0, 141)]
    ax = axs[0]
    ax.plot(V, [k / v for v in V], color=BLUE, lw=2)
    pts = [7.47, 11.2, 22.41, 33.6]
    ax.scatter(pts, [k / v for v in pts], color=BLUE, edgecolor=INK, zorder=4, s=26)
    ax.set_xlabel("volume (L)")
    ax.set_ylabel("pressure (atm)")
    ax.set_title("P vs. V: a curve (hyperbola)", fontsize=9.5)
    ax.set_xlim(0, 40)
    ax.set_ylim(0, 4.6)
    ax.annotate("2× the V,\n½ the P", xy=(22.41, 1.0), xytext=(27, 2.3), fontsize=8.4,
                arrowprops=dict(arrowstyle="-|>", color=INK, lw=0.8))
    plot_style(ax)
    ax = axs[1]
    inv = [1 / v for v in pts]
    ax.plot([0, 0.21], [0, 0.21 * k], color=GREEN, lw=2)
    ax.scatter(inv, [k * i for i in inv], color=GREEN, edgecolor=INK, zorder=4, s=26)
    ax.set_xlabel("1 / volume (1/L)")
    ax.set_title("P vs. 1/V: a straight line", fontsize=9.5)
    ax.set_xlim(0, 0.21)
    ax.set_ylim(0, 4.6)
    plot_style(ax)
    fig.tight_layout(w_pad=2.0)
    save(fig, "boyle-plots")


def fig_breathing():
    fig, ax = canvas(6.6, 3.3, (0, 15), (-2.4, 6.2))

    def chest(x0, lung_w, dia_y, title, note, col):
        ax.add_patch(FancyBboxPatch((x0, dia_y), 5.2, 5.4 - dia_y, boxstyle="round,pad=0,rounding_size=0.6",
                                    facecolor=SOFT_GRAY, edgecolor=MUTED, lw=1.2))
        ax.plot([x0 + 2.6, x0 + 2.6], [5.4, 6.0], color=INK, lw=3.0, solid_capstyle="round")
        for side in (-1, 1):
            cx = x0 + 2.6 + side * (0.35 + lung_w / 2)
            ax.add_patch(matplotlib.patches.Ellipse((cx, (dia_y + 4.9) / 2), lung_w, 4.9 - dia_y - 0.2,
                                                    facecolor="#f6c9c9", edgecolor=RED, lw=1.2))
        ax.plot([x0 + 2.6, x0 + 2.6], [4.9, 5.4], color=INK, lw=2.0)
        ax.add_patch(matplotlib.patches.Arc((x0 + 2.6, dia_y), 5.0, 1.0, theta1=0, theta2=180, color=ORANGE, lw=2.4))
        ax.text(x0 + 2.6, -0.35, title, ha="center", va="top", fontsize=9.5, fontweight="bold", color=col)
        ax.text(x0 + 2.6, -0.95, note, ha="center", va="top", fontsize=8.5, linespacing=1.2)

    chest(0.6, 1.6, 1.4, "breathing in", "diaphragm moves down,\nlungs get bigger, P inside\ndrops, so air flows in", BLUE)
    chest(9.0, 1.1, 2.1, "breathing out", "diaphragm moves up,\nlungs get smaller, P inside\nrises, so air flows out", ORANGE)
    arrow(ax, 3.2, 0.9, 3.2, 0.25, color=ORANGE, lw=1.6, ms=11)
    arrow(ax, 11.6, 1.6, 11.6, 2.3, color=ORANGE, lw=1.6, ms=11)
    ax.text(7.4, 1.6, "diaphragm", ha="center", fontsize=8.3, color=ORANGE)
    save(fig, "breathing")


def fig_density():
    fig, ax = plt.subplots(figsize=(5.8, 2.6))
    gases = [("H₂", 2.016), ("He", 4.003), ("CH₄", 16.04), ("N₂", 28.02), ("air", 28.96), ("O₂", 32.00),
             ("CO₂", 44.01), ("Cl₂", 70.90)]
    ds = [m / (0.08206 * 273.15) for _, m in gases]
    cols = [AQUA if d < 1.292 else (MUTED if n == "air" else ORANGE) for (n, _), d in zip(gases, ds)]
    ax.bar(range(len(gases)), ds, color=cols, edgecolor=INK, lw=0.6, width=0.65)
    for i, d in enumerate(ds):
        ax.text(i, d + 0.06, f"{d:.2f}", ha="center", va="bottom", fontsize=8)
    ax.axhline(ds[4], color=MUTED, lw=0.9, ls="--")
    ax.text(-0.4, ds[4] + 0.2, "floats in air", fontsize=8.3, color=AQUA)
    ax.text(3.5, 2.3, "sinks in air", fontsize=8.3, color=ORANGE)
    ax.set_xticks(range(len(gases)), [n for n, _ in gases])
    ax.set_ylabel("density at STP (g/L)")
    ax.set_ylim(0, 3.6)
    plot_style(ax)
    ax.grid(axis="x", visible=False)
    save(fig, "density")


def fig_dalton():
    fig, ax = canvas(7.2, 2.7, (0, 17.2), (-1.8, 4.9))
    boxes = [(0.3, "N₂ alone", [(BLUE, 10)], "P(N₂) = 0.489 atm"), (6.1, "O₂ alone", [(RED, 5)], "P(O₂) = 0.245 atm"),
             (11.9, "both together", [(BLUE, 10), (RED, 5)], "P(total) = 0.734 atm")]
    for k, (x0, title, parts, lab) in enumerate(boxes):
        ax.add_patch(FancyBboxPatch((x0, 0), 5.0, 3.9, boxstyle="round,pad=0,rounding_size=0.15",
                                    facecolor=SOFT_BLUE, edgecolor=INK, lw=1.6))
        import random
        rnd = random.Random(30 + k)
        pts = []
        for col, n in parts:
            m = 0
            while m < n:
                px, py = x0 + 0.35 + rnd.random() * 4.3, 0.35 + rnd.random() * 3.2
                if all((px - a) ** 2 + (py - b) ** 2 > 0.36 for a, b in pts):
                    pts.append((px, py))
                    ax.add_patch(Circle((px, py), 0.17, facecolor=col, edgecolor=INK, lw=0.6, zorder=4))
                    m += 1
        ax.text(x0 + 2.5, 4.15, title, ha="center", va="bottom", fontsize=9.3)
        ax.text(x0 + 2.5, -0.3, lab, ha="center", va="top", fontsize=9.3, fontweight="bold",
                color=[BLUE, RED, VIOLET][k])
    ax.text(5.7, 1.95, "+", ha="center", va="center", fontsize=18)
    ax.text(11.5, 1.95, "=", ha="center", va="center", fontsize=18)
    ax.text(8.6, -1.2, "10.0 L at 25 °C:  0.200 mol N₂ and 0.100 mol O₂", ha="center", va="top", fontsize=8.6,
            color=MUTED)
    save(fig, "dalton")


def fig_over_water():
    fig, ax = canvas(6.8, 3.4, (0, 15.5), (-0.9, 7.4))
    # flask with Zn + HCl
    fx = 2.0
    ax.add_patch(Polygon([(fx - 1.5, 0.3), (fx + 1.5, 0.3), (fx + 0.45, 2.6), (fx + 0.45, 4.0), (fx - 0.45, 4.0),
                          (fx - 0.45, 2.6)], closed=True, facecolor="white", edgecolor=INK, lw=1.5))
    ax.add_patch(Polygon([(fx - 1.5, 0.3), (fx + 1.5, 0.3), (fx + 1.05, 1.25), (fx - 1.05, 1.25)], closed=True,
                         facecolor="#e9f3fb", edgecolor="none"))
    for i in range(5):
        ax.add_patch(Rectangle((fx - 0.9 + i * 0.38, 0.35), 0.25, 0.18, facecolor="#9aa1ad", edgecolor=INK, lw=0.5))
    for (bx, by) in ((1.5, 0.9), (2.3, 1.05), (1.9, 0.7)):
        ax.add_patch(Circle((bx, by), 0.07, facecolor="white", edgecolor=BLUE, lw=0.7))
    ax.text(fx, -0.1, "Zn + HCl(aq)", ha="center", va="top", fontsize=8.8)
    # tube
    ax.plot([fx, fx, 9.2, 9.2], [4.0, 5.2, 5.2, 4.95], color=INK, lw=1.2) if False else None
    ax.plot([fx, fx, 7.0, 7.0, 9.4, 9.4], [4.0, 4.6, 4.6, 0.9, 0.9, 1.6], color=INK, lw=1.4)
    # trough
    ax.add_patch(Rectangle((6.2, 0.3), 8.4, 2.4, facecolor="#e9f3fb", edgecolor="none"))
    ax.plot([6.2, 6.2, 14.6, 14.6], [3.2, 0.3, 0.3, 3.2], color=INK, lw=1.6)
    # inverted bottle
    bx0, bx1 = 8.4, 10.6
    ax.add_patch(Rectangle((bx0, 1.0), bx1 - bx0, 5.0, facecolor="#e9f3fb", edgecolor="none", zorder=2))
    ax.add_patch(Rectangle((bx0, 2.7), bx1 - bx0, 3.3, facecolor="#fff6d9", edgecolor="none", zorder=3))
    ax.plot([bx0, bx0, bx1, bx1], [1.0, 6.0, 6.0, 1.0], color=INK, lw=1.5, zorder=5)
    gas_dots(ax, bx0 + 0.15, 2.85, bx1 - bx0 - 0.3, 3.0, 7, 9, color=GREEN, r=0.11, z=6)
    gas_dots(ax, bx0 + 0.15, 2.85, bx1 - bx0 - 0.3, 3.0, 4, 41, color=BLUE, r=0.11, gap=0.6, z=6)
    ax.plot([6.2, 14.6], [2.7, 2.7], color=INK, lw=0.6, ls=":", zorder=6)
    ax.text(11.0, 5.6, "collected gas =", ha="left", fontsize=8.8)
    ax.add_patch(Circle((11.2, 5.0), 0.11, facecolor=GREEN, edgecolor=INK, lw=0.5))
    ax.text(11.45, 5.0, "H₂", va="center", fontsize=8.8)
    ax.add_patch(Circle((12.4, 5.0), 0.11, facecolor=BLUE, edgecolor=INK, lw=0.5))
    ax.text(12.65, 5.0, "water vapor", va="center", fontsize=8.8)
    ax.text(11.0, 3.5, "level inside = level outside,\nso P(total) = P(atm)", ha="left", va="center",
            fontsize=8.4, color=MUTED, linespacing=1.2)
    ax.text(12.8, 1.2, "water", ha="center", fontsize=8.5, color=MUTED)
    ax.text(10.4, -0.1, "P(H₂) = P(total) − P(water vapor)", ha="center", va="top", fontsize=9.4, fontweight="bold",
            color=GREEN)
    save(fig, "over-water")



def fig_combining():
    fig, ax = canvas(7.0, 2.6, (0, 17), (-1.4, 4.6))
    def vbox(x0, n, mol, label):
        ax.add_patch(FancyBboxPatch((x0, 0), 3.0, 3.0, boxstyle="round,pad=0,rounding_size=0.12",
                                    facecolor=SOFT_BLUE, edgecolor=INK, lw=1.4))
        import random
        rnd = random.Random(int(x0 * 10))
        pts = []
        while len(pts) < n:
            px, py = x0 + 0.55 + rnd.random() * 1.9, 0.5 + rnd.random() * 2.0
            if all((px - a) ** 2 + (py - b) ** 2 > 0.75 for a, b in pts):
                pts.append((px, py))
                molecule(ax, mol, px, py, scale=0.75, rot=rnd.random() * 3)
        ax.text(x0 + 1.5, -0.25, label, ha="center", va="top", fontsize=9.2)
    vbox(0.3, 4, "H2", "1 L H₂")
    ax.text(3.8, 1.5, "+", fontsize=18, ha="center", va="center")
    vbox(4.3, 4, "Cl2", "1 L Cl₂")
    arrow(ax, 7.6, 1.5, 9.1, 1.5, lw=1.6, ms=14)
    vbox(9.6, 4, "HCl", "")
    vbox(12.9, 4, "HCl", "")
    ax.text(12.75, -0.25, "2 L HCl", ha="center", va="top", fontsize=9.2)
    ax.text(8.5, 3.9, "H₂(g) + Cl₂(g) → 2HCl(g):  1 volume + 1 volume → 2 volumes", ha="center", fontsize=9.3)
    ax.text(8.5, -0.95, "same T and P, so each box holds the same number of molecules", ha="center", va="top",
            fontsize=8.5, color=MUTED)
    save(fig, "combining")


def fig_gas_map():
    fig, ax = canvas(7.0, 2.7, (0, 17), (-0.6, 5.8))
    rbox(ax, 2.0, 4.3, 3.0, 1.0, "grams of A", fc=SOFT_GRAY, ec=MUTED, fs=9.5)
    rbox(ax, 2.0, 1.0, 3.0, 1.0, "liters of gas A", fc=SOFT_ORANGE, ec=ORANGE, fs=9.5)
    rbox(ax, 6.6, 2.65, 2.6, 1.0, "mol A", fc=SOFT_BLUE, ec=BLUE, fs=10, weight="bold")
    rbox(ax, 10.4, 2.65, 2.6, 1.0, "mol B", fc=SOFT_BLUE, ec=BLUE, fs=10, weight="bold")
    rbox(ax, 15.0, 4.3, 3.0, 1.0, "grams of B", fc=SOFT_GRAY, ec=MUTED, fs=9.5)
    rbox(ax, 15.0, 1.0, 3.0, 1.0, "liters of gas B", fc=SOFT_ORANGE, ec=ORANGE, fs=9.5)
    arrow(ax, 3.55, 4.1, 5.3, 3.05, lw=1.3, ms=11)
    arrow(ax, 3.55, 1.2, 5.3, 2.25, lw=1.3, ms=11)
    arrow(ax, 7.95, 2.65, 9.05, 2.65, lw=1.6, ms=12, color=GREEN)
    arrow(ax, 11.75, 3.05, 13.45, 4.1, lw=1.3, ms=11)
    arrow(ax, 11.75, 2.25, 13.45, 1.2, lw=1.3, ms=11)
    ax.text(4.1, 4.2, "÷ molar mass", ha="left", va="center", fontsize=8.4)
    ax.text(4.1, 1.1, "n = PV/RT", ha="left", va="center", fontsize=8.6, color=ORANGE)
    ax.text(8.5, 3.4, "mole ratio", ha="center", va="bottom", fontsize=8.5, color=GREEN)
    ax.text(12.9, 4.2, "× molar mass", ha="right", va="center", fontsize=8.4)
    ax.text(12.9, 1.1, "V = nRT/P", ha="right", va="center", fontsize=8.6, color=ORANGE)
    ax.text(8.5, 5.4, "every road goes through moles", ha="center", fontsize=9.3, color=MUTED)
    save(fig, "gas-map")


# ---------------------------------------------------------------- 9.4

def fig_diff_eff():
    fig, ax = canvas(7.2, 2.9, (0, 17), (-1.4, 5.4))
    import random
    rnd = random.Random(5)
    # diffusion: before and after
    for k, (x0, mixed, title) in enumerate(((0.2, False, "start"), (4.6, True, "later"))):
        ax.add_patch(Rectangle((x0, 0), 3.8, 3.6, facecolor=SOFT_BLUE, edgecolor=INK, lw=1.4))
        if not mixed:
            ax.plot([x0 + 1.9, x0 + 1.9], [0, 3.6], color=INK, lw=1.0, ls="--")
        pts = []
        for col, side in ((BLUE, 0), (ORANGE, 1)):
            m = 0
            while m < 8:
                px = x0 + 0.25 + rnd.random() * (1.45 if not mixed else 3.3) + (side * 1.9 if not mixed else 0)
                py = 0.25 + rnd.random() * 3.1
                if all((px - a) ** 2 + (py - b) ** 2 > 0.2 for a, b in pts):
                    pts.append((px, py))
                    ax.add_patch(Circle((px, py), 0.15, facecolor=col, edgecolor=INK, lw=0.5, zorder=4))
                    m += 1
        ax.text(x0 + 1.9, -0.25, title, ha="center", va="top", fontsize=9)
    arrow(ax, 4.05, 1.8, 4.55, 1.8, lw=1.3, ms=10)
    ax.text(4.3, 4.6, "(a) diffusion: two gases mix", ha="center", fontsize=9.3, color=BLUE)
    # effusion
    x0 = 10.0
    ax.add_patch(Rectangle((x0, 0), 3.0, 3.6, facecolor=SOFT_BLUE, edgecolor="none"))
    ax.add_patch(Rectangle((x0 + 3.0, 0), 3.4, 3.6, facecolor="white", edgecolor="none"))
    ax.plot([x0, x0 + 6.4, x0 + 6.4, x0, x0], [0, 0, 3.6, 3.6, 0], color=INK, lw=1.4)
    ax.plot([x0 + 3.0, x0 + 3.0], [0, 1.65], color=INK, lw=2.2)
    ax.plot([x0 + 3.0, x0 + 3.0], [1.95, 3.6], color=INK, lw=2.2)
    pts = []
    while len(pts) < 12:
        px, py = x0 + 0.3 + rnd.random() * 2.4, 0.3 + rnd.random() * 3.0
        if all((px - a) ** 2 + (py - b) ** 2 > 0.3 for a, b in pts):
            pts.append((px, py))
            ax.add_patch(Circle((px, py), 0.15, facecolor=BLUE, edgecolor=INK, lw=0.5, zorder=4))
    ax.add_patch(Circle((x0 + 3.9, 1.95), 0.15, facecolor=BLUE, edgecolor=INK, lw=0.5, zorder=4))
    arrow(ax, x0 + 2.55, 1.8, x0 + 3.65, 1.9, color=MUTED, lw=1.0, ms=8)
    ax.text(x0 + 1.5, -0.25, "gas", ha="center", va="top", fontsize=9)
    ax.text(x0 + 4.7, -0.25, "vacuum", ha="center", va="top", fontsize=9)
    ax.annotate("tiny hole", xy=(x0 + 3.0, 1.8), xytext=(x0 + 4.3, 3.0), fontsize=8.6,
                arrowprops=dict(arrowstyle="-|>", color=INK, lw=0.8))
    ax.text(x0 + 3.2, 4.6, "(b) effusion: escaping through a hole", ha="center", fontsize=9.3, color=ORANGE)
    save(fig, "diff-eff")


def fig_nh3_hcl():
    fig, ax = canvas(7.0, 1.9, (-1.2, 16.2), (-1.8, 3.0))
    L = 14.0
    ax.add_patch(FancyBboxPatch((0, 0), L, 1.0, boxstyle="round,pad=0,rounding_size=0.5", facecolor=SOFT_GRAY,
                                edgecolor=INK, lw=1.4))
    ax.add_patch(Rectangle((0.15, 0.15), 0.8, 0.7, facecolor="#cfe0f3", edgecolor=BLUE, lw=1.0, hatch="///"))
    ax.add_patch(Rectangle((L - 0.95, 0.15), 0.8, 0.7, facecolor="#fde1d3", edgecolor=ORANGE, lw=1.0, hatch="///"))
    ring = 0.594 * L
    ax.add_patch(Rectangle((ring - 0.15, 0.04), 0.3, 0.92, facecolor="white", edgecolor=INK, lw=0.9, zorder=4))
    ax.text(0.55, 1.3, "NH₃", ha="center", fontsize=9.5, color=BLUE, fontweight="bold")
    ax.text(L - 0.55, 1.3, "HCl", ha="center", fontsize=9.5, color=ORANGE, fontweight="bold")
    ax.text(ring, 1.3, "white ring of NH₄Cl(s)", ha="center", fontsize=9)
    ax.annotate("", xy=(0, -0.45), xytext=(ring, -0.45), arrowprops=dict(arrowstyle="<|-|>", color=BLUE, lw=1.0))
    ax.annotate("", xy=(ring, -0.45), xytext=(L, -0.45), arrowprops=dict(arrowstyle="<|-|>", color=ORANGE, lw=1.0))
    ax.text(ring / 2, -0.65, "NH₃ travels 59 cm (lighter, faster)", ha="center", va="top", fontsize=8.6, color=BLUE)
    ax.text((ring + L) / 2, -0.65, "HCl travels 41 cm", ha="center", va="top", fontsize=8.6, color=ORANGE)
    save(fig, "nh3-hcl")


def fig_kmt_laws():
    fig, ax = canvas(7.4, 3.3, (0, 21), (-2.0, 7.4))

    def cyl(x0, top, n, speed, seed, title, note, heat=False):
        piston(ax, x0, 3.4, top, 5.8, n, seed, arrows=speed)
        if heat:
            for dx in (0.7, 1.7, 2.7):
                ax.plot([x0 + dx, x0 + dx + 0.15, x0 + dx - 0.15, x0 + dx], [-0.25, -0.45, -0.65, -0.85],
                        color=RED, lw=1.4)
        ax.text(x0 + 1.7, 6.9, title, ha="center", fontsize=9.2, fontweight="bold")
        ax.text(x0 + 1.7, -1.0, note, ha="center", va="top", fontsize=8.3, linespacing=1.2)

    cyl(0.3, 3.0, 9, 0.3, 1, "start", "")
    cyl(5.5, 3.0, 9, 0.75, 2, "heat, V fixed", "faster, harder hits\nP goes up (Amontons)", heat=True)
    cyl(10.7, 5.0, 9, 0.75, 3, "heat, P fixed", "piston rises\nV goes up (Charles)", heat=True)
    cyl(15.9, 1.6, 9, 0.3, 4, "squeeze", "more hits per area\nP goes up (Boyle)")
    arrow(ax, 17.6, 4.6, 17.6, 2.85, color=ORANGE, lw=1.8, ms=12)
    ax.add_patch(Rectangle((15.95, 3.9), 3.3, 0.35, facecolor="none", edgecolor="none"))
    ax.plot([5.5, 5.5 + 3.4], [3.42, 3.42], color=INK, lw=0) if False else None
    for xs in (5.5 + 0.5, 5.5 + 2.9):
        ax.plot([xs - 0.3, xs + 0.3], [4.0, 4.0], color=INK, lw=2.5)
    save(fig, "kmt-laws")


R_SI = 8.314


def mb(u, M, T):
    a = M / (2 * math.pi * R_SI * T)
    return 4 * math.pi * a ** 1.5 * u * u * math.exp(-M * u * u / (2 * R_SI * T))


def fig_mb_temp():
    import numpy as np
    fig, ax = plt.subplots(figsize=(6.0, 2.8))
    u = np.linspace(0, 1800, 400)
    M = 0.02802
    for T, c in ((100, BLUE), (300, AQUA), (600, ORANGE), (1000, RED)):
        y = [mb(x, M, T) * 1000 for x in u]
        ax.plot(u, y, color=c, lw=2, label=f"{T} K")
    T = 300
    ump, uavg, urms = math.sqrt(2 * R_SI * T / M), math.sqrt(8 * R_SI * T / (math.pi * M)), math.sqrt(3 * R_SI * T / M)
    for v in (ump, uavg, urms):
        ax.plot([v, v], [0, mb(v, M, T) * 1000], color=INK, lw=0.8, ls=":")
    ax.annotate(f"300 K:  most probable {ump:.0f} m/s,\naverage {uavg:.0f} m/s,  rms {urms:.0f} m/s", xy=(uavg + 15, 1.45),
                xytext=(620, 2.9), fontsize=8.3, linespacing=1.3, arrowprops=dict(arrowstyle="-|>", color=INK, lw=0.8))
    ax.set_xlabel("molecular speed (m/s)")
    ax.set_ylabel("fraction of molecules\n(per 1000 m/s)")
    ax.set_xlim(0, 1800)
    ax.set_ylim(0, 4.3)
    ax.legend(frameon=False, fontsize=8.5, title="N₂ at", title_fontsize=8.5, loc="upper right")
    plot_style(ax)
    save(fig, "mb-temp")


def fig_mb_mass():
    import numpy as np
    fig, ax = plt.subplots(figsize=(6.0, 2.8))
    u = np.linspace(0, 3500, 500)
    for name, M, c in (("CO₂", 0.04401, RED), ("N₂", 0.02802, ORANGE), ("H₂O", 0.01802, AQUA),
                       ("He", 0.004003, BLUE), ("H₂", 0.002016, VIOLET)):
        ax.plot(u, [mb(x, M, 298.15) * 1000 for x in u], color=c, lw=2, label=f"{name} ({M * 1000:.3g} g/mol)")
    ax.set_xlabel("molecular speed (m/s)")
    ax.set_ylabel("fraction of molecules\n(per 1000 m/s)")
    ax.set_xlim(0, 3500)
    ax.set_ylim(0, 2.9)
    ax.legend(frameon=False, fontsize=8.3, title="all at 25 °C", title_fontsize=8.5)
    plot_style(ax)
    save(fig, "mb-mass")


# ---------------------------------------------------------------- 9.6

VDW = {"He": (0.0342, 0.0237), "N₂": (1.39, 0.0391), "O₂": (1.36, 0.0318), "CO₂": (3.59, 0.0427)}


def vdw_Z(P, T, a, b):
    import numpy as np
    R = 0.08206
    # P Vm^3 - (Pb + RT) Vm^2 + a Vm - ab = 0
    roots = np.roots([P, -(P * b + R * T), a, -a * b])
    real = [r.real for r in roots if abs(r.imag) < 1e-9 and r.real > b]
    vm = max(real)
    return P * vm / (R * T)


def fig_z():
    import numpy as np
    fig, ax = plt.subplots(figsize=(6.0, 2.9))
    Ps = np.linspace(1, 1000, 300)
    for (name, (a, b)), c in zip(VDW.items(), (BLUE, AQUA, ORANGE, RED)):
        ax.plot(Ps, [vdw_Z(p, 350, a, b) for p in Ps], color=c, lw=2, label=name)
    ax.axhline(1, color=INK, lw=1.2, ls="--")
    ax.text(990, 1.03, "ideal gas (Z = 1)", ha="right", va="bottom", fontsize=8.5)
    ax.text(160, 0.22, "Z < 1: attractions win\n(easier to squeeze)", fontsize=8.3, color=RED, linespacing=1.2)
    ax.text(250, 1.92, "Z > 1: molecule size wins\n(harder to squeeze)", fontsize=8.3, color=BLUE, linespacing=1.2)
    ax.set_xlabel("pressure (atm)")
    ax.set_ylabel("Z = PV / nRT")
    ax.set_xlim(0, 1000)
    ax.set_ylim(0.15, 2.2)
    ax.legend(frameon=False, fontsize=8.5, loc="upper left", title="at 350 K", title_fontsize=8.5)
    plot_style(ax)
    save(fig, "z")


def fig_real_why():
    fig, ax = canvas(7.0, 3.0, (0, 16), (-1.6, 5.6))
    # (a) high pressure, molecule volume matters
    ax.add_patch(FancyBboxPatch((0.3, 0.3), 6.6, 4.4, boxstyle="round,pad=0,rounding_size=0.15",
                                facecolor=SOFT_BLUE, edgecolor=INK, lw=1.6))
    gas_dots(ax, 0.4, 0.4, 6.4, 4.2, 34, 6, r=0.3, gap=0.68)
    ax.text(3.6, 5.0, "(a) high pressure", ha="center", fontsize=9.3, fontweight="bold")
    ax.text(3.6, -0.05, "the molecules themselves take up\na real part of the box", ha="center", va="top",
            fontsize=8.5, linespacing=1.2)
    # (b) attractions pull back from wall
    x0 = 8.8
    ax.add_patch(Rectangle((x0 + 6.0, 0.3), 0.3, 4.4, facecolor="#c7ccd6", edgecolor=INK, lw=1.2))
    ax.add_patch(Circle((x0 + 5.3, 2.5), 0.3, facecolor=ORANGE, edgecolor=INK, lw=0.8, zorder=4))
    for (px, py) in ((x0 + 3.0, 3.8), (x0 + 2.6, 2.2), (x0 + 3.3, 0.9), (x0 + 1.2, 3.2), (x0 + 1.0, 1.4)):
        ax.add_patch(Circle((px, py), 0.3, facecolor=BLUE, edgecolor=INK, lw=0.8, zorder=4))
    for (px, py) in ((x0 + 3.0, 3.8), (x0 + 2.6, 2.2), (x0 + 3.3, 0.9)):
        dx, dy = px - (x0 + 5.3), py - 2.5
        d = math.hypot(dx, dy)
        arrow(ax, x0 + 5.3 + 0.35 * dx / d, 2.5 + 0.35 * dy / d, x0 + 5.3 + 1.1 * dx / d, 2.5 + 1.1 * dy / d,
              color=RED, lw=1.3, ms=9, z=5)
    arrow(ax, x0 + 5.0, 2.5, x0 + 5.85, 2.5, color=INK, lw=1.0, ms=8, ls="--") if False else None
    ax.text(x0 + 3.2, 5.0, "(b) strong attractions", ha="center", fontsize=9.3, fontweight="bold")
    ax.text(x0 + 3.2, -0.05, "neighbors tug a molecule back,\nso it hits the wall softer", ha="center", va="top",
            fontsize=8.5, linespacing=1.2)
    save(fig, "real-why")


ALL = []
if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    fns = ALL or [v for k, v in sorted(globals().items()) if k.startswith("fig_")]
    for f in fns:
        if not only or f.__name__ in only:
            f()
