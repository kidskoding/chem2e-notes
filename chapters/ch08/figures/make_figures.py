"""Draws every figure for the Chapter 8 notes as SVG (run: python3 make_figures.py, add --png for previews)."""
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


SUB = dict(zip("₀₁₂₃₄₅₆₇₈₉₊₋ₛₚ", "0123456789+−sp"))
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


# ---------------------------------------------------------------- 4.1

# ---------------------------------------------------------------- orbital helpers

PLUS = BLUE
MINUS = ORANGE


def lobe(ax, x, y, ang, length, width, color, alpha=0.55, z=2, ec=None):
    """One teardrop lobe with its point at (x, y), pointing at angle ang (degrees)."""
    phi = [-math.pi / 2 + i * math.pi / 80 for i in range(81)]
    k = width / (2 * 0.385 * length)
    a = math.radians(ang)
    ca, sa = math.cos(a), math.sin(a)
    pts = []
    for p in phi:
        r = length * math.cos(p) ** 2
        px, py = r * math.cos(p), r * math.sin(p) * k
        pts.append((x + px * ca - py * sa, y + px * sa + py * ca))
    ax.add_patch(Polygon(pts, closed=True, facecolor=color, alpha=alpha, edgecolor="none", zorder=z))
    ax.add_patch(Polygon(pts, closed=True, facecolor="none", edgecolor=ec or color, lw=1.0, zorder=z + 0.1))


def porb(ax, x, y, ang, length=1.0, width=0.8, flip=False, z=2, alpha=0.55):
    c1, c2 = (MINUS, PLUS) if flip else (PLUS, MINUS)
    lobe(ax, x, y, ang, length, width, c1, alpha, z)
    lobe(ax, x, y, ang + 180, length, width, c2, alpha, z)


def sorb(ax, x, y, r, color=PLUS, alpha=0.55, z=2):
    ax.add_patch(Circle((x, y), r, facecolor=color, alpha=alpha, edgecolor="none", zorder=z))
    ax.add_patch(Circle((x, y), r, facecolor="none", edgecolor=color, lw=1.0, zorder=z + 0.1))


def hybrid(ax, x, y, ang, length=1.0, width=0.8, color=PLUS, back=MINUS, z=2, alpha=0.55):
    lobe(ax, x, y, ang + 180, length * 0.28, width * 0.3, back, alpha, z)
    lobe(ax, x, y, ang, length, width, color, alpha, z)


def nucleus(ax, x, y, label="", r=0.07, fs=9, dx=0.0, dy=-0.22, z=6):
    ax.add_patch(Circle((x, y), r, facecolor=INK, edgecolor="none", zorder=z))
    if label:
        ax.text(x + dx, y + dy, label, ha="center", va="top", fontsize=fs, color=INK, zorder=z)


def electron(ax, x, y, up=True, h=0.5, color=INK, lw=1.3):
    y0, y1 = (y - h / 2, y + h / 2) if up else (y + h / 2, y - h / 2)
    arrow(ax, x, y0, x, y1, color=color, lw=lw, ms=8, z=6)


def level(ax, x, y, w=0.7, ne=0, color=INK, lw=2.0, label=None, side="right", fs=9, lc=None):
    ax.plot([x - w / 2, x + w / 2], [y, y], color=color, lw=lw, solid_capstyle="round", zorder=5)
    if ne == 1:
        electron(ax, x, y + 0.02)
    elif ne == 2:
        electron(ax, x - 0.1, y + 0.02, True)
        electron(ax, x + 0.1, y + 0.02, False)
    if label:
        if side == "right":
            ax.text(x + w / 2 + 0.12, y, label, ha="left", va="center", fontsize=fs, color=lc or color)
        elif side == "left":
            ax.text(x - w / 2 - 0.12, y, label, ha="right", va="center", fontsize=fs, color=lc or color)
        else:
            ax.text(x, y - 0.22, label, ha="center", va="top", fontsize=fs, color=lc or color)


def levels(ax, x, y, n, ne, w=0.5, gap=0.14, color=INK, label=None, side="right", fs=9, lc=None):
    """n degenerate levels side by side, filled by Hund's rule with ne electrons."""
    total = n * w + (n - 1) * gap
    xs = [x - total / 2 + w / 2 + i * (w + gap) for i in range(n)]
    fill = [0] * n
    for i in range(ne):
        fill[i % n] += 1
    for xi, f in zip(xs, fill):
        level(ax, xi, y, w, f, color)
    if label:
        if side == "right":
            ax.text(x + total / 2 + 0.12, y, label, ha="left", va="center", fontsize=fs, color=lc or color)
        else:
            ax.text(x - total / 2 - 0.12, y, label, ha="right", va="center", fontsize=fs, color=lc or color)
    return xs


def title(ax, x, y, text, color=INK, fs=10.5, weight="bold"):
    ax.text(x, y, text, ha="center", va="center", fontsize=fs, color=color, fontweight=weight)


# ---------------------------------------------------------------- 8.1

def fig_h2_curve():
    fig, ax = plt.subplots(figsize=(6.6, 3.7))
    de, re, a = 436.0, 74.0, 0.0194
    rs = [30 + i * 0.5 for i in range(541)]
    v = [de * (1 - math.exp(-a * (r - re))) ** 2 - de for r in rs]
    pts = [(r, e) for r, e in zip(rs, v) if e < 330]
    ax.plot([p[0] for p in pts], [p[1] for p in pts], color=BLUE, lw=2.2, zorder=3)
    ax.axhline(0, color=MUTED, lw=0.9, ls="--", zorder=1)
    ax.set_xlim(20, 300)
    ax.set_ylim(-520, 340)
    ax.set_xlabel("distance between the two H nuclei (pm)")
    ax.set_ylabel("energy (kJ/mol)")
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.plot([re, re], [-de, -520], color=GREEN, lw=1.0, ls=":", zorder=2)
    ax.plot([re], [-de], "o", color=GREEN, ms=6, zorder=4)
    ax.annotate("", xy=(re + 4, 0), xytext=(re + 4, -de),
                arrowprops=dict(arrowstyle="<->", color=ORANGE, lw=1.3, shrinkA=0, shrinkB=0))
    ax.text(re + 9, -110, "bond energy\n436 kJ/mol", ha="left", va="center", fontsize=9, color=ORANGE)
    ax.text(re + 3, -495, "bond length 74 pm", ha="left", va="center", fontsize=9, color=GREEN)

    ax.text(255, 95, "far apart:\nno attraction yet", ha="center", va="center", fontsize=8.5, color=MUTED)
    ax.text(215, -275, "getting closer:\nthe atoms attract", ha="center", va="center", fontsize=8.5, color=MUTED)
    ax.text(43, 250, "too close:\nthe nuclei repel", ha="left", va="center", fontsize=8.5, color=MUTED)
    ax.annotate("", xy=(255, 8), xytext=(255, 55), arrowprops=dict(arrowstyle="-|>", color=MUTED, lw=0.9))
    ax.annotate("", xy=(137, -215), xytext=(185, -258), arrowprops=dict(arrowstyle="-|>", color=MUTED, lw=0.9))
    ax.text(120, -400, "orbitals overlap the\nright amount: H–H bond", ha="left", va="center", fontsize=8.5, color=GREEN)
    ax.annotate("", xy=(re + 6, -de - 6), xytext=(118, -400), arrowprops=dict(arrowstyle="-|>", color=GREEN, lw=0.9))
    save(fig, "h2-curve")


def fig_overlap():
    fig, ax = canvas(7.2, 3.9, (0, 14.4), (-0.2, 7.6))
    # s + s
    title(ax, 3.4, 7.25, "σ bonds: overlap head-on, along the axis", BLUE, fs=10)
    title(ax, 11.2, 7.25, "π bond: overlap side by side", ORANGE, fs=10)
    y = 5.6
    for x in (1.0, 1.75):
        sorb(ax, x, y, 0.55)
        nucleus(ax, x, y)
    ax.text(1.38, y - 1.0, "s + s   (H₂)", ha="center", va="center", fontsize=9.5)
    sorb(ax, 3.9, y, 0.55)
    nucleus(ax, 3.9, y)
    porb(ax, 5.35, y, 180, 1.0, 0.8)
    nucleus(ax, 5.35, y)
    ax.text(4.6, y - 1.0, "s + p   (HCl)", ha="center", va="center", fontsize=9.5)
    y2 = 2.4
    porb(ax, 1.4, y2, 0, 1.0, 0.8, flip=True)
    porb(ax, 2.9, y2, 180, 1.0, 0.8, flip=True)
    for x in (1.4, 2.9):
        nucleus(ax, x, y2)
    ax.text(2.15, y2 - 1.0, "p + p end to end   (Cl₂)", ha="center", va="center", fontsize=9.5)
    for yy, xe in ((y, 6.6), (y2, 4.2)):
        ax.plot([0.1, xe], [yy, yy], color=MUTED, lw=0.7, ls=(0, (3, 3)), zorder=1)
    ax.text(5.95, 2.4, "the shared density sits\nright on the line\nbetween the nuclei", ha="center", va="center",
            fontsize=8.5, color=BLUE)
    # pi
    ax.plot([7.6, 7.6], [0.4, 6.9], color=GRID, lw=1.0)
    xa, xb, yp = 9.9, 11.4, 4.2
    for x in (xa, xb):
        porb(ax, x, yp, 90, 1.35, 0.95)
        nucleus(ax, x, yp, dy=-0.12, dx=0.3)
    ax.plot([8.3, 13.6], [yp, yp], color=MUTED, lw=0.7, ls=(0, (3, 3)), zorder=1)
    ax.text(13.65, yp, "internuclear\naxis", ha="left", va="center", fontsize=8, color=MUTED)
    ax.add_patch(Rectangle((xa, yp + 0.55), xb - xa, 0.6, facecolor=GREEN, alpha=0.18, edgecolor="none", zorder=1))
    ax.add_patch(Rectangle((xa, yp - 1.15), xb - xa, 0.6, facecolor=GREEN, alpha=0.18, edgecolor="none", zorder=1))
    ax.text((xa + xb) / 2, yp + 1.75, "overlap above", ha="center", va="center", fontsize=8.5, color=GREEN)
    ax.text((xa + xb) / 2, yp - 1.75, "overlap below", ha="center", va="center", fontsize=8.5, color=GREEN)
    ax.text(10.65, 1.25, "p + p side by side\nno density on the axis itself\n(that's a nodal plane)", ha="center",
            va="center", fontsize=8.5, color=ORANGE)
    save(fig, "overlap")


def fig_count():
    fig, ax = canvas(6.4, 2.6, (0, 12.8), (0.2, 5.4))
    c1, c2, c3, n = (3.2, 2.8), (5.6, 2.8), (8.0, 2.8), (10.4, 2.8)
    hs = [(2.0, 4.4), (2.0, 1.2), (5.6, 4.6)]

    def bond(p, q, kind, k=0, total=1):
        dx, dy = q[0] - p[0], q[1] - p[1]
        L = math.hypot(dx, dy)
        nx, ny = -dy / L, dx / L
        off = (k - (total - 1) / 2) * 0.17
        sh = 0.42
        ax.plot([p[0] + dx / L * sh + nx * off, q[0] - dx / L * sh + nx * off],
                [p[1] + dy / L * sh + ny * off, q[1] - dy / L * sh + ny * off],
                color=BLUE if kind == "s" else ORANGE, lw=2.4 if kind == "s" else 2.0, solid_capstyle="round", zorder=2)

    for h in hs[:2]:
        bond(c1, h, "s")
    bond(c2, hs[2], "s")
    bond(c1, c2, "s", 0, 2)
    bond(c1, c2, "p", 1, 2)
    bond(c2, c3, "s")
    bond(c3, n, "s", 1, 3)
    bond(c3, n, "p", 0, 3)
    bond(c3, n, "p", 2, 3)
    for (x, y), t in zip((c1, c2, c3, n), ("C", "C", "C", "N")):
        ax.text(x, y, t, ha="center", va="center", fontsize=15, color=INK, zorder=4)
    for x, y in hs:
        ax.text(x, y, "H", ha="center", va="center", fontsize=15, color=INK, zorder=4)
    ax.text(n[0] + 0.45, n[1], ":", ha="center", va="center", fontsize=15, color=INK)
    ax.plot([7.2, 7.9], [4.9, 4.9], color=BLUE, lw=2.4)
    ax.text(8.05, 4.9, "σ bond (6 of them)", ha="left", va="center", fontsize=9.5, color=BLUE)
    ax.plot([7.2, 7.9], [4.3, 4.3], color=ORANGE, lw=2.0)
    ax.text(8.05, 4.3, "π bond (3 of them)", ha="left", va="center", fontsize=9.5, color=ORANGE)
    ax.text(4.4, 0.75, "double bond = 1σ + 1π", ha="center", va="center", fontsize=9, color=MUTED)
    ax.text(9.2, 1.75, "triple bond = 1σ + 2π", ha="center", va="center", fontsize=9, color=MUTED)
    save(fig, "count")


# ---------------------------------------------------------------- 8.2

def h_atom(ax, x, y, r=0.32):
    sorb(ax, x, y, r, PLUS, 0.45, z=3)
    nucleus(ax, x, y, "H", r=0.05, fs=8.5, dy=-r - 0.04)


def fig_pure_vs_hybrid():
    fig, ax = canvas(7.0, 3.3, (0, 14), (-0.4, 6.2))
    title(ax, 3.4, 5.85, "if O used plain p orbitals", MUTED, fs=10)
    title(ax, 10.6, 5.85, "what we actually measure", GREEN, fs=10)
    ox, oy = 2.6, 2.2
    porb(ax, ox, oy, 0, 1.35, 0.95, flip=False)
    porb(ax, ox, oy, 90, 1.35, 0.95, flip=False)
    nucleus(ax, ox, oy, "O", dx=-0.42, dy=-0.25)
    h_atom(ax, ox + 1.62, oy)
    h_atom(ax, ox, oy + 1.62)
    ax.add_patch(matplotlib.patches.Arc((ox, oy), 1.2, 1.2, theta1=0, theta2=90, color=ORANGE, lw=1.4, zorder=7))
    ax.text(ox + 0.95, oy + 0.85, "90°", ha="left", va="bottom", fontsize=10, color=ORANGE, zorder=7)
    ax.text(3.4, 0.0, "the two 2p orbitals are at 90° to each other,\nso the H–O–H angle should be 90°",
            ha="center", va="center", fontsize=8.8, color=MUTED)
    ax.plot([7.0, 7.0], [0.2, 5.6], color=GRID, lw=1.0)
    ox, oy = 10.6, 2.9
    half = math.radians(104.5 / 2)
    for sgn in (-1, 1):
        ang = -90 + sgn * 52.25
        hx, hy = ox + 1.55 * math.cos(math.radians(ang)), oy + 1.55 * math.sin(math.radians(ang))
        ax.plot([ox, hx], [oy, hy], color=INK, lw=2.2, zorder=4)
        ax.add_patch(Circle((hx, hy), 0.3, facecolor="white", edgecolor=INK, lw=1.0, zorder=5))
        ax.text(hx, hy, "H", ha="center", va="center", fontsize=10, zorder=6)
    ax.add_patch(Circle((ox, oy), 0.42, facecolor=ATOM["O"][0], edgecolor=INK, lw=1.0, zorder=5))
    ax.text(ox, oy, "O", ha="center", va="center", fontsize=11, color="white", zorder=6, fontweight="bold")
    ax.add_patch(matplotlib.patches.Arc((ox, oy), 1.9, 1.9, theta1=-90 - 52.25, theta2=-90 + 52.25, color=GREEN,
                                        lw=1.4, zorder=3))
    ax.text(ox, oy - 1.25, "104.5°", ha="center", va="center", fontsize=10, color=GREEN)
    for dx in (-0.12, 0.12):
        ax.plot([ox - 0.42 + dx, ox - 0.42 + dx], [oy + 0.78, oy + 0.78], "o", color=INK, ms=3)
        ax.plot([ox + 0.42 + dx, ox + 0.42 + dx], [oy + 0.78, oy + 0.78], "o", color=INK, ms=3)
    ax.text(10.6, 0.0, "close to the 109.5° tetrahedral angle,\nso O must be using different orbitals",
            ha="center", va="center", fontsize=8.8, color=MUTED)
    save(fig, "pure-vs-hybrid")


def fig_sp_mix():
    fig, ax = canvas(7.2, 2.6, (0, 15.2), (-0.6, 4.6))
    y = 2.3
    sorb(ax, 1.1, y, 0.7)
    nucleus(ax, 1.1, y)
    ax.text(1.1, y - 1.35, "2s", ha="center", va="center", fontsize=10)
    ax.text(2.35, y, "+", ha="center", va="center", fontsize=18)
    porb(ax, 4.1, y, 0, 1.15, 0.85)
    nucleus(ax, 4.1, y)
    ax.text(4.1, y - 1.35, "2p", ha="center", va="center", fontsize=10)
    arrow(ax, 5.75, y, 7.05, y, lw=1.8, ms=14)
    ax.text(6.4, y + 0.45, "mix", ha="center", va="center", fontsize=9, color=MUTED)
    hybrid(ax, 8.4, y, 0, 1.6, 1.15)
    nucleus(ax, 8.4, y)
    ax.text(8.75, y - 1.35, "sp", ha="center", va="center", fontsize=10)
    ax.text(10.3, y, "+", ha="center", va="center", fontsize=18)
    hybrid(ax, 12.4, y, 180, 1.6, 1.15)
    nucleus(ax, 12.4, y)
    ax.text(12.05, y - 1.35, "sp", ha="center", va="center", fontsize=10)
    ax.text(7.6, -0.3, "the 2s adds to the right lobe of the 2p in one hybrid and to the left lobe in the other,\n"
            "so we get two lopsided orbitals pointing opposite ways", ha="center", va="center", fontsize=8.6,
            color=MUTED)
    ax.text(15.1, y + 1.55, "2 orbitals in → 2 orbitals out", ha="right", va="center", fontsize=9, color=GREEN)
    save(fig, "sp-mix")


def fig_hybrid_shapes():
    fig, ax = canvas(7.0, 4.75, (0, 17.5), (-1.2, 11.0))
    specs = [
        ("sp", "linear, 180°", 2.6, 8.2, [(0, 1, 1), (180, 1, 1)]),
        ("sp²", "trigonal planar, 120°", 8.75, 8.2, [(90, 1, 1), (210, 1, 1), (330, 1, 1)]),
        ("sp³", "tetrahedral, 109.5°", 14.9, 8.2, [(90, 1, 1), (205, 1, 1), (335, 1, 1), (262, 0.7, 0.7)]),
        ("sp³d", "trigonal bipyramidal, 90° and 120°", 5.0, 2.7, [(90, 1, 1), (270, 1, 1), (180, 0.95, 1),
                                                                  (330, 0.85, 0.85), (35, 0.6, 0.6)]),
        ("sp³d²", "octahedral, 90°", 12.5, 2.7, [(90, 1, 1), (270, 1, 1), (0, 1, 1), (180, 1, 1),
                                                 (225, 0.62, 0.7), (45, 0.62, 0.7)]),
    ]
    colors = [BLUE, VIOLET, AQUA, ORANGE, MAGENTA]
    for (name, geo, cx, cy, lobes), col in zip(specs, colors):
        for ang, ln, a in sorted(lobes, key=lambda t: t[1]):
            lobe(ax, cx, cy, ang, 1.8 * ln, 0.95 * min(1, ln + 0.15), col, alpha=0.5 * a, z=2 + ln)
        nucleus(ax, cx, cy, z=8)
        ax.text(cx, cy - 2.25, name, ha="center", va="center", fontsize=12, color=col, fontweight="bold")
        ax.text(cx, cy - 2.85, geo, ha="center", va="center", fontsize=8.8, color=MUTED)
    ax.plot([0.3, 17.2], [4.85, 4.85], color=GRID, lw=0.8)
    ax.text(8.75, -0.95, "lighter, shorter lobes point back into the page; the small back lobes are left off",
            ha="center", va="center", fontsize=8.3, color=MUTED)
    save(fig, "hybrid-shapes")


def fig_hyb_energy():
    fig, ax = canvas(6.8, 3.6, (-0.8, 18.6), (-1.1, 7.9))
    panels = [("Be in BeCl₂", "sp", 2, 2, 3.4, 2), ("B in BF₃", "sp²", 3, 3, 9.5, 1), ("C in CH₄", "sp³", 4, 4, 15.6, 0)]
    y2s, y2p, yh, ylo = 1.2, 4.6, 3.2, 5.9
    for name, hname, nh, ne, cx, nleft in panels:
        title(ax, cx, 7.5, name, INK, fs=11.5)
        gx, hx = cx - 1.75, cx + 1.25
        level(ax, gx, y2s, 0.5, 2)
        ax.text(gx - 0.42, y2s, "2s", ha="right", va="center", fontsize=10.5)
        levels(ax, gx, y2p, 3, ne - 2, w=0.42, gap=0.12)
        ax.text(gx - 1.0, y2p, "2p", ha="right", va="center", fontsize=10.5)
        arrow(ax, gx + 0.85, 2.1, hx - 1.05, 2.1, color=MUTED, lw=1.2, ms=10)
        ax.text((gx + hx) / 2 - 0.1, 1.65, "hybridize", ha="center", va="center", fontsize=9.5, color=MUTED)
        levels(ax, hx, yh, nh, ne, w=0.42, gap=0.12, color=BLUE)
        ax.text(hx, yh + 0.42, f"{nh} {hname}", ha="center", va="bottom", fontsize=10.5, color=BLUE)
        if nleft:
            levels(ax, hx, ylo, nleft, 0, w=0.42, gap=0.12, color=ORANGE)
            ax.text(hx, ylo + 0.32, f"{nleft} p left over", ha="center", va="bottom", fontsize=10, color=ORANGE)
        ax.text(gx, 0.15, "ground\nstate", ha="center", va="center", fontsize=9.5, color=MUTED, linespacing=1.0)
        ax.text(hx, 0.15, "hybrid-\nized", ha="center", va="center", fontsize=9.5, color=MUTED, linespacing=1.0)
    arrow(ax, -0.15, 0.6, -0.15, 6.6, color=MUTED, lw=1.0, ms=9)
    ax.text(-0.55, 3.4, "energy", rotation=90, ha="center", va="center", fontsize=10.5, color=MUTED)
    ax.text(9.5, -0.95, "each half-filled hybrid makes one σ bond; leftover p orbitals\nare what π bonds use in other molecules", ha="center", va="center", fontsize=10, color=MUTED)
    save(fig, "hyb-energy")


def sp3_atom(ax, cx, cy, el, n_h, angles, color, lens):
    for i, (ang, ln) in enumerate(zip(angles, lens)):
        lp = i >= n_h
        lobe(ax, cx, cy, ang, 1.45 * ln, 0.85 * min(1, ln + 0.2), ORANGE if lp else color,
             alpha=0.5 if ln > 0.8 else 0.32, z=2 + ln)
        a = math.radians(ang)
        if lp:
            px, py = cx + 0.85 * ln * math.cos(a), cy + 0.85 * ln * math.sin(a)
            for d in (-0.1, 0.1):
                ax.plot([px - d * math.sin(a)], [py + d * math.cos(a)], "o", color=INK, ms=3.2, zorder=8)
        else:
            hx, hy = cx + 1.75 * ln * math.cos(a), cy + 1.75 * ln * math.sin(a)
            sorb(ax, hx, hy, 0.33, AQUA, 0.45, z=3 + ln)
            ax.plot([hx], [hy], "o", color=INK, ms=2.5, zorder=8)
            ax.text(hx + 0.32 * math.cos(a) + 0.18, hy + 0.32 * math.sin(a) - 0.1, "H", ha="left", va="top",
                    fontsize=8.5, zorder=8)
    nucleus(ax, cx, cy, z=9)
    ax.text(cx - 0.55, cy + 0.05, el, ha="center", va="center", fontsize=11, zorder=9, fontweight="bold",
            bbox=dict(boxstyle="round,pad=0.15", fc="white", ec="none", alpha=0.85))


# ---------------------------------------------------------------- 8.3

def plane(ax, cx, cy, w, h, skew=0.9):
    pts = [(cx - w / 2 - skew / 2, cy - h / 2), (cx + w / 2 - skew / 2, cy - h / 2),
           (cx + w / 2 + skew / 2, cy + h / 2), (cx - w / 2 + skew / 2, cy + h / 2)]
    ax.add_patch(Polygon(pts, closed=True, facecolor=SOFT_GRAY, edgecolor=GRID, lw=1.0, zorder=0))


def stick(ax, p, q, color=INK, lw=2.2, z=4):
    ax.plot([p[0], q[0]], [p[1], q[1]], color=color, lw=lw, solid_capstyle="round", zorder=z)


def ball(ax, x, y, t, fc="white", tc=INK, r=0.3, fs=9.5, z=7):
    ax.add_patch(Circle((x, y), r, facecolor=fc, edgecolor=INK, lw=1.0, zorder=z))
    ax.text(x, y, t, ha="center", va="center", fontsize=fs, color=tc, zorder=z + 1)


def sausage(ax, x0, x1, y, h, color=GREEN, alpha=0.35, z=1):
    ax.add_patch(FancyBboxPatch((x0, y - h / 2), x1 - x0, h, boxstyle=f"round,pad=0,rounding_size={h / 2}",
                                facecolor=color, alpha=alpha, edgecolor=color, lw=1.0, zorder=z))


def ethene_frame(ax, ox, oy, sep=1.7):
    c1, c2 = (ox - sep / 2, oy), (ox + sep / 2, oy)
    hs = [(c1[0] - 1.05, oy + 0.55), (c1[0] - 0.75, oy - 0.65), (c2[0] + 0.75, oy + 0.65), (c2[0] + 1.05, oy - 0.55)]
    for h, c in zip(hs, (c1, c1, c2, c2)):
        stick(ax, c, h, BLUE)
        ball(ax, *h, "H", r=0.26, fs=8.5)
    stick(ax, c1, c2, BLUE)
    return c1, c2


def fig_ethene():
    fig, ax = canvas(7.2, 3.3, (0, 15.2), (-0.5, 6.4))
    title(ax, 3.6, 6.05, "σ framework + one p on each C", INK, fs=10)
    title(ax, 11.4, 6.05, "the π bond they make", ORANGE, fs=10)
    for ox in (3.6, 11.4):
        plane(ax, ox, 2.9, 5.0, 1.9)
    c1, c2 = ethene_frame(ax, 3.6, 2.9)
    for c in (c1, c2):
        porb(ax, c[0], c[1], 90, 1.55, 0.85, z=5, alpha=0.5)
        ball(ax, *c, "C", fc=ATOM["C"][0], tc="white", r=0.3)
    ax.text(3.6, 0.35, "each C is sp²: three σ bonds (blue) in the plane,\nand its leftover 2p sticks up and down",
            ha="center", va="center", fontsize=8.6, color=MUTED)
    d1, d2 = ethene_frame(ax, 11.4, 2.9)
    sausage(ax, d1[0] - 0.35, d2[0] + 0.35, 2.9 + 0.95, 0.85, ORANGE, 0.35, z=5)
    sausage(ax, d1[0] - 0.35, d2[0] + 0.35, 2.9 - 0.95, 0.85, ORANGE, 0.35, z=5)
    for c in (d1, d2):
        ball(ax, *c, "C", fc=ATOM["C"][0], tc="white", r=0.3)
    ax.text(d2[0] + 1.6, 2.9 + 1.05, "π (above)", ha="left", va="center", fontsize=8.8, color=ORANGE)
    ax.text(d2[0] + 1.6, 2.9 - 1.05, "π (below)", ha="left", va="center", fontsize=8.8, color=ORANGE)
    ax.text(11.4, 0.35, "the two halves above and below the plane\nare ONE π bond holding 2 electrons",
            ha="center", va="center", fontsize=8.6, color=MUTED)
    ax.plot([7.5, 7.5], [0.0, 5.8], color=GRID, lw=1.0)
    save(fig, "ethene")


def fig_ethyne():
    fig, ax = canvas(7.2, 3.3, (0, 15.2), (-0.5, 6.4))
    title(ax, 3.6, 6.05, "two leftover p orbitals on each sp C", INK, fs=10)
    title(ax, 11.4, 6.05, "two π bonds at 90° to each other", ORANGE, fs=10)
    y = 2.9
    for ox, show_p in ((3.6, True), (11.4, False)):
        a, b = (ox - 0.85, y), (ox + 0.85, y)
        h1, h2 = (ox - 2.4, y), (ox + 2.4, y)
        stick(ax, h1, a, BLUE)
        stick(ax, a, b, BLUE)
        stick(ax, b, h2, BLUE)
        if show_p:
            for c in (a, b):
                porb(ax, c[0], c[1], 90, 1.5, 0.8, z=5, alpha=0.5)
                lobe(ax, c[0], c[1], 225, 1.0, 0.6, VIOLET, 0.35, z=4)
                lobe(ax, c[0], c[1], 45, 1.0, 0.6, VIOLET, 0.55, z=6)
        else:
            sausage(ax, a[0] - 0.35, b[0] + 0.35, y + 0.95, 0.8, ORANGE, 0.35, z=5)
            sausage(ax, a[0] - 0.35, b[0] + 0.35, y - 0.95, 0.8, ORANGE, 0.35, z=5)
            for dx, dy, al, z in ((0.55, 0.55, 0.45, 6), (-0.55, -0.55, 0.3, 3)):
                pts = [(a[0] - 0.2 + dx, a[1] + dy), (b[0] + 0.2 + dx, b[1] + dy)]
                ax.plot([p[0] for p in pts], [p[1] for p in pts], color=VIOLET, lw=14, alpha=al,
                        solid_capstyle="round", zorder=z)
            ax.text(ox, y + 1.75, "π₁: above and below", ha="center", va="center", fontsize=8.5, color=ORANGE)
            ax.text(ox, y - 1.75, "π₂: in front and behind", ha="center", va="center", fontsize=8.5, color=VIOLET)
        for c in (a, b):
            ball(ax, *c, "C", fc=ATOM["C"][0], tc="white", r=0.3)
        for h in (h1, h2):
            ball(ax, *h, "H", r=0.26, fs=8.5)
    ax.text(3.6, 0.35, "orange/blue p points up and down,\nviolet p points in and out of the page",
            ha="center", va="center", fontsize=8.6, color=MUTED)
    ax.text(11.4, 0.35, "triple bond = 1 σ + 2 π, and the π electrons\nmake a cylinder around the C–C axis",
            ha="center", va="center", fontsize=8.6, color=MUTED)
    ax.plot([7.5, 7.5], [0.0, 5.8], color=GRID, lw=1.0)
    save(fig, "ethyne")


def fig_rotation():
    fig, ax = canvas(7.0, 3.0, (0, 14.6), (-0.5, 5.8))
    title(ax, 3.5, 5.45, "p orbitals parallel", GREEN, fs=10)
    title(ax, 11.0, 5.45, "one end twisted 90°", RED, fs=10)
    y = 2.6
    a, b = (2.7, y), (4.3, y)
    stick(ax, a, b, BLUE)
    porb(ax, a[0], y, 90, 1.5, 0.85, z=5)
    porb(ax, b[0], y, 90, 1.5, 0.85, z=5)
    for c in (a, b):
        ball(ax, *c, "C", fc=ATOM["C"][0], tc="white", r=0.3)
    ax.text(3.5, 0.2, "side-by-side overlap → π bond", ha="center", va="center", fontsize=9, color=GREEN)
    a, b = (10.2, y), (11.8, y)
    stick(ax, a, b, BLUE)
    porb(ax, a[0], y, 90, 1.5, 0.85, z=5)
    lobe(ax, b[0], y, 20, 1.1, 0.7, PLUS, 0.55, z=6)
    lobe(ax, b[0], y, 200, 1.1, 0.7, MINUS, 0.35, z=3)
    for c in (a, b):
        ball(ax, *c, "C", fc=ATOM["C"][0], tc="white", r=0.3)
    ax.text(11.0, 0.2, "no overlap → π bond broken", ha="center", va="center", fontsize=9, color=RED)
    arrow(ax, 6.0, y, 8.6, y, lw=1.6)
    ax.text(7.3, y + 0.45, "rotate one C", ha="center", va="center", fontsize=8.8, color=MUTED)
    ax.text(7.3, y - 0.55, "costs ≈ 266 kJ/mol", ha="center", va="center", fontsize=8.8, color=MUTED)
    ax.add_patch(matplotlib.patches.Arc((b[0], y), 2.3, 0.9, theta1=-60, theta2=60, color=MUTED, lw=1.0, ls="--"))
    save(fig, "rotation")


def hexagon(ax, cx, cy, r, sy=1.0, rot=90):
    return [(cx + r * math.cos(math.radians(rot + 60 * i)), cy + r * sy * math.sin(math.radians(rot + 60 * i)))
            for i in range(6)]


def fig_benzene():
    fig, ax = canvas(7.4, 3.0, (0, 17.4), (-0.6, 6.4))
    title(ax, 4.2, 6.05, "two resonance structures", INK, fs=10)
    title(ax, 13.0, 6.05, "what's really there", ORANGE, fs=10)
    for cx, start in ((2.2, 0), (6.2, 1)):
        pts = hexagon(ax, cx, 3.0, 1.35)
        for i in range(6):
            p, q = pts[i], pts[(i + 1) % 6]
            stick(ax, p, q, INK, 1.8)
            if i % 2 == start:
                mx, my = (p[0] + q[0]) / 2, (p[1] + q[1]) / 2
                k = 0.78
                stick(ax, (cx + (p[0] - cx) * k + (mx - cx) * 0.0, 3.0 + (p[1] - 3.0) * k),
                      (cx + (q[0] - cx) * k, 3.0 + (q[1] - 3.0) * k), ORANGE, 1.8)
    ax.text(4.2, 3.0, "⟷", ha="center", va="center", fontsize=20, color=INK)
    ax.text(4.2, 0.6, "neither one is right by itself", ha="center", va="center", fontsize=8.8, color=MUTED)
    ax.plot([8.6, 8.6], [0.0, 5.8], color=GRID, lw=1.0)
    cx, cy = 13.0, 2.9
    pts = hexagon(ax, cx, cy, 2.2, sy=0.42, rot=0)
    ax.add_patch(matplotlib.patches.Ellipse((cx, cy + 0.9), 4.9, 1.35, facecolor=ORANGE, alpha=0.18,
                                            edgecolor=ORANGE, lw=1.0, zorder=1))
    ax.add_patch(matplotlib.patches.Ellipse((cx, cy + 0.9), 2.3, 0.5, facecolor="white", edgecolor=ORANGE, lw=0.8,
                                            zorder=1.5))
    for i, p in enumerate(pts):
        porb(ax, p[0], p[1], 90, 0.95, 0.5, z=2 + (1 if p[1] < cy else 0), alpha=0.45)
    for i in range(6):
        stick(ax, pts[i], pts[(i + 1) % 6], BLUE, 2.0, z=4)
    for p in pts:
        ax.add_patch(Circle(p, 0.2, facecolor=ATOM["C"][0], edgecolor=INK, lw=0.8, zorder=5))
    ax.add_patch(matplotlib.patches.Ellipse((cx, cy - 0.9), 4.9, 1.35, facecolor=ORANGE, alpha=0.18,
                                            edgecolor=ORANGE, lw=1.0, zorder=0.5))
    ax.text(cx + 2.65, cy + 1.25, "π ring\nabove", ha="left", va="center", fontsize=8.5, color=ORANGE)
    ax.text(cx + 2.65, cy - 1.25, "π ring\nbelow", ha="left", va="center", fontsize=8.5, color=ORANGE)
    ax.text(13.0, 0.0, "six p orbitals overlap all the way around, so the\n6 π electrons are shared by all six C atoms",
            ha="center", va="center", fontsize=8.6, color=MUTED)
    save(fig, "benzene")


# ---------------------------------------------------------------- 8.4

def connect(ax, x0, y0, x1, y1):
    ax.plot([x0, x1], [y0, y1], color=MUTED, lw=0.8, ls=(0, (3, 2.5)), zorder=1)


def mo_diagram(ax, cx, atomic, mos, half=2.6, w=0.55, gap=0.12, fs=9, atom_names=("", "")):
    """atomic: [(label, y, n, ne_each_side)], mos: [(label, y, n, ne, color, kind)] kind 'b' or 'a'."""
    lx, rx = cx - half, cx + half
    ends = {}
    for lab, y, n, ne in atomic:
        tot = n * w + (n - 1) * gap
        levels(ax, lx, y, n, ne, w=w, gap=gap)
        levels(ax, rx, y, n, ne, w=w, gap=gap)
        ax.text(lx - tot / 2 - 0.15, y, lab, ha="right", va="center", fontsize=fs)
        ax.text(rx + tot / 2 + 0.15, y, lab, ha="left", va="center", fontsize=fs)
        ends[lab[-2:] if len(lab) > 2 else lab] = (y, tot)
    for lab, y, n, ne, col, src in mos:
        tot = n * w + (n - 1) * gap
        levels(ax, cx, y, n, ne, w=w, gap=gap, color=col)
        ax.text(cx + tot / 2 + 0.3, y, lab, ha="left", va="center", fontsize=fs, color=col, zorder=6,
                bbox=dict(boxstyle="square,pad=0.08", fc="white", ec="none"))
        ay, atot = ends[src]
        connect(ax, lx + atot / 2 + 0.05, ay, cx - tot / 2 - 0.05, y)
        connect(ax, rx - atot / 2 - 0.05, ay, cx + tot / 2 + 0.05, y)
    if atom_names[0]:
        ax.text(lx, atomic[0][1] - 0.85, atom_names[0], ha="center", va="center", fontsize=fs, color=MUTED)
        ax.text(rx, atomic[0][1] - 0.85, atom_names[1], ha="center", va="center", fontsize=fs, color=MUTED)


def fig_mo_1s():
    fig, ax = canvas(7.0, 3.5, (0, 14), (-0.4, 6.7))
    lx, rx, cx = 2.0, 12.0, 7.0
    ya, yb, yab = 3.2, 1.2, 5.3
    for x in (lx, rx):
        sorb(ax, x - 1.15 if x < cx else x + 1.15, ya, 0.5)
        nucleus(ax, x - 1.15 if x < cx else x + 1.15, ya)
        level(ax, x, ya, 0.8)
        ax.text(x, ya - 0.4, "1s", ha="center", va="top", fontsize=9.5)
    level(ax, cx, yb, 0.8, color=BLUE)
    level(ax, cx, yab, 0.8, color=ORANGE)
    for y in (yb, yab):
        connect(ax, lx + 0.45, ya, cx - 0.45, y)
        connect(ax, rx - 0.45, ya, cx + 0.45, y)
    # sigma bonding picture: one peanut around both nuclei
    bx = cx - 2.1
    ax.add_patch(matplotlib.patches.Ellipse((bx, yb), 2.1, 1.0, facecolor=BLUE, alpha=0.5, edgecolor=BLUE, lw=1.0))
    for d in (-0.38, 0.38):
        nucleus(ax, bx + d, yb)
    ax.text(cx + 0.55, yb, "σ₁ₛ", ha="left", va="center", fontsize=10, color=BLUE)
    ax.text(8.9, 0.35, "bonding: the waves add, so density piles up\nbetween the nuclei and the energy drops",
            ha="left", va="center", fontsize=8.6, color=BLUE)
    ax2 = cx - 2.1
    sorb(ax, ax2 - 0.52, yab, 0.45)
    sorb(ax, ax2 + 0.52, yab, 0.45, MINUS)
    for d in (-0.38, 0.38):
        nucleus(ax, ax2 + d, yab)
    ax.plot([ax2, ax2], [yab - 0.7, yab + 0.7], color=INK, lw=1.0, ls="--")
    ax.text(ax2, yab + 0.85, "node", ha="center", va="bottom", fontsize=8, color=MUTED)
    ax.text(cx + 0.55, yab, "σ*₁ₛ", ha="left", va="center", fontsize=10, color=ORANGE)
    ax.text(8.9, 6.2, "antibonding: the waves cancel, so there's a\nnode between the nuclei and the energy rises",
            ha="left", va="center", fontsize=8.6, color=ORANGE)
    ax.text(lx, ya - 1.05, "H atom", ha="center", va="center", fontsize=9, color=MUTED)
    ax.text(rx, ya - 1.05, "H atom", ha="center", va="center", fontsize=9, color=MUTED)
    arrow(ax, 0.3, 0.2, 0.3, 6.3, color=MUTED, lw=1.0, ms=9)
    ax.text(0.0, 3.2, "energy", rotation=90, ha="center", va="center", fontsize=9, color=MUTED)
    save(fig, "mo-1s")


def fig_mo_2p():
    fig, ax = canvas(7.2, 4.2, (0, 15.4), (-0.3, 8.8))
    title(ax, 4.0, 8.45, "end to end (along the axis)", INK, fs=10)
    title(ax, 11.6, 8.45, "side by side", INK, fs=10)
    ax.plot([7.8, 7.8], [0.2, 8.0], color=GRID, lw=1.0)
    yt, yb = 6.0, 2.0
    # sigma* 2p: inner lobes opposite phase
    x1, x2 = 3.05, 4.95
    porb(ax, x1, yt, 0, 1.0, 0.75, flip=False)
    porb(ax, x2, yt, 0, 1.0, 0.75, flip=False)
    for x in (x1, x2):
        nucleus(ax, x, yt)
    ax.plot([4.0, 4.0], [yt - 0.75, yt + 0.75], color=INK, lw=1.0, ls="--")
    ax.text(4.0, yt - 1.35, "σ*₂ₚ  (subtract: node between nuclei)", ha="center", va="center", fontsize=9,
            color=ORANGE)
    # sigma 2p: inner lobes same phase, merged
    porb(ax, x1 + 0.3, yb, 0, 1.0, 0.75, flip=False)
    porb(ax, x2 - 0.3, yb, 180, 1.0, 0.75, flip=False)
    x1b, x2b = x1 + 0.3, x2 - 0.3
    ax.add_patch(matplotlib.patches.Ellipse((4.0, yb), 1.5, 0.85, facecolor=PLUS, alpha=0.45, edgecolor="none"))
    for x in (x1b, x2b):
        nucleus(ax, x, yb)
    ax.text(4.0, yb - 1.35, "σ₂ₚ  (add: density between nuclei)", ha="center", va="center", fontsize=9,
            color=BLUE)
    # pi* 2p
    p1, p2 = 10.95, 12.25
    porb(ax, p1, yt, 90, 1.05, 0.8)
    porb(ax, p2, yt, 90, 1.05, 0.8, flip=True)
    for x in (p1, p2):
        nucleus(ax, x, yt)
    ax.plot([11.6, 11.6], [yt - 1.0, yt + 1.0], color=INK, lw=1.0, ls="--")
    ax.plot([10.1, 13.1], [yt, yt], color=INK, lw=0.8, ls=":")
    ax.text(11.6, yt - 1.45, "π*₂ₚ  (subtract: two nodes)", ha="center", va="center", fontsize=9, color=ORANGE)
    # pi 2p
    for x in (p1, p2):
        porb(ax, x, yb, 90, 1.05, 0.8)
    sausage(ax, p1 - 0.25, p2 + 0.25, yb + 0.6, 0.65, PLUS, 0.35, z=1)
    sausage(ax, p1 - 0.25, p2 + 0.25, yb - 0.6, 0.65, MINUS, 0.35, z=1)
    for x in (p1, p2):
        nucleus(ax, x, yb)
    ax.plot([10.1, 13.1], [yb, yb], color=INK, lw=0.8, ls=":")
    ax.text(11.6, yb - 1.45, "π₂ₚ  (add: density above and below)", ha="center", va="center", fontsize=9,
            color=BLUE)
    ax.text(7.7, -0.15, "blue and orange are the two phases (signs) of the wave; dashed lines are nodes",
            ha="center", va="center", fontsize=8.4, color=MUTED)
    save(fig, "mo-2p")


def fig_h2_he2():
    fig, ax = canvas(7.2, 3.0, (0, 16), (-0.6, 6.0))
    for cx, ne, name, bo in ((4.0, 1, "H₂", "bond order = (2 − 0)/2 = 1"),
                             (12.0, 2, "He₂", "bond order = (2 − 2)/2 = 0")):
        mo_diagram(ax, cx, [("1s", 2.9, 1, ne)],
                   [("σ*₁ₛ", 4.3, 1, 2 * ne - 2, ORANGE, "1s"), ("σ₁ₛ", 1.5, 1, 2, BLUE, "1s")],
                   half=2.3, w=0.65)
        title(ax, cx, 5.6, name, INK, fs=11)
        ax.text(cx, 0.3, bo, ha="center", va="center", fontsize=9.5, color=GREEN if ne == 1 else RED)
    ax.text(12.0, -0.45, "the antibonding pair cancels the bonding\npair, so He₂ doesn't hold together",
            ha="center", va="center", fontsize=8.3, color=MUTED)
    ax.plot([8.0, 8.0], [0.0, 5.6], color=GRID, lw=1.0)
    save(fig, "h2-he2")


def fig_o2_mo():
    fig, ax = canvas(6.6, 5.0, (0, 13), (-0.6, 9.4))
    cx = 6.2
    mo_diagram(ax, cx, [("2s", 1.4, 1, 2), ("2p", 5.6, 3, 4)],
               [("σ*₂ₚ", 8.6, 1, 0, ORANGE, "2p"), ("π*₂ₚ", 7.2, 2, 2, ORANGE, "2p"),
                ("π₂ₚ", 4.5, 2, 4, BLUE, "2p"), ("σ₂ₚ", 3.5, 1, 2, BLUE, "2p"),
                ("σ*₂ₛ", 2.1, 1, 2, ORANGE, "2s"), ("σ₂ₛ", 0.6, 1, 2, BLUE, "2s")],
               half=3.6, w=0.5, atom_names=("O atom", "O atom"))
    ax.text(cx, -0.35, "O₂ molecule", ha="center", va="center", fontsize=9, color=MUTED)
    ax.add_patch(FancyBboxPatch((cx - 0.7, 6.8), 2.25, 0.85, boxstyle="round,pad=0.05,rounding_size=0.15",
                                facecolor="none", edgecolor=GREEN, lw=1.2, ls="--", zorder=7))
    ax.text(12.2, 7.6, "2 unpaired\nelectrons, so\nO₂ is\nparamagnetic", ha="center", va="center", fontsize=8.6, multialignment="center",
            color=GREEN)
    arrow(ax, 0.2, 0.2, 0.2, 9.0, color=MUTED, lw=1.0, ms=9)
    ax.text(-0.15, 4.6, "energy", rotation=90, ha="center", va="center", fontsize=9, color=MUTED)
    save(fig, "o2-mo")


def fig_mixing():
    fig, ax = canvas(7.0, 3.6, (0, 14), (-0.5, 7.2))
    orders = [("Li₂, Be₂, B₂, C₂, N₂", 3.5, [("σ*₂ₚ", 6.2, 1, ORANGE), ("π*₂ₚ", 5.2, 2, ORANGE), ("σ₂ₚ", 4.0, 1, BLUE),
                                            ("π₂ₚ", 3.2, 2, BLUE), ("σ*₂ₛ", 1.9, 1, ORANGE), ("σ₂ₛ", 0.8, 1, BLUE)]),
              ("O₂, F₂, Ne₂", 10.5, [("σ*₂ₚ", 6.2, 1, ORANGE), ("π*₂ₚ", 5.2, 2, ORANGE), ("π₂ₚ", 4.0, 2, BLUE),
                                     ("σ₂ₚ", 3.2, 1, BLUE), ("σ*₂ₛ", 1.9, 1, ORANGE), ("σ₂ₛ", 0.8, 1, BLUE)])]
    for name, cx, levs in orders:
        title(ax, cx, 6.95, name, INK, fs=10)
        for lab, y, n, col in levs:
            levels(ax, cx, y, n, 0, w=0.75, gap=0.15, color=col, label=lab, fs=9.5)
    for cx, y in ((3.5, 4.0), (10.5, 3.2)):
        ax.add_patch(FancyBboxPatch((cx - 0.85, y - 0.3), 2.75, 0.6, boxstyle="round,pad=0.02,rounding_size=0.12",
                                    facecolor="none", edgecolor=GREEN, lw=1.2, ls="--"))
    ax.text(3.5, -0.2, "s–p mixing pushes σ₂ₚ above π₂ₚ", ha="center", va="center", fontsize=8.8, color=GREEN)
    ax.text(10.5, -0.2, "little mixing: σ₂ₚ stays below π₂ₚ", ha="center", va="center", fontsize=8.8, color=GREEN)
    ax.plot([7.0, 7.0], [0.2, 6.6], color=GRID, lw=1.0)
    save(fig, "mixing")


def fig_bond_trend():
    mols = ["B₂", "C₂", "N₂", "O₂", "F₂"]
    bo = [1, 2, 3, 2, 1]
    energy = [290, 602, 942, 494, 155]
    length = [159, 124, 110, 121, 142]
    fig, (a1, a2) = plt.subplots(1, 2, figsize=(6.8, 2.7))
    cols = [BLUE if b < 3 else GREEN for b in bo]
    a1.bar(mols, energy, color=[c for c in cols], alpha=0.85, width=0.6)
    for i, (e, b) in enumerate(zip(energy, bo)):
        a1.text(i, e + 25, f"BO {b}", ha="center", va="bottom", fontsize=8.5, color=INK)
    a1.set_ylim(0, 1100)
    a1.set_ylabel("bond energy (kJ/mol)")
    a2.plot(mols, length, "o-", color=ORANGE, lw=2, ms=6)
    for i, (L, b) in enumerate(zip(length, bo)):
        dx, ha = {0: (0.12, "left"), 1: (0.12, "left"), 2: (0, "center"), 3: (-0.12, "right"), 4: (0, "center")}[i]
        a2.text(i + dx, L + 3.5, f"BO {b}", ha=ha, va="bottom", fontsize=8.5, color=INK)
    a2.set_ylim(95, 175)
    a2.set_ylabel("bond length (pm)")
    for a in (a1, a2):
        for s in ("top", "right"):
            a.spines[s].set_visible(False)
    fig.tight_layout(w_pad=2.5)
    save(fig, "bond-trend")


ALL = [fig_h2_curve, fig_overlap, fig_count, fig_pure_vs_hybrid, fig_sp_mix, fig_hybrid_shapes, fig_hyb_energy,
       fig_ethene, fig_ethyne, fig_rotation, fig_benzene, fig_mo_1s, fig_mo_2p,
       fig_h2_he2, fig_o2_mo, fig_mixing, fig_bond_trend]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
