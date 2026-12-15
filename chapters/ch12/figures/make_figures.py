"""Draws every figure for the Chapter 12 notes as SVG (run: python3 make_figures.py)."""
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


SUB = dict(zip("₀₁₂₃₄₅₆₇₈₉₊₋ₐ", "0123456789+−a"))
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




MOLECULES["CO"] = [("C", -0.25, 0), ("O", 0.25, 0)]
MOLECULES["O"] = [("O", 0, 0)]
MOLECULES["NO2"] = [("N", 0, 0), ("O", -0.40, -0.22), ("O", 0.40, -0.22)]


def tangent(ax, x0, y0, slope, half, color, lw=1.6, ls="-"):
    ax.plot([x0 - half, x0 + half], [y0 - slope * half, y0 + slope * half], color=color, lw=lw, ls=ls, zorder=4)
    ax.plot([x0], [y0], "o", color=color, ms=4.5, zorder=5)


# ---------------------------------------------------------------- 12.1

H2O2_K = math.log(2) / 6.0


def fig_h2o2():
    import numpy as np
    fig, ax = plt.subplots(figsize=(6.0, 3.0))
    t = np.linspace(0, 24, 300)
    ax.plot(t, np.exp(-H2O2_K * t), color=BLUE, lw=2.2, zorder=3)
    ts = [0, 6, 12, 18, 24]
    ax.plot(ts, [0.5 ** (x / 6) for x in ts], "o", color=BLUE, mec=INK, mew=0.6, ms=6, zorder=6)
    ax.plot([0, 6], [1.0, 0.5], color=ORANGE, lw=1.6, ls="--", zorder=4)
    ax.text(6.9, 0.70, "average rate, 0 to 6 h\n= 0.0833 mol/L/h", color=ORANGE, fontsize=8.5, linespacing=1.2)
    tangent(ax, 0, 1.0, -H2O2_K, 2.6, RED)
    ax.text(0.4, 0.30, "initial rate\n= 0.116 mol/L/h", color=RED, fontsize=8.5, ha="left", linespacing=1.2)
    y12 = 0.25
    tangent(ax, 12, y12, -H2O2_K * y12, 5.5, GREEN)
    ax.text(14.6, 0.29, "instantaneous rate at 12 h\n= 0.0289 mol/L/h", color=GREEN, fontsize=8.5, linespacing=1.2)
    ax.set_xlabel("time (h)")
    ax.set_ylabel("[H₂O₂] (mol/L)")
    ax.set_xlim(0, 24.5)
    ax.set_ylim(0, 1.08)
    ax.set_xticks(ts)
    plot_style(ax)
    save(fig, "h2o2")


def fig_nh3():
    import numpy as np
    fig, ax = plt.subplots(figsize=(6.0, 3.0))
    k, a0 = 1.0e-3, 3.20e-3
    t = np.linspace(0, 2000, 300)
    nh3 = a0 * np.exp(-k * t)
    used = a0 - nh3
    m = 1e3
    for y, c, name in ((nh3, BLUE, "NH₃"), (used / 2, ORANGE, "N₂"), (1.5 * used, AQUA, "H₂")):
        ax.plot(t, y * m, color=c, lw=2.2, label=name)
    t0 = 500
    n0 = a0 * math.exp(-k * t0)
    s = k * n0
    for y0, sl, c in ((n0, -s, BLUE), ((a0 - n0) / 2, s / 2, ORANGE), (1.5 * (a0 - n0), 1.5 * s, AQUA)):
        tangent(ax, t0, y0 * m, sl * m, 330, c, lw=1.3, ls="--")
    ax.axvline(t0, color=MUTED, lw=0.8, ls=":")
    ax.text(t0 + 30, 4.55, "slopes at 500 s:", fontsize=8.5, color=INK)
    ax.text(t0 + 30, 4.15, "NH₃  −1.94 × 10⁻⁶ M/s", fontsize=8.5, color=BLUE)
    ax.text(t0 + 30, 3.75, "N₂   +9.70 × 10⁻⁷ M/s", fontsize=8.5, color=ORANGE)
    ax.text(t0 + 30, 3.35, "H₂   +2.91 × 10⁻⁶ M/s", fontsize=8.5, color=AQUA)
    ax.set_xlabel("time (s)")
    ax.set_ylabel("concentration (mM)")
    ax.set_xlim(0, 2000)
    ax.set_ylim(0, 5.0)
    ax.legend(frameon=False, fontsize=9, loc="center right")
    plot_style(ax)
    save(fig, "nh3")


# ---------------------------------------------------------------- 12.2

def iso_cube(ax, x, y, s, fc=SOFT_BLUE, ec=BLUE, z=3):
    dx, dy = 0.5 * s, 0.3 * s
    front = [(x, y), (x + s, y), (x + s, y + s), (x, y + s)]
    top = [(x, y + s), (x + s, y + s), (x + s + dx, y + s + dy), (x + dx, y + s + dy)]
    side = [(x + s, y), (x + s + dx, y + dy), (x + s + dx, y + s + dy), (x + s, y + s)]
    for poly, shade in ((front, fc), (top, "#ffffff"), (side, "#cfe0f3")):
        ax.add_patch(Polygon(poly, closed=True, facecolor=shade, edgecolor=ec, lw=0.9, zorder=z))


def cube_block(ax, x, y, size, n, gap):
    s = (size - (n - 1) * gap) / n
    for k in range(n - 1, -1, -1):
        for j in range(n):
            for i in range(n - 1, -1, -1):
                ox = x + i * (s + gap) + k * 0.5 * (s + gap)
                oy = y + j * (s + gap) + k * 0.3 * (s + gap)
                iso_cube(ax, ox, oy, s, z=3 - k * 0.01 + j * 0.0001 + i * 0.00001)


def fig_surface():
    fig, ax = canvas(6.6, 2.5, (-0.3, 13.6), (-1.5, 3.9))
    cube_block(ax, 0.0, 0.2, 2.4, 1, 0)
    cube_block(ax, 4.6, 0.2, 2.6, 2, 0.22)
    cube_block(ax, 9.3, 0.2, 2.75, 4, 0.12)
    for cx, a, b in ((1.8, "1 piece, 2 cm on a side", "surface area 24 cm²"),
                     (6.5, "8 pieces, 1 cm on a side", "surface area 48 cm²"),
                     (11.3, "64 pieces, 0.5 cm on a side", "surface area 96 cm²")):
        ax.text(cx, -0.35, a, ha="center", va="top", fontsize=8.8)
        ax.text(cx, -0.95, b, ha="center", va="top", fontsize=8.8, color=ORANGE, fontweight="bold")
    for x0 in (3.75, 8.45):
        arrow(ax, x0, 1.4, x0 + 0.55, 1.4, color=MUTED, lw=1.3, ms=10)
    save(fig, "surface")


# ---------------------------------------------------------------- 12.3

def fig_orders():
    import numpy as np
    fig, ax = plt.subplots(figsize=(5.4, 2.9))
    a = np.linspace(0, 2.0, 200)
    for y, c, name in ((np.full_like(a, 1.0), ORANGE, "zero order: rate = k"),
                       (a, BLUE, "first order: rate = k[A]"),
                       (a ** 2, RED, "second order: rate = k[A]²")):
        ax.plot(a, y, color=c, lw=2.2, label=name)
    for xx, c in ((1.0, MUTED), (2.0, MUTED)):
        ax.axvline(xx, color=c, lw=0.8, ls=":")
    ax.text(1.03, 3.6, "double [A] →", fontsize=8.5, color=MUTED)
    ax.text(1.43, 0.72, "×1", fontsize=8.5, color=ORANGE, fontweight="bold")
    ax.text(1.80, 2.12, "×2", fontsize=8.5, color=BLUE, fontweight="bold")
    ax.text(1.70, 3.55, "×4", fontsize=8.5, color=RED, fontweight="bold")
    ax.set_xlabel("[A] (mol/L)")
    ax.set_ylabel("rate (mol L⁻¹ s⁻¹)")
    ax.set_xlim(0, 2.05)
    ax.set_ylim(0, 4.2)
    ax.legend(frameon=False, fontsize=8.6, loc="upper left")
    plot_style(ax)
    save(fig, "orders")


# ---------------------------------------------------------------- 12.4

def fig_first_order():
    import numpy as np
    fig, ax = plt.subplots(figsize=(5.4, 2.8))
    ts = np.array([0, 6, 12, 18, 24.0])
    lnA = np.log(0.5 ** (ts / 6))
    ax.plot(ts, lnA, color=BLUE, lw=2.0, zorder=3)
    ax.plot(ts, lnA, "o", color=BLUE, mec=INK, mew=0.6, ms=6, zorder=5)
    ax.plot([6, 18], [lnA[1], lnA[1]], color=MUTED, lw=1.0, ls="--")
    ax.plot([18, 18], [lnA[1], lnA[3]], color=MUTED, lw=1.0, ls="--")
    ax.text(12, lnA[1] + 0.08, "Δt = 12 h", ha="center", va="bottom", fontsize=8.5, color=MUTED)
    ax.text(18.4, (lnA[1] + lnA[3]) / 2, "Δ ln[H₂O₂] = −1.386", va="center", fontsize=8.5, color=MUTED)
    ax.text(3.0, -2.35, "slope = −1.386 / 12 h = −0.116 h⁻¹\nso k = 0.116 h⁻¹", fontsize=9, color=RED,
            linespacing=1.25)
    ax.set_xlabel("time (h)")
    ax.set_ylabel("ln [H₂O₂]")
    ax.set_xlim(-0.5, 25)
    ax.set_ylim(-3.0, 0.25)
    ax.set_xticks(ts)
    plot_style(ax)
    save(fig, "first-order")


BUT_T = [0, 1600, 3200, 4800, 6200]
BUT_A = [1.00e-2, 5.04e-3, 3.37e-3, 2.53e-3, 2.08e-3]


def fig_butadiene():
    import numpy as np
    fig, (a1, a2) = plt.subplots(1, 2, figsize=(6.6, 2.7))
    t = np.array(BUT_T, dtype=float)
    A = np.array(BUT_A)
    for ax, y, c, lab, title in ((a1, np.log(A), RED, "ln [C₄H₆]", "(a) first-order test: curved"),
                                 (a2, 1 / A, BLUE, "1/[C₄H₆] (L/mol)", "(b) second-order test: straight")):
        if ax is a2:
            m, b = np.polyfit(t, y, 1)
            ax.plot([0, 6400], [b, b + m * 6400], color=c, lw=1.6, zorder=3)
            ax.text(250, 470, "slope = 0.0614 L mol⁻¹ s⁻¹", fontsize=8.5, color=c)
        else:
            tt = np.linspace(0, 6200, 200)
            ax.plot(tt, np.interp(tt, t, y), color=c, lw=1.0, ls=":", zorder=2)
        ax.plot(t, y, "o", color=c, mec=INK, mew=0.6, ms=6, zorder=5)
        ax.set_xlabel("time (s)")
        ax.set_ylabel(lab)
        ax.set_title(title, fontsize=9.3, fontweight="bold")
        plot_style(ax)
    a2.set_ylim(0, 540)
    fig.tight_layout(w_pad=2.0)
    save(fig, "butadiene")


def fig_zero():
    import numpy as np
    fig, ax = plt.subplots(figsize=(5.4, 2.8))
    a0, kz = 2.8e-3, 1.3e-6
    t = np.linspace(0, 3000, 300)
    ax.plot(t, np.clip(a0 - kz * t, 0, None) * 1e3, color=ORANGE, lw=2.2, label="on hot tungsten (zero order)")
    ax.plot(t, a0 * np.exp(-kz / a0 * 1.0 * t) * 1e3, color=BLUE, lw=2.2, label="on hot quartz (first order)")
    ax.text(900, 1.85, "straight line:\nsame rate the whole time", fontsize=8.5, color=ORANGE, linespacing=1.2)
    ax.set_xlabel("time (s)")
    ax.set_ylabel("[NH₃] (mM)")
    ax.set_xlim(0, 3000)
    ax.set_ylim(0, 3.0)
    ax.legend(frameon=False, fontsize=8.6, loc="upper right")
    plot_style(ax)
    save(fig, "zero")


def fig_halflife():
    import numpy as np
    fig, (a1, a2) = plt.subplots(1, 2, figsize=(6.6, 2.7))
    t = np.linspace(0, 24, 300)
    a1.plot(t, 0.5 ** (t / 6), color=BLUE, lw=2.2)
    for i in range(4):
        a1.plot([6 * i, 6 * i], [0, 0.5 ** i], color=MUTED, lw=0.8, ls=":")
        y = 0.5 ** i + 0.06
        a1.annotate("", xy=(6 * (i + 1), y), xytext=(6 * i, y),
                    arrowprops=dict(arrowstyle="<->", color=ORANGE, lw=1.2))
        a1.text(6 * i + 3, y + 0.035, "6 h", ha="center", fontsize=8, color=ORANGE)
    a1.set_title("(a) first order: every half-life is 6 h", fontsize=9.2, fontweight="bold")
    a1.set_xticks([0, 6, 12, 18, 24])
    t2 = np.linspace(0, 15, 300)
    a2.plot(t2, 1 / (1 + 0.5 * t2), color=RED, lw=2.2)
    edges = [0, 2, 6, 14]
    for i in range(3):
        a2.plot([edges[i], edges[i]], [0, 1 / (1 + 0.5 * edges[i])], color=MUTED, lw=0.8, ls=":")
        y = 1 / (1 + 0.5 * edges[i]) + 0.06
        a2.annotate("", xy=(edges[i + 1], y), xytext=(edges[i], y),
                    arrowprops=dict(arrowstyle="<->", color=ORANGE, lw=1.2))
        a2.text((edges[i] + edges[i + 1]) / 2, y + 0.035, f"{edges[i + 1] - edges[i]} min", ha="center",
                fontsize=8, color=ORANGE)
    a2.set_title("(b) second order: each one doubles", fontsize=9.2, fontweight="bold")
    a2.set_xticks(edges)
    for ax, xl in ((a1, "time (h)"), (a2, "time (min)")):
        ax.set_xlabel(xl)
        ax.set_ylabel("[A] (mol/L)")
        ax.set_ylim(0, 1.18)
        plot_style(ax)
    fig.tight_layout(w_pad=2.0)
    save(fig, "halflife")


# ---------------------------------------------------------------- 12.5

def fig_orientation():
    fig, ax = canvas(6.6, 3.2, (0, 16), (-0.8, 7.0))
    for row, (y, title, good) in enumerate(((5.0, "(a) the O end of CO hits O₂", False),
                                            (1.4, "(b) the C end of CO hits O₂", True))):
        ax.text(0.2, y + 1.25, title, fontsize=9.3, fontweight="bold", va="center")
        molecule(ax, "CO", 1.6, y, scale=1.15, rot=math.pi if good else 0)
        arrow(ax, 2.35, y, 3.1, y, color=MUTED, lw=1.2, ms=9)
        molecule(ax, "O2", 3.9, y, scale=1.15, rot=math.pi / 2)
        arrow(ax, 5.3, y, 7.0, y, color=INK, lw=1.6, ms=13)
        if good:
            molecule(ax, "CO2", 9.2, y, scale=1.15)
            ax.text(10.4, y, "+", fontsize=12, va="center", ha="center")
            molecule(ax, "O", 11.2, y, scale=1.15)
            ax.text(12.1, y, "CO₂ + O\nit reacts", fontsize=9, va="center", color=GREEN, fontweight="bold",
                    linespacing=1.2)
        else:
            molecule(ax, "CO", 8.6, y + 0.35, scale=1.15)
            molecule(ax, "O2", 10.4, y - 0.15, scale=1.15, rot=math.pi / 2)
            arrow(ax, 8.0, y + 0.45, 7.4, y + 0.75, color=MUTED, lw=1.0, ms=8)
            arrow(ax, 11.0, y - 0.25, 11.6, y - 0.55, color=MUTED, lw=1.0, ms=8)
            ax.text(12.1, y, "they just bounce\noff each other", fontsize=9, va="center", color=RED,
                    fontweight="bold", linespacing=1.2)
    save(fig, "orientation")


def hump(x, x0, h, w):
    import numpy as np
    return h * np.exp(-((x - x0) / w) ** 2)


def energy_axes(ax, ylabel="potential energy"):
    ax.set_xticks([])
    ax.set_yticks([])
    ax.set_xlabel("reaction progress →")
    ax.set_ylabel(ylabel)
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)




def profile(x, start, steps, humps):
    """Energy path: starts at `start`, each (x, new level) step is a smooth sigmoid, humps are (x, height, width)."""
    import numpy as np
    y = np.full_like(x, start, dtype=float)
    prev = start
    for xs, lv in steps:
        y = y + (lv - prev) / (1 + np.exp(-(x - xs) / 0.45))
        prev = lv
    for xh, h, w in humps:
        y = y + hump(x, xh, h, w)
    return y


def fig_energy():
    import numpy as np
    fig, ax = plt.subplots(figsize=(5.4, 3.1))
    x = np.linspace(0, 10, 600)
    r, p = 4.0, 1.6
    y = profile(x, r, [(5.0, p)], [(5.0, 4.0, 1.1)])
    ax.plot(x, y, color=BLUE, lw=2.4)
    top = y.max()
    ax.plot([0.6, 8.6], [r, r], color=MUTED, lw=0.8, ls="--")
    ax.plot([5.6, 9.5], [p, p], color=MUTED, lw=0.8, ls="--")
    ax.plot([4.0, 6.0], [top, top], color=MUTED, lw=0.8, ls="--")
    ax.annotate("", xy=(2.2, top), xytext=(2.2, r), arrowprops=dict(arrowstyle="<->", color=RED, lw=1.4))
    ax.plot([2.1, 4.0], [top, top], color=MUTED, lw=0.6, ls=":")
    ax.text(2.35, (top + r) / 2, "Eₐ", fontsize=11, color=RED, va="center")
    ax.annotate("", xy=(8.3, p), xytext=(8.3, r), arrowprops=dict(arrowstyle="<->", color=ORANGE, lw=1.4))
    ax.text(8.45, (r + p) / 2, "ΔH < 0\n(exothermic)", fontsize=8.8, color=ORANGE, va="center", linespacing=1.2)
    ax.text(0.6, r + 0.25, "A + B", fontsize=9.5)
    ax.text(9.5, p - 0.55, "C + D", fontsize=9.5, ha="right")
    ax.text(5.0, top + 0.5, "transition state", fontsize=9, ha="center", color=INK)
    ax.set_xlim(0, 10)
    ax.set_ylim(0, top + 1.3)
    energy_axes(ax)
    save(fig, "energy")


def mb_curve(E, T):
    import numpy as np
    return 2 * np.sqrt(E / math.pi) * T ** -1.5 * np.exp(-E / T)


def fig_mb():
    import numpy as np
    fig, (a1, a2) = plt.subplots(1, 2, figsize=(6.6, 2.7))
    E = np.linspace(0.001, 8, 500)
    f = mb_curve(E, 1.0)
    a1.plot(E, f, color=BLUE, lw=2.2)
    for ea, c, lab in ((2.2, AQUA, "low Eₐ"), (4.2, RED, "high Eₐ")):
        a1.fill_between(E, f, where=E >= ea, color=c, alpha=0.35, lw=0)
        a1.axvline(ea, color=c, lw=1.2, ls="--")
        a1.text(ea + 0.1, 0.46, lab, fontsize=8.6, color=c)
    a1.set_title("(a) one temperature, two Eₐ's", fontsize=9.2, fontweight="bold")
    f1, f2 = mb_curve(E, 0.8), mb_curve(E, 1.6)
    a2.plot(E, f1, color=BLUE, lw=2.2, label="T₁ (lower)")
    a2.plot(E, f2, color=RED, lw=2.2, label="T₂ (higher)")
    ea = 3.6
    a2.fill_between(E, f2, where=E >= ea, color=RED, alpha=0.30, lw=0)
    a2.fill_between(E, f1, where=E >= ea, color=BLUE, alpha=0.55, lw=0)
    a2.axvline(ea, color=INK, lw=1.2, ls="--")
    a2.text(ea + 0.1, 0.56, "Eₐ", fontsize=9, color=INK)
    a2.legend(frameon=False, fontsize=8.5, loc="upper right")
    a2.set_title("(b) one Eₐ, two temperatures", fontsize=9.2, fontweight="bold")
    for ax in (a1, a2):
        ax.set_xlabel("kinetic energy →")
        ax.set_ylabel("fraction of molecules")
        ax.set_xticks([])
        ax.set_yticks([])
        ax.set_ylim(0, 0.68)
        for s in ("top", "right"):
            ax.spines[s].set_visible(False)
    fig.tight_layout(w_pad=2.0)
    save(fig, "mb")


HI_T = [555, 575, 645, 700, 781]
HI_K = [3.52e-7, 1.22e-6, 8.59e-5, 1.16e-3, 3.95e-2]


def fig_arrhenius():
    import numpy as np
    fig, ax = plt.subplots(figsize=(5.4, 2.9))
    x = 1e3 / np.array(HI_T, dtype=float)
    y = np.log(HI_K)
    m, b = np.polyfit(x, y, 1)
    xx = np.array([1.24, 1.84])
    ax.plot(xx, m * xx + b, color=BLUE, lw=1.8, zorder=3)
    ax.plot(x, y, "o", color=BLUE, mec=INK, mew=0.6, ms=6, zorder=5)
    x1, x2 = 1.35, 1.75
    ax.plot([x1, x2], [m * x1 + b, m * x1 + b], color=MUTED, lw=1.0, ls="--")
    ax.plot([x2, x2], [m * x1 + b, m * x2 + b], color=MUTED, lw=1.0, ls="--")
    ax.text((x1 + x2) / 2, m * x1 + b + 0.4, "Δ(1/T)", ha="center", fontsize=8.5, color=MUTED)
    ax.text(x2 + 0.02, (m * x1 + m * x2) / 2 + b, "Δ ln k", fontsize=8.5, color=MUTED, va="center")
    ax.text(1.27, -12.6, "slope = −Eₐ / R\n= −2.23 × 10⁴ K", fontsize=9, color=RED, linespacing=1.25)
    ax.set_xlabel("1/T (× 10⁻³ K⁻¹)")
    ax.set_ylabel("ln k")
    ax.set_xlim(1.22, 1.86)
    plot_style(ax)
    save(fig, "arrhenius")


# ---------------------------------------------------------------- 12.6

def fig_mechanism():
    import numpy as np
    fig, ax = plt.subplots(figsize=(5.8, 3.1))
    x = np.linspace(0, 10, 700)
    y = profile(x, 3.0, [(3.0, 3.6), (7.0, 0.6)], [(3.0, 3.8, 0.75), (7.0, 2.9, 0.7)])
    ax.plot(x, y, color=BLUE, lw=2.4)
    i1 = np.argmax(np.where(x < 5, y, 0))
    i2 = np.argmax(np.where(x > 5, y, 0))
    imid = np.argmin(np.where((x > 3.6) & (x < 6.6), y, 99))
    ax.text(x[i1], y[i1] + 0.25, "step 1 (slow)\nrate-determining", ha="center", fontsize=8.8, color=RED,
            linespacing=1.2)
    ax.text(x[i2], y[i2] + 0.25, "step 2 (fast)", ha="center", fontsize=8.8, color=GREEN)
    ax.text(x[imid], y[imid] - 0.35, "NO₃ + NO + CO\n(intermediate)", ha="center", va="top", fontsize=8.6,
            linespacing=1.2)
    ax.text(0.15, 2.55, "2 NO₂ + CO", fontsize=9.2)
    ax.text(9.9, 0.15, "NO + NO₂ + CO₂", fontsize=9.2, ha="right")
    ax.set_xlim(0, 10)
    ax.set_ylim(0, y.max() + 1.3)
    energy_axes(ax)
    save(fig, "mechanism")


# ---------------------------------------------------------------- 12.7

def fig_catalyst():
    import numpy as np
    fig, ax = plt.subplots(figsize=(5.4, 3.1))
    x = np.linspace(0, 10, 700)
    yu = profile(x, 1.0, [(5.4, 2.6)], [(5.4, 3.8, 1.1)])
    yc = profile(x, 1.0, [(4.5, 1.9), (6.9, 2.6)], [(4.5, 2.0, 0.7), (6.9, 0.8, 0.6)])
    ax.plot(x, yu, color=RED, lw=2.4, label="without a catalyst")
    ax.plot(x, yc, color=GREEN, lw=2.4, label="with a catalyst")
    for xa, top, c in ((1.1, yu.max(), RED), (2.6, yc.max(), GREEN)):
        ax.annotate("", xy=(xa, top), xytext=(xa, 1.0), arrowprops=dict(arrowstyle="<->", color=c, lw=1.3))
        ax.plot([xa - 0.1, x[np.argmax(yu if c == RED else yc)]], [top, top], color=MUTED, lw=0.6, ls=":")
        ax.text(xa + 0.12, (top + 1.0) / 2, "Eₐ", fontsize=10, color=c, va="center")
    ax.plot([0.3, 9.4], [1.0, 1.0], color=MUTED, lw=0.6, ls=":")
    ax.annotate("", xy=(9.2, 2.6), xytext=(9.2, 1.0), arrowprops=dict(arrowstyle="<->", color=ORANGE, lw=1.3))
    ax.text(9.0, 1.8, "ΔH\n(same)", fontsize=8.5, color=ORANGE, ha="right", linespacing=1.15)
    ax.text(0.3, 0.6, "reactants", fontsize=9)
    ax.text(9.8, 2.85, "products", fontsize=9, ha="right")
    ax.set_xlim(0, 10)
    ax.set_ylim(0, yu.max() + 0.8)
    ax.legend(frameon=False, fontsize=8.6, loc="upper right")
    energy_axes(ax)
    save(fig, "catalyst")


def ni_surface(ax, x0, y0, n=7, r=0.42):
    for i in range(n):
        ax.add_patch(Circle((x0 + i * 2 * r, y0), r, facecolor="#b8bcc6", edgecolor=INK, lw=0.7, zorder=2))
    for i in range(n - 1):
        ax.add_patch(Circle((x0 + r + i * 2 * r, y0 - 0.62), r, facecolor="#a2a7b3", edgecolor=INK, lw=0.7,
                            zorder=1))


def ethylene(ax, x, y, s=1.0, h_extra=()):
    c1, c2 = (x - 0.32 * s, y), (x + 0.32 * s, y)
    ax.plot([c1[0], c2[0]], [y + 0.06, y + 0.06], color=INK, lw=1.0, zorder=3)
    ax.plot([c1[0], c2[0]], [y - 0.06, y - 0.06], color=INK, lw=1.0, zorder=3)
    for cx, sgn in ((c1[0], -1), (c2[0], 1)):
        for dy in (0.32, -0.32):
            hx, hy = cx + sgn * 0.3 * s, y + dy * s
            ax.plot([cx, hx], [y, hy], color=INK, lw=1.0, zorder=3)
            atom(ax, "H", hx, hy, 0.9 * s, z=4)
        atom(ax, "C", cx, y, 0.85 * s, z=5)


def fig_nickel():
    fig, ax = canvas(6.8, 2.6, (0, 24.9), (-2.0, 5.4))
    titles = ("(a) H₂ sticks and\nsplits into H atoms", "(b) C₂H₄ sticks\nto the surface",
              "(c) H atoms move over\nand bond to C", "(d) C₂H₆ lets go\nand floats away")
    for p in range(4):
        x0 = p * 6.15
        ni_surface(ax, x0 + 0.45, 0.2)
        ax.text(x0 + 2.95, 5.2, titles[p], ha="center", va="top", fontsize=8.4, linespacing=1.15)
        if p == 0:
            molecule(ax, "H2", x0 + 2.0, 2.3, scale=1.0)
            arrow(ax, x0 + 2.0, 1.95, x0 + 2.0, 1.05, color=MUTED, lw=1.0, ms=8)
            atom(ax, "H", x0 + 3.6, 0.82)
            atom(ax, "H", x0 + 4.4, 0.82)
        elif p == 1:
            for hx in (x0 + 0.9, x0 + 4.9):
                atom(ax, "H", hx, 0.82)
            ethylene(ax, x0 + 2.9, 1.0)
        elif p == 2:
            ethylene(ax, x0 + 2.9, 1.25)
            for hx, tx in ((x0 + 1.3, x0 + 2.25), (x0 + 4.5, x0 + 3.55)):
                atom(ax, "H", hx, 0.82)
                arrow(ax, hx, 0.82 + 0.25, tx, 1.05, color=ORANGE, lw=1.1, ms=8, rad=-0.3 if hx < tx else 0.3)
        else:
            cx, cy = x0 + 2.9, 2.4
            ax.plot([cx - 0.32, cx + 0.32], [cy, cy], color=INK, lw=1.0, zorder=3)
            for ccx, sgn in ((cx - 0.32, -1), (cx + 0.32, 1)):
                for hx, hy in ((ccx + sgn * 0.32, cy + 0.32), (ccx + sgn * 0.32, cy - 0.32), (ccx, cy + 0.45)):
                    ax.plot([ccx, hx], [cy, hy], color=INK, lw=1.0, zorder=3)
                    atom(ax, "H", hx, hy, 0.9, z=4)
                atom(ax, "C", ccx, cy, 0.85, z=5)
            arrow(ax, cx, 1.35, cx, 1.85, color=MUTED, lw=1.0, ms=8)
    ax.text(12.4, -1.25, "nickel surface", ha="center", va="top", fontsize=8.5, color=MUTED)
    save(fig, "nickel")


def fig_enzyme():
    fig, ax = canvas(6.8, 2.5, (0, 22.4), (-1.2, 5.6))
    notch = [(2.6, 2.4), (2.0, 1.4), (1.4, 2.4)]
    dip = [(2.6, 2.4), (2.3, 2.1), (2.0, 2.0), (1.7, 2.1), (1.4, 2.4)]
    sub = [(1.4, 3.2), (1.4, 2.4), (2.0, 1.4), (2.6, 2.4), (2.6, 3.2)]

    def enzyme(x, pocket):
        pts = [(x, 0), (x + 4.0, 0), (x + 4.0, 2.4)] + [(x + px, py) for px, py in pocket] + [(x, 2.4)]
        ax.add_patch(Polygon(pts, closed=True, facecolor=SOFT_GREEN, edgecolor=GREEN, lw=1.4, zorder=2))
        ax.text(x + 2.0, 0.7, "enzyme", ha="center", fontsize=8.6, color=GREEN)

    def substrate(x, dy):
        ax.add_patch(Polygon([(px + x, py + dy) for px, py in sub], closed=True, facecolor=SOFT_ORANGE,
                             edgecolor=ORANGE, lw=1.4, zorder=3))

    for x0, pocket_before, title in ((0.0, notch, "(a) lock and key"), (11.6, dip, "(b) induced fit")):
        ax.text(x0 + 5.2, 5.2, title, ha="center", fontsize=9.3, fontweight="bold")
        enzyme(x0, pocket_before)
        substrate(x0, 1.6)
        ax.text(x0 + 2.75, 4.4, "substrate", fontsize=8.4, color=ORANGE, va="center")
        arrow(ax, x0 + 4.5, 1.6, x0 + 5.7, 1.6, color=INK, lw=1.3, ms=10)
        enzyme(x0 + 6.2, notch)
        substrate(x0 + 6.2, 0.0)
    ax.text(5.2, -0.45, "the substrate already fits the pocket", ha="center", va="top", fontsize=8.4)
    ax.text(16.8, -0.45, "the pocket changes shape as the substrate binds", ha="center", va="top", fontsize=8.4)
    save(fig, "enzyme")


ALL = []
if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    fns = ALL or [v for k, v in sorted(globals().items()) if k.startswith("fig_")]
    for f in fns:
        if not only or f.__name__ in only:
            f()
