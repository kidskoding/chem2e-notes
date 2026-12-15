"""Draws every figure for the Chapter 15 notes as SVG (run: python3 make_figures.py)."""
import math
import random
import re
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib import font_manager
from matplotlib.patches import Circle, FancyArrowPatch, FancyBboxPatch, Rectangle

OUT = Path(__file__).resolve().parent

# Text stays as text and Typst sets it in New Computer Modern, so lay it out with that font's own metrics.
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
GREEN = "#008a17"
VIOLET = "#6a4ce2"
RED = "#ec4647"
SOFT_BLUE = "#eaf1f8"
SOFT_ORANGE = "#fdeee5"
SOFT_GREEN = "#e6f4ea"
SOFT_GRAY = "#f2f3f6"
AG = "#b8bcc6"
CL = "#3fbf4f"

SUB = dict(zip("₀₁₂₃₄₅₆₇₈₉₊₋ₐₛₚ", "0123456789+−asp"))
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
        (OUT / "_preview").mkdir(exist_ok=True)
        fig.savefig(OUT / "_preview" / f"{name}.png", bbox_inches=box, dpi=110, facecolor="white")
    plt.close(fig)


def canvas(w, h, xlim, ylim):
    fig, ax = plt.subplots(figsize=(w, h))
    ax.set_xlim(*xlim)
    ax.set_ylim(*ylim)
    ax.set_aspect("equal")
    ax.axis("off")
    return fig, ax


def arrow(ax, x0, y0, x1, y1, color=INK, lw=1.4, style="-|>", ms=12, ls="-", z=2, rad=0.0):
    ax.add_patch(FancyArrowPatch((x0, y0), (x1, y1), arrowstyle=style, mutation_scale=ms, color=color, lw=lw,
                                 linestyle=ls, zorder=z, connectionstyle=f"arc3,rad={rad}", shrinkA=0, shrinkB=0))


def rbox(ax, x, y, w, h, text, fc=SOFT_BLUE, ec=BLUE, fs=9, weight="normal", tc=INK, lw=1.1, pad=0.06, z=2):
    ax.add_patch(FancyBboxPatch((x - w / 2, y - h / 2), w, h, boxstyle=f"round,pad={pad},rounding_size=0.12",
                                facecolor=fc, edgecolor=ec, lw=lw, zorder=z))
    ax.text(x, y, text, ha="center", va="center", fontsize=fs, fontweight=weight, color=tc, zorder=z + 1,
            linespacing=1.25)


def ion(ax, label, x, y, color, r=0.30, text_color="white", fs=8):
    ax.add_patch(Circle((x, y), r, facecolor=color, edgecolor=INK, lw=0.8, zorder=3))
    ax.text(x, y, label, ha="center", va="center", fontsize=fs, color=text_color, zorder=4, fontweight="bold")


def plot_style(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.grid(color=GRID, lw=0.6)
    ax.set_axisbelow(True)


def sci(v):
    e = math.floor(math.log10(v))
    m = v / 10 ** e
    sup = "".join("⁰¹²³⁴⁵⁶⁷⁸⁹"[int(c)] if c.isdigit() else "⁻" for c in str(e))
    return f"{m:.1f} × 10{sup}"


# ---------------------------------------------------------------- 15.1

def fig_dissolution():
    """A saturated AgCl solution: the solid dissolves and the ions precipitate at the same rate."""
    fig, ax = canvas(6.4, 3.4, (0, 12.6), (-0.6, 6.4))
    x0, y0, w, h = 0.6, 0.0, 6.0, 5.6
    ax.add_patch(Rectangle((x0, y0), w, h * 0.82, facecolor="#e9f3fb", edgecolor="none", zorder=1))
    ax.plot([x0, x0, x0 + w, x0 + w], [y0 + h, y0, y0, y0 + h], color=INK, lw=1.6, zorder=5,
            solid_capstyle="round")
    r = 0.26
    for row in range(3):
        for col in range(7):
            x = 1.75 + col * 0.62 + (0.31 if row % 2 else 0)
            y = 0.4 + row * 0.55
            ag = (row + col) % 2 == 0
            ax.add_patch(Circle((x, y), r if ag else r + 0.04, facecolor=AG if ag else CL, edgecolor=INK,
                                lw=0.7, zorder=3))
    rng = random.Random(4)
    spots = [(1.3, 3.25), (2.2, 3.95), (3.2, 3.3), (4.2, 3.95), (5.1, 3.25), (5.95, 3.95), (1.2, 4.05), (3.25, 4.15)]
    for i, (x, y) in enumerate(spots):
        x += rng.uniform(-0.1, 0.1)
        ag = i % 2 == 0
        ion(ax, "+" if ag else "−", x, y, AG if ag else CL, r=0.24 if ag else 0.28,
            text_color=INK, fs=9)
    arrow(ax, 2.6, 2.0, 2.6, 2.9, color=BLUE, lw=1.6, ms=11, z=6)
    arrow(ax, 4.3, 2.9, 4.3, 2.0, color=ORANGE, lw=1.6, ms=11, z=6)
    ax.text(2.45, 2.45, "dissolving", ha="right", va="center", fontsize=8.6, color=BLUE, zorder=6)
    ax.text(4.45, 2.45, "precipitating", ha="left", va="center", fontsize=8.6, color=ORANGE, zorder=6)
    ax.text(x0 + w / 2, -0.38, "saturated AgCl solution", ha="center", va="top", fontsize=9)

    ion(ax, "", 7.7, 4.6, AG, r=0.22)
    ax.text(8.1, 4.6, "Ag⁺", va="center", fontsize=9)
    ion(ax, "", 7.7, 3.95, CL, r=0.26)
    ax.text(8.1, 3.95, "Cl⁻", va="center", fontsize=9)
    rbox(ax, 10.15, 2.15, 4.2, 2.3,
         "rate of dissolving\n= rate of precipitating\n\nthe amounts of solid and\nions stay the same",
         fc=SOFT_GRAY, ec=GRID, fs=8.8)
    save(fig, "dissolution")


def fig_q_vs_ksp():
    fig, ax = canvas(6.8, 2.5, (0, 14), (-1.4, 3.8))
    ax.add_patch(FancyBboxPatch((0.2, 0.2), 6.3, 2.9, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=SOFT_BLUE, edgecolor=BLUE, lw=1.1))
    ax.add_patch(FancyBboxPatch((7.5, 0.2), 6.3, 2.9, boxstyle="round,pad=0,rounding_size=0.25",
                                facecolor=SOFT_ORANGE, edgecolor=ORANGE, lw=1.1))
    ax.plot([7.0, 7.0], [-0.3, 3.5], color=GREEN, lw=2.2)
    ax.text(3.35, 2.55, "Q < Kₛₚ", ha="center", fontsize=11, color=BLUE, fontweight="bold")
    ax.text(3.35, 1.55, "unsaturated", ha="center", fontsize=9.4, color=INK)
    ax.text(3.35, 0.8, "more solid can dissolve", ha="center", fontsize=8.8, color=MUTED)
    ax.text(10.65, 2.55, "Q > Kₛₚ", ha="center", fontsize=11, color=ORANGE, fontweight="bold")
    ax.text(10.65, 1.55, "supersaturated", ha="center", fontsize=9.4, color=INK)
    ax.text(10.65, 0.8, "a precipitate forms", ha="center", fontsize=8.8, color=MUTED)
    ax.text(7.0, -0.65, "Q = Kₛₚ", ha="center", fontsize=10, color=GREEN, fontweight="bold")
    ax.text(7.0, -1.2, "saturated, at equilibrium", ha="center", fontsize=8.6, color=MUTED)
    arrow(ax, 4.4, -0.62, 5.85, -0.62, color=BLUE, lw=1.3, ms=10)
    arrow(ax, 9.6, -0.62, 8.15, -0.62, color=ORANGE, lw=1.3, ms=10)
    save(fig, "q-vs-ksp")


def fig_selective():
    fig, ax = plt.subplots(figsize=(6.6, 2.0))
    ax.set_xscale("log")
    ax.set_xlim(1e-10, 1e-7)
    ax.set_ylim(0, 1)
    ax.axvspan(1.6e-9, 5.0e-9, color=SOFT_BLUE, zorder=0)
    ax.axvspan(5.0e-9, 1e-7, color=SOFT_ORANGE, zorder=0)
    for v, c, t, ha in ((1.6e-9, BLUE, "AgCl starts to\nprecipitate", "right"),
                        (5.0e-9, ORANGE, "AgBr starts to\nprecipitate", "left")):
        ax.axvline(v, color=c, lw=1.8)
        ax.text(v, 1.04, t, ha=ha, va="bottom", fontsize=8.6, color=c, transform=ax.get_xaxis_transform(),
                linespacing=1.15)
        ax.text(v * 1.08, 0.08, sci(v) + " M", ha="left", va="bottom", fontsize=8, color=c)
    ax.text(4e-10, 0.5, "no solid yet", ha="center", va="center", fontsize=8.8, color=MUTED)
    ax.text(2.85e-9, 0.5, "AgCl\nonly", ha="center", va="center", fontsize=8.8, color=INK, linespacing=1.15)
    ax.text(2.2e-8, 0.5, "AgCl and AgBr", ha="center", va="center", fontsize=8.8, color=INK)
    ax.set_yticks([])
    for s in ("top", "right", "left"):
        ax.spines[s].set_visible(False)
    ax.set_xlabel("[Ag⁺] in the solution (M), rising as AgNO₃ is added", fontsize=9)
    ax.tick_params(labelsize=8.4)
    save(fig, "selective")


# ---------------------------------------------------------------- 15.2

def lone_pair(ax, x, y, ang, d=0.36, gap=0.09, color=INK, s=2.2):
    """Two dots at distance d from (x, y), in the direction ang (degrees)."""
    a = math.radians(ang)
    cx, cy = x + d * math.cos(a), y + d * math.sin(a)
    px, py = -math.sin(a) * gap, math.cos(a) * gap
    ax.plot([cx + px, cx - px], [cy + py, cy - py], "o", ms=s, color=color, zorder=4)


def bond(ax, x0, y0, x1, y1, color=INK, lw=1.4, trim=0.24):
    L = math.hypot(x1 - x0, y1 - y0)
    ux, uy = (x1 - x0) / L, (y1 - y0) / L
    ax.plot([x0 + ux * trim, x1 - ux * trim], [y0 + uy * trim, y1 - uy * trim], color=color, lw=lw,
            solid_capstyle="round", zorder=3)


def el(ax, s, x, y, color=INK, fs=12):
    ax.text(x, y, s, ha="center", va="center", fontsize=fs, color=color, zorder=5)


def fluorine(ax, bx, by, ang, L=1.0):
    a = math.radians(ang)
    fx, fy = bx + L * math.cos(a), by + L * math.sin(a)
    bond(ax, bx, by, fx, fy)
    el(ax, "F", fx, fy)
    for da in (0, 90, -90):
        lone_pair(ax, fx, fy, ang + da)


def nh3(ax, nx, ny, lp_ang, L=0.85, h_angs=(None,)):
    el(ax, "N", nx, ny)
    for a in h_angs:
        r = math.radians(a)
        hx, hy = nx + L * math.cos(r), ny + L * math.sin(r)
        bond(ax, nx, ny, hx, hy, trim=0.2)
        el(ax, "H", hx, hy)
    if lp_ang is not None:
        lone_pair(ax, nx, ny, lp_ang, color=BLUE, s=2.6)


def fig_lewis_adduct():
    fig, ax = canvas(6.8, 2.6, (0, 14.2), (-1.7, 2.9))
    bx, by = 1.6, 0.6
    el(ax, "B", bx, by)
    for a in (90, 210, 330):
        fluorine(ax, bx, by, a)
    ax.text(3.6, 0.6, "+", fontsize=15, ha="center", va="center")
    nx, ny = 5.3, 0.6
    nh3(ax, nx, ny, 180, h_angs=(70, 0, 290))
    ax.add_patch(FancyArrowPatch((nx - 0.45, ny + 0.2), (bx + 0.32, by + 0.2), connectionstyle="arc3,rad=0.45",
                                 arrowstyle="-|>", mutation_scale=11, color=BLUE, lw=1.3, zorder=6))
    ax.text(7.1, 0.6, "⟶", fontsize=16, ha="center", va="center")

    bx2, nx2 = 9.2, 10.9
    el(ax, "B", bx2, by)
    for a in (90, 180, 270):
        fluorine(ax, bx2, by, a, L=0.95)
    bond(ax, bx2, by, nx2, by, color=BLUE, lw=2.2)
    nh3(ax, nx2, by, None, h_angs=(90, 0, 270))

    ax.text(1.8, -1.35, "BF₃\nLewis acid\n(accepts the pair)", ha="center", va="center", fontsize=8.6,
            color=ORANGE, linespacing=1.2)
    ax.text(5.5, -1.35, "NH₃\nLewis base\n(donates the pair)", ha="center", va="center", fontsize=8.6,
            color=BLUE, linespacing=1.2)
    ax.text(10.05, -1.45, "F₃B−NH₃ adduct", ha="center", va="center", fontsize=8.6, color=INK)
    ax.text(10.15, 0.3, "new bond", ha="center", va="top", fontsize=8, color=BLUE)
    save(fig, "lewis-adduct")


def fig_complex_ion():
    fig, ax = canvas(6.8, 2.3, (0, 14.4), (-1.5, 2.6))
    y = 0.5
    nh3(ax, 1.0, y, 0, h_angs=(110, 180, 250))
    ax.text(2.25, y, "+", fontsize=14, ha="center", va="center")
    ax.add_patch(Circle((3.5, y), 0.42, facecolor=AG, edgecolor=INK, lw=0.9, zorder=3))
    ax.text(3.5, y, "Ag⁺", ha="center", va="center", fontsize=9.5, zorder=4)
    ax.text(4.75, y, "+", fontsize=14, ha="center", va="center")
    nh3(ax, 6.0, y, 180, h_angs=(70, 0, 290))
    ax.add_patch(FancyArrowPatch((1.45, y + 0.3), (3.12, y + 0.35), connectionstyle="arc3,rad=-0.4",
                                 arrowstyle="-|>", mutation_scale=10, color=BLUE, lw=1.2, zorder=6))
    ax.add_patch(FancyArrowPatch((5.55, y + 0.3), (3.88, y + 0.35), connectionstyle="arc3,rad=0.4",
                                 arrowstyle="-|>", mutation_scale=10, color=BLUE, lw=1.2, zorder=6))
    ax.text(7.75, y, "⇌", fontsize=17, ha="center", va="center")

    cx = 11.4
    ax.add_patch(Circle((cx, y), 0.42, facecolor=AG, edgecolor=INK, lw=0.9, zorder=3))
    ax.text(cx, y, "Ag", ha="center", va="center", fontsize=9.5, zorder=4)
    for side in (-1, 1):
        nx = cx + side * 1.45
        bond(ax, nx, y, cx, y, color=BLUE, lw=2.0, trim=0.0)
        ax.add_patch(Circle((cx, y), 0.42, facecolor=AG, edgecolor=INK, lw=0.9, zorder=3))
        hs = (110, 180, 250) if side < 0 else (70, 0, 290)
        el(ax, "N", nx, y)
        ax.add_patch(Circle((nx, y), 0.22, facecolor="white", edgecolor="none", zorder=4))
        el(ax, "N", nx, y)
        for a in hs:
            r = math.radians(a)
            hx, hy = nx + 0.85 * math.cos(r), y + 0.85 * math.sin(r)
            bond(ax, nx, y, hx, hy, trim=0.2)
            el(ax, "H", hx, hy)
    ax.text(cx + 2.98, y + 1.05, "+", fontsize=12, ha="center", va="center", fontweight="bold")
    ax.plot([cx - 2.55, cx - 2.7, cx - 2.7, cx - 2.55], [y + 1.05, y + 1.05, y - 1.05, y - 1.05], color=INK, lw=1.1)
    ax.plot([cx + 2.55, cx + 2.7, cx + 2.7, cx + 2.55], [y + 1.05, y + 1.05, y - 1.05, y - 1.05], color=INK, lw=1.1)

    ax.text(3.5, -1.15, "central metal ion\n(Lewis acid)", ha="center", va="center", fontsize=8.6,
            color=MUTED, linespacing=1.2)
    ax.text(1.0, -1.15, "ligand\n(Lewis base)", ha="center", va="center", fontsize=8.6, color=BLUE,
            linespacing=1.2)
    ax.text(6.0, -1.15, "ligand\n(Lewis base)", ha="center", va="center", fontsize=8.6, color=BLUE,
            linespacing=1.2)
    ax.text(cx, -1.15, "complex ion [Ag(NH₃)₂]⁺", ha="center", va="center", fontsize=8.6, color=INK)
    save(fig, "complex-ion")


# ---------------------------------------------------------------- 15.3

def fig_coupled():
    fig, ax = canvas(6.6, 3.5, (0, 13.4), (-0.4, 6.8))
    rows = [
        (5.9, "CaCO₃(s)  ⇌  Ca²⁺(aq)  +  CO₃²⁻(aq)", "Kₛₚ = 8.7 × 10⁻⁹", SOFT_GRAY, GRID),
        (3.7, "CO₃²⁻(aq)  +  H₃O⁺(aq)  ⇌  HCO₃⁻(aq)  +  H₂O(l)", "1/Kₐ₂ = 2.1 × 10¹⁰", SOFT_BLUE, BLUE),
        (1.5, "HCO₃⁻(aq)  +  H₃O⁺(aq)  ⇌  H₂CO₃(aq)  +  H₂O(l)", "1/Kₐ₁ = 2.3 × 10⁶", SOFT_BLUE, BLUE),
    ]
    for y, eq, k, fc, ec in rows:
        rbox(ax, 4.8, y, 9.0, 1.05, eq, fc=fc, ec=ec, fs=9.4)
        ax.text(10.15, y, k, ha="left", va="center", fontsize=8.8, color=MUTED)
    arrow(ax, 6.55, 5.3, 2.0, 4.3, color=ORANGE, lw=1.4, ms=11, rad=0.0)
    arrow(ax, 6.7, 3.1, 2.0, 2.1, color=ORANGE, lw=1.4, ms=11, rad=0.0)
    ax.text(6.9, 4.75, "the CO₃²⁻ made above gets used up here", fontsize=8.4, color=ORANGE, va="center")
    ax.text(6.9, 2.55, "and so does the HCO₃⁻", fontsize=8.4, color=ORANGE, va="center")
    ax.text(4.8, 0.3, "H₂CO₃ falls apart into CO₂(g) + H₂O(l), and the CO₂ bubbles away",
            ha="center", va="center", fontsize=8.6, color=MUTED)
    save(fig, "coupled")


def fig_amphoteric():
    ksp, kf = 2e-32, 1.1e33
    ph = np.linspace(3.5, 13, 400)
    oh = 10 ** (ph - 14)
    al3 = ksp / oh ** 3
    alum = ksp * kf * oh
    total = al3 + alum
    fig, ax = plt.subplots(figsize=(6.0, 3.2))
    ax.set_yscale("log")
    ax.set_ylim(1e-8, 1)
    ax.set_xlim(3.5, 13)
    ax.plot(ph, al3, color=ORANGE, lw=1.3, ls="--")
    ax.plot(ph, alum, color=BLUE, lw=1.3, ls="--")
    ax.plot(ph, total, color=INK, lw=2.2)
    i = int(np.argmin(total))
    ax.plot(ph[i], total[i], "o", color=GREEN, ms=6, zorder=5)
    ax.annotate(f"least soluble near pH {ph[i]:.0f}", (ph[i], total[i]), xytext=(ph[i] + 0.5, 2.5e-8),
                fontsize=8.6, color=GREEN, va="center")
    ax.text(4.6, 3e-2, "dissolves as Al³⁺\nin acid", fontsize=8.6, color=ORANGE, ha="left", va="center",
            linespacing=1.2)
    ax.text(9.6, 4e-7, "dissolves as Al(OH)₄⁻\nin base", fontsize=8.6, color=BLUE, ha="left", va="center",
            linespacing=1.2)
    plot_style(ax)
    ax.set_xlabel("pH", fontsize=9)
    ax.set_ylabel("molar solubility of Al(OH)₃ (M)", fontsize=9)
    ax.tick_params(labelsize=8.4)
    save(fig, "amphoteric")


if __name__ == "__main__":
    fig_dissolution()
    fig_q_vs_ksp()
    fig_selective()
    fig_lewis_adduct()
    fig_complex_ion()
    fig_coupled()
    fig_amphoteric()
