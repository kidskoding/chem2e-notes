"""Draws every figure for the Chapter 1 notes as SVG (run: python3 make_figures.py)."""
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


# ---------------------------------------------------------------- 1.1

def fig_central():
    fig, ax = canvas(6.6, 4.3, (-7.2, 7.2), (-4.6, 4.8))
    fields = [("biology", BLUE), ("medicine", MAGENTA), ("physics", VIOLET), ("geology", ORANGE),
              ("environmental\nscience", GREEN), ("materials\nscience", YELLOW), ("food science", RED),
              ("chemical\nengineering", AQUA), ("agriculture", GREEN), ("computer\nscience", BLUE)]
    n = len(fields)
    for i, (name, col) in enumerate(fields):
        a = math.pi / 2 - 2 * math.pi * i / n
        x, y = 5.4 * math.cos(a), 3.7 * math.sin(a)
        ax.plot([0, x * 0.85], [0, y * 0.85], color=col, lw=1.4, zorder=1)
        rbox(ax, x, y, 2.6 if "\n" in name else 2.2, 0.95 if "\n" in name else 0.6, name, fc="white", ec=col, fs=8.5)
    ax.add_patch(Circle((0, 0), 1.65, facecolor=SOFT_BLUE, edgecolor=BLUE, lw=1.6, zorder=3))
    ax.text(0, 0.15, "Chemistry", ha="center", va="center", fontsize=12, fontweight="bold", zorder=4)
    ax.text(0, -0.45, "the central science", ha="center", va="center", fontsize=7, color=MUTED, zorder=4)
    save(fig, "central")


def fig_method():
    fig, ax = canvas(7.2, 3.4, (0, 16.4), (0, 7))
    rbox(ax, 1.6, 5.5, 2.8, 1.0, "observation\nor question", fc=SOFT_GRAY, ec=MUTED)
    rbox(ax, 5.6, 5.5, 3.9, 1.0, "hypothesis\n(a guess you can test)", fc=SOFT_BLUE, ec=BLUE)
    rbox(ax, 9.9, 5.5, 2.6, 1.0, "prediction", fc=SOFT_BLUE, ec=BLUE)
    rbox(ax, 13.8, 5.5, 2.6, 1.0, "experiment", fc=SOFT_BLUE, ec=BLUE)
    for a, b in ((3.1, 3.55), (7.65, 8.55), (11.25, 12.45)):
        arrow(ax, a, 5.5, b, 5.5)
    ax.text(13.8, 4.15, "do the results\nmatch?", ha="center", va="center", fontsize=8.5, color=INK)
    arrow(ax, 13.8, 4.95, 13.8, 4.6)
    arrow(ax, 12.9, 4.05, 5.6, 4.95, color=RED, rad=-0.25)
    ax.text(9.0, 3.05, "no: change the hypothesis", ha="center", fontsize=8.5, color=RED)
    arrow(ax, 13.8, 3.65, 13.8, 2.55, color=GREEN)
    ax.text(14.05, 3.1, "yes", fontsize=8.5, color=GREEN)
    rbox(ax, 13.8, 1.9, 3.6, 1.0, "body of knowledge", fc=SOFT_GREEN, ec=GREEN)
    rbox(ax, 3.2, 1.0, 5.0, 1.15, "law\nsums up what always happens", fc=SOFT_ORANGE, ec=ORANGE)
    rbox(ax, 8.9, 1.0, 4.4, 1.15, "theory\nexplains why it happens", fc=SOFT_ORANGE, ec=ORANGE)
    arrow(ax, 11.95, 1.75, 11.15, 1.3, color=ORANGE)
    arrow(ax, 11.95, 1.95, 5.75, 1.62, color=ORANGE, rad=0.15)
    ax.text(13.8, 1.0, "tested over and over", fontsize=8, color=ORANGE, ha="center", va="center")
    save(fig, "method")


def water_particles(ax, x0, y0, w, h, phase, seed=3):
    import random
    rnd = random.Random(seed)
    if phase == "s":
        for i in range(3):
            for j in range(3):
                molecule(ax, "H2O", x0 + 0.65 + i * (w - 1.3) / 2, y0 + 0.6 + j * (h - 1.2) / 2, 0.75, rot=0.0)
    elif phase == "l":
        spots = [(0.25, 0.2), (0.55, 0.15), (0.82, 0.22), (0.18, 0.48), (0.48, 0.45), (0.78, 0.5),
                 (0.3, 0.75), (0.62, 0.72), (0.85, 0.8)]
        for (fx, fy) in spots:
            molecule(ax, "H2O", x0 + fx * w, y0 + fy * h * 0.9, 0.75, rot=rnd.uniform(-2, 2))
    else:
        for (fx, fy) in ((0.2, 0.8), (0.75, 0.62), (0.4, 0.25)):
            molecule(ax, "H2O", x0 + fx * w, y0 + fy * h, 0.75, rot=rnd.uniform(-2, 2))


def fig_domains():
    fig, ax = canvas(7.2, 4.3, (0, 15), (-0.6, 8.6))
    labels = ["ice (solid)", "liquid water", "water vapor (gas)"]
    syms = ["H₂O(s)", "H₂O(l)", "H₂O(g)"]
    ax.text(-0.1, 7.2, "macroscopic", rotation=90, ha="center", va="center", fontsize=9, color=ORANGE)
    ax.text(-0.1, 3.9, "microscopic", rotation=90, ha="center", va="center", fontsize=9, color=BLUE)
    ax.text(-0.1, 0.8, "symbolic", rotation=90, ha="center", va="center", fontsize=9, color=GREEN)
    for k in range(3):
        cx = 2.6 + k * 4.9
        # macroscopic sketch
        if k == 0:
            ax.add_patch(Polygon([(cx - 0.9, 6.4), (cx + 0.6, 6.4), (cx + 0.9, 6.8), (cx + 0.9, 8.0),
                                  (cx - 0.6, 8.0), (cx - 0.9, 7.6)], closed=True, facecolor="#dff1fb",
                                 edgecolor=BLUE, lw=1.1))
            ax.plot([cx - 0.9, cx + 0.6, cx + 0.9], [7.6, 7.6, 8.0], color=BLUE, lw=0.8)
            ax.plot([cx + 0.6, cx + 0.6], [6.4, 7.6], color=BLUE, lw=0.8)
        elif k == 1:
            beaker(ax, cx - 0.8, 6.3, 1.6, 1.7, liquid=0.6)
        else:
            beaker(ax, cx - 0.8, 6.3, 1.6, 1.0, liquid=0.55)
            for dx in (-0.4, 0.1, 0.55):
                ys = [7.5 + t * 0.12 for t in range(9)]
                ax.plot([cx + dx + 0.12 * math.sin(t * 1.3) for t in range(9)], ys, color=MUTED, lw=1)
        ax.text(cx + 1.3, 7.2, labels[k], ha="left", va="center", fontsize=8.5, color=INK)
        panel(ax, cx - 2.0, 2.3, 4.0, 3.2)
        water_particles(ax, cx - 2.0, 2.3, 4.0, 3.2, "slg"[k])
        ax.text(cx, 0.8, syms[k], ha="center", va="center", fontsize=13)
    legend(ax, (("O", "oxygen"), ("H", "hydrogen")), 5.6, -0.35)
    save(fig, "domains")


# ---------------------------------------------------------------- 1.2

def fig_states():
    fig, ax = canvas(7.2, 3.0, (0, 15.5), (-1.2, 5.2))
    import random
    rnd = random.Random(7)
    names = ["solid", "liquid", "gas"]
    notes = ["fixed shape and volume", "takes the container's shape,\nkeeps its volume",
             "fills the whole container"]
    for k in range(3):
        x0 = 0.4 + k * 5.2
        ax.plot([x0, x0, x0 + 4.0, x0 + 4.0], [4.6, 0, 0, 4.6], color=INK, lw=1.6, zorder=5)
        if k == 0:
            for i in range(5):
                for j in range(4):
                    ax.add_patch(Circle((x0 + 1.0 + i * 0.5, 0.35 + j * 0.5), 0.23, facecolor=BLUE, edgecolor=INK,
                                        lw=0.7, zorder=3))
        elif k == 1:
            ax.add_patch(Rectangle((x0, 0), 4.0, 1.55, facecolor="#e9f3fb", edgecolor="none", zorder=1))
            pts = [(x0 + 0.35 + i * 0.5 + (0.18 if j % 2 else 0) + rnd.uniform(-0.02, 0.02),
                    0.3 + j * 0.47 + rnd.uniform(-0.01, 0.01)) for j in range(3) for i in range(7 if j % 2 else 7) if not (j % 2 and i == 6)]
            for p in pts:
                ax.add_patch(Circle(p, 0.23, facecolor=BLUE, edgecolor=INK, lw=0.7, zorder=3))
        else:
            pts = []
            tries = 0
            while len(pts) < 10 and tries < 5000:
                tries += 1
                p = (x0 + rnd.uniform(0.5, 3.5), rnd.uniform(0.5, 4.1))
                if all(math.dist(p, q) > 1.0 for q in pts):
                    pts.append(p)
            for p in pts:
                ax.add_patch(Circle(p, 0.23, facecolor=BLUE, edgecolor=INK, lw=0.7, zorder=3))
                a = rnd.uniform(0, 2 * math.pi)
                arrow(ax, p[0] + 0.25 * math.cos(a), p[1] + 0.25 * math.sin(a), p[0] + 0.6 * math.cos(a),
                      p[1] + 0.6 * math.sin(a), color=MUTED, lw=0.8, ms=6)
        ax.text(x0 + 2.0, -0.45, names[k], ha="center", va="center", fontsize=10.5, fontweight="bold")
        ax.text(x0 + 2.0, -1.0, notes[k], ha="center", va="center", fontsize=8, color=MUTED, linespacing=1.15)
    save(fig, "states")


def fig_classify():
    fig, ax = canvas(7.2, 4.5, (0, 16), (0, 9.9))
    rbox(ax, 8, 9.1, 2.6, 0.75, "matter", fc="#2b3040", ec="#2b3040", tc="white", weight="bold")
    ax.text(8, 8.4, "same composition and properties in every sample?", ha="center", fontsize=8.5,
            fontstyle="italic", color=MUTED)
    arrow(ax, 6.0, 8.15, 4.4, 6.85, color=GREEN)
    arrow(ax, 10.0, 8.15, 11.6, 6.85, color=RED)
    ax.text(4.75, 7.6, "yes", fontsize=8.5, color=GREEN)
    ax.text(11.0, 7.6, "no", fontsize=8.5, color=RED)
    rbox(ax, 4.0, 6.4, 3.4, 0.75, "pure substance", fc=SOFT_BLUE, ec=BLUE, weight="bold")
    rbox(ax, 12.0, 6.4, 3.4, 0.75, "mixture", fc=SOFT_ORANGE, ec=ORANGE, weight="bold")
    ax.text(4.0, 5.35, "can a chemical change\nbreak it down?", ha="center", fontsize=8.5, fontstyle="italic",
            color=MUTED, va="center")
    ax.text(12.0, 5.35, "uniform all the way\nthrough?", ha="center", fontsize=8.5, fontstyle="italic",
            color=MUTED, va="center")
    for cx, ec, fc, (l, r) in ((4.0, BLUE, SOFT_BLUE, ("compound", "element")),
                               (12.0, ORANGE, SOFT_ORANGE, ("homogeneous\n(solution)", "heterogeneous"))):
        arrow(ax, cx - 0.4, 4.7, cx - 1.9, 3.75, color=GREEN)
        arrow(ax, cx + 0.4, 4.7, cx + 1.9, 3.75, color=RED)
        ax.text(cx - 1.75, 4.35, "yes", fontsize=8, color=GREEN, ha="right")
        ax.text(cx + 1.75, 4.35, "no", fontsize=8, color=RED)
        rbox(ax, cx - 2.0, 3.2, 3.0, 0.95 if "\n" in l else 0.7, l, fc=fc, ec=ec)
        rbox(ax, cx + 2.0, 3.2, 3.0, 0.7, r, fc=fc, ec=ec)
    ex = [(2.0, "water, table salt,\nsugar"), (6.0, "gold, oxygen,\nhelium"), (10.0, "sports drink, air,\nsalt water"),
          (14.0, "oil and vinegar,\nchocolate chip cookie")]
    for x, t in ex:
        ax.text(x, 1.75, t, ha="center", va="center", fontsize=8, color=MUTED, linespacing=1.2)
    ax.plot([8, 8], [0.8, 7.2], color=GRID, lw=1, ls="--", zorder=0)
    ax.text(4.0, 0.55, "separated only by chemical changes", ha="center", fontsize=8, color=BLUE)
    ax.text(12.0, 0.55, "separated by physical changes", ha="center", fontsize=8, color=ORANGE)
    save(fig, "classify")


def fig_particles():
    fig, ax = canvas(7.4, 2.6, (0, 17.4), (-1.6, 4.6))
    titles = ["element\n(single atoms)", "element\n(molecules)", "compound", "mixture"]
    for k in range(4):
        x0 = 0.2 + k * 4.35
        panel(ax, x0, 0, 3.9, 3.2)
        ax.text(x0 + 1.95, 3.9, titles[k], ha="center", va="center", fontsize=9, linespacing=1.15)
    for (fx, fy) in ((0.8, 2.4), (2.0, 2.6), (3.1, 2.2), (1.3, 1.3), (2.6, 1.1), (0.7, 0.5), (3.2, 0.6), (1.9, 0.35)):
        atom(ax, "He", 0.2 + fx, fy)
    for (fx, fy, r) in ((1.0, 2.5, 0.3), (2.8, 2.5, -0.5), (1.8, 1.5, 1.2), (0.9, 0.6, -0.2), (2.9, 0.7, 0.6)):
        molecule(ax, "O2", 4.55 + fx, fy, 0.95, rot=r)
    for (fx, fy, r) in ((1.0, 2.4, 0.2), (2.8, 2.5, -0.6), (1.9, 1.4, 1.4), (0.9, 0.55, -0.3), (2.9, 0.6, 0.7)):
        molecule(ax, "H2O", 8.9 + fx, fy, 0.95, rot=r)
    for (fx, fy, r, m) in ((0.9, 2.5, 0.2, "N2"), (2.8, 2.5, -0.6, "O2"), (1.9, 1.5, 1.2, "N2"),
                           (0.9, 0.55, -0.3, "O2"), (2.9, 0.65, 0.7, "N2")):
        molecule(ax, m, 13.25 + fx, fy, 0.95, rot=r)
    ax.text(2.15, -0.45, "helium, He", ha="center", fontsize=8.5, color=MUTED)
    ax.text(6.5, -0.45, "oxygen, O₂", ha="center", fontsize=8.5, color=MUTED)
    ax.text(10.85, -0.45, "water, H₂O", ha="center", fontsize=8.5, color=MUTED)
    ax.text(15.2, -0.45, "N₂ and O₂ (like air)", ha="center", fontsize=8.5, color=MUTED)
    legend(ax, (("He", "helium"), ("O", "oxygen"), ("H", "hydrogen"), ("N", "nitrogen")), 3.4, -1.25, step=2.9)
    save(fig, "particles")


def tube(ax, x, y0, h, gas_h, label, gas, color):
    w = 1.1
    ax.add_patch(Rectangle((x - w / 2, y0), w, h - gas_h, facecolor="#e9f3fb", edgecolor="none", zorder=1))
    ax.add_patch(Rectangle((x - w / 2, y0 + h - gas_h), w, gas_h, facecolor="white", edgecolor="none", zorder=1))
    ax.plot([x - w / 2, x - w / 2], [y0 - 0.6, y0 + h - 0.3], color=INK, lw=1.5, zorder=5)
    ax.plot([x + w / 2, x + w / 2], [y0 - 0.6, y0 + h - 0.3], color=INK, lw=1.5, zorder=5)
    ax.add_patch(matplotlib.patches.Arc((x, y0 + h - 0.3), w, 0.6, theta1=0, theta2=180, color=INK, lw=1.5, zorder=5))
    ax.plot([x - w / 2, x + w / 2], [y0 + h - gas_h, y0 + h - gas_h], color=BLUE, lw=1, zorder=4)
    for i in range(int(gas_h / 0.55)):
        molecule(ax, gas, x + (0.18 if i % 2 else -0.15), y0 + h - 0.55 - i * 0.55, 0.62, rot=0.4 * i)
    ax.text(x, y0 + h + 0.35, label, ha="center", fontsize=9.5, color=color, fontweight="bold")


def fig_electrolysis():
    fig, ax = canvas(6.6, 3.6, (0, 14), (-1.5, 6.4))
    ax.add_patch(Rectangle((0.6, -0.6), 6.2, 1.6, facecolor="#e9f3fb", edgecolor="none", zorder=0))
    ax.plot([0.6, 0.6, 6.8, 6.8], [1.6, -0.6, -0.6, 1.6], color=INK, lw=1.5)
    tube(ax, 2.2, 0.2, 5.0, 3.3, "H₂", "H2", BLUE)
    tube(ax, 5.2, 0.2, 5.0, 1.65, "O₂", "O2", RED)
    for x in (2.2, 5.2):
        ax.plot([x, x], [-0.45, 0.05], color=INK, lw=2.4)
    ax.plot([2.2, 2.2, 3.15], [-0.45, -1.2, -1.2], color=INK, lw=1)
    ax.plot([5.2, 5.2, 4.25], [-0.45, -1.2, -1.2], color=INK, lw=1)
    ax.add_patch(Rectangle((3.15, -1.45), 1.1, 0.5, facecolor=YELLOW, edgecolor=INK, lw=1))
    ax.text(3.7, -1.2, "battery", ha="center", va="center", fontsize=7)
    ax.annotate("", xy=(1.35, 5.2), xytext=(1.35, 1.9), arrowprops=dict(arrowstyle="<->", color=BLUE, lw=1))
    ax.text(1.15, 3.55, "2 volumes", rotation=90, ha="center", va="center", fontsize=8, color=BLUE)
    ax.annotate("", xy=(6.05, 5.2), xytext=(6.05, 3.55), arrowprops=dict(arrowstyle="<->", color=RED, lw=1))
    ax.text(6.3, 4.4, "1 volume", rotation=90, ha="center", va="center", fontsize=8, color=RED)
    ax.text(10.4, 4.6, "macroscopic:", fontsize=8.5, color=ORANGE, ha="center")
    ax.text(10.4, 4.05, "twice as much H₂ gas as O₂ gas", fontsize=8.5, ha="center")
    ax.text(10.4, 3.1, "microscopic:", fontsize=8.5, color=BLUE, ha="center")
    for i, x in enumerate((8.4, 9.3)):
        molecule(ax, "H2O", x, 2.35, 0.75)
    arrow(ax, 9.9, 2.35, 10.6, 2.35, lw=1.1, ms=9)
    for x in (11.1, 11.8):
        molecule(ax, "H2", x, 2.35, 0.75)
    molecule(ax, "O2", 12.8, 2.35, 0.75)
    ax.text(10.4, 1.25, "symbolic:", fontsize=8.5, color=GREEN, ha="center")
    ax.text(10.4, 0.6, "2 H₂O(l) ⟶ 2 H₂(g) + O₂(g)", fontsize=10, ha="center")
    save(fig, "electrolysis")


def fig_hgo():
    fig, ax = plt.subplots(figsize=(5.6, 2.7))
    ax.bar([0], [10.00], width=0.55, color=ORANGE, edgecolor=INK, lw=0.8)
    ax.bar([1], [9.26], width=0.55, color="#b8bcc6", edgecolor=INK, lw=0.8)
    ax.bar([1], [0.74], bottom=[9.26], width=0.55, color=RED, edgecolor=INK, lw=0.8)
    ax.text(0, 5, "HgO\n10.00 g", ha="center", va="center", fontsize=9, color="white", fontweight="bold")
    ax.text(1, 4.6, "Hg\n9.26 g", ha="center", va="center", fontsize=9, color=INK, fontweight="bold")
    ax.annotate("O₂  0.74 g", xy=(1.28, 9.63), xytext=(1.55, 9.63), va="center", fontsize=9, color=RED,
                arrowprops=dict(arrowstyle="-", color=RED, lw=0.8))
    ax.axhline(10, color=MUTED, ls="--", lw=0.8, zorder=0)
    ax.text(0.5, 10.35, "same total: 10.00 g", ha="center", fontsize=8.5, color=MUTED)
    ax.set_xticks([0, 1], ["before heating", "after heating"])
    ax.set_xlim(-0.6, 2.2)
    ax.set_ylim(0, 11.3)
    ax.set_ylabel("mass (g)")
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    save(fig, "hgo")


def fig_earth():
    data = [("oxygen", 49.20), ("silicon", 25.67), ("aluminum", 7.50), ("iron", 4.71), ("calcium", 3.39),
            ("sodium", 2.63), ("potassium", 2.40), ("magnesium", 1.93), ("hydrogen", 0.87), ("titanium", 0.58),
            ("chlorine", 0.19), ("everything else", 0.93)]
    fig, ax = plt.subplots(figsize=(5.8, 3.3))
    ys = list(range(len(data)))[::-1]
    cols = [RED, ORANGE, BLUE, VIOLET, AQUA, YELLOW, MAGENTA, GREEN, "#9aa0ab", BLUE, GREEN, GRID]
    ax.barh(ys, [v for _, v in data], color=cols, edgecolor=INK, lw=0.6, height=0.7)
    for y, (_, v) in zip(ys, data):
        ax.text(v + 0.6, y, f"{v:.2f}%", va="center", fontsize=8)
    ax.set_yticks(ys, [n for n, _ in data], fontsize=8.5)
    ax.set_xlabel("percent of the mass of Earth's crust and atmosphere")
    ax.set_xlim(0, 56)
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    save(fig, "earth")


# ---------------------------------------------------------------- 1.3

def fig_physchem():
    fig, ax = canvas(7.4, 3.2, (0, 17.2), (-1.4, 5.6))
    ax.text(4.1, 5.15, "Physical change: water boiling", ha="center", fontsize=10, fontweight="bold")
    ax.text(13.1, 5.15, "Chemical change: water splitting", ha="center", fontsize=10, fontweight="bold")
    ax.plot([8.6, 8.6], [-1.2, 5.3], color=GRID, lw=1.2)
    panel(ax, 0.2, 0.4, 3.3, 3.7)
    panel(ax, 4.7, 0.4, 3.3, 3.7)
    water_particles(ax, 0.2, 0.4, 3.3, 3.7, "l", seed=2)
    for (fx, fy, r) in ((0.6, 3.4, 0.3), (2.6, 3.0, -0.8), (1.5, 1.9, 1.3), (0.7, 0.9, -0.4), (2.7, 1.0, 0.9),
                        (1.7, 3.6, 2.0), (2.3, 0.2 + 2.2, 0.4), (1.3, 0.2 + 0.5, 2.5), (0.5, 2.0, -1.5)):
        molecule(ax, "H2O", 4.7 + fx, 0.4 + fy * 0.95, 0.75, rot=r)
    arrow(ax, 3.7, 2.25, 4.5, 2.25, lw=1.6, ms=12)
    ax.text(1.85, -0.05, "H₂O(l)", ha="center", fontsize=9, color=MUTED)
    ax.text(6.35, -0.05, "H₂O(g)", ha="center", fontsize=9, color=MUTED)
    ax.text(4.1, -0.75, "same molecules, just farther apart", ha="center", fontsize=8.5, color=MUTED)
    panel(ax, 9.2, 0.4, 3.3, 3.7)
    panel(ax, 13.7, 0.4, 3.3, 3.7, fc=SOFT_GREEN)
    for (fx, fy, r) in ((0.9, 3.0, 0.3), (2.4, 3.0, -0.4), (0.9, 1.3, 1.1), (2.4, 1.3, -1.0)):
        molecule(ax, "H2O", 9.2 + fx, 0.4 + fy, 0.85, rot=r)
    for (fx, fy) in ((0.8, 3.2), (2.4, 3.1), (0.8, 2.1), (2.4, 1.9)):
        molecule(ax, "H2", 13.7 + fx, 0.4 + fy, 0.95)
    for (fx, fy) in ((0.9, 0.8), (2.4, 0.7)):
        molecule(ax, "O2", 13.7 + fx, 0.4 + fy, 0.85)
    arrow(ax, 12.7, 2.25, 13.5, 2.25, lw=1.6, ms=12)
    ax.text(10.85, -0.05, "4 H₂O", ha="center", fontsize=9, color=MUTED)
    ax.text(15.35, -0.05, "4 H₂ + 2 O₂ (new substances)", ha="center", fontsize=9, color=MUTED)
    ax.text(13.1, -0.75, "bonds break and new molecules form", ha="center", fontsize=8.5, color=MUTED)
    save(fig, "physchem")


def milk_jug(ax, x, y, w, h, label):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0,rounding_size=0.25", facecolor="white",
                                edgecolor=INK, lw=1.3, zorder=2))
    ax.add_patch(Rectangle((x + 0.05, y + 0.05), w - 0.1, h * 0.8, facecolor="#f5f5ef", edgecolor="none", zorder=3))
    ax.text(x + w / 2, y + h * 0.4, label, ha="center", va="center", fontsize=9, zorder=4)


def fig_extint():
    fig, ax = canvas(7.0, 2.9, (0, 16), (-1.6, 5.2))
    milk_jug(ax, 0.8, 0, 1.4, 1.6, "1 cup")
    milk_jug(ax, 4.2, 0, 2.8, 4.0, "1 gallon")
    for x, m in ((1.5, "mass ≈ 0.24 kg"), (5.6, "mass ≈ 3.9 kg")):
        ax.text(x, -0.55, m, ha="center", fontsize=9, color=ORANGE)
        ax.text(x, -1.15, "temperature 20 °C", ha="center", fontsize=9, color=BLUE)
    ax.text(8.3, 2.0, "+", fontsize=20, ha="center", va="center")
    arrow(ax, 9.0, 2.0, 10.0, 2.0, lw=1.6, ms=14)
    milk_jug(ax, 10.9, 0, 3.2, 4.4, "combined")
    ax.text(12.5, -0.55, "mass ≈ 4.1 kg (adds up)", ha="center", fontsize=9, color=ORANGE)
    ax.text(12.5, -1.15, "temperature still 20 °C", ha="center", fontsize=9, color=BLUE)
    ax.text(8.0, 4.8, "extensive: depends on how much", ha="center", fontsize=9, color=ORANGE, fontweight="bold")
    ax.text(8.0, 4.25, "intensive: doesn't", ha="center", fontsize=9, color=BLUE, fontweight="bold")
    save(fig, "extint")


def fig_nfpa():
    fig, ax = canvas(6.8, 3.2, (0, 15), (-0.4, 6.6))
    cx, cy, s = 3.2, 3.1, 1.45
    cells = [((cx, cy + s), RED, "fire"), ((cx - s, cy), BLUE, "health"), ((cx + s, cy), YELLOW, "reactivity"),
             ((cx, cy - s), "white", "special")]
    for (x, y), col, name in cells:
        ax.add_patch(Polygon([(x, y + s), (x + s, y), (x, y - s), (x - s, y)], closed=True, facecolor=col,
                             edgecolor=INK, lw=1.3))
        ax.text(x, y, name, ha="center", va="center", fontsize=9,
                color="white" if col in (RED, BLUE) else INK, fontweight="bold")
    lines = [("red (top)", RED, "fire hazard: how easily it catches fire"),
             ("blue (left)", BLUE, "health hazard: how harmful it is to you"),
             ("yellow (right)", YELLOW, "reactivity: how likely it is to react violently"),
             ("white (bottom)", MUTED, "special: OX oxidizer, W (crossed out) reacts with water, ...")]
    for i, (t, col, d) in enumerate(lines):
        y = 5.5 - i * 1.15
        ax.text(7.2, y, t, fontsize=9, color=col, fontweight="bold", va="center")
        ax.text(7.2, y - 0.45, d, fontsize=8, color=INK, va="center")
    ax.text(7.2, 0.4, "numbers in the colored squares: 0 (none) to 4 (extreme)", fontsize=8, color=MUTED,
            va="center")
    save(fig, "nfpa")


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


def fig_ptable():
    fig, ax = canvas(7.4, 4.4, (0, 18.6), (-0.4, 10.6))
    colors = {"metal": "#dcebfb", "metalloid": "#fde3c8", "nonmetal": "#d8f0dc", "unknown": "#eeeeee"}

    def cell(x, y, sym):
        kind = ("nonmetal" if sym in NONMETALS else "metalloid" if sym in METALLOIDS else
                "unknown" if sym in UNKNOWN else "metal")
        ax.add_patch(Rectangle((x, y), 0.96, 0.96, facecolor=colors[kind], edgecolor="white", lw=0.8))
        tc = RED if sym in GASES else BLUE if sym in LIQUIDS else INK
        ax.text(x + 0.48, y + 0.46, sym, ha="center", va="center", fontsize=6.5, color=tc,
                fontweight="bold" if sym in GASES or sym in LIQUIDS else "normal")

    for r, row in enumerate(PT):
        for c, sym in enumerate(row.split()):
            if sym == ".":
                continue
            if sym in ("*", "**"):
                ax.text(c * 1.0 + 0.6 + 0.48, 10 - r * 1.0 - 0.95 + 0.46, sym, ha="center", va="center",
                        fontsize=7, color=MUTED)
                continue
            cell(c * 1.0 + 0.6, 10 - r * 1.0 - 0.95, sym)
    for r, row in enumerate(F_BLOCK):
        ax.text(2.0, 1.95 - r * 1.0 + 0.46, "*" * (r + 1), ha="center", va="center", fontsize=7, color=MUTED)
        for c, sym in enumerate(row.split()):
            cell(2.6 + c * 1.0, 1.95 - r * 1.0, sym)
    # staircase
    stair = [(12.6, 9.05), (12.6, 8.05), (13.6, 8.05), (13.6, 6.05), (14.6, 6.05), (14.6, 5.05), (16.6, 5.05),
             (16.6, 4.05), (17.6, 4.05)]
    ax.plot(*zip(*stair), color=INK, lw=1.8)
    items = [("metal", "metals"), ("metalloid", "metalloids"), ("nonmetal", "nonmetals"),
             ("unknown", "too new to classify")]
    for i, (k, lab) in enumerate(items):
        x = 3.2 + i * 2.6
        ax.add_patch(Rectangle((x, 9.0), 0.5, 0.5, facecolor=colors[k], edgecolor=MUTED, lw=0.6))
        ax.text(x + 0.65, 9.25, lab, va="center", fontsize=7.5)
    ax.text(3.2, 8.3, "symbol color at room temp:", fontsize=7.5, va="center", color=MUTED)
    ax.text(8.2, 8.3, "solid,", fontsize=7.5, va="center", color=INK)
    ax.text(9.35, 8.3, "liquid,", fontsize=7.5, va="center", color=BLUE, fontweight="bold")
    ax.text(10.7, 8.3, "gas", fontsize=7.5, va="center", color=RED, fontweight="bold")
    save(fig, "ptable")


# ---------------------------------------------------------------- 1.4

def fig_measure():
    fig, ax = canvas(6.0, 1.9, (0, 13), (0, 4.1))
    ax.text(3.62, 2.1, "6.7", fontsize=30, ha="right", va="center")
    two = ax.text(3.62, 2.1, "2", fontsize=30, ha="left", va="center")
    ax.text(5.45, 2.1, "g", fontsize=30, ha="center", va="center")
    # Size the highlight from the digit itself so it always sits on the "2".
    fig.canvas.draw()
    bb = two.get_window_extent().transformed(ax.transData.inverted())
    cx = (bb.x0 + bb.x1) / 2
    ax.add_patch(Rectangle((cx - 0.31, 1.35), 0.62, 1.5, facecolor=SOFT_ORANGE, edgecolor=ORANGE, lw=1, zorder=0))
    ax.plot([1.6, 1.6, 4.4, 4.4], [1.15, 0.95, 0.95, 1.15], color=BLUE, lw=1.2)
    ax.text(3.0, 0.5, "number (magnitude)", ha="center", fontsize=9, color=BLUE)
    ax.plot([5.0, 5.0, 5.9, 5.9], [1.15, 0.95, 0.95, 1.15], color=GREEN, lw=1.2)
    ax.text(5.45, 0.5, "unit", ha="center", fontsize=9, color=GREEN)
    ax.text(3.93, 3.75, "last digit is estimated, so it", ha="center", fontsize=8.5, color=ORANGE)
    ax.text(3.93, 3.3, "really means 6.72 ± 0.01 g (uncertainty)", ha="center", fontsize=8.5, color=ORANGE)
    arrow(ax, cx, 3.05, cx, 2.9, color=ORANGE, lw=1, ms=8)
    ax.text(7.2, 2.6, "“100” alone is useless:", fontsize=8.5, color=MUTED)
    ax.text(7.2, 2.05, "100 mg of a drug = a normal dose", fontsize=8.5, color=GREEN)
    ax.text(7.2, 1.5, "100 g of a drug = way past lethal", fontsize=8.5, color=RED)
    save(fig, "measure")


def fig_lengths():
    fig, ax = canvas(6.4, 2.2, (0, 13.5), (-0.3, 4.4))
    m = 11.0
    yd = m / 1.0936
    for y, L, lab, col in ((3.6, m, "1 meter (m)", BLUE), (2.6, yd, "1 yard (yd)", ORANGE)):
        ax.add_patch(Rectangle((0.3, y - 0.22), L, 0.44, facecolor=col, edgecolor=INK, lw=0.7, alpha=0.85))
        ax.text(0.3 + L + 0.15, y, lab, va="center", fontsize=8.5)
    ax.text(0.3, 1.95, "1 m ≈ 1.094 yd (a meter is a little longer than a yard)", fontsize=8.5, color=MUTED)
    cm = 1.2
    inch = cm * 2.54
    for y, L, lab, col in ((1.1, inch, "1 inch (in.)", ORANGE), (0.3, cm, "1 centimeter (cm)", BLUE)):
        ax.add_patch(Rectangle((0.3, y - 0.22), L, 0.44, facecolor=col, edgecolor=INK, lw=0.7, alpha=0.85))
        ax.text(0.3 + L + 0.15, y, lab, va="center", fontsize=8.5)
    ax.text(6.6, 0.7, "1 in. = 2.54 cm exactly", fontsize=8.5, color=MUTED)
    ax.text(13.3, 0.05, "not to scale between the two pairs", fontsize=7, color=MUTED, ha="right")
    save(fig, "lengths")


def iso_cube(ax, x, y, s, fc, ec=INK, lw=1.2, depth=0.45, z=2):
    d = s * depth
    front = [(x, y), (x + s, y), (x + s, y + s), (x, y + s)]
    top = [(x, y + s), (x + s, y + s), (x + s + d, y + s + d), (x + d, y + s + d)]
    side = [(x + s, y), (x + s + d, y + d), (x + s + d, y + s + d), (x + s, y + s)]
    for pts, shade in ((front, 1.0), (top, 0.85), (side, 0.7)):
        ax.add_patch(Polygon(pts, closed=True, facecolor=fc, edgecolor=ec, lw=lw, zorder=z, alpha=shade))


def fig_liter():
    fig, ax = canvas(6.2, 3.3, (0, 13), (-0.8, 6.6))
    iso_cube(ax, 0.5, 0.2, 4.2, "#e3eefa", ec=BLUE)
    for i in range(1, 10):
        t = 0.2 + 4.2 * i / 10
        ax.plot([0.5, 4.7], [t, t], color=BLUE, lw=0.3, alpha=0.6, zorder=3)
        ax.plot([0.5 + 4.2 * i / 10] * 2, [0.2, 4.4], color=BLUE, lw=0.3, alpha=0.6, zorder=3)
    iso_cube(ax, 0.5, 0.2, 0.42, ORANGE, ec=INK, lw=0.8, z=4)
    ax.annotate("", xy=(0.5, -0.25), xytext=(4.7, -0.25), arrowprops=dict(arrowstyle="<->", color=INK, lw=0.9))
    ax.text(2.6, -0.55, "10 cm = 1 dm", ha="center", fontsize=8.5)
    ax.text(9.0, 5.6, "1 dm³ = 1 L", ha="center", fontsize=11, color=BLUE, fontweight="bold")
    arrow(ax, 1.9, 1.0, 1.05, 0.55, color=ORANGE, lw=1, ms=8)
    ax.text(2.0, 1.1, "1 cm³ = 1 mL", fontsize=8.5, color=ORANGE, fontweight="bold", va="center", zorder=5,
            bbox=dict(facecolor="white", edgecolor="none", pad=1.5))
    lines = ["1 L = 1 dm³", "1 L = 1000 mL", "1 mL = 1 cm³ (also written cc)",
             "so 1000 of the little cubes fill the big one", "", "1 m³ = 1000 L (way bigger!)"]
    for i, t in enumerate(lines):
        ax.text(7.2, 4.4 - i * 0.65, t, fontsize=9, va="center", color=INK if i < 4 else MUTED)
    save(fig, "liter")


def fig_density():
    data = [("helium (gas)", 0.000164, "#d9f2fa"), ("air", 0.0012, GRID), ("ethanol", 0.789, AQUA),
            ("ice", 0.92, "#bfe3f7"), ("water", 1.00, BLUE), ("aluminum", 2.70, "#b8bcc6"),
            ("iron", 7.87, MUTED), ("copper", 8.96, ORANGE), ("lead", 11.3, VIOLET), ("gold", 19.3, YELLOW)]
    fig, ax = plt.subplots(figsize=(5.8, 3.0))
    xs = range(len(data))
    ax.bar(xs, [d - 1e-4 for _, d, _ in data], bottom=1e-4, color=[c for _, _, c in data], edgecolor=INK, lw=0.6, width=0.68)
    for x, (_, d, _) in zip(xs, data):
        ax.text(x, d * 1.25, f"{d:g}" if d >= 0.01 else f"{d:.6f}".rstrip("0"), ha="center", fontsize=7.5, zorder=4,
                bbox=dict(facecolor="white", edgecolor="none", pad=0.8))
    ax.axhline(1.0, color=BLUE, ls="--", lw=0.9)
    ax.text(-0.45, 40, "water line at 1.00 g/cm³: less dense floats on water, more dense sinks", fontsize=7.5, color=BLUE, va="center")
    ax.set_xticks(list(xs), [n for n, _, _ in data], rotation=40, ha="right", rotation_mode="anchor", fontsize=8.5)
    ax.set_ylabel("density (g/cm³, log scale)")
    ax.set_yscale("log")
    ax.set_ylim(1e-4, 80)
    ax.set_yticks([1e-4, 1e-3, 1e-2, 0.1, 1, 10], ["0.0001", "0.001", "0.01", "0.1", "1", "10"])
    ax.minorticks_off()
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    save(fig, "density")


def cylinder(ax, x, y0, w, h, level, vmin, vmax, major, minor, labels=True, obj=None, fs=7.5):
    def ypos(v):
        return y0 + (v - vmin) / (vmax - vmin) * h
    ax.add_patch(Rectangle((x, y0), w, ypos(level) - y0, facecolor="#e3eefa", edgecolor="none", zorder=1))
    ax.plot([x, x, x + w, x + w], [y0 + h + 0.3, y0 - 0.1, y0 - 0.1, y0 + h + 0.3], color=INK, lw=1.5, zorder=5)
    ax.plot([x - 0.35, x + w + 0.35], [y0 - 0.1, y0 - 0.1], color=INK, lw=2.2, zorder=5)
    v = vmin
    while v <= vmax + 1e-9:
        big = abs(v / major - round(v / major)) < 1e-6
        ax.plot([x, x + (0.45 if big else 0.22)], [ypos(v)] * 2, color=INK, lw=0.8, zorder=6)
        if big and labels:
            ax.text(x - 0.12, ypos(v), f"{v:g}", ha="right", va="center", fontsize=fs, color=MUTED)
        v += minor
    if obj:
        obj(ypos)
    return ypos


def fig_displace():
    fig, ax = canvas(6.2, 3.2, (0, 13), (-1.4, 6.0))
    yp = cylinder(ax, 1.6, 0.4, 1.3, 4.6, 25.5, 0, 35, 5, 1)
    ax.text(2.25, -0.65, "before: 25.5 mL", ha="center", fontsize=9)
    yp2 = cylinder(ax, 6.0, 0.4, 1.3, 4.6, 29.5, 0, 35, 5, 1)
    ax.add_patch(Polygon([(6.25, 0.32), (7.05, 0.32), (6.95, 1.0), (6.35, 1.0)], closed=True, facecolor="#7a7f8a",
                         edgecolor=INK, lw=0.8, zorder=4))
    ax.text(6.65, -0.65, "after: 29.5 mL", ha="center", fontsize=9)
    ax.text(6.65, -1.15, "iron piece, 31.48 g", ha="center", fontsize=8.5, color=MUTED)
    arrow(ax, 3.5, 3.0, 5.3, 3.0, lw=1.4, ms=12)
    ax.text(4.4, 3.4, "drop it in", ha="center", fontsize=8.5, color=MUTED)
    ax.plot([7.5, 9.2], [yp2(29.5)] * 2, color=BLUE, lw=0.8, ls="--")
    ax.plot([7.5, 9.2], [yp2(25.5)] * 2, color=BLUE, lw=0.8, ls="--")
    ax.annotate("", xy=(9.0, yp2(29.5)), xytext=(9.0, yp2(25.5)), arrowprops=dict(arrowstyle="<->", color=ORANGE, lw=1.1))
    ax.text(9.3, (yp2(29.5) + yp2(25.5)) / 2 + 0.25, "rise = 4.0 mL", fontsize=9, color=ORANGE, va="center")
    ax.text(9.3, (yp2(29.5) + yp2(25.5)) / 2 - 0.3, "= volume of the iron", fontsize=8.5, color=ORANGE, va="center")
    save(fig, "displace")


def fig_meniscus():
    fig, ax = canvas(6.2, 3.3, (0, 13), (-0.4, 6.6))
    y0, h, vmin, vmax = 0.2, 6.0, 20, 23

    def ypos(v):
        return y0 + (v - vmin) / (vmax - vmin) * h
    x, w = 2.0, 3.6
    level = 21.6
    edge = ypos(level) + 0.45
    xs = [x + w * t / 40 for t in range(41)]
    ys = [ypos(level) + 0.45 * ((2 * t / 40 - 1) ** 2) for t in range(41)]
    ax.fill_between(xs, [y0] * len(xs), ys, color="#e3eefa", zorder=1)
    ax.plot(xs, ys, color=BLUE, lw=1.4, zorder=3)
    ax.plot([x, x], [y0, y0 + h + 0.2], color=INK, lw=1.5, zorder=5)
    ax.plot([x + w, x + w], [y0, y0 + h + 0.2], color=INK, lw=1.5, zorder=5)
    for i in range(int((vmax - vmin) * 10) + 1):
        v = vmin + i / 10
        big = i % 10 == 0
        mid = i % 5 == 0
        ax.plot([x, x + (1.0 if big else 0.6 if mid else 0.35)], [ypos(v)] * 2, color=INK, lw=0.9 if big else 0.6, zorder=6)
        if big:
            ax.text(x - 0.15, ypos(v), f"{v:g} mL", ha="right", va="center", fontsize=8.5)
    ax.plot([0.3, 10.7], [ypos(level)] * 2, color=ORANGE, lw=1, ls="--", zorder=7)
    ax.text(6.0, ypos(level) - 0.35, "read here: bottom of the meniscus", fontsize=8.5, color=ORANGE)
    ax.text(6.0, ypos(level) + 0.95, "meniscus (curved surface)", fontsize=8.5, color=BLUE)
    arrow(ax, 5.95, ypos(level) + 0.95, 5.3, edge - 0.05, color=BLUE, lw=1, ms=8)
    ax.text(10.9, ypos(level), "21.6 mL", fontsize=11, color=ORANGE, fontweight="bold", va="center")
    ax.text(6.0, 2.1, "21 is certain (it’s past the 21 line)", fontsize=8.5, color=INK)
    ax.text(6.0, 1.55, "the 6 is estimated between the lines", fontsize=8.5, color=INK)
    ax.text(6.0, 1.0, "so it has 3 significant figures", fontsize=8.5, color=INK)
    save(fig, "meniscus")


# ---------------------------------------------------------------- 1.5

def digit_row(ax, x, y, digits, kinds, fs=24, step=0.62):
    colors = {"lead": MUTED, "cap": GREEN, "trail": ORANGE, "sig": INK, "amb": RED, "pt": INK}
    xs = []
    for d, k in zip(digits, kinds):
        w = step * (0.45 if d == "." else 1)
        ax.text(x + w / 2, y, d, ha="center", va="center", fontsize=fs, color=colors[k], fontweight="bold" if k not in ("lead", "pt") else "normal")
        xs.append(x + w / 2)
        x += w
    return xs


def fig_zeros():
    fig, ax = canvas(6.8, 2.6, (0, 15), (-1.2, 4.6))
    xs = digit_row(ax, 0.5, 2.6, "0.008020", ["lead", "pt", "lead", "lead", "sig", "cap", "sig", "trail"])
    ax.plot([xs[0] - 0.25, xs[0] - 0.25, xs[3] + 0.25, xs[3] + 0.25], [1.75, 1.6, 1.6, 1.75], color=MUTED, lw=1)
    ax.text((xs[0] + xs[3]) / 2, 1.15, "leading:\nnever count", ha="center", va="center", fontsize=8, color=MUTED)
    ax.text(xs[5], 4.1, "captive:\nalways counts", ha="center", va="center", fontsize=8, color=GREEN)
    ax.text(xs[7] + 0.5, 1.15, "trailing after\na decimal: counts", ha="center", va="center", fontsize=8, color=ORANGE)
    ax.text(2.8, -0.6, "0.008020 has 4 sig figs (8, 0, 2, 0)", ha="center", fontsize=9)
    xs = digit_row(ax, 8.6, 2.6, "3090", ["sig", "cap", "sig", "amb"])
    ax.text(xs[1], 4.1, "captive:\nalways counts", ha="center", va="center", fontsize=8, color=GREEN)
    ax.text(xs[3] + 0.3, 1.15, "trailing, no decimal:\nambiguous", ha="center", va="center", fontsize=8, color=RED)
    ax.text(10.9, -0.6, "3090 has 3 or 4 sig figs", ha="center", fontsize=9)
    ax.text(10.9, -1.05, "(write 3.09 × 10³ or 3.090 × 10³ to say which)", ha="center", fontsize=8, color=MUTED)
    save(fig, "zeros")


def fig_addsub():
    fig, ax = canvas(6.4, 2.4, (0, 14), (-0.5, 4.8))
    rows = [("1.0023", "  g"), ("+ 4.383", "  g"), ("5.3853", "  g")]
    col = 0.55
    def put(s, y, right, color=INK):
        for i, ch in enumerate(reversed(s)):
            ax.text(right - i * col, y, ch, ha="center", va="center", fontsize=16, color=color)
    put("1.0023", 3.9, 4.5)
    put("4.383", 3.0, 4.5 - col)
    ax.text(0.6, 3.0, "+", fontsize=16, ha="center", va="center")
    ax.plot([0.4, 4.8], [2.5, 2.5], color=INK, lw=1.2)
    put("5.3853", 2.0, 4.5)
    ax.add_patch(Rectangle((4.5 - 0.5 * col, 1.6), col, 2.75, facecolor=SOFT_ORANGE, edgecolor=ORANGE, lw=1, zorder=0))
    ax.text(4.5, 4.7, "uncertain", ha="center", fontsize=7.5, color=ORANGE)
    ax.text(2.3, 0.85, "→", fontsize=16, ha="center", va="center")
    ax.text(3.0, 0.85, "5.385 g", fontsize=16, ha="left", va="center", color=GREEN)
    ax.text(6.5, 3.9, "4.383 only goes to the thousandths place,", fontsize=8.5, va="center")
    ax.text(6.5, 3.35, "so the 3 in the ten-thousandths place of", fontsize=8.5, va="center")
    ax.text(6.5, 2.8, "the sum isn't real. Round the answer to", fontsize=8.5, va="center")
    ax.text(6.5, 2.25, "the fewest decimal places (3 here).", fontsize=8.5, va="center")
    ax.text(6.5, 1.3, "add/subtract: count decimal places", fontsize=8.5, va="center", color=BLUE, fontweight="bold")
    ax.text(6.5, 0.75, "multiply/divide: count sig figs", fontsize=8.5, va="center", color=BLUE, fontweight="bold")
    save(fig, "addsub")


def target(ax, cx, cy, hits, title, sub, ok):
    for r, c in ((1.6, "white"), (1.2, SOFT_BLUE), (0.8, "white"), (0.4, ORANGE)):
        ax.add_patch(Circle((cx, cy), r, facecolor=c, edgecolor=INK, lw=0.8))
    for (dx, dy) in hits:
        ax.plot(cx + dx, cy + dy, marker="x", color=BLUE, ms=6, mew=1.8)
    ax.text(cx, cy - 2.1, title, ha="center", fontsize=9, fontweight="bold")
    ax.text(cx, cy - 2.5, sub, ha="center", va="top", fontsize=8, linespacing=1.15, color=GREEN if ok else RED)


def fig_targets():
    fig, ax = canvas(7.4, 3.0, (0, 20), (-3.7, 2.0))
    target(ax, 2.0, 0, [(0.08, 0.05), (-0.1, 0.1), (0.05, -0.12), (-0.06, -0.04), (0.13, -0.02)],
           "accurate, precise", "the goal", True)
    target(ax, 7.3, 0, [(0.85, 0.75), (1.0, 0.65), (0.9, 0.9), (0.78, 0.82), (1.02, 0.84)],
           "precise, not accurate", "same wrong answer\nevery time", False)
    target(ax, 12.6, 0, [(0.6, -0.5), (-0.55, 0.45), (0.3, 0.7), (-0.6, -0.55), (0.1, -0.05)],
           "accurate on average", "not precise\n(scattered)", False)
    target(ax, 17.8, 0, [(1.1, -0.4), (-0.3, 1.2), (0.9, 0.9), (-1.2, 0.2), (0.4, -1.1)],
           "neither", "scattered and off", False)
    save(fig, "targets")


def fig_dispensers():
    data = {1: [283.3, 284.1, 283.9, 284.0, 283.8], 2: [296.1, 293.9, 298.3, 295.2, 297.0],
            3: [296.1, 295.9, 296.0, 296.1, 295.9]}
    fig, ax = plt.subplots(figsize=(5.8, 2.3))
    cols = {1: ORANGE, 2: VIOLET, 3: GREEN}
    for k, vals in data.items():
        ax.scatter(vals, [4 - k] * len(vals), s=36, color=cols[k], edgecolor=INK, lw=0.6, zorder=3)
    ax.axvline(296, color=BLUE, ls="--", lw=1)
    ax.text(296.2, 3.55, "target 296 mL", color=BLUE, fontsize=8)
    ax.set_yticks([3, 2, 1], ["dispenser #1", "dispenser #2", "dispenser #3"])
    ax.text(284.6, 3, "precise, not accurate", va="center", fontsize=8, color=ORANGE)
    ax.text(285.5, 2, "accurate on average, not precise", va="center", fontsize=8, color=VIOLET)
    ax.text(287.4, 1, "accurate and precise", va="center", fontsize=8, color=GREEN)
    ax.set_xlim(282, 300)
    ax.set_ylim(0.4, 3.8)
    ax.set_xlabel("volume dispensed (mL)")
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    save(fig, "dispensers")


# ---------------------------------------------------------------- 1.6

def fig_chain():
    fig, ax = canvas(7.0, 2.4, (0, 16), (-0.4, 5.2))
    rbox(ax, 1.4, 4.2, 2.0, 0.75, "1250 km", fc=SOFT_BLUE, ec=BLUE)
    rbox(ax, 6.2, 4.2, 2.0, 0.75, "777 mi", fc=SOFT_BLUE, ec=BLUE)
    arrow(ax, 2.55, 4.2, 5.05, 4.2, color=BLUE)
    ax.text(3.8, 4.85, "× 0.62137 mi/km", ha="center", fontsize=8.5, color=BLUE)
    rbox(ax, 1.4, 1.6, 2.0, 0.75, "213 L", fc=SOFT_ORANGE, ec=ORANGE)
    rbox(ax, 6.2, 1.6, 2.0, 0.75, "225 qt", fc=SOFT_ORANGE, ec=ORANGE)
    rbox(ax, 11.0, 1.6, 2.0, 0.75, "56.3 gal", fc=SOFT_ORANGE, ec=ORANGE)
    arrow(ax, 2.55, 1.6, 5.05, 1.6, color=ORANGE)
    arrow(ax, 7.35, 1.6, 9.85, 1.6, color=ORANGE)
    ax.text(3.8, 2.05, "× 1.0567 qt/L", ha="center", fontsize=8.5, color=ORANGE)
    ax.text(8.6, 2.05, "× 1 gal / 4 qt", ha="center", fontsize=8.5, color=ORANGE)
    rbox(ax, 14.4, 2.9, 2.6, 1.0, "13.8 mi/gal", fc=SOFT_GREEN, ec=GREEN, weight="bold")
    arrow(ax, 7.35, 4.1, 13.0, 3.2, color=GREEN, rad=-0.1)
    arrow(ax, 12.15, 1.8, 13.0, 2.55, color=GREEN)
    ax.text(14.4, 1.7, "divide:\nmi ÷ gal", ha="center", va="center", fontsize=8.5, color=GREEN)
    ax.text(1.4, 0.35, "each arrow is one conversion factor, and the unit you want ends up on top",
            fontsize=8.5, color=MUTED)
    save(fig, "chain")


def fig_thermo():
    fig, ax = canvas(6.9, 3.6, (0, 14.8), (-1.6, 6.4))
    marks = [("water boils", 100, "212 °F", "100 °C", "373.15 K"), ("body temperature", 37, "98.6 °F", "37.0 °C", "310.15 K"),
             ("water freezes", 0, "32 °F", "0 °C", "273.15 K"), ("same on both!", -40, "−40 °F", "−40 °C", "233.15 K")]

    def ypos(c):
        return (c + 50) / 160 * 5.8 - 0.6
    xs = [4.2, 7.4, 10.6]
    for x, name, col in zip(xs, ("Fahrenheit", "Celsius", "Kelvin"), (ORANGE, BLUE, VIOLET)):
        ax.add_patch(FancyBboxPatch((x - 0.22, ypos(-50)), 0.44, ypos(110) - ypos(-50), boxstyle="round,pad=0,rounding_size=0.2",
                                    facecolor="white", edgecolor=INK, lw=1.2))
        ax.add_patch(Circle((x, ypos(-50) - 0.1), 0.38, facecolor=col, edgecolor=INK, lw=1.2, zorder=3))
        ax.add_patch(Rectangle((x - 0.1, ypos(-50)), 0.2, ypos(37) - ypos(-50), facecolor=col, edgecolor="none", zorder=4))
        ax.text(x, ypos(-50) - 0.85, name, ha="center", fontsize=9, fontweight="bold", color=col)
    for name, c, f, cc, k in marks:
        y = ypos(c)
        ax.plot([xs[0] - 0.5, xs[2] + 0.5], [y, y], color=RED if c == -40 else MUTED, lw=0.7, ls="--", zorder=1)
        ax.text(0.2, y, name, va="center", fontsize=8.5, color=RED if c == -40 else INK)
        for x, t in zip(xs, (f, cc, k)):
            ax.text(x + 0.35, y + 0.22, t, fontsize=8, va="center", color=INK)
    ax.text(12.6, ypos(65), "100 °C steps\n= 180 °F steps\n= 100 K steps", fontsize=8, va="center", color=MUTED)
    save(fig, "thermo")


def fig_fc():
    fig, ax = plt.subplots(figsize=(5.4, 3.2))
    c = [-60, 110]
    ax.plot(c, [9 / 5 * v + 32 for v in c], color=ORANGE, lw=2, label="°F = (9/5)·°C + 32")
    ax.plot(c, c, color=MUTED, lw=1, ls="--", label="°F = °C")
    for (x, y, t, dx, dy) in ((0, 32, "water freezes\n(0 °C, 32 °F)", 16, -90), (100, 212, "water boils\n(100 °C, 212 °F)", -62, 6),
                              (-40, -40, "−40 °C = −40 °F", 8, -32)):
        ax.plot(x, y, "o", color=BLUE if x != -40 else RED, ms=6, zorder=4)
        ax.annotate(t, (x, y), (x + dx, y + dy), fontsize=8, arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.7))
    ax.text(-55, 150, "slope = 180/100 = 9/5", fontsize=8.5, color=BLUE)
    ax.annotate("intercept = 32", (0, 32), (-55, 95), fontsize=8.5, color=BLUE, arrowprops=dict(arrowstyle="-", color=BLUE, lw=0.7))
    ax.axhline(0, color=GRID, lw=0.8, zorder=0)
    ax.axvline(0, color=GRID, lw=0.8, zorder=0)
    ax.set_xlim(-60, 110)
    ax.set_ylim(-80, 240)
    ax.set_xlabel("temperature (°C)")
    ax.set_ylabel("temperature (°F)")
    ax.legend(fontsize=8, frameon=False, loc="upper left")
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    save(fig, "fc")


ALL = [fig_central, fig_method, fig_domains, fig_states, fig_classify, fig_particles, fig_electrolysis, fig_hgo,
       fig_earth, fig_physchem, fig_extint, fig_nfpa, fig_ptable, fig_measure, fig_lengths, fig_liter, fig_density,
       fig_displace, fig_meniscus, fig_zeros, fig_addsub, fig_targets, fig_dispensers, fig_chain, fig_thermo, fig_fc]


if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
