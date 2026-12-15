"""Draws every figure for the Chapter 6 notes as SVG (run: python3 make_figures.py)."""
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


# ---------------------------------------------------------------- shared helpers for this chapter

SYMBOLS = ("H He Li Be B C N O F Ne Na Mg Al Si P S Cl Ar K Ca Sc Ti V Cr Mn Fe Co Ni Cu Zn Ga Ge As Se Br Kr "
           "Rb Sr Y Zr Nb Mo Tc Ru Rh Pd Ag Cd In Sn Sb Te I Xe Cs Ba La Ce Pr Nd Pm Sm Eu Gd Tb Dy Ho Er Tm Yb Lu "
           "Hf Ta W Re Os Ir Pt Au Hg Tl Pb Bi Po At Rn Fr Ra Ac Th Pa U Np Pu Am Cm Bk Cf Es Fm Md No Lr "
           "Rf Db Sg Bh Hs Mt Ds Rg Cn Nh Fl Mc Lv Ts Og").split()


def ptable_pos(z):
    """(row, column) of element z in an 18-column table; the f block goes in rows 8 and 9 under the table."""
    if 57 <= z <= 71:
        return 8.4, 3 + (z - 57)
    if 89 <= z <= 103:
        return 9.4, 3 + (z - 89)
    starts = [(1, 1), (3, 2), (11, 3), (19, 4), (37, 5), (55, 6), (87, 7)]
    period = max(p for s, p in starts if z >= s)
    first = dict((p, s) for s, p in starts)[period]
    k = z - first
    if period == 1:
        return 1, 1 if z == 1 else 18
    if period in (2, 3):
        return period, k + 1 if k < 2 else k + 11
    if k < 2:
        return period, k + 1
    if period >= 6:
        k = k - 14 if k > 2 else k
    return period, k + 1


def block_of(z):
    if 57 <= z <= 71 or 89 <= z <= 103:
        return "f"
    row, col = ptable_pos(z)
    if z == 2 or col <= 2:
        return "s"
    if col >= 13:
        return "p"
    return "d"


def wl_rgb(nm):
    """Approximate color of a wavelength of visible light (Bruton's piecewise fit)."""
    if nm < 380 or nm > 750:
        return (0, 0, 0)
    if nm < 440:
        r, g, b = -(nm - 440) / 60, 0.0, 1.0
    elif nm < 490:
        r, g, b = 0.0, (nm - 440) / 50, 1.0
    elif nm < 510:
        r, g, b = 0.0, 1.0, -(nm - 510) / 20
    elif nm < 580:
        r, g, b = (nm - 510) / 70, 1.0, 0.0
    elif nm < 645:
        r, g, b = 1.0, -(nm - 645) / 65, 0.0
    else:
        r, g, b = 1.0, 0.0, 0.0
    f = 0.3 + 0.7 * (nm - 380) / 40 if nm < 420 else 0.3 + 0.7 * (750 - nm) / 50 if nm > 700 else 1.0
    return tuple((c * f) ** 0.8 for c in (r, g, b))


def rainbow(ax, x0, x1, y0, y1, lo=380, hi=750, n=150):
    for k in range(n):
        nm = lo + (hi - lo) * (k + 0.5) / n
        xa = x0 + (x1 - x0) * k / n
        ax.add_patch(Rectangle((xa, y0), (x1 - x0) / n * 1.06, y1 - y0, facecolor=wl_rgb(nm), edgecolor="none", zorder=1))


def wavy(ax, x0, y0, x1, y1, color=RED, waves=4, amp=0.12, lw=1.5, head=True, z=3):
    import numpy as np
    L = math.hypot(x1 - x0, y1 - y0)
    ux, uy = (x1 - x0) / L, (y1 - y0) / L
    t = np.linspace(0, L * 0.86, 200)
    w = amp * np.sin(2 * np.pi * waves * t / (L * 0.86))
    xs = x0 + ux * t - uy * w
    ys = y0 + uy * t + ux * w
    ax.plot(xs, ys, color=color, lw=lw, zorder=z, solid_capstyle="round")
    if head:
        arrow(ax, xs[-1], ys[-1], x1, y1, color=color, lw=lw, ms=11, z=z)


def sublabel(ax, x, y, main, sub, fs=11, color=INK, ha="center", weight="normal"):
    """'p' with a small subscript 'x' (the book font has no letter subscripts as Unicode glyphs)."""
    t = ax.text(x, y, main, ha="right" if ha == "center" else ha, va="baseline", fontsize=fs, color=color,
                fontweight=weight)
    ax.text(x, y - fs * 0.012, sub, ha="left", va="baseline", fontsize=fs * 0.68, color=color, fontweight=weight)
    return t


def hund(k, m):
    """Electrons per box when k electrons go into m boxes (singles first, then pairs)."""
    return [2 if i < k - m else 1 if i < k else 0 for i in range(m)]


def e_arrow(ax, x, y, up, h, color=INK, lw=1.3):
    a, b = (y - h * 0.36, y + h * 0.36) if up else (y + h * 0.36, y - h * 0.36)
    ax.add_patch(FancyArrowPatch((x, a), (x, b), arrowstyle="-|>", mutation_scale=8, color=color, lw=lw,
                                 shrinkA=0, shrinkB=0, zorder=5))


def orb_row(ax, x, y, fills, label=None, w=1.0, colors=None, fc="white", ec=INK, fs=9.5, lw=1.0):
    """A row of orbital boxes starting at x (left edge); fills is electrons per box."""
    for i, n in enumerate(fills):
        bx = x + i * w
        ax.add_patch(Rectangle((bx, y - w / 2), w, w, facecolor=fc, edgecolor=ec, lw=lw, zorder=2))
        col = (colors[i] if colors else INK)
        if n == 1:
            e_arrow(ax, bx + w / 2, y, True, w, col)
        elif n == 2:
            e_arrow(ax, bx + w * 0.33, y, True, w, col)
            e_arrow(ax, bx + w * 0.67, y, False, w, col)
    if label:
        ax.text(x + len(fills) * w / 2, y - w / 2 - 0.12, label, ha="center", va="top", fontsize=fs, color=MUTED)
    return x + len(fills) * w


# ---------------------------------------------------------------- 6.1

def fig_wave():
    import numpy as np
    fig, axs = plt.subplots(2, 1, figsize=(6.4, 3.5))
    x = np.linspace(0, 10, 900)
    rows = ((axs[0], 4.0, RED, "long wavelength, low frequency, low energy"),
            (axs[1], 1.6, VIOLET, "short wavelength, high frequency, high energy"))
    for i, (ax, lam, col, title) in enumerate(rows):
        ax.plot([0, 10], [0, 0], color=GRID, lw=1, ls="--", zorder=1)
        ax.plot(x, np.sin(2 * np.pi * x / lam), color=col, lw=2.2, zorder=3)
        c1 = lam / 4 + (lam if i else 0)
        c2 = c1 + lam
        ax.plot([c1, c1], [1, 1.25], color=MUTED, lw=0.8)
        ax.plot([c2, c2], [1, 1.25], color=MUTED, lw=0.8)
        arrow(ax, c1, 1.35, c2, 1.35, color=INK, lw=1.0, style="<|-|>", ms=9)
        ax.text((c1 + c2) / 2, 1.5, "one wavelength, λ", ha="center", va="bottom", fontsize=9)
        if i == 0:
            arrow(ax, 7.0, 0, 7.0, 1.0, color=BLUE, lw=1.0, style="<|-|>", ms=9)
            ax.text(7.18, 0.5, "amplitude", ha="left", va="center", fontsize=9, color=BLUE)
        ax.text(10.15, 2.35, title, ha="right", va="center", fontsize=9, color=col, fontstyle="italic")
        ax.set_xlim(-0.1, 10.2)
        ax.set_ylim(-1.15, 2.6)
        ax.axis("off")
    fig.subplots_adjust(hspace=0.15)
    save(fig, "wave")


SPECTRUM = [("gamma rays", -14, -11, "#c9b6f2"), ("X-rays", -11, -8, "#b6c8f2"), ("UV", -8, -6.4, "#b6e0f2"),
            ("visible", -6.4, -6.15, None), ("infrared", -6.15, -3, "#f8c9b0"), ("microwaves", -3, -0.5, "#f6dc9c"),
            ("radio", -0.5, 3, "#d4ecc4")]


def fig_spectrum():
    fig, ax = canvas(7.0, 3.3, (-14.6, 3.3), (-4.3, 4.0))
    y0, y1 = 0.0, 1.2
    for name, a, b, col in SPECTRUM:
        if col is None:
            rainbow(ax, a, b, y0, y1)
            continue
        ax.add_patch(Rectangle((a, y0), b - a, y1 - y0, facecolor=col, edgecolor="white", lw=1.2, zorder=1))
        ax.text((a + b) / 2, (y0 + y1) / 2, name, ha="center", va="center", fontsize=9)
    ax.add_patch(Rectangle((-14, y0), 17, y1 - y0, fill=False, edgecolor=MUTED, lw=0.8, zorder=2))
    for e in range(-14, 4, 2):
        ax.plot([e, e], [y0, y0 - 0.15], color=INK, lw=0.8)
        lab = "10" + "".join("⁻⁰¹²³⁴⁵⁶⁷⁸⁹"[0 if c == "-" else int(c) + 1] for c in str(e))
        ax.text(e, y0 - 0.3, lab, ha="center", va="top", fontsize=8.5, color=MUTED)
    ax.text(-14.0, y0 - 0.95, "wavelength (m)", ha="left", va="top", fontsize=9, color=MUTED)
    arrow(ax, -8.8, 2.05, 1.0, 2.05, color=RED, lw=1.3, ms=12)
    ax.text(-3.9, 2.25, "wavelength gets longer", ha="center", va="bottom", fontsize=9, color=RED)
    arrow(ax, 1.0, 3.05, -8.8, 3.05, color=VIOLET, lw=1.3, ms=12)
    ax.text(-3.9, 3.25, "frequency and energy get higher", ha="center", va="bottom", fontsize=9, color=VIOLET)
    ax.text(-6.27, 1.45, "visible", ha="center", va="bottom", fontsize=8.5)
    # The visible slice blown up underneath.
    zx0, zx1, zy0, zy1 = -10.0, -2.4, -3.3, -2.35
    rainbow(ax, zx0, zx1, zy0, zy1, lo=400, hi=700)
    ax.add_patch(Rectangle((zx0, zy0), zx1 - zx0, zy1 - zy0, fill=False, edgecolor=MUTED, lw=0.6, zorder=2))
    ax.plot([-6.4, zx0], [y0, zy1], color=MUTED, lw=0.6, ls=":")
    ax.plot([-6.15, zx1], [y0, zy1], color=MUTED, lw=0.6, ls=":")
    for nm in (400, 500, 600, 700):
        xx = zx0 + (zx1 - zx0) * (nm - 400) / 300
        ax.text(xx, zy0 - 0.12, f"{nm} nm", ha="center", va="top", fontsize=8.5, color=MUTED)
    ax.text(zx1 + 0.3, (zy0 + zy1) / 2, "the visible part,\n400–700 nm", ha="left", va="center", fontsize=9)
    save(fig, "spectrum")


def fig_blackbody():
    import numpy as np
    h, c, k = 6.626e-34, 2.998e8, 1.381e-23
    lam = np.linspace(100e-9, 3000e-9, 600)
    fig, ax = plt.subplots(figsize=(6.0, 3.3))
    curves = [(6000, BLUE), (5000, AQUA), (4000, ORANGE), (3000, RED)]
    top = None
    for T, col in curves:
        B = 2 * h * c ** 2 / lam ** 5 / (np.exp(h * c / (lam * k * T)) - 1)
        top = top or B.max()
        ax.plot(lam * 1e9, B / top, color=col, lw=2, label=f"{T} K")
        lm = 2.898e-3 / T
        Bm = 2 * h * c ** 2 / lm ** 5 / (math.exp(h * c / (lm * k * T)) - 1)
        ax.plot([lm * 1e9], [Bm / top], "o", ms=5, color=col, mec="white", mew=1, zorder=5)
    ymax = 1.18
    for kk in range(60):
        nm = 400 + 300 * kk / 60
        ax.axvspan(nm, nm + 5.2, ymin=0, ymax=1, color=wl_rgb(nm), alpha=0.16, lw=0)
    ax.text(550, 1.1, "visible", ha="center", va="center", fontsize=8.5, color=MUTED)
    ax.set_xlim(100, 3000)
    ax.set_ylim(0, ymax)
    ax.set_yticks([])
    ax.set_xlabel("wavelength (nm)", fontsize=9)
    ax.set_ylabel("intensity of light given off", fontsize=9)
    ax.legend(frameon=False, fontsize=8.5, loc="upper right")
    ax.text(1250, 0.62, "hotter → brighter, and the peak\nmoves to shorter wavelengths", fontsize=8.5, color=MUTED)
    plot_style(ax)
    ax.grid(False)
    save(fig, "blackbody")


def fig_photoelectric():
    import numpy as np
    fig = plt.figure(figsize=(7.0, 2.9))
    a1 = fig.add_axes([0.0, 0.05, 0.42, 0.9])
    a1.set_xlim(0, 7.4)
    a1.set_ylim(-0.1, 5.4)
    a1.set_aspect("equal")
    a1.axis("off")
    a1.add_patch(Rectangle((0.3, 0.5), 6.8, 0.8, facecolor="#c9ccd4", edgecolor=INK, lw=1, zorder=2))
    a1.text(3.7, 0.9, "metal surface", ha="center", va="center", fontsize=9)
    wavy(a1, 0.5, 4.6, 1.8, 1.4, color=RED, waves=3.5, amp=0.14)
    wavy(a1, 1.4, 4.9, 2.7, 1.4, color=RED, waves=3.5, amp=0.14)
    a1.text(0.4, 5.05, "red light", ha="left", va="bottom", fontsize=9, color=RED)
    a1.text(0.35, 0.25, "red light: no electrons come out", ha="left", va="center", fontsize=8.5, color=MUTED,
            fontstyle="italic")
    wavy(a1, 3.8, 4.6, 4.9, 1.4, color=VIOLET, waves=6, amp=0.12)
    a1.text(3.5, 5.05, "violet light", ha="left", va="bottom", fontsize=9, color=VIOLET)
    a1.add_patch(Circle((5.25, 1.62), 0.17, facecolor=BLUE, edgecolor=INK, lw=0.7, zorder=4))
    a1.text(5.25, 1.62, "−", ha="center", va="center", fontsize=8, color="white", zorder=5)
    arrow(a1, 5.45, 1.82, 6.6, 3.6, color=BLUE, lw=1.3, ms=11)
    a1.text(6.75, 3.75, "electron\nkicked out", ha="center", va="bottom", fontsize=8.5, color=BLUE)
    a2 = fig.add_axes([0.53, 0.17, 0.45, 0.78])
    h = 6.626e-34
    nu0 = 5.0
    nus = np.linspace(0, 12, 200)
    ke = np.where(nus > nu0, h * (nus - nu0) * 1e14 * 1e19, 0)
    a2.plot(nus, ke, color=VIOLET, lw=2.2)
    a2.plot([nu0], [0], "o", ms=6, color=ORANGE, mec="white", mew=1.2, zorder=5)
    a2.annotate("threshold\nfrequency ν₀", xy=(nu0, 0), xytext=(1.0, 1.6), fontsize=8.5, color=ORANGE,
                arrowprops=dict(arrowstyle="-|>", color=ORANGE, lw=1))
    a2.text(8.9, 2.0, "slope = h", fontsize=8.5, color=VIOLET, rotation=0)
    ex = 7.495
    a2.plot([ex], [h * (ex - nu0) * 1e33], "o", ms=5, color=INK, mec="white", mew=1, zorder=5)
    a2.annotate("400 nm example", xy=(ex, h * (ex - nu0) * 1e33), xytext=(6.4, 3.2), fontsize=8.5,
                arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.7))
    a2.set_xlim(0, 12)
    a2.set_ylim(0, 5.0)
    a2.set_xlabel("frequency of the light (10¹⁴ Hz)", fontsize=9)
    a2.set_ylabel("kinetic energy of the\nelectron (10⁻¹⁹ J)", fontsize=9)
    plot_style(a2)
    save(fig, "photoelectric")


H_LINES = [(410.2, "410"), (434.1, "434"), (486.1, "486"), (656.3, "656")]


def fig_line_spectra():
    fig, ax = canvas(6.8, 2.2, (300, 790), (-0.75, 2.35))
    rainbow(ax, 380, 750, 1.35, 2.05)
    ax.add_patch(Rectangle((380, 1.35), 370, 0.7, fill=False, edgecolor=MUTED, lw=0.6, zorder=2))
    ax.add_patch(Rectangle((380, 0.15), 370, 0.7, facecolor="#111318", edgecolor=MUTED, lw=0.6, zorder=1))
    for nm, lab in H_LINES:
        ax.plot([nm, nm], [0.15, 0.85], color=wl_rgb(nm), lw=3.2, zorder=3)
        ax.text(nm + {"410": -3, "434": 3}.get(lab, 0), 0.05, lab, ha={"410": "right", "434": "left"}.get(lab, "center"),
                va="top", fontsize=8.5, color=INK)
    ax.text(372, 1.7, "white light\n(continuous)", ha="right", va="center", fontsize=9)
    ax.text(372, 0.5, "hydrogen gas\n(line spectrum)", ha="right", va="center", fontsize=9)
    ax.text(565, -0.42, "wavelength (nm)", ha="center", va="top", fontsize=9, color=MUTED)
    ax.set_aspect("auto")
    save(fig, "line-spectra")


# ---------------------------------------------------------------- 6.2

def bohr_atom(ax, cx, cy, n_max=4, r0=0.95):
    for n in range(1, n_max + 1):
        ax.add_patch(Circle((cx, cy), r0 * n, fill=False, edgecolor=GRID if n > 3 else MUTED, lw=1.0, ls="-", zorder=1))
        ax.text(cx, cy - r0 * n, f"n = {n}", ha="center", va="center", fontsize=7.5, color=MUTED, zorder=2,
                bbox=dict(boxstyle="square,pad=0.08", fc="white", ec="none"))
    ax.add_patch(Circle((cx, cy), 0.28, facecolor=RED, edgecolor=INK, lw=0.8, zorder=3))
    ax.text(cx, cy, "+", ha="center", va="center", fontsize=9, color="white", zorder=4, fontweight="bold")


def fig_bohr():
    fig, ax = canvas(6.6, 3.2, (0, 21), (-5.0, 5.2))
    r0 = 0.95
    for cx, title, emit in ((4.6, "absorption", False), (15.6, "emission", True)):
        bohr_atom(ax, cx, 0, r0=r0)
        th = math.radians(55)
        p2 = (cx + 2 * r0 * math.cos(th), 2 * r0 * math.sin(th))
        p3 = (cx + 3 * r0 * math.cos(th), 3 * r0 * math.sin(th))
        start, end = (p3, p2) if emit else (p2, p3)
        ax.add_patch(Circle(start, 0.16, facecolor="white", edgecolor=BLUE, lw=1, ls="--", zorder=3))
        ax.add_patch(Circle(end, 0.16, facecolor=BLUE, edgecolor=INK, lw=0.7, zorder=4))
        arrow(ax, start[0], start[1], end[0], end[1], color=BLUE, lw=1.2, ms=10, rad=0.0)
        if emit:
            wavy(ax, p2[0] + 0.5, p2[1] + 0.1, cx + 5.2, 4.3, color=RED, waves=4, amp=0.16)
            ax.text(cx + 5.3, 4.6, "photon out\n656 nm", ha="center", va="bottom", fontsize=8.5, color=RED)
        else:
            wavy(ax, cx - 5.2, 4.3, p2[0] - 0.35, p2[1] + 0.3, color=RED, waves=4, amp=0.16)
            ax.text(cx - 5.2, 4.6, "photon in\n656 nm", ha="center", va="bottom", fontsize=8.5, color=RED)
        ax.text(cx, -4.6, title + (": n = 3 → n = 2" if emit else ": n = 2 → n = 3"), ha="center", va="center",
                fontsize=9.5, fontweight="bold")
    save(fig, "bohr")


def fig_h_levels():
    RH = 21.79
    fig, ax = canvas(6.8, 4.6, (-1.6, 14.4), (-5.6, 0.55))
    ys = {n: -4.67 / n for n in range(1, 7)}
    ys[99] = 0.0
    for n, y in ys.items():
        ax.plot([0, 10.6], [y, y], color=INK if n < 99 else MUTED, lw=1.2 if n < 99 else 0.9,
                ls="-" if n < 99 else "--", zorder=1)
        if n <= 5 or n == 99:
            e = 0 if n == 99 else -RH / n ** 2
            name = "n = ∞" if n == 99 else f"n = {n}"
            val = "0" if n == 99 else f"{e:.2f}".replace("-", "−")
            ax.text(10.8, y, f"{name}", ha="left", va="center", fontsize=8.5)
            ax.text(12.1, y, val, ha="left", va="center", fontsize=8.5, color=MUTED)
    ax.text(12.1, 0.42, "E (10⁻¹⁹ J)", ha="left", va="bottom", fontsize=8.5, color=MUTED)
    groups = [(1, [2, 3, 4, 5], 0.6, VIOLET, "Lyman (UV)"), (2, [3, 4, 5, 6], 4.0, None, "Balmer (visible)"),
              (3, [4, 5, 6], 7.9, "#8b1a1a", "Paschen (IR)")]
    vis = {3: 656.3, 4: 486.1, 5: 434.1, 6: 410.2}
    for nf, starts, x0, col, name in groups:
        for i, ni in enumerate(starts):
            c = col or wl_rgb(vis[ni])
            arrow(ax, x0 + i * 0.6, ys[ni], x0 + i * 0.6, ys[nf], color=c, lw=1.6, ms=9)
        mid = x0 + (len(starts) - 1) * 0.3
        ax.text(mid, ys[nf] - 0.18, name, ha="center", va="top", fontsize=8.5, color=col or INK)
    arrow(ax, -1.0, -4.9, -1.0, 0.1, color=MUTED, lw=1.0, ms=10)
    ax.text(-1.25, -2.4, "energy", ha="center", va="center", fontsize=9, color=MUTED, rotation=90)
    ax.set_aspect("auto")
    save(fig, "h-levels")


# ---------------------------------------------------------------- 6.3

def fig_standing():
    import numpy as np
    fig, ax = canvas(7.0, 3.0, (0, 23), (-0.6, 9.4))
    xs = np.linspace(0, 8, 300)
    for i, n in enumerate((1, 2, 3)):
        y0 = 7.6 - i * 3.0
        env = 0.9 * np.sin(n * np.pi * xs / 8)
        ax.fill_between(xs + 0.6, y0 - env, y0 + env, color=SOFT_BLUE, zorder=1)
        ax.plot(xs + 0.6, y0 + env, color=BLUE, lw=1.8, zorder=2)
        ax.plot(xs + 0.6, y0 - env, color=BLUE, lw=1.2, ls="--", zorder=2)
        for k in range(n + 1):
            ax.plot([0.6 + 8 * k / n], [y0], "o", ms=5, color=ORANGE, mec="white", mew=1, zorder=4)
        ax.text(9.0, y0, f"n = {n}", ha="left", va="center", fontsize=9)
    ax.plot([0.6, 0.6], [0.2, 8.9], color=INK, lw=2)
    ax.plot([8.6, 8.6], [0.2, 8.9], color=INK, lw=2)
    ax.text(4.6, -0.35, "a string pinned at both ends (orange dots are nodes)", ha="center", va="center", fontsize=8.5,
            color=MUTED)
    th = np.linspace(0, 2 * np.pi, 600)
    for cx, k, ok in ((14.0, 4, True), (19.8, 4.5, False)):
        cy = 4.6
        ax.add_patch(Circle((cx, cy), 2.0, fill=False, edgecolor=GRID, lw=1, ls="--"))
        r = 2.0 + 0.32 * np.sin(k * th)
        ax.plot(cx + r * np.cos(th), cy + r * np.sin(th), color=GREEN if ok else RED, lw=1.8)
        label = "4 whole waves:\nallowed" if ok else "4½ waves:\nnot allowed"
        ax.text(cx, cy - 3.0, label, ha="center", va="top", fontsize=8.5, color=GREEN if ok else RED)
        if not ok:
            ax.plot([cx + 2.0 - 0.45, cx + 2.0 + 0.45], [cy - 0.45, cy + 0.45], color=RED, lw=1.5)
            ax.plot([cx + 2.0 - 0.45, cx + 2.0 + 0.45], [cy + 0.45, cy - 0.45], color=RED, lw=1.5)
    ax.text(16.9, 8.9, "an electron wave wrapped around a nucleus", ha="center", va="center", fontsize=8.5,
            color=MUTED)
    save(fig, "standing")


def radial_R(kind, r):
    import numpy as np
    if kind == "1s":
        return 2 * np.exp(-r)
    if kind == "2s":
        return (1 / (2 * math.sqrt(2))) * (2 - r) * np.exp(-r / 2)
    return (2 / (81 * math.sqrt(3))) * (27 - 18 * r + 2 * r * r) * np.exp(-r / 3)


def fig_radial():
    import numpy as np
    a0 = 52.9
    fig = plt.figure(figsize=(6.6, 4.6))
    kinds = [("1s", BLUE, []), ("2s", ORANGE, [2.0]), ("3s", VIOLET, [(18 - math.sqrt(108)) / 4, (18 + math.sqrt(108)) / 4])]
    r = np.linspace(0, 26, 1200)
    for i, (k, col, nodes) in enumerate(kinds):
        bottom = 0.70 - i * 0.30
        ax = fig.add_axes([0.10, bottom, 0.60, 0.25])
        P = 4 * np.pi * r ** 2 * radial_R(k, r) ** 2 / (4 * np.pi)
        ax.fill_between(r * a0, 0, P, color=col, alpha=0.15)
        ax.plot(r * a0, P, color=col, lw=2)
        for nd in nodes:
            ax.plot([nd * a0], [0], "o", ms=5, color=INK, mec="white", mew=1, zorder=5)
            ax.annotate("node", xy=(nd * a0, 0), xytext=(nd * a0 + 25, P.max() * 0.55), fontsize=8, color=MUTED,
                        arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.6))
        ax.text(1330, P.max() * 0.75, k, ha="right", va="center", fontsize=12, color=col, fontweight="bold")
        ax.set_xlim(0, 1375)
        ax.set_ylim(0, P.max() * 1.15)
        ax.set_yticks([])
        if i < 2:
            ax.set_xticklabels([])
        else:
            ax.set_xlabel("distance from the nucleus (pm)", fontsize=9)
        ax.tick_params(labelsize=8.5)
        plot_style(ax)
        ax.grid(False)
        img = fig.add_axes([0.74, bottom - 0.005, 0.26 * 4.6 / 6.6 * 0.98, 0.26])
        g = np.linspace(-20, 20, 301)
        X, Y = np.meshgrid(g, g)
        R = np.sqrt(X ** 2 + Y ** 2)
        dens = radial_R(k, R) ** 2
        dens = (dens / dens.max()) ** 0.28
        img.imshow(dens, cmap="Blues", extent=(-20, 20, -20, 20), origin="lower", interpolation="bilinear")
        img.set_xticks([])
        img.set_yticks([])
        for s in img.spines.values():
            s.set_color(GRID)
    fig.text(0.035, 0.40, "how likely the electron is to be at that distance", rotation=90, ha="center",
             va="center", fontsize=9)
    fig.text(0.86, 0.98, "slice through the atom\n(same scale for all three)", ha="center", va="top", fontsize=8.5,
             color=MUTED)
    save(fig, "radial")


def lobes(ax, cx, cy, f, scale, axis_angle=0.0, pos=BLUE, neg=ORANGE):
    """Fill the polar curve r = |f(theta)| as lobes colored by the sign of f (the orbital's phase)."""
    import numpy as np
    th = np.linspace(0, 2 * np.pi, 721)
    v = np.array([f(t) for t in th])
    seg, segs = [0], []
    for i in range(1, len(th)):
        if np.sign(v[i]) != np.sign(v[i - 1]) and v[i] != 0:
            segs.append(seg)
            seg = []
        seg.append(i)
    segs.append(seg)
    if len(segs) > 1 and np.sign(v[segs[0][0]]) == np.sign(v[segs[-1][-1]]):
        segs[0] = segs[-1] + segs[0]
        segs.pop()
    for s in segs:
        rr = np.abs(v[s]) * scale
        a = th[s] + axis_angle
        xs = np.concatenate([[cx], cx + rr * np.cos(a), [cx]])
        ys = np.concatenate([[cy], cy + rr * np.sin(a), [cy]])
        col = pos if np.mean(v[s]) > 0 else neg
        ax.add_patch(Polygon(np.column_stack([xs, ys]), closed=True, facecolor=col, alpha=0.55, edgecolor=col,
                             lw=1.0, zorder=3))


def axes_cross(ax, cx, cy, h, v, L=1.25):
    ax.plot([cx - L, cx + L], [cy, cy], color=MUTED, lw=0.7, zorder=1)
    ax.plot([cx, cx], [cy - L, cy + L], color=MUTED, lw=0.7, zorder=1)
    ax.text(cx + L + 0.06, cy, h, ha="left", va="center", fontsize=8, color=MUTED, fontstyle="italic")
    ax.text(cx, cy + L + 0.06, v, ha="center", va="bottom", fontsize=8, color=MUTED, fontstyle="italic")


def fig_orbitals():
    import numpy as np
    fig, ax = canvas(7.0, 3.6, (0, 16.5), (-0.3, 8.3))
    row1 = [("s", "", "x", "y", lambda t: 0.75),
            ("p", "x", "x", "y", lambda t: math.cos(t)),
            ("p", "y", "x", "y", lambda t: math.sin(t)),
            ("p", "z", "x", "z", lambda t: math.sin(t))]
    row2 = [("d", "xy", "x", "y", lambda t: math.sin(2 * t)),
            ("d", "xz", "x", "z", lambda t: math.sin(2 * t)),
            ("d", "yz", "y", "z", lambda t: math.sin(2 * t)),
            ("d", "x²−y²", "x", "y", lambda t: math.cos(2 * t)),
            ("d", "z²", "x", "z", lambda t: 0.5 * (3 * math.sin(t) ** 2 - 1))]
    for j, (m, s, h, vv, f) in enumerate(row1):
        cx, cy = 2.0 + j * 4.1, 6.2
        axes_cross(ax, cx, cy, h, vv)
        if m == "s":
            ax.add_patch(Circle((cx, cy), 0.75, facecolor=BLUE, alpha=0.55, edgecolor=BLUE, zorder=3))
        else:
            lobes(ax, cx, cy, f, 1.15)
        if s:
            sublabel(ax, cx, cy - 1.75, m, s, fs=11)
        else:
            ax.text(cx, cy - 1.75, m, ha="center", va="baseline", fontsize=11)
    for j, (m, s, h, vv, f) in enumerate(row2):
        cx, cy = 1.6 + j * 3.3, 1.9
        axes_cross(ax, cx, cy, h, vv, L=1.2)
        lobes(ax, cx, cy, f, 1.1 if s != "z²" else 1.05)
        sublabel(ax, cx, cy - 1.75, m, s, fs=11)
    ax.add_patch(Circle((14.9, 7.6), 0.16, facecolor=BLUE, alpha=0.55, edgecolor=BLUE))
    ax.text(15.15, 7.6, "+ phase", ha="left", va="center", fontsize=8)
    ax.add_patch(Circle((14.9, 7.1), 0.16, facecolor=ORANGE, alpha=0.55, edgecolor=ORANGE))
    ax.text(15.15, 7.1, "− phase", ha="left", va="center", fontsize=8)
    save(fig, "orbitals")


def fig_stern_gerlach():
    fig, ax = canvas(6.6, 2.3, (0, 17), (-2.9, 3.0))
    ax.add_patch(FancyBboxPatch((0.2, -0.6), 2.0, 1.2, boxstyle="round,pad=0.05,rounding_size=0.15",
                                facecolor=SOFT_ORANGE, edgecolor=ORANGE, lw=1.1))
    ax.text(1.2, 0, "beam of\natoms", ha="center", va="center", fontsize=8.5)
    ax.add_patch(Polygon([(6.0, 0.55), (9.5, 0.55), (9.5, 2.1), (6.0, 2.1)], facecolor="#f4c7c7", edgecolor=RED, lw=1))
    ax.add_patch(Polygon([(6.0, -0.55), (7.75, -0.25), (9.5, -0.55), (9.5, -2.1), (6.0, -2.1)], facecolor="#c7d7f4",
                         edgecolor=BLUE, lw=1))
    ax.text(7.75, 1.35, "N", ha="center", va="center", fontsize=11, fontweight="bold", color=RED)
    ax.text(7.75, -1.3, "S", ha="center", va="center", fontsize=11, fontweight="bold", color=BLUE)
    ax.plot([2.25, 6.0], [0, 0], color=INK, lw=1.6)
    ax.plot([6.0, 9.5, 14.2], [0, 0.18, 1.35], color=GREEN, lw=1.6)
    ax.plot([6.0, 9.5, 14.2], [0, -0.18, -1.35], color=VIOLET, lw=1.6)
    ax.add_patch(Rectangle((14.2, -2.4), 0.25, 4.8, facecolor=SOFT_GRAY, edgecolor=MUTED, lw=0.8))
    ax.add_patch(Circle((14.2, 1.35), 0.18, facecolor=GREEN, edgecolor=INK, lw=0.6, zorder=4))
    ax.add_patch(Circle((14.2, -1.35), 0.18, facecolor=VIOLET, edgecolor=INK, lw=0.6, zorder=4))
    ax.text(14.7, 1.35, "spin up\n(+1/2)", ha="left", va="center", fontsize=8.5, color=GREEN)
    ax.text(14.7, -1.35, "spin down\n(−1/2)", ha="left", va="center", fontsize=8.5, color=VIOLET)
    ax.text(7.75, 2.55, "uneven magnet", ha="center", va="center", fontsize=8.5, color=MUTED)
    ax.text(14.32, 2.65, "screen", ha="center", va="center", fontsize=8.5, color=MUTED)
    save(fig, "stern-gerlach")


# ---------------------------------------------------------------- 6.4

def fig_diagonal():
    fig, ax = canvas(6.4, 3.6, (0, 18), (-0.4, 9.6))
    rows = [["1s"], ["2s", "2p"], ["3s", "3p", "3d"], ["4s", "4p", "4d", "4f"], ["5s", "5p", "5d", "5f"],
            ["6s", "6p", "6d"], ["7s", "7p"]]
    pos = {}
    for i, row in enumerate(rows):
        for j, lab in enumerate(row):
            x, y = 0.9 + j * 1.45, 8.8 - i * 1.32
            pos[lab] = (x, y)
            col = {"s": BLUE, "p": ORANGE, "d": AQUA, "f": VIOLET}[lab[1]]
            ax.add_patch(Circle((x, y), 0.46, facecolor="white", edgecolor=col, lw=1.4, zorder=3))
            ax.text(x, y, lab, ha="center", va="center", fontsize=10, zorder=4)
    diags = [["1s"], ["2s"], ["2p", "3s"], ["3p", "4s"], ["3d", "4p", "5s"], ["4d", "5p", "6s"],
             ["4f", "5d", "6p", "7s"], ["5f", "6d", "7p"]]
    for d in diags:
        x0, y0 = pos[d[0]]
        x1, y1 = pos[d[-1]]
        dx, dy = x1 - x0, y1 - y0
        L = math.hypot(dx, dy) or 1
        ux, uy = (dx / L, dy / L) if L > 1 else (-0.7071, -0.7071)
        arrow(ax, x0 - ux * 0.75, y0 - uy * 0.75, x1 + ux * 0.75, y1 + uy * 0.75, color=MUTED, lw=1.1, ms=10, z=2)
    order = ["1s", "2s", "2p", "3s", "3p", "4s", "3d", "4p", "5s", "4d", "5p", "6s", "4f", "5d", "6p", "7s", "5f",
             "6d", "7p"]
    ax.text(7.4, 8.9, "Filling order (follow the arrows):", ha="left", va="center", fontsize=9.5, fontweight="bold")
    for i, lab in enumerate(order):
        col, row = i % 5, i // 5
        ax.text(7.6 + col * 2.0, 7.9 - row * 0.85, lab + ("  →" if i < len(order) - 1 else ""), ha="left",
                va="center", fontsize=10,
                color={"s": BLUE, "p": ORANGE, "d": AQUA, "f": VIOLET}[lab[1]])
    save(fig, "diagonal")


def fig_energy_boxes():
    fig, ax = canvas(5.6, 4.0, (-1.4, 11.2), (-0.4, 9.7))
    levels = [("1s", 1, 0.3), ("2s", 1, 2.2), ("2p", 3, 3.3), ("3s", 1, 4.8), ("3p", 3, 5.8), ("4s", 1, 7.15),
              ("3d", 5, 7.75), ("4p", 3, 8.75)]
    xstart = {"s": 0.6, "p": 2.3, "d": 5.6}
    w = 0.62
    for lab, m, y in levels:
        x0 = xstart[lab[1]]
        col = {"s": BLUE, "p": ORANGE, "d": AQUA}[lab[1]]
        for i in range(m):
            ax.add_patch(Rectangle((x0 + i * w, y - w / 2), w, w, facecolor="white", edgecolor=col, lw=1.3))
        ax.text(x0 + m * w + 0.18, y, lab, ha="left", va="center", fontsize=10, color=col)
    arrow(ax, -0.7, 0.0, -0.7, 9.3, color=MUTED, lw=1.0, ms=10)
    ax.text(-1.0, 4.6, "energy", rotation=90, ha="center", va="center", fontsize=9, color=MUTED)
    ax.annotate("4s fills before 3d\n(it's a little lower)", xy=(2.0, 7.15), xytext=(6.4, 5.4), fontsize=8.5,
                color=MUTED, arrowprops=dict(arrowstyle="-|>", color=MUTED, lw=0.8, mutation_scale=9))
    save(fig, "energy-boxes")


def fig_hund():
    fig, ax = canvas(7.0, 1.95, (0, 27.4), (-1.75, 2.75))
    cases = [("C", 2, "1s² 2s² 2p²", None), ("N", 3, "1s² 2s² 2p³", None), ("O", 4, "1s² 2s² 2p⁴", None),
             ("N", [2, 1, 0], "wrong: paired too early", RED)]
    for i, (el, p, cfg, bad) in enumerate(cases):
        x = 0.4 + i * 6.9
        ax.text(x, 2.25, el if not bad else "N (wrong)", ha="left", va="center", fontsize=11, fontweight="bold",
                color=bad or INK)
        x1 = orb_row(ax, x, 1.0, [2], "1s")
        x2 = orb_row(ax, x1 + 0.3, 1.0, [2], "2s")
        orb_row(ax, x2 + 0.3, 1.0, p if isinstance(p, list) else hund(p, 3), "2p",
                colors=[bad, bad, bad] if bad else None)
        ax.text(x, -1.1, cfg, ha="left", va="center", fontsize=9, color=bad or MUTED)
    save(fig, "hund")


def fig_ptable_blocks():
    fig, ax = canvas(7.0, 4.1, (-0.9, 18.2), (-10.2, 1.2))
    soft = {"s": "#d6e6fa", "p": "#fde0d0", "d": "#ccefe6", "f": "#e1d9f8"}
    edge = {"s": BLUE, "p": ORANGE, "d": AQUA, "f": VIOLET}
    for z in range(1, 119):
        row, col = ptable_pos(z)
        b = block_of(z)
        x, y = col - 1, -row
        ax.add_patch(Rectangle((x + 0.03, y + 0.03), 0.94, 0.94, facecolor=soft[b], edgecolor=edge[b], lw=0.5))
        ax.text(x + 0.5, y + 0.62, SYMBOLS[z - 1], ha="center", va="center", fontsize=7.2)
        ax.text(x + 0.5, y + 0.24, str(z), ha="center", va="center", fontsize=4.8, color=MUTED)
    for p in range(1, 8):
        ax.text(-0.25, -p + 0.5, str(p), ha="right", va="center", fontsize=8, color=MUTED)
    for (x0, x1, lab, b, ytop) in ((0, 2, "s block: ns", "s", 0.25), (2, 12, "d block: (n−1)d", "d", -2.85),
                                   (12, 17, "p block: np", "p", -0.85)):
        ax.plot([x0 + 0.05, x0 + 0.05, x1 - 0.05, x1 - 0.05], [ytop - 0.15, ytop, ytop, ytop - 0.15], color=edge[b],
                lw=1.1)
        ax.text((x0 + x1) / 2, ytop + 0.1, lab, ha="center", va="bottom", fontsize=8.5, color=edge[b])
    ax.text(10.0, -9.85, "f block: (n−2)f", ha="center", va="center", fontsize=8.5, color=edge["f"])
    ax.text(1.9, -7.9, "lanthanides", ha="right", va="center", fontsize=7.5, color=MUTED)
    ax.text(1.9, -8.9, "actinides", ha="right", va="center", fontsize=7.5, color=MUTED)
    save(fig, "ptable-blocks")


def fig_exceptions():
    fig, ax = canvas(6.8, 2.6, (0, 22.5), (-1.2, 6.9))
    rows = [("Cr", "expected  [Ar] 4s² 3d⁴", [2], [1, 1, 1, 1, 0], MUTED, 5.3),
            ("Cr", "actual  [Ar] 4s¹ 3d⁵", [1], [1, 1, 1, 1, 1], GREEN, 2.1),
            ("Cu", "expected  [Ar] 4s² 3d⁹", [2], [2, 2, 2, 2, 1], MUTED, 5.3),
            ("Cu", "actual  [Ar] 4s¹ 3d¹⁰", [1], [2, 2, 2, 2, 2], GREEN, 2.1)]
    for i, (el, lab, s, d, col, y) in enumerate(rows):
        x = 0.5 if i < 2 else 11.8
        ax.text(x, y + 1.0, f"{el}: {lab}", ha="left", va="center", fontsize=9.5, color=col if col == GREEN else INK)
        x1 = orb_row(ax, x, y, s, "4s", colors=[col])
        orb_row(ax, x1 + 0.35, y, d, "3d", colors=[col] * 5)
    ax.text(11.25, -0.75, "a half-full or completely full d subshell is extra stable, so one 4s electron moves into 3d",
            ha="center", va="center", fontsize=8.5, color=MUTED, fontstyle="italic")
    save(fig, "exceptions")


def shells(ax, cx, cy, z, counts, label, valence_col=ORANGE, r0=0.85, dr=0.7):
    for i, n in enumerate(counts):
        r = r0 + i * dr
        outer = i == len(counts) - 1
        ax.add_patch(Circle((cx, cy), r, fill=False, edgecolor=MUTED if not outer else valence_col, lw=0.9,
                            ls="-" if not outer else "--"))
        for k in range(n):
            a = math.pi / 2 + 2 * math.pi * k / n
            ax.add_patch(Circle((cx + r * math.cos(a), cy + r * math.sin(a)), 0.13,
                                facecolor=valence_col if outer else "#9aa0ad", edgecolor=INK, lw=0.5, zorder=4))
    core_r = r0 + (len(counts) - 2) * dr + 0.32
    ax.add_patch(Circle((cx, cy), core_r, facecolor=SOFT_GRAY, edgecolor="none", zorder=0))
    ax.add_patch(Circle((cx, cy), 0.42, facecolor=RED, edgecolor=INK, lw=0.7, zorder=3))
    ax.text(cx, cy, f"{z}+", ha="center", va="center", fontsize=8, color="white", zorder=4, fontweight="bold")
    ax.text(cx, cy - r0 - (len(counts) - 1) * dr - 0.55, label, ha="center", va="top", fontsize=9)


def fig_core_valence():
    fig, ax = canvas(6.4, 2.9, (0, 17), (-4.6, 3.3))
    shells(ax, 3.3, 0, 11, [2, 8, 1], "Na:  [Ne] 3s¹")
    shells(ax, 10.6, 0, 17, [2, 8, 7], "Cl:  [Ne] 3s² 3p⁵")
    ax.add_patch(Circle((14.6, 2.4), 0.13, facecolor="#9aa0ad", edgecolor=INK, lw=0.5))
    ax.text(14.9, 2.4, "core electrons", ha="left", va="center", fontsize=8.5)
    ax.add_patch(Circle((14.6, 1.8), 0.13, facecolor=ORANGE, edgecolor=INK, lw=0.5))
    ax.text(14.9, 1.8, "valence electrons", ha="left", va="center", fontsize=8.5)
    save(fig, "core-valence")


# ---------------------------------------------------------------- 6.5

RADIUS = [37, 32, 134, 90, 82, 77, 75, 73, 71, 69, 154, 130, 118, 111, 106, 102, 99, 97, 196, 174, 144, 136, 125,
          127, 139, 125, 126, 121, 138, 131, 126, 122, 119, 116, 114, 110]
IE1 = [1312, 2372, 520, 899, 801, 1086, 1402, 1314, 1681, 2081, 496, 738, 578, 787, 1012, 1000, 1251, 1521, 419,
       590, 633, 659, 651, 653, 717, 762, 760, 737, 745, 906, 579, 762, 947, 941, 1140, 1351]


def fig_shielding():
    fig, ax = canvas(6.6, 2.9, (0, 18.2), (-3.9, 3.9))
    cx, cy = 4.2, 0
    ax.add_patch(Circle((cx, cy), 2.0, facecolor="#dfe2e8", edgecolor=MUTED, lw=0.8, ls="--", zorder=1))
    for k in range(10):
        a = 2 * math.pi * k / 10
        r = 0.9 if k < 2 else 1.55
        a = a if k >= 2 else math.pi * k
        ax.add_patch(Circle((cx + r * math.cos(a), cy + r * math.sin(a)), 0.13, facecolor="#9aa0ad",
                            edgecolor=INK, lw=0.5, zorder=3))
    ax.add_patch(Circle((cx, cy), 0.42, facecolor=RED, edgecolor=INK, lw=0.7, zorder=3))
    ax.text(cx, cy, "11+", ha="center", va="center", fontsize=8, color="white", zorder=4, fontweight="bold")
    ex, ey = cx + 3.6, 0.9
    ax.add_patch(Circle((ex, ey), 0.17, facecolor=ORANGE, edgecolor=INK, lw=0.6, zorder=4))
    ax.text(ex, ey + 0.35, "3s electron", ha="center", va="bottom", fontsize=8.5, color=ORANGE)
    arrow(ax, ex - 0.25, ey - 0.06, cx + 2.15, cy + 0.5, color=ORANGE, lw=1.1, ms=9)
    ax.text(cx, -2.55, "10 core electrons sit between\nthe nucleus and the 3s electron", ha="center", va="top",
            fontsize=8.5, color=MUTED)
    rbox(ax, 13.6, 1.4, 8.4, 1.25, "full pull of the nucleus:  Z = +11\nminus the core's shielding:  S ≈ 10",
         fc=SOFT_GRAY, ec=MUTED, fs=9)
    rbox(ax, 13.6, -1.0, 8.4, 1.05, "what the 3s electron feels:\neffective nuclear charge ≈ +1", fc=SOFT_ORANGE, ec=ORANGE, fs=9.5)
    arrow(ax, 13.6, 0.68, 13.6, -0.36, color=MUTED, lw=1.0, ms=9)
    save(fig, "shielding")


def fig_radius_chart():
    fig, ax = plt.subplots(figsize=(6.6, 3.0))
    zs = list(range(1, 37))
    for a, b, shade in ((0.5, 2.5, False), (2.5, 10.5, True), (10.5, 18.5, False), (18.5, 36.5, True)):
        if shade:
            ax.axvspan(a, b, color=SOFT_GRAY, lw=0)
    for p, (a, b) in enumerate(((0.5, 2.5), (2.5, 10.5), (10.5, 18.5), (18.5, 36.5)), 1):
        if p > 1:
            ax.text((a + b) / 2, 212, f"period {p}", ha="center", va="center", fontsize=8, color=MUTED)
    ax.plot(zs, RADIUS, color=BLUE, lw=1.8, zorder=3)
    ax.plot(zs, RADIUS, "o", ms=3.5, color=BLUE, zorder=4)
    for z in (3, 11, 19):
        ax.plot([z], [RADIUS[z - 1]], "o", ms=6.5, color=ORANGE, mec="white", mew=1.1, zorder=5)
        ax.text(z + 0.6, RADIUS[z - 1] + 3, SYMBOLS[z - 1], fontsize=9, color=ORANGE, va="bottom")
    for z in (2, 10, 18, 36):
        ax.plot([z], [RADIUS[z - 1]], "o", ms=6.5, color=VIOLET, mec="white", mew=1.1, zorder=5)
        ax.text(z, RADIUS[z - 1] - 11, SYMBOLS[z - 1], fontsize=9, color=VIOLET, ha="center", va="top")
    ax.set_xlim(0.5, 36.5)
    ax.set_ylim(0, 225)
    ax.set_xlabel("atomic number", fontsize=9)
    ax.set_ylabel("covalent radius (pm)", fontsize=9)
    ax.tick_params(labelsize=8.5)
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    save(fig, "radius-chart")


def fig_radius_grid():
    fig, ax = canvas(6.6, 4.2, (-1.4, 23.4), (-12.6, 2.4))
    groups = [1, 2, 13, 14, 15, 16, 17, 18]
    scale = 0.0072
    dx, dy = 2.9, 3.25
    for p in range(1, 5):
        for j, g in enumerate(groups):
            if p == 1 and g not in (1, 18):
                continue
            z = next(z for z in range(1, 37) if ptable_pos(z) == (p, g))
            r = RADIUS[z - 1]
            R = r * scale
            cx, cy = 1.2 + j * dx, 0.3 - (p - 1) * dy
            ax.add_patch(Circle((cx, cy), R, facecolor="#d6e6fa" if g <= 2 else SOFT_BLUE, edgecolor=BLUE, lw=0.9,
                                zorder=2))
            if R < 0.6:
                ax.text(cx, cy + R + 0.12, SYMBOLS[z - 1], ha="center", va="bottom", fontsize=9, fontweight="bold")
                ax.text(cx, cy - R - 0.12, f"{r}", ha="center", va="top", fontsize=7.5, color=MUTED)
            else:
                ax.text(cx, cy + 0.17, SYMBOLS[z - 1], ha="center", va="center", fontsize=9, fontweight="bold", zorder=3)
                ax.text(cx, cy - 0.42, f"{r}", ha="center", va="center", fontsize=7.5, color=MUTED, zorder=3)
    for j, g in enumerate(groups):
        ax.text(1.2 + j * dx, 2.05, f"group {g}" if j == 0 else str(g), ha="center", va="center", fontsize=8,
                color=MUTED)
    arrow(ax, -0.7, 0.8, -0.7, -10.6, color=ORANGE, lw=1.3, ms=11)
    ax.text(-1.05, -4.9, "radius increases", rotation=90, ha="center", va="center", fontsize=8.5, color=ORANGE)
    arrow(ax, 22.0, -11.9, 1.2, -11.9, color=ORANGE, lw=1.3, ms=11)
    ax.text(11.6, -12.35, "radius increases (right to left)", ha="center", va="center", fontsize=8.5, color=ORANGE)
    save(fig, "radius-grid")


def fig_ions():
    fig, ax = canvas(6.4, 2.2, (0, 18.4), (-3.2, 2.9))
    s = 0.0105
    pairs = [(2.0, "Na", 154, "#d6e6fa", BLUE), (6.6, "Na⁺", 98, "#d6e6fa", BLUE),
             (11.0, "Cl", 99, "#ccefe6", AQUA), (16.0, "Cl⁻", 181, "#ccefe6", AQUA)]
    for x, lab, r, fc, ec in pairs:
        ax.add_patch(Circle((x, 0.3), r * s, facecolor=fc, edgecolor=ec, lw=1.1))
        ax.text(x, 0.3, lab, ha="center", va="center", fontsize=11, fontweight="bold")
        ax.text(x, 0.3 - r * s - 0.25, f"{r} pm", ha="center", va="top", fontsize=8.5, color=MUTED)
    arrow(ax, 3.95, 0.3, 5.3, 0.3, color=INK, lw=1.2, ms=10)
    ax.text(4.62, 0.55, "lose e⁻", ha="center", va="bottom", fontsize=8)
    arrow(ax, 12.4, 0.3, 13.8, 0.3, color=INK, lw=1.2, ms=10)
    ax.text(13.1, 0.55, "gain e⁻", ha="center", va="bottom", fontsize=8)
    ax.text(4.3, -2.85, "cations are smaller than their atoms", ha="center", va="center", fontsize=8.5, color=BLUE)
    ax.text(13.5, -2.85, "anions are bigger than their atoms", ha="center", va="center", fontsize=8.5, color=AQUA)
    save(fig, "ions")


ISO = [("N³⁻", 7, 146), ("O²⁻", 8, 140), ("F⁻", 9, 133), ("Na⁺", 11, 98), ("Mg²⁺", 12, 79), ("Al³⁺", 13, 57)]


def fig_isoelectronic():
    fig, ax = canvas(6.6, 2.1, (0, 19), (-2.6, 2.5))
    s = 0.0105
    for i, (lab, p, r) in enumerate(ISO):
        x = 1.6 + i * 3.15
        col = AQUA if "−" in lab or "⁻" in lab else BLUE
        ax.add_patch(Circle((x, 0.45), r * s, facecolor="#ccefe6" if col == AQUA else "#d6e6fa", edgecolor=col, lw=1))
        ax.text(x, 0.45, lab, ha="center", va="center", fontsize=10.5, fontweight="bold")
        ax.text(x, -1.3, f"{p} protons", ha="center", va="center", fontsize=8.5, color=MUTED)
        ax.text(x, -1.85, f"{r} pm", ha="center", va="center", fontsize=8.5)
    ax.text(9.5, 2.3, "all have 10 electrons (1s² 2s² 2p⁶)", ha="center", va="center", fontsize=8.5, color=MUTED)
    save(fig, "isoelectronic")


def fig_ie_chart():
    fig, ax = plt.subplots(figsize=(6.6, 3.1))
    zs = list(range(1, 37))
    ax.plot(zs, IE1, color=VIOLET, lw=1.8, zorder=3)
    ax.plot(zs, IE1, "o", ms=3.5, color=VIOLET, zorder=4)
    for z in (2, 10, 18, 36):
        ax.text(z, IE1[z - 1] + 55, SYMBOLS[z - 1], ha="center", va="bottom", fontsize=9, color=VIOLET)
    for z in (3, 11, 19):
        ax.plot([z], [IE1[z - 1]], "o", ms=6.5, color=ORANGE, mec="white", mew=1.1, zorder=5)
        ax.text(z + 0.5, IE1[z - 1] - 40, SYMBOLS[z - 1], ha="left", va="top", fontsize=9, color=ORANGE)
    for z, txt, tx, ty in ((5, "B dips below Be", 4.6, 200), (8, "O dips below N", 3.2, 1900)):
        ax.annotate(txt, xy=(z, IE1[z - 1]), xytext=(tx, ty), fontsize=8, color=MUTED,
                    arrowprops=dict(arrowstyle="-|>", color=MUTED, lw=0.7, mutation_scale=8))
    ax.set_xlim(0.5, 36.5)
    ax.set_ylim(0, 2600)
    ax.set_xlabel("atomic number", fontsize=9)
    ax.set_ylabel("first ionization energy (kJ/mol)", fontsize=9)
    ax.tick_params(labelsize=8.5)
    plot_style(ax)
    save(fig, "ie-chart")


def fig_ie_dips():
    fig, ax = canvas(7.0, 2.0, (0, 25.6), (-1.6, 2.9))
    cases = [("Be", [2], [0, 0, 0], "899 kJ/mol", None), ("B", [2], [1, 0, 0], "801 kJ/mol", ORANGE),
             ("N", [2], [1, 1, 1], "1402 kJ/mol", None), ("O", [2], [2, 1, 1], "1314 kJ/mol", ORANGE)]
    for i, (el, s2, p, ie, hi) in enumerate(cases):
        x = 0.4 + i * 6.45
        ax.text(x, 2.35, el, ha="left", va="center", fontsize=11, fontweight="bold")
        ax.text(x + 1.35, 2.35, ie, ha="left", va="center", fontsize=9, color=MUTED)
        x1 = orb_row(ax, x, 1.0, s2, "2s")
        cols = [hi or INK] * 3 if hi else None
        if el == "O":
            cols = [ORANGE, INK, INK]
        orb_row(ax, x1 + 0.35, 1.0, p, "2p", colors=cols)
    ax.text(3.6, -1.15, "B's 2p electron is higher in energy and\nshielded by 2s, so it's easier to pull off",
            ha="center", va="center", fontsize=8, color=MUTED)
    ax.text(16.5, -1.15, "O's paired 2p electrons repel each other,\nso one of them is easier to pull off",
            ha="center", va="center", fontsize=8, color=MUTED)
    save(fig, "ie-dips")


SUCC = [("Na", [496, 4562, 6912, 9543]), ("Mg", [738, 1451, 7733, 10540]), ("Al", [578, 1817, 2745, 11577])]


def fig_successive():
    import numpy as np
    fig, ax = plt.subplots(figsize=(6.2, 3.0))
    w = 0.2
    for i, (el, vals) in enumerate(SUCC):
        nval = i + 1
        for k, v in enumerate(vals):
            x = i + (k - 1.5) * w
            core = k >= nval
            ax.bar(x, v, width=w * 0.9, color=RED if core else BLUE, alpha=0.85 if core else 0.75, zorder=3)
            ax.text(x, v + 180, f"{v}", ha="center", va="bottom", fontsize=6.8, rotation=90, color=INK)
    ax.set_xticks(range(3))
    ax.set_xticklabels([f"{e}" for e, _ in SUCC], fontsize=10)
    ax.set_ylim(0, 14500)
    ax.set_ylabel("ionization energy (kJ/mol)", fontsize=9)
    ax.tick_params(axis="y", labelsize=8.5)
    ax.bar([0], [0], color=BLUE, alpha=0.75, label="removing a valence electron")
    ax.bar([0], [0], color=RED, alpha=0.85, label="removing a core electron")
    ax.legend(frameon=False, fontsize=8.5, loc="upper left")
    ax.set_xlabel("bars in each group: 1st, 2nd, 3rd, 4th ionization energy", fontsize=8.5, color=MUTED)
    plot_style(ax)
    ax.grid(axis="x", visible=False)
    save(fig, "successive")


EA = [("Li", -60), ("Be", None), ("B", -27), ("C", -122), ("N", None), ("O", -141), ("F", -328), ("Ne", None),
      ("Na", -53), ("Mg", None), ("Al", -43), ("Si", -134), ("P", -72), ("S", -200), ("Cl", -349), ("Ar", None)]


def fig_ea():
    fig, ax = plt.subplots(figsize=(6.6, 3.0))
    for i, (el, v) in enumerate(EA):
        col = AQUA if i < 8 else BLUE
        if v is None:
            ax.bar(i, 12, width=0.7, color="white", edgecolor=MUTED, hatch="////", lw=0.7, zorder=3)
            ax.text(i, 16, "≥ 0", ha="center", va="bottom", fontsize=7.5, color=MUTED)
        else:
            ax.bar(i, v, width=0.7, color=col, alpha=0.85, zorder=3)
            ax.text(i, v - 8, str(v).replace("-", "−"), ha="center", va="top", fontsize=7.5)
    ax.axhline(0, color=INK, lw=0.8)
    ax.set_xticks(range(len(EA)))
    ax.set_xticklabels([e for e, _ in EA], fontsize=9)
    ax.set_ylim(-400, 60)
    ax.set_ylabel("electron affinity (kJ/mol)", fontsize=9)
    ax.tick_params(axis="y", labelsize=8.5)
    ax.text(3.5, 45, "period 2", ha="center", fontsize=8.5, color=AQUA)
    ax.text(11.5, 45, "period 3", ha="center", fontsize=8.5, color=BLUE)
    ax.axvline(7.5, color=GRID, lw=0.8)
    ax.text(-0.3, -300, "more negative =\nmore energy given off\nwhen it gains an e⁻", ha="left", va="center",
            fontsize=8, color=MUTED)
    plot_style(ax)
    ax.grid(axis="x", visible=False)
    save(fig, "ea")


def fig_trends():
    fig, ax = canvas(7.0, 2.7, (0, 23.4), (-0.9, 8.1))
    for k, (x0, title, rev, col) in enumerate(((0.5, "atomic radius", True, ORANGE),
                                              (12.4, "ionization energy and electron affinity", False, VIOLET))):
        for r in range(6):
            for c in range(9):
                t = ((8 - c) + (5 - r)) / 13 if rev else (c + r) / 13
                ax.add_patch(Rectangle((x0 + 0.6 + c * 1.0, 0.6 + r * 1.0), 0.94, 0.94, facecolor=col,
                                       alpha=0.08 + 0.55 * t, edgecolor="white", lw=0.8))
        if rev:
            arrow(ax, x0 + 9.9, 7.2, x0 + 0.8, 7.2, color=col, lw=1.6, ms=13)
            arrow(ax, x0 + 10.2, 6.6, x0 + 10.2, 0.6, color=col, lw=1.6, ms=13)
            ax.text(x0 + 5.2, 7.55, "gets bigger right to left", ha="center", va="bottom", fontsize=8.5, color=col)
            ax.text(x0 + 10.5, 3.6, "gets bigger\ngoing down", ha="left", va="center", fontsize=8.5, color=col)
        else:
            arrow(ax, x0 + 0.8, 7.2, x0 + 9.9, 7.2, color=col, lw=1.6, ms=13)
            arrow(ax, x0 + 10.2, 0.6, x0 + 10.2, 6.6, color=col, lw=1.6, ms=13)
            ax.text(x0 + 5.2, 7.55, "gets bigger left to right", ha="center", va="bottom", fontsize=8.5, color=col)
            ax.text(x0 + 10.5, 3.6, "gets bigger\ngoing up", ha="left", va="center", fontsize=8.5, color=col)
        ax.text(x0 + 5.1, -0.3, title, ha="center", va="center", fontsize=9.5, fontweight="bold", color=col)
    save(fig, "trends")


ALL = [fig_wave, fig_spectrum, fig_blackbody, fig_photoelectric, fig_line_spectra, fig_bohr, fig_h_levels,
       fig_standing, fig_radial, fig_orbitals, fig_stern_gerlach, fig_diagonal, fig_energy_boxes, fig_hund,
       fig_ptable_blocks, fig_exceptions, fig_core_valence, fig_shielding, fig_radius_chart, fig_radius_grid,
       fig_ions, fig_isoelectronic, fig_ie_chart, fig_ie_dips, fig_successive, fig_ea, fig_trends]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
