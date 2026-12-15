"""Draws every figure for the Chapter 13 notes as SVG (run: python3 make_figures.py)."""
import math
import re
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager
from matplotlib.patches import Circle, FancyArrowPatch, Rectangle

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


def arrow(ax, x0, y0, x1, y1, color=INK, lw=1.4, style="-|>", ms=12, ls="-", z=2, rad=0.0):
    ax.add_patch(FancyArrowPatch((x0, y0), (x1, y1), arrowstyle=style, mutation_scale=ms, color=color, lw=lw,
                                 linestyle=ls, zorder=z, connectionstyle=f"arc3,rad={rad}", shrinkA=0, shrinkB=0))


def plot_style(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.grid(color=GRID, lw=0.6)
    ax.set_axisbelow(True)


def simulate(rate, y0, t_end, n=2000):
    """Simple RK4 run of a rate law, returning times and concentrations."""
    import numpy as np
    ts = np.linspace(0, t_end, n)
    h = ts[1] - ts[0]
    ys = [np.array(y0, dtype=float)]
    for _ in ts[1:]:
        y = ys[-1]
        k1 = rate(y)
        k2 = rate(y + h / 2 * k1)
        k3 = rate(y + h / 2 * k2)
        k4 = rate(y + h * k3)
        ys.append(y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4))
    return ts, np.array(ys)


def fig_approach():
    import numpy as np
    kf, kr = 1.0, 1.0 / 0.36

    def rate(y):
        a, b = y
        r = kf * a - kr * b * b
        return np.array([-r, 2 * r])
    ts, ys = simulate(rate, [0.10, 0.0], 6.0)
    a, b = ys[:, 0], ys[:, 1]
    t_eq = ts[np.argmax(np.abs(kf * a - kr * b * b) < 0.004 * kf * 0.10)]

    fig, axes = plt.subplots(1, 2, figsize=(7.0, 2.9))
    ax = axes[0]
    ax.plot(ts, a, color=BLUE, lw=2)
    ax.plot(ts, b, color=ORANGE, lw=2)
    ax.text(4.6, a[-1] + 0.007, "[N₂O₄]", color=BLUE, fontsize=9.5)
    ax.text(4.6, b[-1] + 0.007, "[NO₂]", color=ORANGE, fontsize=9.5)
    ax.set_ylabel("concentration", fontsize=9)
    ax.set_ylim(0, 0.135)
    ax.set_title("(a) concentrations", fontsize=10, loc="left")
    ax2 = axes[1]
    ax2.plot(ts, kf * a, color=BLUE, lw=2)
    ax2.plot(ts, kr * b * b, color=ORANGE, lw=2)
    ax2.text(0.25, 0.092, "forward rate\n(N₂O₄ → 2NO₂)", color=BLUE, fontsize=9, va="top", linespacing=1.2)
    ax2.text(0.55, 0.012, "reverse rate (2NO₂ → N₂O₄)", color=ORANGE, fontsize=9)
    ax2.set_ylabel("rate", fontsize=9)
    ax2.set_ylim(0, 0.105)
    ax2.set_title("(b) rates", fontsize=10, loc="left")
    for axx in axes:
        axx.axvspan(t_eq, 6.0, color=SOFT_GREEN, zorder=0)
        axx.axvline(t_eq, color=GREEN, lw=1, ls="--")
        axx.set_xlim(0, 6.0)
        axx.set_xticks([])
        axx.set_yticks([])
        axx.set_xlabel("time", fontsize=9)
        for s in ("top", "right"):
            axx.spines[s].set_visible(False)
    axes[0].text(t_eq + 0.12, 0.126, "equilibrium:\nconstant", color=GREEN, fontsize=8.5, va="top", linespacing=1.2)
    axes[1].text(t_eq + 0.12, 0.098, "equilibrium:\nrates equal", color=GREEN, fontsize=8.5, va="top", linespacing=1.2)
    fig.tight_layout(w_pad=2.5)
    save(fig, "approach")


def fig_q_k():
    fig, ax = canvas(7.0, 2.2, (-0.3, 10.3), (-1.55, 1.75))
    ax.plot([0.2, 9.8], [0, 0], color=INK, lw=1.6)
    arrow(ax, 9.6, 0, 10.0, 0, lw=1.6)
    ax.text(10.05, 0.32, "bigger Q\n(more products)", fontsize=8.5, color=MUTED, ha="right", va="bottom", linespacing=1.15)
    ax.text(0.2, 0.32, "Q = 0\n(no products)", fontsize=8.5, color=MUTED, ha="left", va="bottom", linespacing=1.15)
    ax.plot([0.2, 0.2], [-0.12, 0.12], color=INK, lw=1.6)
    ax.plot([5, 5], [-0.35, 0.35], color=GREEN, lw=3)
    ax.text(5, 0.55, "Q = K", ha="center", fontsize=11, color=GREEN, fontweight="bold")
    ax.text(5, 1.05, "at equilibrium", ha="center", fontsize=8.5, color=GREEN)
    ax.add_patch(Rectangle((0.2, -0.09), 4.8, 0.18, facecolor=SOFT_BLUE, edgecolor="none", zorder=0))
    ax.add_patch(Rectangle((5, -0.09), 4.8, 0.18, facecolor=SOFT_ORANGE, edgecolor="none", zorder=0))
    arrow(ax, 2.0, -0.55, 4.6, -0.55, color=BLUE, lw=2.2, ms=16)
    ax.text(3.0, -0.8, "Q < K\nshifts right, toward products", ha="center", va="top", fontsize=9.5, color=BLUE,
            linespacing=1.2)
    arrow(ax, 8.0, -0.55, 5.4, -0.55, color=ORANGE, lw=2.2, ms=16)
    ax.text(7.0, -0.8, "Q > K\nshifts left, toward reactants", ha="center", va="top", fontsize=9.5, color=ORANGE,
            linespacing=1.2)
    save(fig, "q-k")


def h2_added_numbers():
    k = 50.0
    h, i = 0.100, 0.100
    hi = math.sqrt(k * h * i)
    h2 = h + 0.100
    a, b, c = 4 - k, 4 * hi + k * (h2 + i), hi * hi - k * h2 * i
    x = (-b + math.sqrt(b * b - 4 * a * c)) / (2 * a)
    return hi, h2, x


def fig_h2_added():
    import numpy as np
    hi0, h2, x = h2_added_numbers()
    t_add = 2.0
    ts = np.linspace(0, 7, 700)
    frac = np.where(ts < t_add, 0, 1 - np.exp(-(ts - t_add) * 1.6))
    H = np.where(ts < t_add, 0.100, h2 - x * frac)
    I = np.where(ts < t_add, 0.100, 0.100 - x * frac)
    HI = np.where(ts < t_add, hi0, hi0 + 2 * x * frac)
    fig, ax = plt.subplots(figsize=(6.2, 3.3))
    for y, col, lab in ((HI, VIOLET, "[HI]"), (H, BLUE, "[H₂]"), (I, ORANGE, "[I₂]")):
        ax.plot(ts, y, color=col, lw=2)
        ax.text(7.08, y[-1], lab, color=col, fontsize=9.5, va="center")
    ax.axvline(t_add, color=MUTED, lw=1, ls="--")
    ax.annotate("H₂ added", xy=(t_add, 0.2), xytext=(t_add + 0.35, 0.34), fontsize=9, color=MUTED,
                arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.8))
    ax.text(0.15, 0.80, "first equilibrium", fontsize=8.5, color=MUTED)
    ax.text(0.15, 0.13, "[H₂] = [I₂]\n(the lines overlap)", fontsize=8.5, color=MUTED, linespacing=1.2)
    ax.text(4.75, 0.86, "new equilibrium", fontsize=8.5, color=MUTED)
    ax.set_xlim(0, 7)
    ax.set_ylim(0, 0.95)
    ax.set_xticks([])
    ax.set_xlabel("time", fontsize=9)
    ax.set_ylabel("concentration (M)", fontsize=9)
    plot_style(ax)
    ax.grid(axis="x", visible=False)
    save(fig, "h2-added")


def no2(ax, x, y, s=0.42, rot=0.0):
    c, sn = math.cos(rot), math.sin(rot)
    for el, dx, dy in (("O", -0.30, -0.16), ("O", 0.30, -0.16), ("N", 0, 0.05)):
        atom(ax, el, x + (dx * c - dy * sn) * s, y + (dx * sn + dy * c) * s, s)


def n2o4(ax, x, y, s=0.42, rot=0.0):
    c, sn = math.cos(rot), math.sin(rot)
    for d in (-1, 1):
        cx, cy = x + d * 0.20 * s * c, y + d * 0.20 * s * sn
        for el, dx, dy in (("O", d * 0.26, -0.30), ("O", d * 0.26, 0.30), ("N", 0, 0)):
            atom(ax, el, cx + (dx * c - dy * sn) * s, cy + (dx * sn + dy * c) * s, s)


def gas_box(ax, x0, w, h, no2s, n2o4s, title, sub):
    ax.add_patch(Rectangle((x0, 0), w, h, facecolor="#fbfbfd", edgecolor=INK, lw=1.5, zorder=1))
    ax.text(x0 + w / 2, 4.55, title, ha="center", fontsize=9.5, fontweight="bold")
    ax.text(x0 + w / 2, -0.35, sub, ha="center", va="top", fontsize=8.5, color=MUTED, linespacing=1.2)
    for (u, v, r) in no2s:
        no2(ax, x0 + u * w, v * h, rot=r)
    for (u, v, r) in n2o4s:
        n2o4(ax, x0 + u * w, v * h, rot=r)


def fig_compress():
    fig, ax = canvas(7.0, 3.0, (-0.2, 11.4), (-1.35, 5.0))
    before_no2 = [(0.18, 0.18, 0.3), (0.45, 0.12, -0.4), (0.80, 0.20, 0.9), (0.22, 0.52, -0.8),
                  (0.62, 0.45, 0.2), (0.85, 0.62, -0.3), (0.40, 0.84, 1.2), (0.12, 0.86, 0.5)]
    before_n2o4 = [(0.40, 0.33, 0.3), (0.73, 0.83, -0.5), (0.20, 0.70, 1.0), (0.62, 0.65, 1.6)]
    gas_box(ax, 0, 3.2, 4.2, before_no2, before_n2o4, "at equilibrium",
            "8 NO₂ + 4 N₂O₄\n(12 molecules)")
    mid_no2 = [(0.20, 0.10, 0.3), (0.75, 0.10, -0.4), (0.80, 0.40, 0.9), (0.18, 0.40, -0.8),
               (0.48, 0.50, 0.2), (0.85, 0.56, -0.3), (0.45, 0.93, 1.2), (0.16, 0.92, 0.5)]
    mid_n2o4 = [(0.48, 0.25, 0.3), (0.22, 0.68, -0.5), (0.60, 0.76, 1.2), (0.80, 0.93, 0.1)]
    gas_box(ax, 4.15, 2.3, 4.2, mid_no2, mid_n2o4, "just squeezed", "same 12 molecules,\nless room: Q > K")
    after_no2 = [(0.20, 0.15, 0.3), (0.78, 0.14, -0.4), (0.22, 0.62, -0.8), (0.80, 0.86, 0.6),
                 (0.50, 0.92, 1.2), (0.78, 0.52, 0.2)]
    after_n2o4 = [(0.50, 0.30, 0.3), (0.45, 0.62, -0.5), (0.18, 0.86, 1.2), (0.20, 0.38, 1.4), (0.78, 0.34, 0.1)]
    gas_box(ax, 8.95, 2.3, 4.2, after_no2, after_n2o4, "new equilibrium", "6 NO₂ + 5 N₂O₄\n(11 molecules)")
    arrow(ax, 3.35, 2.1, 4.0, 2.1, color=MUTED, lw=1.6)
    arrow(ax, 6.6, 2.1, 8.8, 2.1, color=BLUE, lw=1.8)
    ax.text(7.7, 2.35, "shifts toward\nfewer gas\nmolecules", ha="center", va="bottom", fontsize=8.5,
            color=BLUE, linespacing=1.15)
    save(fig, "compress")


def fig_catalyst():
    import numpy as np
    x = np.linspace(0, 10, 500)
    r, p = 2.0, 0.8

    def path(peak):
        base = r + (p - r) / (1 + np.exp(-(x - 5) * 1.4))
        return base + (peak - (r + p) / 2) * np.exp(-((x - 5) / 1.35) ** 2)
    slow, fast = path(6.2), path(4.1)
    fig, ax = plt.subplots(figsize=(6.0, 3.4))
    ax.plot(x, slow, color=INK, lw=2, label="no catalyst")
    ax.plot(x, fast, color=BLUE, lw=2, ls="--", label="with catalyst")
    ax.set_xlim(0, 10)
    ax.set_ylim(0, 7.2)
    ax.text(0.5, r + 0.18, "reactants", fontsize=9)
    ax.text(8.0, p - 0.18, "products", fontsize=9, va="top")
    top_s, top_f = slow.max(), fast.max()
    arrow(ax, 3.1, r, 3.1, top_s, color=INK, lw=1.1, style="<|-|>", ms=9)
    ax.text(2.95, (r + top_s) / 2, "Eₐ (forward)", ha="right", va="center", fontsize=8.5)
    arrow(ax, 4.15, r, 4.15, top_f, color=BLUE, lw=1.1, style="<|-|>", ms=9)
    ax.text(4.3, (r + top_f) / 2 - 0.25, "lower Eₐ", ha="left", va="center", fontsize=8.5, color=BLUE)
    arrow(ax, 7.2, p, 7.2, top_s, color=INK, lw=1.1, style="<|-|>", ms=9)
    ax.text(7.35, 4.4, "Eₐ (reverse)", ha="left", va="center", fontsize=8.5)
    arrow(ax, 6.0, p, 6.0, top_f, color=BLUE, lw=1.1, style="<|-|>", ms=9)
    ax.text(5.85, 1.35, "lower Eₐ", ha="right", va="center", fontsize=8.5, color=BLUE)
    ax.plot([0, 10], [r, r], color=GRID, lw=0.8, zorder=0)
    ax.plot([0, 10], [p, p], color=GRID, lw=0.8, zorder=0)
    arrow(ax, 9.6, r, 9.6, p, color=ORANGE, lw=1.2, style="<|-|>", ms=9)
    ax.text(9.45, (r + p) / 2, "ΔH (same)", ha="right", va="center", fontsize=8.5, color=ORANGE)
    ax.set_xticks([])
    ax.set_yticks([])
    ax.set_xlabel("reaction progress", fontsize=9)
    ax.set_ylabel("energy", fontsize=9)
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.legend(fontsize=8.5, frameon=False, loc="upper right")
    save(fig, "catalyst")


ALL = [fig_approach, fig_q_k, fig_h2_added, fig_compress, fig_catalyst]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
