"""Draws every figure for the Chapter 16 notes as SVG (run: python3 make_figures.py)."""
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
    svg = re.sub(r"_\{([^}<]*)\}", r'<tspan baseline-shift="-0.25em" font-size="72%">\1</tspan>', svg)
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


# ---------------------------------------------------------------- 16.1

def flask(ax, cx, cy, r, dots, rnd, closed=None):
    ax.add_patch(Circle((cx, cy), r, facecolor="white", edgecolor=INK, lw=1.6, zorder=2))
    for px, py in dots:
        ax.add_patch(Circle((px, py), 0.11, facecolor=BLUE, edgecolor=INK, lw=0.6, zorder=4))


def gas_dots(rnd, cx, cy, r, n):
    pts = []
    while len(pts) < n:
        a, d = rnd.random() * 2 * math.pi, (r - 0.25) * math.sqrt(rnd.random())
        p = (cx + d * math.cos(a), cy + d * math.sin(a))
        if all((p[0] - q[0]) ** 2 + (p[1] - q[1]) ** 2 > 0.11 for q in pts):
            pts.append(p)
    return pts


def fig_expansion():
    import random
    rnd = random.Random(3)
    fig, ax = canvas(7.2, 2.7, (0, 16.6), (-1.3, 4.6))
    for k, (x0, title) in enumerate(((0.2, "valve closed"), (9.4, "valve opened"))):
        lx, rx, cy, r = x0 + 1.6, x0 + 5.4, 1.9, 1.45
        ax.add_patch(Rectangle((lx + r - 0.05, cy - 0.16), rx - lx - 2 * r + 0.1, 0.32, facecolor="white",
                               edgecolor=INK, lw=1.4, zorder=1))
        if k == 0:
            flask(ax, lx, cy, r, gas_dots(rnd, lx, cy, r, 16), rnd)
            flask(ax, rx, cy, r, [], rnd)
            ax.add_patch(Rectangle(((lx + rx) / 2 - 0.12, cy - 0.38), 0.24, 0.76, facecolor=INK, zorder=3))
        else:
            flask(ax, lx, cy, r, gas_dots(rnd, lx, cy, r, 8), rnd)
            flask(ax, rx, cy, r, gas_dots(rnd, rx, cy, r, 8), rnd)
            ax.add_patch(Rectangle(((lx + rx) / 2 - 0.38, cy - 0.06), 0.76, 0.12, facecolor=INK, zorder=3))
        ax.text((lx + rx) / 2, 3.85, title, ha="center", fontsize=9.5, color=MUTED, fontstyle="italic")
    ax.text(3.7, -0.75, "all 16 molecules on the left", ha="center", fontsize=8.8)
    ax.text(12.9, -0.75, "spread out: about half in each flask", ha="center", fontsize=8.8)
    arrow(ax, 7.75, 2.5, 8.85, 2.5, color=GREEN, lw=2.0, ms=15)
    ax.text(8.3, 2.85, "spontaneous", ha="center", fontsize=8.6, color=GREEN)
    arrow(ax, 8.85, 1.35, 7.75, 1.35, color=RED, lw=1.4, ms=12, ls="--")
    ax.text(8.3, 0.75, "never on\nits own", ha="center", va="top", fontsize=8.6, color=RED, linespacing=1.15)
    save(fig, "expansion")


# ---------------------------------------------------------------- 16.2

def fig_microstates():
    from itertools import combinations
    colors = [BLUE, ORANGE, AQUA, VIOLET]
    fig, ax = canvas(7.4, 3.9, (-0.3, 16.3), (-1.0, 8.0))
    bw, bh, gap = 1.25, 0.72, 0.98
    for col, nleft in enumerate((4, 3, 2, 1, 0)):
        cx = 1.6 + col * 3.25
        states = list(combinations(range(4), nleft))
        best = nleft == 2
        if best:
            ax.add_patch(FancyBboxPatch((cx - bw - 0.32, 7.35 - gap * 6 - 0.02), 2 * bw + 0.64, gap * 6 + 0.55,
                                        boxstyle="round,pad=0.02,rounding_size=0.2", facecolor=SOFT_GREEN,
                                        edgecolor=GREEN, lw=1.2, zorder=0))
        for i, left in enumerate(states):
            y = 7.1 - i * gap
            for side, x0 in ((0, cx - bw), (1, cx)):
                ax.add_patch(Rectangle((x0, y - bh / 2), bw, bh, facecolor="white", edgecolor=INK, lw=1.0, zorder=1))
                members = [p for p in range(4) if (p in left) == (side == 0)]
                for j, p in enumerate(members):
                    px = x0 + bw / 2 + (j - (len(members) - 1) / 2) * 0.28
                    ax.add_patch(Circle((px, y), 0.11, facecolor=colors[p], edgecolor=INK, lw=0.5, zorder=2))
        n = len(states)
        ax.text(cx, 0.8, f"{nleft} left, {4 - nleft} right", ha="center", fontsize=8.8,
                fontweight="bold" if best else "normal", color=GREEN if best else INK)
        ax.text(cx, 0.2, f"{n} microstate{'s' if n > 1 else ''}", ha="center", fontsize=8.6, color=MUTED)
        ax.text(cx, -0.4, f"chance {n}/16", ha="center", fontsize=8.6, color=GREEN if best else MUTED)
    save(fig, "microstates")


def fig_s_vs_t():
    fig, ax = plt.subplots(figsize=(6.0, 3.3))
    tm, tb = 3.0, 6.6
    t1 = [i / 100 * tm for i in range(101)]
    s1 = [1.4 * (t / tm) ** 1.6 for t in t1]
    t2 = [tm + i / 100 * (tb - tm) for i in range(101)]
    s2 = [2.6 + 0.9 * (t - tm) / (tb - tm) for t in t2]
    t3 = [tb + i / 100 * 2.4 for i in range(101)]
    s3 = [6.3 + 0.55 * (t - tb) / 2.4 for t in t3]
    for xs, ys in ((t1, s1), (t2, s2), (t3, s3)):
        ax.plot(xs, ys, color=BLUE, lw=2.2)
    ax.plot([tm, tm], [s1[-1], s2[0]], color=ORANGE, lw=2.2)
    ax.plot([tb, tb], [s2[-1], s3[0]], color=RED, lw=2.2)
    ax.axvspan(0, tm, color=SOFT_BLUE, lw=0)
    ax.axvspan(tm, tb, color=SOFT_GREEN, lw=0)
    ax.axvspan(tb, 9.0, color=SOFT_ORANGE, lw=0)
    for x, lab in ((tm / 2, "solid"), ((tm + tb) / 2, "liquid"), (tb + 1.2, "gas")):
        ax.text(x, 7.25, lab, ha="center", fontsize=9.5, color=MUTED, fontstyle="italic")
    ax.text(tm + 0.15, 2.0, "melting\nΔS_{fus}", ha="left", va="center", fontsize=8.6, color=ORANGE, linespacing=1.2)
    ax.text(tb - 0.15, 4.9, "boiling\nΔS_{vap}\n(the big jump)", ha="right", va="center", fontsize=8.6, color=RED,
            linespacing=1.2)
    ax.annotate("S = 0 at 0 K", xy=(0.03, 0.03), xytext=(0.5, 1.6), fontsize=8.6, color=INK,
                arrowprops=dict(arrowstyle="-|>", color=INK, lw=1.0))
    ax.set_xlim(0, 9.0)
    ax.set_ylim(0, 7.8)
    ax.set_xticks([0, tm, tb])
    ax.set_xticklabels(["0 K", "T_{m}", "T_{b}"])
    ax.set_yticks([])
    ax.set_xlabel("temperature", fontsize=9)
    ax.set_ylabel("entropy, S", fontsize=9)
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    save(fig, "s-vs-t")


# ---------------------------------------------------------------- 16.3

def fig_ice():
    fig, ax = plt.subplots(figsize=(6.0, 3.2))
    ts = [250 + i * 0.25 for i in range(201)]
    ax.plot(ts, [22.0] * len(ts), color=BLUE, lw=2.2)
    ax.plot(ts, [6010 / t for t in ts], color=ORANGE, lw=2.2)
    ax.axvspan(250, 273.15, color=SOFT_BLUE, lw=0)
    ax.axvspan(273.15, 300, color=SOFT_ORANGE, lw=0)
    ax.axvline(273.15, color=INK, lw=0.9, ls="--")
    ax.text(273.6, 24.15, "0 °C\n(273.15 K)", fontsize=8.4, va="top", linespacing=1.15)
    ax.text(251, 21.88, "ΔS_{sys}: entropy the ice gains", ha="left", va="top", fontsize=8.6,
            color=BLUE)
    ax.text(251, 6010 / 251 + 0.08, "−ΔS_{surr}: entropy the surroundings lose\n(6010 J ÷ T)", ha="left",
            va="bottom", fontsize=8.6, color=ORANGE, linespacing=1.15)
    for t, lab in ((263.15, "−10 °C"), (283.15, "+10 °C")):
        ax.plot([t, t], [22.0, 6010 / t], color=INK, lw=1.4)
        ax.plot([t], [6010 / t], "o", color=ORANGE, ms=4.5, zorder=5)
        ax.plot([t], [22.0], "o", color=BLUE, ms=4.5, zorder=5)
    ax.text(251, 21.3, "at −10 °C: ΔS_{univ} = −0.84 J/K", ha="left", va="center", fontsize=8.2)
    ax.text(276, 22.45, "at +10 °C: ΔS_{univ} = +0.77 J/K", ha="left", va="bottom", fontsize=8.2)
    ax.text(261.5, 20.25, "the loss wins:\nice stays ice", ha="center", fontsize=8.6, color=BLUE, linespacing=1.15)
    ax.text(291.5, 23.2, "the gain wins:\nice melts", ha="center", fontsize=8.6, color=ORANGE, linespacing=1.15)
    ax.set_xlim(250, 300)
    ax.set_ylim(19.8, 24.3)
    ax.set_xlabel("temperature (K)", fontsize=9)
    ax.set_ylabel("entropy change (J/K)", fontsize=9)
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    save(fig, "ice")


# ---------------------------------------------------------------- 16.4

def fig_four_cases():
    fig, ax = plt.subplots(figsize=(6.0, 3.9))
    ts = [0, 1000]
    lines = [(-50, 0.05, GREEN, "ΔH < 0, ΔS > 0: always spontaneous"),
             (+50, -0.05, RED, "ΔH > 0, ΔS < 0: never spontaneous"),
             (-40, -0.10, BLUE, "ΔH < 0, ΔS < 0: spontaneous below T"),
             (+70, 0.10, ORANGE, "ΔH > 0, ΔS > 0: spontaneous above T")]
    ax.axhspan(-110, 0, color=SOFT_GREEN, lw=0)
    ax.axhline(0, color=INK, lw=1.0)
    for dh, ds, c, lab in lines:
        ax.plot(ts, [dh - ds * t for t in ts], color=c, lw=2.2)
        if (dh < 0) == (ds < 0):
            tc = dh / ds
            ax.plot([tc], [0], "o", color=c, ms=5.5, zorder=5)
            ax.annotate(f"T = ΔH/ΔS\n= {tc:.0f} K", xy=(tc, 0), xytext=(tc + (-150 if dh < 0 else 45),
                        14 if dh < 0 else -45), fontsize=8.2, color=c, linespacing=1.1,
                        arrowprops=dict(arrowstyle="-", color=c, lw=0.8))
    ax.text(15, -100, "ΔG < 0: spontaneous", fontsize=8.8, color=GREEN, fontstyle="italic")
    ax.text(15, 100, "ΔG > 0: nonspontaneous", fontsize=8.8, color=MUTED, fontstyle="italic", va="top")
    ax.set_xlim(0, 1000)
    ax.set_ylim(-110, 110)
    ax.set_xlabel("temperature (K)", fontsize=9)
    ax.set_ylabel("ΔG = ΔH − TΔS (kJ)", fontsize=9)
    handles = [plt.Line2D([], [], color=c, lw=2.2) for _, _, c, _ in lines]
    ax.legend(handles, [l[3] for l in lines], fontsize=8.4, loc="upper center", bbox_to_anchor=(0.5, -0.17),
              ncol=2, frameon=False, columnspacing=1.6)
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    save(fig, "four-cases")


def fig_g_progress():
    fig, axes = plt.subplots(1, 3, figsize=(7.4, 2.7), sharey=True)
    cases = [(-1.6, "ΔG° < 0", "K > 1", "(a)"), (1.6, "ΔG° > 0", "K < 1", "(b)"), (0.0, "ΔG° = 0", "K = 1", "(c)")]
    for ax, (dg, t1, t2, tag) in zip(axes, cases):
        xs = [0.001 + i * 0.998 / 400 for i in range(401)]
        g = lambda x: (1 - x) * 0 + x * dg + 1.2 * (x * math.log(x) + (1 - x) * math.log(1 - x))
        ys = [g(x) for x in xs]
        ax.plot(xs, ys, color=BLUE, lw=2.2)
        xe = 1 / (1 + math.exp(dg / 1.2))
        ax.plot([xe], [g(xe)], "o", color=GREEN, ms=6, zorder=5)
        ax.annotate("equilibrium\nQ = K", xy=(xe, g(xe)), xytext=(xe, g(xe) - 0.8), ha="center", va="top",
                    fontsize=8.2, color=GREEN, linespacing=1.1,
                    arrowprops=dict(arrowstyle="-|>", color=GREEN, lw=0.9))
        ax.plot([0, 0], [0, 0], "s", color=ORANGE, ms=5, clip_on=False, zorder=5)
        ax.plot([1, 1], [dg, dg], "s", color=VIOLET, ms=5, clip_on=False, zorder=5)
        ax.set_title(f"{tag} {t1}, so {t2}", fontsize=9.2)
        ax.set_xlim(0, 1)
        ax.set_ylim(-4.3, 2.3)
        ax.set_xticks([0, 1])
        ax.set_xticklabels(["all reactants", "all products"], fontsize=8.2)
        ax.get_xticklabels()[0].set_ha("left")
        ax.get_xticklabels()[1].set_ha("right")
        ax.set_yticks([])
        for s in ("top", "right"):
            ax.spines[s].set_visible(False)
    axes[0].set_ylabel("free energy, G", fontsize=9, labelpad=8)
    fig.text(0.5, -0.02, "reaction progress", ha="center", fontsize=9)
    fig.subplots_adjust(wspace=0.12)
    save(fig, "g-progress")


ALL = [fig_expansion, fig_microstates, fig_s_vs_t, fig_ice, fig_four_cases, fig_g_progress]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
