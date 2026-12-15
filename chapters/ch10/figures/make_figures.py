"""Draws every figure for the Chapter 10 notes as SVG (run: python3 make_figures.py)."""
import math
import re
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, FancyArrowPatch, FancyBboxPatch, Polygon, Rectangle

OUT = Path(__file__).resolve().parent

# Text stays as text and is set in the book's font (New Computer Modern) when Typst places the SVG.
# Typst sets the text in New Computer Modern, so lay it out with that font's own metrics or labels drift out of their boxes.
# DejaVu only stands in for the Unicode sub/superscripts NCM lacks.
from matplotlib import font_manager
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

def step_num(ax, x, y, n, color=BLUE):
    ax.add_patch(Circle((x, y), 0.24, facecolor=color, edgecolor="none", zorder=6))
    ax.text(x, y, str(n), ha="center", va="center", fontsize=9, color="white", fontweight="bold", zorder=7)


def clean_axes(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)

ATOM.update({"I": ("#8e3fb5", 0.40), "Br": ("#a8402a", 0.36), "Cs": ("#5a3f8f", 0.40), "Si": ("#d9b38c", 0.32)})


def chart(w, h):
    fig, ax = plt.subplots(figsize=(w, h))
    clean_axes(ax)
    ax.grid(color=GRID, lw=0.7, zorder=0)
    ax.set_axisbelow(True)
    return fig, ax


def dashed_bond(ax, x0, y0, x1, y1, color=ORANGE, lw=1.6):
    ax.plot([x0, x1], [y0, y1], color=color, lw=lw, ls=(0, (2.2, 1.8)), zorder=2, solid_capstyle="round")


def water(ax, x, y, rot=0.0, scale=1.0, charges=False, fs=7):
    """Water at (x, y), rot in degrees measured so rot=0 has both H pointing down. Returns O and H positions."""
    r = math.radians(rot)
    c, s = math.cos(r), math.sin(r)
    pos = []
    for el, dx, dy in MOLECULES["H2O"]:
        rx, ry = dx * c - dy * s, dx * s + dy * c
        pos.append((el, x + rx * scale, y + ry * scale))
    for el, px, py in sorted(pos, key=lambda p: p[0] == "O"):
        atom(ax, el, px, py, scale, z=3 if el == "H" else 4)
    if charges:
        o = pos[0]
        ax.text(o[1] + 0.0, o[2] + 0.0, "δ−", ha="center", va="center", fontsize=fs, color="white", zorder=6,
                fontweight="bold")
        for el, px, py in pos[1:]:
            ax.text(px, py, "δ+", ha="center", va="center", fontsize=fs - 1.5, color=INK, zorder=6)
    return pos


# ---------------------------------------------------------------- 10.1


def fig_intra_inter():
    fig, ax = canvas(6.6, 2.2, (0, 13.2), (-0.2, 4.2))
    panel(ax, 0.1, -0.1, 13.0, 4.2, fc=SOFT_GRAY)
    centers = [(1.9, 2.0), (6.3, 2.0)]
    for cx, cy in centers:
        atom(ax, "H", cx - 0.62, cy)
        atom(ax, "Cl", cx + 0.25, cy)
        ax.plot([cx - 0.45, cx - 0.1], [cy, cy], color=INK, lw=3.2, zorder=2.5)
        ax.text(cx - 0.62, cy - 0.62, "δ+", ha="center", fontsize=8.5, color=BLUE)
        ax.text(cx + 0.25, cy - 0.75, "δ−", ha="center", fontsize=8.5, color=RED)
    dashed_bond(ax, 1.9 + 0.62, 2.0, 6.3 - 0.84, 2.0, color=ORANGE, lw=1.8)
    arrow(ax, 1.62, 3.25, 1.62, 2.35, color=BLUE, lw=1.2, ms=10)
    ax.text(0.4, 3.55, "intramolecular (inside)", ha="left", fontsize=8.5, color=BLUE)
    arrow(ax, 5.0, 3.3, 4.2, 2.2, color=ORANGE, lw=1.2, ms=10)
    ax.text(5.5, 3.55, "intermolecular (between)", ha="center", fontsize=8.5, color=ORANGE)
    ax.text(10.4, 2.75, "H–Cl bond: 431 kJ/mol", ha="center", fontsize=9, color=BLUE, fontweight="bold")
    ax.text(10.4, 2.05, "attraction: about 17 kJ/mol", ha="center", fontsize=9, color=ORANGE, fontweight="bold")
    ax.text(10.4, 1.05, "boiling HCl only breaks\nthe orange one", ha="center", fontsize=8.3, color=MUTED,
            fontstyle="italic", linespacing=1.3)
    save(fig, "intra-inter")


def cloud(ax, cx, cy, shift, rx=0.78, ry=0.7, color=BLUE):
    from matplotlib.patches import Ellipse
    ax.add_patch(Ellipse((cx + shift, cy), 2 * rx, 2 * ry, facecolor=color, alpha=0.22, edgecolor=color, lw=1.0,
                         zorder=2))
    ax.add_patch(Circle((cx, cy), 0.13, facecolor=INK, edgecolor="none", zorder=4))
    if shift != 0:
        ax.text(cx - 0.45, cy - ry - 0.38, "δ+", ha="center", fontsize=8.5, color=BLUE)
        ax.text(cx + 0.55, cy - ry - 0.38, "δ−", ha="center", fontsize=8.5, color=RED)


def fig_dispersion():
    fig, ax = canvas(7.4, 2.5, (0, 15.2), (-0.9, 3.5))
    titles = ["1. electrons spread evenly", "2. electrons slosh to one side", "3. the neighbor gets pushed too"]
    notes = ["no dipole", "instantaneous dipole", "induced dipole, so they attract"]
    shifts = [(0, 0), (0.3, 0), (0.3, 0.3)]
    for k in range(3):
        x0 = 0.1 + k * 5.05
        panel(ax, x0, -0.75, 4.85, 4.1, fc=SOFT_GRAY)
        ax.text(x0 + 2.42, 2.85, titles[k], ha="center", fontsize=8.5, color=INK)
        ax.text(x0 + 2.42, -0.55, notes[k], ha="center", fontsize=8, color=MUTED, fontstyle="italic")
        a, b = shifts[k]
        cloud(ax, x0 + 1.25, 1.35, a)
        cloud(ax, x0 + 3.45, 1.35, b)
        if k == 2:
            dashed_bond(ax, x0 + 2.4, 1.35, x0 + 2.95, 1.35, color=ORANGE, lw=2.2)
    save(fig, "dispersion")


def fig_halogen_bp():
    fig, ax = chart(6.2, 3.0)
    names = ["F₂", "Cl₂", "Br₂", "I₂"]
    mm = [38.00, 70.90, 159.8, 253.8]
    bp = [-188, -34, 59, 184]
    state = ["gas", "gas", "liquid", "solid"]
    cols = [ORANGE, ORANGE, AQUA, BLUE]
    xs = range(4)
    bars = ax.bar(xs, [b + 200 for b in bp], bottom=-200, color=cols, width=0.58, zorder=3, edgecolor=INK, lw=0.6)
    for i, b in enumerate(bp):
        ax.text(i, b + 9, f"{b} °C".replace("-", "−"), ha="center", va="bottom", fontsize=8.5, color=INK)
    ax.set_xticks(list(xs))
    ax.set_xticklabels([f"{n}  ({st})\n{m:.1f} g/mol" for n, m, st in zip(names, mm, state)], fontsize=8.5)
    ax.axhline(25, color=RED, lw=1, ls="--", zorder=4)
    ax.text(-0.45, 33, "room temperature (25 °C)", fontsize=8, color=RED, ha="left")
    ax.set_ylim(-200, 230)
    ax.set_ylabel("boiling point (°C)")
    ax.set_xlim(-0.5, 3.6)
    save(fig, "halogen-bp")


def fig_pentane():
    fig, ax = canvas(7.0, 2.8, (0, 14), (-0.9, 4.4))
    panel(ax, 0.1, -0.7, 6.7, 5.0, fc=SOFT_BLUE)
    panel(ax, 7.2, -0.7, 6.7, 5.0, fc=SOFT_ORANGE)

    def chain(x0, y0):
        cs = [(x0 + i * 0.62, y0 + (0.22 if i % 2 else -0.22)) for i in range(5)]
        for (a, b), (c, d) in zip(cs, cs[1:]):
            ax.plot([a, c], [b, d], color=INK, lw=1.4, zorder=2)
        for cx, cy in cs:
            atom(ax, "C", cx, cy, 0.85)
        return cs

    from matplotlib.patches import Ellipse
    for y0 in (2.7, 1.5):
        ax.add_patch(FancyBboxPatch((1.45, y0 - 0.48), 3.38, 0.96, boxstyle="round,pad=0,rounding_size=0.45",
                                    facecolor=BLUE, alpha=0.13, edgecolor=BLUE, lw=0.8, zorder=1))
        cs = chain(1.9, y0)
    for i in range(5):
        dashed_bond(ax, 1.9 + i * 0.62, 2.7 - 0.22 - 0.25 if i % 2 == 0 else 2.7 + 0.22 - 0.25,
                    1.9 + i * 0.62, 1.5 + (0.22 if i % 2 else -0.22) + 0.25)
    ax.text(3.45, 3.75, "n-pentane", ha="center", fontsize=10, fontweight="bold", color=BLUE)
    ax.text(3.45, 0.55, "long and skinny: lots of contact", ha="center", fontsize=8.3, color=INK)
    ax.text(3.45, -0.15, "boiling point 36.1 °C", ha="center", fontsize=9, fontweight="bold", color=BLUE)

    def neo(cx, cy):
        ax.add_patch(Circle((cx, cy), 0.95, facecolor=ORANGE, alpha=0.13, edgecolor=ORANGE, lw=0.8, zorder=1))
        for dx, dy in ((0, 0.55), (-0.5, -0.3), (0.5, -0.3)):
            ax.plot([cx, cx + dx], [cy, cy + dy], color=INK, lw=1.4, zorder=2)
            atom(ax, "C", cx + dx, cy + dy, 0.85)
        atom(ax, "C", cx, cy, 0.85, z=3.5)
        ax.add_patch(Circle((cx - 0.12, cy + 0.05), 0.0, zorder=1))

    neo(9.5, 2.0)
    neo(11.6, 2.0)
    dashed_bond(ax, 10.15, 1.75, 10.95, 1.75)
    ax.text(10.55, 3.75, "neopentane", ha="center", fontsize=10, fontweight="bold", color=ORANGE)
    ax.text(10.55, 0.55, "round ball: touch at one spot", ha="center", fontsize=8.3, color=INK)
    ax.text(10.55, -0.15, "boiling point 9.5 °C", ha="center", fontsize=9, fontweight="bold", color=ORANGE)
    save(fig, "pentane")


def dipole(ax, x, y, flip=False, w=1.5, h=0.62):
    ax.add_patch(FancyBboxPatch((x - w / 2, y - h / 2), w, h, boxstyle="round,pad=0,rounding_size=0.3",
                                facecolor="white", edgecolor=INK, lw=0.9, zorder=3))
    lx, rx = x - w / 4, x + w / 4
    ax.add_patch(Rectangle((x - w / 2 + 0.06, y - h / 2 + 0.06), w / 2 - 0.06, h - 0.12,
                           facecolor=SOFT_BLUE if not flip else SOFT_ORANGE, edgecolor="none", zorder=3.2))
    ax.add_patch(Rectangle((x, y - h / 2 + 0.06), w / 2 - 0.06, h - 0.12,
                           facecolor=SOFT_ORANGE if not flip else SOFT_BLUE, edgecolor="none", zorder=3.2))
    ax.text(lx, y, "δ+" if not flip else "δ−", ha="center", va="center", fontsize=8.5,
            color=BLUE if not flip else RED, zorder=4)
    ax.text(rx, y, "δ−" if not flip else "δ+", ha="center", va="center", fontsize=8.5,
            color=RED if not flip else BLUE, zorder=4)


def fig_dipole():
    fig, ax = canvas(6.0, 2.3, (0, 11.8), (0.1, 4.0))
    panel(ax, 0.1, 0.25, 11.6, 3.75, fc=SOFT_GRAY)
    rows = [(1.0, [False, False, False]), (2.15, [True, True, True]), (3.3, [False, False, False])]
    xs0 = [1.3, 3.0, 4.7]
    for y, flips in rows:
        for x, f in zip(xs0 if y != 2.15 else [x + 0.0 for x in xs0], flips):
            dipole(ax, x, y, flip=f)
    for x in xs0[:-1]:
        for y in (1.0, 3.3):
            dashed_bond(ax, x + 0.62, y, x + 1.08, y, color=GREEN, lw=1.5)
    for x in xs0:
        dashed_bond(ax, x - 0.37, 2.45, x - 0.37, 3.0, color=GREEN, lw=1.5)
        dashed_bond(ax, x + 0.37, 2.45, x + 0.37, 3.0, color=GREEN, lw=1.5)
        dashed_bond(ax, x - 0.37, 1.3, x - 0.37, 1.85, color=GREEN, lw=1.5)
        dashed_bond(ax, x + 0.37, 1.3, x + 0.37, 1.85, color=GREEN, lw=1.5)
    ax.text(9.0, 3.45, "δ+ next to δ− attracts", ha="center", fontsize=9, color=GREEN, fontweight="bold")
    ax.text(9.0, 2.95, "(green dashes)", ha="center", fontsize=8, color=GREEN)
    ax.text(9.0, 2.2, "δ+ next to δ+ would repel,", ha="center", fontsize=8.6, color=RED)
    ax.text(9.0, 1.75, "so that setup doesn't happen", ha="center", fontsize=8.6, color=RED)
    ax.text(9.0, 0.6, "molecules line up so the green wins", ha="center", fontsize=8.2, color=MUTED,
            fontstyle="italic")
    save(fig, "dipole")


def fig_hbond_water():
    fig, ax = canvas(5.6, 3.0, (0, 11), (0.6, 6.6))
    panel(ax, 0.1, 0.7, 10.8, 5.85, fc=SOFT_BLUE)
    c = (4.2, 3.5)
    center = water(ax, *c, rot=0, scale=1.45, charges=True, fs=8)
    o = center[0]
    hs = center[1:]
    others = []
    for (el, hx, hy), d in zip(hs, [(-1, -1), (1, -1)]):
        ox, oy = hx + d[0] * 0.85, hy + d[1] * 0.85
        rot = 135 if d[0] < 0 else -135
        p = water(ax, ox + d[0] * 0.25, oy + d[1] * 0.25, rot=rot + 180, scale=1.2)
        dashed_bond(ax, hx + d[0] * 0.2, hy + d[1] * 0.2, p[0][1] - d[0] * 0.25, p[0][2] - d[1] * 0.25)
    for dx in (-1, 1):
        hx, hy = o[1] + dx * 1.05, o[2] + 1.35
        p = water(ax, hx + dx * 0.15, hy + 0.55, rot=dx * 30, scale=1.2)
        hh = min(p[1:], key=lambda q: (q[1] - o[1]) ** 2 + (q[2] - o[2]) ** 2)
        dashed_bond(ax, o[1] + dx * 0.35, o[2] + 0.32, hh[1] - dx * 0.12, hh[2] - 0.12)
    ax.text(8.6, 5.4, "hydrogen bond", ha="center", fontsize=9.5, color=ORANGE, fontweight="bold")
    ax.text(8.6, 4.85, "(orange dashes)", ha="center", fontsize=8, color=ORANGE)
    ax.text(8.6, 3.6, "H on one water is\npulled toward a lone\npair on another O", ha="center", fontsize=8.3,
            color=INK, linespacing=1.3)
    ax.text(8.6, 1.6, "each water can make\nup to 4 of these", ha="center", fontsize=8.3, color=MUTED,
            fontstyle="italic", linespacing=1.3)
    save(fig, "hbond-water")


def fig_hydride_bp():
    fig, ax = chart(6.4, 3.4)
    periods = [2, 3, 4, 5]
    data = {
        "group 14 (CH₄ …)": ([-161.5, -111.9, -88.5, -52.0], VIOLET, ["CH₄", "SiH₄", "GeH₄", "SnH₄"]),
        "group 15 (NH₃ …)": ([-33.3, -87.7, -62.5, -17.0], AQUA, ["NH₃", "PH₃", "AsH₃", "SbH₃"]),
        "group 16 (H₂O …)": ([100.0, -60.3, -41.3, -2.0], BLUE, ["H₂O", "H₂S", "H₂Se", "H₂Te"]),
        "group 17 (HF …)": ([19.5, -85.1, -66.8, -35.4], ORANGE, ["HF", "HCl", "HBr", "HI"]),
    }
    for lab, (ys, col, names) in data.items():
        ax.plot(periods, ys, "-o", color=col, lw=1.8, ms=5.5, zorder=3, label=lab, mec=INK, mew=0.5)
    ax.annotate("H₂O", (2, 100), xytext=(2.25, 88), fontsize=8.5, color=BLUE, fontweight="bold")
    ax.annotate("HF", (2, 19.5), xytext=(2.18, 22), fontsize=8.5, color=ORANGE, fontweight="bold")
    ax.annotate("NH₃", (2, -33.3), xytext=(2.18, -30), fontsize=8.5, color="#00866b", fontweight="bold")
    ax.annotate("CH₄", (2, -161.5), xytext=(2.18, -172), fontsize=8.5, color=VIOLET, fontweight="bold")
    ax.add_patch(Rectangle((1.82, -45), 0.36, 160, facecolor=SOFT_ORANGE, edgecolor=ORANGE, lw=0.8, ls="--",
                           zorder=1))
    ax.text(2.0, -68, "hydrogen\nbonding", ha="center", va="top", fontsize=8, color=ORANGE, linespacing=1.2)
    ax.set_xticks(periods)
    ax.set_xticklabels(["period 2", "period 3", "period 4", "period 5"])
    ax.set_ylabel("boiling point (°C)")
    ax.set_ylim(-185, 135)
    ax.set_xlim(1.7, 5.3)
    ax.legend(fontsize=7.8, frameon=False, loc="upper right", ncol=2, bbox_to_anchor=(1.0, 1.02))
    save(fig, "hydride-bp")



# ---------------------------------------------------------------- 10.2


def fig_surface_tension():
    fig, ax = canvas(5.8, 2.9, (0, 11.6), (-0.2, 5.6))
    ax.add_patch(Rectangle((0.3, 0.0), 11.0, 4.2, facecolor="#e9f3fb", edgecolor="none", zorder=0))
    ax.plot([0.3, 11.3], [4.2, 4.2], color=BLUE, lw=1.6, zorder=1)
    ax.text(0.45, 4.45, "air", fontsize=8.5, color=MUTED)
    ax.text(0.45, 0.15, "water", fontsize=8.5, color=BLUE)
    grid = [(1.4 + i * 1.05, 0.75 + j * 1.05) for i in range(10) for j in range(4)]
    for gx, gy in grid:
        ax.add_patch(Circle((gx, gy), 0.3, facecolor=BLUE, alpha=0.45, edgecolor=INK, lw=0.5, zorder=2))
    bulk = (3.5, 1.8)
    surf = (8.75, 3.9)
    for c, col in ((bulk, GREEN), (surf, ORANGE)):
        ax.add_patch(Circle(c, 0.3, facecolor=col, edgecolor=INK, lw=0.9, zorder=4))
    for ang in range(0, 360, 45):
        a = math.radians(ang)
        arrow(ax, bulk[0] + 0.32 * math.cos(a), bulk[1] + 0.32 * math.sin(a), bulk[0] + 0.95 * math.cos(a),
              bulk[1] + 0.95 * math.sin(a), color=GREEN, lw=1.2, ms=8, z=5)
    for ang in range(180, 361, 45):
        a = math.radians(ang)
        arrow(ax, surf[0] + 0.32 * math.cos(a), surf[1] + 0.32 * math.sin(a), surf[0] + 0.95 * math.cos(a),
              surf[1] + 0.95 * math.sin(a), color=ORANGE, lw=1.2, ms=8, z=5)
    ax.text(3.5, 5.05, "inside: pulled equally\nin every direction", ha="center", fontsize=8.4, color=GREEN,
            linespacing=1.25)
    ax.plot([3.5, 3.5], [4.6, 2.85], color=GREEN, lw=0.8, ls=":", zorder=3)
    ax.text(8.75, 5.05, "surface: pulled only down\nand sideways (net pull inward)", ha="center", fontsize=8.4,
            color=ORANGE, linespacing=1.25)
    save(fig, "surface-tension")


def tube(ax, cx, y0, h, r, level, convex=False, color="#e9f3fb", line=BLUE, depth=0.35):
    """Glass tube of inner radius r, liquid up to level, with a meniscus curving up (concave) or down."""
    ax.plot([cx - r, cx - r], [y0, y0 + h], color=INK, lw=1.3, zorder=5)
    ax.plot([cx + r, cx + r], [y0, y0 + h], color=INK, lw=1.3, zorder=5)
    xs = [cx - r + 2 * r * k / 40 for k in range(41)]
    if convex:
        ys = [level + depth * (1 - ((x - cx) / r) ** 2) - depth for x in xs]
    else:
        ys = [level - depth * (1 - ((x - cx) / r) ** 2) for x in xs]
    ax.fill_between(xs, [y0] * len(xs), ys, color=color, zorder=2)
    ax.plot(xs, ys, color=line, lw=1.4, zorder=4)


def fig_meniscus():
    fig, ax = canvas(6.6, 3.2, (0, 13.2), (-1.0, 5.6))
    panel(ax, 0.1, -0.85, 6.3, 6.3, fc=SOFT_BLUE)
    panel(ax, 6.8, -0.85, 6.3, 6.3, fc=SOFT_GRAY)
    tube(ax, 2.0, 0.2, 4.0, 0.75, 2.9, convex=False, depth=0.55, color="#bcd9f2")
    ax.text(3.15, 3.35, "concave\n(curves up)", fontsize=8.4, color=BLUE, va="center", linespacing=1.2)
    ax.text(3.25, 0.75, "water sticks to the glass\nmore than to itself:\nadhesion > cohesion",
            fontsize=8.2, color=INK, linespacing=1.25)
    ax.text(3.25, 5.0, "water", ha="center", fontsize=10, fontweight="bold", color=BLUE)
    tube(ax, 8.7, 0.2, 4.0, 0.75, 2.6, convex=True, color="#c9ccd3", line=INK, depth=0.45)
    ax.text(9.85, 2.65, "convex\n(curves down)", fontsize=8.4, color=INK, va="center", linespacing=1.2)
    ax.text(9.95, 0.75, "mercury sticks to itself\nmore than to the glass:\ncohesion > adhesion",
            fontsize=8.2, color=INK, linespacing=1.25)
    ax.text(9.95, 5.0, "mercury", ha="center", fontsize=10, fontweight="bold", color=INK)
    ax.text(6.6, -0.6, "", fontsize=1)
    save(fig, "meniscus")


# ---------------------------------------------------------------- 10.3


def closed_flask(ax, x0, y0, w, h, n_gas, seed, arrows_up=0, arrows_down=0):
    ax.add_patch(Rectangle((x0, y0), w, h * 0.38, facecolor="#e9f3fb", edgecolor="none", zorder=1))
    ax.add_patch(Rectangle((x0, y0), w, h, facecolor="none", edgecolor=INK, lw=1.6, zorder=5))
    ax.plot([x0 - 0.1, x0 + w + 0.1], [y0 + h, y0 + h], color=INK, lw=3, zorder=6)
    ax.plot([x0, x0 + w], [y0 + h * 0.38, y0 + h * 0.38], color=BLUE, lw=1, zorder=2)
    for px, py in scatter_points(12, x0 + 0.25, y0 + 0.2, w - 0.5, h * 0.38 - 0.35, seed=seed, gap=0.33):
        ax.add_patch(Circle((px, py), 0.12, facecolor=BLUE, edgecolor="none", zorder=3))
    for px, py in scatter_points(n_gas, x0 + 0.25, y0 + h * 0.45, w - 0.5, h * 0.5, seed=seed + 7, gap=0.42):
        ax.add_patch(Circle((px, py), 0.12, facecolor=ORANGE, edgecolor="none", zorder=3))
    for k in range(arrows_up):
        xx = x0 + 0.5 + k * 0.55
        arrow(ax, xx, y0 + h * 0.3, xx, y0 + h * 0.55, color=ORANGE, lw=1.2, ms=8, z=4)
    for k in range(arrows_down):
        xx = x0 + w - 0.5 - k * 0.55
        arrow(ax, xx, y0 + h * 0.55, xx, y0 + h * 0.3, color=BLUE, lw=1.2, ms=8, z=4)


def fig_vp_equilibrium():
    fig, ax = canvas(7.0, 2.9, (0, 14), (-1.4, 4.6))
    labels = [("just sealed", "evaporation only"), ("a little later", "evaporation > condensation"),
              ("dynamic equilibrium", "evaporation = condensation")]
    for k, (n, up, down) in enumerate([(1, 3, 0), (6, 3, 1), (11, 3, 3)]):
        x0 = 0.6 + k * 4.7
        closed_flask(ax, x0, 0.0, 3.4, 3.9, n, seed=20 + k, arrows_up=up, arrows_down=down)
        ax.text(x0 + 1.7, -0.45, labels[k][0], ha="center", fontsize=9, fontweight="bold", color=INK)
        ax.text(x0 + 1.7, -1.0, labels[k][1], ha="center", fontsize=8.2, color=MUTED)
        if k < 2:
            arrow(ax, x0 + 3.65, 2.0, x0 + 4.45, 2.0, color=MUTED, lw=1.2, ms=10)
    ax.text(10.3 + 1.7, 4.25, "vapor pressure stops changing", ha="center", fontsize=8.2, color=GREEN)
    save(fig, "vp-equilibrium")


def fig_ke_dist():
    fig, ax = chart(5.6, 2.8)
    import numpy as np
    E = np.linspace(0, 10, 400)

    def mb(E, kT):
        return 2 * np.sqrt(E / np.pi) * (1 / kT) ** 1.5 * np.exp(-E / kT)

    lo, hi = mb(E, 1.0), mb(E, 1.8)
    ax.plot(E, lo, color=BLUE, lw=2, label="lower T", zorder=3)
    ax.plot(E, hi, color=ORANGE, lw=2, label="higher T", zorder=3)
    cut = 4.2
    m = E >= cut
    ax.fill_between(E[m], hi[m], 0, color=ORANGE, alpha=0.25, zorder=2)
    ax.fill_between(E[m], lo[m], 0, color=BLUE, alpha=0.35, zorder=2)
    ax.axvline(cut, color=INK, lw=1, ls="--", zorder=4)
    ax.text(cut + 0.15, 0.40, "energy needed to escape\nthe liquid (beat the IMFs)", fontsize=8.2, color=INK)
    ax.annotate("way more molecules can\nescape at the higher T", (5.6, 0.06), xytext=(6.2, 0.2), fontsize=8.2,
                color=ORANGE, arrowprops=dict(arrowstyle="-|>", color=ORANGE, lw=1))
    ax.set_xlabel("kinetic energy of a molecule")
    ax.set_ylabel("fraction of molecules")
    ax.set_xticks([])
    ax.set_yticks([])
    ax.set_xlim(0, 10)
    ax.set_ylim(0, 0.5)
    ax.legend(frameon=False, fontsize=8.5, loc="upper right", bbox_to_anchor=(1.0, 1.0))
    save(fig, "ke-dist")


VP_LIQUIDS = [("diethyl ether", 34.6, 26.5, VIOLET), ("ethanol", 78.4, 38.6, AQUA), ("water", 100.0, 40.7, BLUE),
              ("ethylene glycol", 197.3, 50.5, ORANGE)]


def cc_pressure(T_c, bp_c, dH_kJ):
    return 760 * math.exp(-(dH_kJ * 1000 / 8.314) * (1 / (T_c + 273.15) - 1 / (bp_c + 273.15)))


def fig_vp_curves():
    fig, ax = chart(6.0, 3.3)
    import numpy as np
    for name, bp, dH, col in VP_LIQUIDS:
        top = min(bp + 12, 120)
        T = np.linspace(-10, top, 200)
        P = [cc_pressure(t, bp, dH) for t in T]
        ax.plot(T, P, color=col, lw=2, zorder=3)
        if bp < 120:
            ax.plot([bp], [760], "o", color=col, mec=INK, mew=0.6, ms=6, zorder=4)
            ax.plot([bp, bp], [0, 760], color=col, lw=0.9, ls=":", zorder=2)
            ax.text(bp + 1.2, 715, f"{bp:g} °C", ha="left", va="top", fontsize=7.8, color=col)
    ax.axhline(760, color=RED, lw=1.1, ls="--", zorder=2)
    ax.text(-8, 790, "760 torr = 1 atm (normal boiling points)", fontsize=8, color=RED)
    ax.text(-8, 400, "diethyl ether", fontsize=8.5, color=VIOLET, fontweight="bold")
    ax.text(64, 500, "ethanol", fontsize=8.5, color="#00866b", fontweight="bold", ha="right")
    ax.text(87, 560, "water", fontsize=8.5, color=BLUE, fontweight="bold", ha="right")
    ax.text(84, 60, "ethylene glycol", fontsize=8.5, color=ORANGE, fontweight="bold")
    ax.set_xlim(-10, 120)
    ax.set_ylim(0, 1000)
    ax.set_xlabel("temperature (°C)")
    ax.set_ylabel("vapor pressure (torr)")
    save(fig, "vp-curves")


def fig_phase_changes():
    fig, ax = canvas(6.4, 3.3, (0, 12.8), (-0.9, 6.0))
    pos = {"solid": (2.0, 1.0), "liquid": (10.8, 1.0), "gas": (6.4, 5.4)}
    cols = {"solid": BLUE, "liquid": AQUA, "gas": ORANGE}
    for k, (x, y) in pos.items():
        rbox(ax, x, y, 2.6, 0.95, k, fc="white", ec=cols[k], fs=10.5, weight="bold", tc=cols[k], lw=1.6)
    pairs = [
        ("solid", "liquid", "melting (fusion)", "freezing", 0.0),
        ("liquid", "gas", "vaporization", "condensation", 0.0),
        ("solid", "gas", "sublimation", "deposition", 0.0),
    ]
    arrow(ax, 3.4, 1.2, 9.4, 1.2, color=RED, lw=1.6)
    arrow(ax, 9.4, 0.75, 3.4, 0.75, color=BLUE, lw=1.6)
    ax.text(6.4, 1.42, "melting (fusion)", ha="center", fontsize=8.8, color=RED)
    ax.text(6.4, 0.2, "freezing", ha="center", fontsize=8.8, color=BLUE)
    arrow(ax, 10.6, 1.55, 7.4, 4.85, color=RED, lw=1.6)
    arrow(ax, 7.85, 5.0, 11.05, 1.6, color=BLUE, lw=1.6)
    arrow(ax, 2.2, 1.55, 5.4, 4.85, color=RED, lw=1.6)
    arrow(ax, 4.95, 5.0, 1.75, 1.6, color=BLUE, lw=1.6)
    lab = dict(ha="center", va="center", fontsize=8.8, rotation_mode="anchor")
    ax.text(8.55, 3.45, "vaporization", color=RED, rotation=-46, **lab)
    ax.text(10.35, 3.75, "condensation", color=BLUE, rotation=-46, **lab)
    ax.text(4.25, 2.75, "sublimation", color=RED, rotation=46, **lab)
    ax.text(2.45, 3.5, "deposition", color=BLUE, rotation=46, **lab)
    ax.text(6.2, -0.55, "red = endothermic (heat in, ΔH > 0)", ha="right", fontsize=8.4, color=RED)
    ax.text(6.6, -0.55, "blue = exothermic (heat out, ΔH < 0)", ha="left", fontsize=8.4, color=BLUE)
    save(fig, "phase-changes")


def fig_heating_curve():
    fig, ax = chart(6.4, 3.4)
    m = 18.02
    q = [0, m * 2.09 * 20, 6010, m * 4.184 * 100, 40670, m * 2.01 * 20]
    qs = [sum(q[: k + 1]) / 1000 for k in range(len(q))]
    T = [-20, 0, 0, 100, 100, 120]
    segs = [(BLUE, "ice warms\nq = m c_{ice}ΔT"), (VIOLET, "ice melts\nq = n ΔH_{fus}"),
            (AQUA, "water warms\nq = m c_{water}ΔT"), (ORANGE, "water boils\nq = n ΔH_{vap}"),
            (RED, "steam\nwarms")]
    for k in range(5):
        ax.plot(qs[k:k + 2], T[k:k + 2], color=segs[k][0], lw=2.6, zorder=3, solid_capstyle="round")
    ax.text(qs[1] + 0.9, -17, segs[0][1], fontsize=7.8, color=BLUE, linespacing=1.2, va="center")
    ax.text(3.3, 6, segs[1][1], ha="center", fontsize=7.8, color=VIOLET, linespacing=1.2)
    ax.text((qs[2] + qs[3]) / 2 + 1.0, 36, segs[2][1], ha="left", fontsize=7.8, color="#00866b",
            linespacing=1.2)
    ax.text((qs[3] + qs[4]) / 2, 82, segs[3][1], ha="center", fontsize=7.8, color=ORANGE, linespacing=1.2)
    ax.text(qs[4] - 1.2, 123, segs[4][1], ha="right", fontsize=7.8, color=RED, linespacing=1.2, va="top")
    ax.axhline(0, color=MUTED, lw=0.8, ls=":")
    ax.axhline(100, color=MUTED, lw=0.8, ls=":")
    ax.text(qs[-1] + 0.4, 0, "0 °C\n(melting point)", fontsize=7.6, color=MUTED, va="center", linespacing=1.1)
    ax.text(qs[-1] + 0.4, 100, "100 °C\n(boiling point)", fontsize=7.6, color=MUTED, va="center",
            linespacing=1.1)
    ax.set_xlabel("heat added to 1 mol (18.02 g) of water (kJ)")
    ax.set_ylabel("temperature (°C)")
    ax.set_ylim(-28, 132)
    ax.set_xlim(-1, qs[-1] + 7)
    save(fig, "heating-curve")


# ---------------------------------------------------------------- 10.4


def pd_axes(ax, xlabel, ylabel):
    for sp in ("top", "right"):
        ax.spines[sp].set_visible(False)
    ax.set_xticks([])
    ax.set_yticks([])
    ax.set_xlabel(xlabel)
    ax.set_ylabel(ylabel)


def fig_water_pd():
    import numpy as np
    fig, ax = plt.subplots(figsize=(6.0, 3.6))
    pd_axes(ax, "temperature (not to scale)", "pressure (not to scale)")
    tp = (2.0, 1.4)
    cp = (8.6, 7.4)
    atm = 3.2
    xs = np.linspace(0.0, tp[0], 50)
    ys = tp[1] * np.exp(1.1 * (xs - tp[0]))
    ax.plot(xs, ys, color=INK, lw=1.8)
    xv = np.linspace(tp[0], cp[0], 100)
    t = (xv - tp[0]) / (cp[0] - tp[0])
    yv = tp[1] + (cp[1] - tp[1]) * (0.55 * t + 0.45 * t ** 2.2)
    ax.plot(xv, yv, color=INK, lw=1.8)
    ax.plot([tp[0], 1.55], [tp[1], 8.6], color=INK, lw=1.8)
    ax.fill_between([cp[0], 10.5], cp[1], 9.0, color=VIOLET, alpha=0.10)
    ax.plot([cp[0], cp[0]], [cp[1], 9.0], color=VIOLET, lw=0.9, ls=":")
    ax.plot([cp[0], 10.5], [cp[1], cp[1]], color=VIOLET, lw=0.9, ls=":")
    ax.text(9.55, 8.4, "supercritical\nfluid", ha="center", fontsize=8.5, color=VIOLET, linespacing=1.2)
    ax.text(0.7, 5.5, "solid\n(ice)", ha="center", fontsize=10.5, color=BLUE, fontweight="bold", linespacing=1.2)
    ax.text(4.4, 6.4, "liquid", ha="center", fontsize=10.5, color="#00866b", fontweight="bold")
    ax.text(6.8, 1.4, "gas", ha="center", fontsize=10.5, color=ORANGE, fontweight="bold")
    ax.axhline(atm, color=RED, lw=1, ls="--")
    ax.text(10.4, atm + 0.15, "1 atm", fontsize=8.3, color=RED, ha="right")
    t_bp = xv[np.argmin(abs(yv - atm))]
    t_mp = tp[0] + (1.55 - tp[0]) * (atm - tp[1]) / (8.6 - tp[1])
    for xpt, lab in ((t_mp, "normal melting point\n0 °C"), (t_bp, "normal boiling point\n100 °C")):
        ax.plot([xpt], [atm], "o", color=RED, ms=5.5, mec=INK, mew=0.5, zorder=4)
    ax.annotate("normal melting\npoint, 0 °C", (t_mp, atm), xytext=(0.15, 1.85), fontsize=7.8, color=RED,
                arrowprops=dict(arrowstyle="-|>", color=RED, lw=0.9), linespacing=1.15)
    ax.annotate("normal boiling point\n100 °C", (t_bp, atm), xytext=(2.7, 4.5), fontsize=7.8, color=RED,
                arrowprops=dict(arrowstyle="-|>", color=RED, lw=0.9), linespacing=1.15)
    ax.plot(*tp, "o", color=GREEN, ms=6.5, mec=INK, mew=0.5, zorder=4)
    ax.annotate("triple point\n0.01 °C, 0.00604 atm", tp, xytext=(2.6, 0.25), fontsize=7.8, color=GREEN,
                arrowprops=dict(arrowstyle="-|>", color=GREEN, lw=0.9), linespacing=1.15)
    ax.plot(*cp, "o", color=VIOLET, ms=6.5, mec=INK, mew=0.5, zorder=4)
    ax.annotate("critical point\n374 °C, 218 atm", cp, xytext=(5.6, 8.1), fontsize=7.8, color=VIOLET,
                arrowprops=dict(arrowstyle="-|>", color=VIOLET, lw=0.9), linespacing=1.15)
    ax.text(1.85, 8.0, "solid–liquid line\nslants LEFT", fontsize=7.8, color=BLUE, ha="left", linespacing=1.15)
    ax.set_xlim(0, 10.5)
    ax.set_ylim(0, 9.0)
    save(fig, "water-pd")


def fig_co2_pd():
    import numpy as np
    fig, ax = plt.subplots(figsize=(6.0, 3.6))
    pd_axes(ax, "temperature (not to scale)", "pressure (not to scale)")
    tp = (4.0, 3.2)
    cp = (8.4, 7.4)
    atm = 1.3
    xs = np.linspace(0.6, tp[0], 60)
    ys = tp[1] * np.exp(0.75 * (xs - tp[0]))
    ax.plot(xs, ys, color=INK, lw=1.8)
    xv = np.linspace(tp[0], cp[0], 100)
    t = (xv - tp[0]) / (cp[0] - tp[0])
    yv = tp[1] + (cp[1] - tp[1]) * (0.55 * t + 0.45 * t ** 2.2)
    ax.plot(xv, yv, color=INK, lw=1.8)
    ax.plot([tp[0], 4.6], [tp[1], 8.6], color=INK, lw=1.8)
    ax.fill_between([cp[0], 10.5], cp[1], 9.0, color=VIOLET, alpha=0.10)
    ax.plot([cp[0], cp[0]], [cp[1], 9.0], color=VIOLET, lw=0.9, ls=":")
    ax.plot([cp[0], 10.5], [cp[1], cp[1]], color=VIOLET, lw=0.9, ls=":")
    ax.text(9.5, 8.4, "supercritical\nfluid", ha="center", fontsize=8.5, color=VIOLET, linespacing=1.2)
    ax.text(2.0, 5.6, "solid\n(dry ice)", ha="center", fontsize=10.5, color=BLUE, fontweight="bold",
            linespacing=1.2)
    ax.text(6.2, 6.6, "liquid", ha="center", fontsize=10.5, color="#00866b", fontweight="bold")
    ax.text(7.2, 1.9, "gas", ha="center", fontsize=10.5, color=ORANGE, fontweight="bold")
    ax.axhline(atm, color=RED, lw=1, ls="--")
    ax.text(10.4, atm + 0.15, "1 atm", fontsize=8.3, color=RED, ha="right")
    t_sub = tp[0] + math.log(atm / tp[1]) / 0.75
    ax.plot([t_sub], [atm], "o", color=RED, ms=5.5, mec=INK, mew=0.5, zorder=4)
    ax.annotate("sublimes at −78.5 °C\n(never melts at 1 atm)", (t_sub, atm), xytext=(3.3, 0.25), fontsize=7.8,
                color=RED, arrowprops=dict(arrowstyle="-|>", color=RED, lw=0.9), linespacing=1.15)
    ax.plot(*tp, "o", color=GREEN, ms=6.5, mec=INK, mew=0.5, zorder=4)
    ax.annotate("triple point\n−56.6 °C, 5.11 atm", tp, xytext=(5.0, 3.0), fontsize=7.8, color=GREEN,
                arrowprops=dict(arrowstyle="-|>", color=GREEN, lw=0.9), linespacing=1.15)
    ax.plot(*cp, "o", color=VIOLET, ms=6.5, mec=INK, mew=0.5, zorder=4)
    ax.annotate("critical point\n31.1 °C, 73 atm", cp, xytext=(5.4, 8.1), fontsize=7.8, color=VIOLET,
                arrowprops=dict(arrowstyle="-|>", color=VIOLET, lw=0.9), linespacing=1.15)
    ax.set_xlim(0, 10.5)
    ax.set_ylim(0, 9.0)
    save(fig, "co2-pd")



# ---------------------------------------------------------------- 10.5 and 10.6

PROJ_K, PROJ_A = 0.42, math.radians(32)


def proj(x, y, z):
    """Oblique projection: z goes back and up to the right."""
    return x + PROJ_K * z * math.cos(PROJ_A), y + PROJ_K * z * math.sin(PROJ_A)


def ball(ax, x, y, r, color, z=3, lw=0.7):
    ax.add_patch(Circle((x, y), r, facecolor=color, edgecolor=INK, lw=lw, zorder=z))
    ax.add_patch(Circle((x - r * 0.32, y + r * 0.32), r * 0.28, facecolor="white", alpha=0.45, edgecolor="none",
                        zorder=z + 0.001))


CUBE_EDGES = [((0, 0, 0), (1, 0, 0)), ((0, 0, 0), (0, 1, 0)), ((0, 0, 0), (0, 0, 1)), ((1, 0, 0), (1, 1, 0)),
              ((1, 0, 0), (1, 0, 1)), ((0, 1, 0), (1, 1, 0)), ((0, 1, 0), (0, 1, 1)), ((0, 0, 1), (1, 0, 1)),
              ((0, 0, 1), (0, 1, 1)), ((1, 1, 0), (1, 1, 1)), ((1, 0, 1), (1, 1, 1)), ((0, 1, 1), (1, 1, 1))]


def cube_cell(ax, ox, oy, a, atoms, r, edge_color=MUTED, lw=1.0):
    """atoms: list of (fx, fy, fz, color). Back edges dashed, atoms drawn back to front."""
    def P(p):
        x, y = proj(p[0] * a, p[1] * a, p[2] * a)
        return ox + x, oy + y
    for p0, p1 in CUBE_EDGES:
        back = (p0 == (0, 0, 1) or p1 == (0, 0, 1)) and p0 != (0, 0, 0)
        hidden = (0, 0, 1) in (p0, p1) and ((0, 1, 1) in (p0, p1) or (1, 0, 1) in (p0, p1)) or \
            ((0, 0, 1) in (p0, p1) and (0, 0, 0) in (p0, p1))
        (x0, y0), (x1, y1) = P(p0), P(p1)
        ax.plot([x0, x1], [y0, y1], color=edge_color, lw=lw, ls=(0, (3, 2)) if hidden else "-", zorder=1.5)
    order = sorted(atoms, key=lambda t: (-t[2], t[1], -t[0]))
    for k, (fx, fy, fz, col) in enumerate(order):
        x, y = P((fx, fy, fz))
        ball(ax, x, y, r, col, z=3 + k * 0.01)


def corners():
    return [(i, j, k) for i in (0, 1) for j in (0, 1) for k in (0, 1)]


def faces():
    return [(0.5, 0.5, 0), (0.5, 0.5, 1), (0.5, 0, 0.5), (0.5, 1, 0.5), (0, 0.5, 0.5), (1, 0.5, 0.5)]


def fig_crystal_amorphous():
    fig, ax = canvas(6.6, 2.9, (0, 13.2), (-0.9, 5.3))
    panel(ax, 0.1, -0.7, 6.3, 5.9, fc=SOFT_BLUE)
    panel(ax, 6.8, -0.7, 6.3, 5.9, fc=SOFT_ORANGE)
    import random
    rng = random.Random(3)
    b = 0.62
    verts, edges = {}, set()
    for i in range(-1, 7):
        for j in range(-1, 6):
            cx = 0.75 + i * b * math.sqrt(3) + (b * math.sqrt(3) / 2 if j % 2 else 0)
            cy = 0.1 + j * 1.5 * b
            ring = []
            for k in range(6):
                ang = math.radians(90 + 60 * k)
                v = (round(cx + b * math.cos(ang), 3), round(cy + b * math.sin(ang), 3))
                ring.append(v)
            for k in range(6):
                e = tuple(sorted((ring[k], ring[(k + 1) % 6])))
                edges.add(e)
    inside = lambda v: 0.5 <= v[0] <= 6.0 and 0.2 <= v[1] <= 4.35
    edges = [e for e in edges if inside(e[0]) and inside(e[1])]
    vs = sorted({v for e in edges for v in e})
    def draw(shift, jitter, drop):
        moved = {v: (v[0] + shift + rng.uniform(-jitter, jitter), v[1] + rng.uniform(-jitter, jitter)) for v in vs}
        for p, q in edges:
            if rng.random() < drop:
                continue
            a_, c_ = moved[p], moved[q]
            ax.plot([a_[0], c_[0]], [a_[1], c_[1]], color=INK, lw=0.9, zorder=2)
            ax.add_patch(Circle(((a_[0] + c_[0]) / 2, (a_[1] + c_[1]) / 2), 0.1, facecolor="#e8413c",
                                edgecolor=INK, lw=0.4, zorder=3))
        for v in moved.values():
            ax.add_patch(Circle(v, 0.15, facecolor=ATOM["Si"][0], edgecolor=INK, lw=0.6, zorder=4))
    draw(0, 0, 0)
    draw(6.7, 0.2, 0.06)
    ax.text(3.25, 4.75, "crystalline (quartz)", ha="center", fontsize=9.5, fontweight="bold", color=BLUE)
    ax.text(3.25, -0.5, "same pattern repeats everywhere", ha="center", fontsize=8.2, color=INK)
    ax.text(9.95, 4.75, "amorphous (glass)", ha="center", fontsize=9.5, fontweight="bold", color=ORANGE)
    ax.text(9.95, -0.5, "no long-range order", ha="center", fontsize=8.2, color=INK)
    save(fig, "crystal-amorphous")


def fig_solid_types():
    fig, ax = canvas(7.2, 4.6, (0, 14.4), (-0.4, 9.4))
    boxes = [(0.1, 4.8, "ionic", "NaCl", BLUE, SOFT_BLUE), (7.3, 4.8, "metallic", "Cu", ORANGE, SOFT_ORANGE),
             (0.1, -0.2, "covalent network", "diamond (C)", GREEN, SOFT_GREEN),
             (7.3, -0.2, "molecular", "I₂", VIOLET, SOFT_GRAY)]
    for x0, y0, name, ex, col, fc in boxes:
        panel(ax, x0, y0, 7.0, 4.5, fc=fc)
        ax.text(x0 + 0.3, y0 + 4.05, name, fontsize=10, fontweight="bold", color=col, va="center")
        ax.text(x0 + 6.7, y0 + 4.05, "e.g. " + ex, fontsize=8.5, color=MUTED, ha="right", va="center")
    # ionic grid
    for i in range(6):
        for j in range(4):
            na = (i + j) % 2 == 0
            ion(ax, "+" if na else "−", 0.9 + i * 0.95, 5.35 + j * 0.8, ION_NA if na else ION_CL,
                r=0.24 if na else 0.33, fs=8)
    ax.text(6.0, 6.55, "ions held by\nstrong +/−\nattractions", fontsize=8, color=INK, ha="left", va="center",
            linespacing=1.2) if False else None
    # metallic
    ax.add_patch(Rectangle((7.7, 5.1), 6.2, 3.3, facecolor=ORANGE, alpha=0.12, edgecolor="none", zorder=1))
    for i in range(7):
        for j in range(4):
            ion(ax, "+", 8.15 + i * 0.88, 5.4 + j * 0.8, "#c8742d", r=0.27, fs=8)
    import random
    rng = random.Random(2)
    for i in range(6):
        for j in range(3):
            if rng.random() < 0.75:
                ax.text(8.15 + i * 0.88 + 0.44, 5.4 + j * 0.8 + 0.4, "e⁻", fontsize=6.5, color=BLUE, ha="center",
                        va="center", zorder=5)
    # covalent network: zigzag carbon lattice (2D view of diamond)
    cpts = []
    for i in range(8):
        for j in range(4):
            x = 0.8 + i * 0.75
            y = 0.35 + j * 0.85 + (0.25 if i % 2 else 0)
            cpts.append((i, j, x, y))
    look = {(i, j): (x, y) for i, j, x, y in cpts}
    for i, j, x, y in cpts:
        if (i + 1, j) in look:
            q = look[(i + 1, j)]
            ax.plot([x, q[0]], [y, q[1]], color=INK, lw=1.3, zorder=2)
        if (i + j) % 2 == 0 and (i, j + 1) in look:
            q = look[(i, j + 1)]
            ax.plot([x, q[0]], [y, q[1]], color=INK, lw=1.3, zorder=2)
    for i, j, x, y in cpts:
        ball(ax, x, y, 0.17, ATOM["C"][0], z=3)
    ax.text(3.6, -0.05, "every atom covalently bonded to its neighbors", ha="center", fontsize=8, color=INK,
            va="bottom") if False else None
    # molecular: I2 molecules in a pattern
    for i in range(4):
        for j in range(3):
            cx = 8.3 + i * 1.5 + (0.4 if j % 2 else 0)
            cy = 0.75 + j * 1.15
            rot = math.radians(35 if (i + j) % 2 else -35)
            for d in (-0.22, 0.22):
                ball(ax, cx + d * math.cos(rot), cy + d * math.sin(rot), 0.26, ATOM["I"][0], z=3 + i * 0.01)
    ax.text(14.1, 3.55, "", fontsize=1)
    save(fig, "solid-types")


def fig_defects():
    fig, ax = canvas(7.0, 2.6, (0, 14.4), (-1.0, 4.4))
    titles = [("vacancy", "an atom is missing"), ("interstitial", "an extra atom squeezed in"),
              ("substitutional", "a different atom took a spot")]
    for k in range(3):
        x0 = 0.1 + k * 4.8
        panel(ax, x0, -0.15, 4.6, 4.3, fc=SOFT_GRAY)
        for i in range(5):
            for j in range(5):
                if k == 0 and (i, j) == (2, 2):
                    ax.add_patch(Circle((x0 + 0.7 + i * 0.8, 0.3 + j * 0.8), 0.27, facecolor="none",
                                        edgecolor=RED, lw=1.2, ls=(0, (2, 1.5)), zorder=3))
                    continue
                col = ORANGE if (k == 2 and (i, j) == (2, 2)) else BLUE
                rr = 0.33 if (k == 2 and (i, j) == (2, 2)) else 0.27
                ball(ax, x0 + 0.7 + i * 0.8, 0.3 + j * 0.8, rr, col, z=3)
        if k == 1:
            ball(ax, x0 + 0.7 + 1.5 * 0.8, 0.3 + 2.5 * 0.8, 0.13, ORANGE, z=4)
        ax.text(x0 + 2.3, -0.5, titles[k][0], ha="center", fontsize=9, fontweight="bold", color=INK)
        ax.text(x0 + 2.3, -0.95, titles[k][1], ha="center", fontsize=8.2, color=MUTED)
    save(fig, "defects")


def fig_cubic_cells():
    fig, ax = canvas(7.4, 3.2, (0, 15.0), (-1.9, 4.6))
    specs = [("simple cubic", [(*c, BLUE) for c in corners()], "1 atom per cell", "touch along an edge"),
             ("body-centered cubic", [(*c, BLUE) for c in corners()] + [(0.5, 0.5, 0.5, ORANGE)],
              "2 atoms per cell", "touch along the body diagonal"),
             ("face-centered cubic", [(*c, BLUE) for c in corners()] + [(*f, GREEN) for f in faces()],
              "4 atoms per cell", "touch along a face diagonal")]
    for k, (name, atoms, n, touch) in enumerate(specs):
        ox = 0.6 + k * 5.0
        cube_cell(ax, ox, 0.2, 2.9, atoms, 0.27)
        ax.text(ox + 2.0, 4.3, name, ha="center", fontsize=9.5, fontweight="bold", color=INK)
        ax.text(ox + 2.0, -0.55, n, ha="center", fontsize=8.6, color=INK)
        ax.text(ox + 2.0, -1.05, touch, ha="center", fontsize=8, color=MUTED)
        ax.text(ox + 2.0, -1.55, ["coordination number 6", "coordination number 8",
                                  "coordination number 12"][k], ha="center", fontsize=8, color=MUTED)
    save(fig, "cubic-cells")


def fig_edge_radius():
    fig, ax = canvas(7.4, 2.9, (0, 15.0), (-1.4, 4.6))
    s = 3.0
    # simple cubic: face with 4 corner atoms touching along edge
    x0, y0 = 0.5, 0.3
    ax.add_patch(Rectangle((x0, y0), s, s, facecolor="none", edgecolor=MUTED, lw=1.2, zorder=1))
    r = s / 2
    for dx in (0, s):
        for dy in (0, s):
            w = Circle((x0 + dx, y0 + dy), r, facecolor=BLUE, alpha=0.30, edgecolor=BLUE, lw=1, zorder=2)
            ax.add_patch(w)
            w.set_clip_path(Rectangle((x0, y0), s, s, transform=ax.transData))
    ax.annotate("", xy=(x0 + s, y0 - 0.25), xytext=(x0, y0 - 0.25),
                arrowprops=dict(arrowstyle="<|-|>", color=INK, lw=1, mutation_scale=8))
    ax.text(x0 + s / 2, y0 - 0.8, "edge: a = 2r", ha="center", fontsize=9, color=INK, fontweight="bold")
    ax.text(x0 + s / 2, 4.2, "simple cubic", ha="center", fontsize=9.5, fontweight="bold", color=BLUE)
    # bcc: body-diagonal rectangle (edge a by face diagonal a√2)
    x0 = 5.0
    w_, h_ = s * 0.82 * math.sqrt(2), s * 0.82
    ax.add_patch(Rectangle((x0, y0), w_, h_, facecolor="none", edgecolor=MUTED, lw=1.2, zorder=1))
    rr = math.sqrt(w_ ** 2 + h_ ** 2) / 4
    clip = Rectangle((x0, y0), w_, h_, transform=ax.transData)
    for (px, py, col) in ((x0, y0, BLUE), (x0 + w_, y0 + h_, BLUE), (x0 + w_ / 2, y0 + h_ / 2, ORANGE),
                          (x0 + w_, y0, BLUE), (x0, y0 + h_, BLUE)):
        c = Circle((px, py), rr, facecolor=col, alpha=0.30, edgecolor=col, lw=1, zorder=2)
        ax.add_patch(c)
        c.set_clip_path(clip)
    ax.plot([x0, x0 + w_], [y0, y0 + h_], color=RED, lw=1.4, zorder=3)
    ax.text(x0 + w_ / 2, y0 - 0.45, "face diagonal = a√2", ha="center", fontsize=8, color=MUTED)
    ax.text(x0 + w_ / 2, y0 - 0.95, "body diagonal: 4r = a√3", ha="center", fontsize=9, color=RED,
            fontweight="bold")
    ax.text(x0 + w_ / 2, 4.2, "body-centered cubic", ha="center", fontsize=9.5, fontweight="bold", color=ORANGE)
    # fcc: face with corner + face-center atom touching along face diagonal
    x0 = 11.3
    s2 = s * 0.95
    clip = Rectangle((x0, y0), s2, s2, transform=ax.transData)
    rf = s2 * math.sqrt(2) / 4
    ax.add_patch(Rectangle((x0, y0), s2, s2, facecolor="none", edgecolor=MUTED, lw=1.2, zorder=1))
    for (px, py, col) in ((x0, y0, BLUE), (x0 + s2, y0, BLUE), (x0, y0 + s2, BLUE), (x0 + s2, y0 + s2, BLUE),
                          (x0 + s2 / 2, y0 + s2 / 2, GREEN)):
        c = Circle((px, py), rf, facecolor=col, alpha=0.30, edgecolor=col, lw=1, zorder=2)
        ax.add_patch(c)
        c.set_clip_path(clip)
    ax.plot([x0, x0 + s2], [y0, y0 + s2], color=RED, lw=1.4, zorder=3)
    ax.text(x0 + s2 / 2, y0 - 0.45, "face of the cell", ha="center", fontsize=8, color=MUTED)
    ax.text(x0 + s2 / 2, y0 - 0.95, "face diagonal: 4r = a√2", ha="center", fontsize=9, color=RED,
            fontweight="bold")
    ax.text(x0 + s2 / 2, 4.2, "face-centered cubic", ha="center", fontsize=9.5, fontweight="bold", color=GREEN)
    save(fig, "edge-radius")


def fig_nacl_cscl():
    fig, ax = canvas(6.8, 3.2, (0, 13.6), (-1.4, 4.9))
    a = 3.0
    atoms = []
    for i in (0, 0.5, 1):
        for j in (0, 0.5, 1):
            for k in (0, 0.5, 1):
                cl = round((i + j + k) * 2) % 2 == 0
                atoms.append((i, j, k, ION_CL if cl else ION_NA, cl))
    def P(p, ox, oy, a):
        x, y = proj(p[0] * a, p[1] * a, p[2] * a)
        return ox + x, oy + y
    ox, oy = 0.6, 0.25
    for p0, p1 in CUBE_EDGES:
        (x0, y0), (x1, y1) = P(p0, ox, oy, a), P(p1, ox, oy, a)
        ax.plot([x0, x1], [y0, y1], color=MUTED, lw=0.9, zorder=1.5)
    for k_, (i, j, k, col, cl) in enumerate(sorted(atoms, key=lambda t: (-t[2], t[1], -t[0]))):
        x, y = P((i, j, k), ox, oy, a)
        ball(ax, x, y, 0.33 if cl else 0.2, col, z=3 + k_ * 0.01)
    ax.text(2.6, 4.55, "NaCl (rock salt)", ha="center", fontsize=9.5, fontweight="bold", color=INK)
    ax.text(2.6, -0.5, "4 Na⁺ and 4 Cl⁻ per cell", ha="center", fontsize=8.5, color=INK)
    ax.text(2.6, -1.0, "each ion has 6 neighbors", ha="center", fontsize=8, color=MUTED)
    ox = 8.3
    cube_cell(ax, ox, 0.25, a, [(*c, ION_CL) for c in corners()], 0.33)
    x, y = proj(0.5 * a, 0.5 * a, 0.5 * a)
    ball(ax, ox + x, oy + y, 0.3, "#5a3f8f", z=2.9)
    ax.text(10.3, 4.55, "CsCl", ha="center", fontsize=9.5, fontweight="bold", color=INK)
    ax.text(10.3, -0.5, "1 Cs⁺ and 1 Cl⁻ per cell", ha="center", fontsize=8.5, color=INK)
    ax.text(10.3, -1.0, "each ion has 8 neighbors", ha="center", fontsize=8, color=MUTED)
    ball(ax, 6.0, 3.9, 0.2, ION_NA, z=5)
    ax.text(6.3, 3.9, "Na⁺", va="center", fontsize=8.2, color=INK)
    ball(ax, 6.0, 3.3, 0.24, ION_CL, z=5)
    ax.text(6.3, 3.3, "Cl⁻", va="center", fontsize=8.2, color=INK)
    ball(ax, 6.0, 2.7, 0.24, "#5a3f8f", z=5)
    ax.text(6.3, 2.7, "Cs⁺", va="center", fontsize=8.2, color=INK)
    save(fig, "nacl-cscl")


def fig_bragg():
    fig, ax = canvas(6.8, 3.15, (0, 13.6), (-0.1, 5.9))
    d = 1.3
    for j in range(3):
        y = 0.4 + j * d
        ax.plot([0.3, 13.3], [y, y], color=GRID, lw=1, zorder=1)
        for i in range(12):
            ball(ax, 0.8 + i * 1.1, y, 0.16, BLUE, z=3)
    theta = math.radians(28)
    top, low = (6.3, 0.4 + 2 * d), (6.3 + d / math.tan(theta) * 0 , 0.4 + d)
    # incoming rays
    L = 4.2
    def ray(px, py, col):
        sx, sy = px - L * math.cos(theta), py + L * math.sin(theta)
        ex, ey = px + L * math.cos(theta), py + L * math.sin(theta)
        arrow(ax, sx, sy, px, py, color=col, lw=1.6, ms=10, z=4)
        arrow(ax, px, py, ex, ey, color=col, lw=1.6, ms=10, z=4)
    p1 = (6.6, 0.4 + 2 * d)
    p2 = (6.6, 0.4 + d)
    ray(*p1, ORANGE)
    ray(*p2, RED)
    # extra path: perpendiculars
    for sgn in (-1, 1):
        fx = p2[0] + sgn * d * math.sin(theta) * math.cos(theta)
        fy = p2[1] + d * math.sin(theta) * math.sin(theta)
        ax.plot([p1[0], fx], [p1[1], fy], color=INK, lw=0.8, ls=":", zorder=4)
        ax.plot([fx, p2[0]], [fy, p2[1]], color=GREEN, lw=3, zorder=5, alpha=0.8)
    ax.annotate("", xy=(13.0, 0.4 + 2 * d), xytext=(13.0, 0.4 + d),
                arrowprops=dict(arrowstyle="<|-|>", color=INK, lw=1, mutation_scale=8))
    ax.text(13.15, 0.4 + 1.5 * d, "d", fontsize=10, fontstyle="italic", va="center", color=INK)
    ax.text(3.45, 3.45, "θ", fontsize=10, color=INK)
    ax.text(0.3, 5.45, "X-rays (wavelength λ) bounce off layers of atoms", fontsize=8.5, color=INK)
    ax.text(10.75, 4.1, "the lower ray travels\n2d sin θ farther (green)", fontsize=8.2, color=GREEN,
            linespacing=1.25, va="center")
    ax.text(10.3, 5.45, "bright spot when nλ = 2d sin θ", ha="center", fontsize=8.8, color=RED,
            fontweight="bold")
    save(fig, "bragg")


ALL = []


if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL or [v for k, v in sorted(globals().items()) if k.startswith("fig_")]:
        if not only or f.__name__ in only:
            f()
