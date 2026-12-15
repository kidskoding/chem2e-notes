"""Draws every figure for the Chapter 21 notes as SVG (run: python3 make_figures.py)."""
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




def arrow(ax, x0, y0, x1, y1, color=INK, lw=1.4, style="-|>", ms=12, ls="-", z=2, rad=0.0):
    ax.add_patch(FancyArrowPatch((x0, y0), (x1, y1), arrowstyle=style, mutation_scale=ms, color=color, lw=lw,
                                 linestyle=ls, zorder=z, connectionstyle=f"arc3,rad={rad}", shrinkA=0, shrinkB=0))


def rbox(ax, x, y, w, h, text, fc=SOFT_BLUE, ec=BLUE, fs=9, weight="normal", tc=INK, lw=1.1, pad=0.06, z=2):
    ax.add_patch(FancyBboxPatch((x - w / 2, y - h / 2), w, h, boxstyle=f"round,pad={pad},rounding_size=0.12",
                                facecolor=fc, edgecolor=ec, lw=lw, zorder=z))
    ax.text(x, y, text, ha="center", va="center", fontsize=fs, fontweight=weight, color=tc, zorder=z + 1,
            linespacing=1.25)




def plain_axes(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)


# ---------------------------------------------------------------- 21.1

def n_center(z):
    return z * (1 + 0.0064 * z)


def fig_band():
    fig, ax = plt.subplots(figsize=(6.0, 4.6))
    zs = [i * 0.5 for i in range(0, 167)]
    lo = [max(n_center(z) - (0.6 + 0.045 * z), 0) for z in zs]
    hi = [n_center(z) + (0.6 + 0.045 * z) for z in zs]
    ax.fill_between(zs, lo, hi, color=BLUE, alpha=0.85, lw=0, zorder=3)
    heavy = [83 + i * 0.5 for i in range(0, 37)]
    ax.fill_between(heavy, [n_center(z) - (0.6 + 0.045 * z) for z in heavy],
                    [n_center(z) + (0.6 + 0.045 * z) for z in heavy], facecolor=SOFT_ORANGE, edgecolor=ORANGE,
                    hatch="////", lw=0.8, zorder=2)
    ax.plot([0, 100], [0, 100], color=MUTED, lw=1.0, ls="--", zorder=2)
    ax.text(88, 82.5, "N = Z\n(n:p = 1)", fontsize=8.4, color=MUTED, ha="left", va="top", linespacing=1.1)
    ax.text(37, 61, "band of stability", fontsize=9.2, color=BLUE, rotation=34, ha="center", va="center",
            fontweight="bold")
    for z, n, lab, dx, dy, ha in ((7, 7, "N-14  (1.00)", 3.5, -7, "left"), (26, 30, "Fe-56  (1.15)", 4, -9, "left"),
                                  (82, 125, "Pb-207  (1.52)", -6, 6, "right")):
        ax.plot([z], [n], "o", color="white", mec=INK, ms=5.5, mew=1.2, zorder=6)
        ax.annotate(lab, xy=(z, n), xytext=(z + dx, n + dy), fontsize=8.4, ha=ha, va="center", color=INK,
                    arrowprops=dict(arrowstyle="-", color=INK, lw=0.7), zorder=6)
    ax.text(3, 100, "too many neutrons\n(above the band)", fontsize=8.6, ha="left", va="center", color=INK,
            linespacing=1.15)
    arrow(ax, 18, 82, 25, 75, color=GREEN, lw=1.8, ms=12, z=7)
    ax.text(26, 82, "β⁻ decay", fontsize=8.6, color=GREEN, va="center")
    ax.text(68, 22, "too many protons\n(below the band)", fontsize=8.6, ha="left", va="center", color=INK,
            linespacing=1.15)
    arrow(ax, 66, 48, 60, 54, color=VIOLET, lw=1.8, ms=12, z=7)
    ax.text(67, 46, "β⁺ decay or\nelectron capture", fontsize=8.6, color=VIOLET, va="top", linespacing=1.15)
    arrow(ax, 99, 131, 93, 125, color=ORANGE, lw=1.8, ms=12, z=7)
    ax.text(99.5, 122, "α decay", fontsize=8.6, color=ORANGE, ha="right", va="top")
    ax.text(84, 104, "Z > 83:\nall radioactive", fontsize=8.6, color=ORANGE, ha="left", va="top", linespacing=1.15)
    ax.set_xlim(0, 100)
    ax.set_ylim(0, 165)
    ax.set_xlabel("number of protons, Z", fontsize=9)
    ax.set_ylabel("number of neutrons, N", fontsize=9)
    ax.grid(color=GRID, lw=0.6, zorder=0)
    ax.set_axisbelow(True)
    plain_axes(ax)
    save(fig, "band")


BE = [(2, 1.112, "H-2"), (3, 2.573, None), (4, 7.074, "He-4"), (6, 5.332, None), (7, 5.606, "Li-7"),
      (9, 6.463, None), (10, 6.475, None), (11, 6.928, None), (12, 7.680, "C-12"), (14, 7.476, None),
      (16, 7.976, "O-16"), (19, 7.779, None), (20, 8.032, None), (24, 8.261, None), (27, 8.332, None),
      (28, 8.448, None), (32, 8.493, None), (35, 8.520, None), (40, 8.551, None), (48, 8.723, None),
      (52, 8.776, None), (56, 8.790, "Fe-56"), (59, 8.768, None), (62, 8.795, None), (64, 8.736, None),
      (74, 8.725, None), (84, 8.717, None), (90, 8.710, None), (98, 8.635, None), (107, 8.554, None),
      (120, 8.505, None), (132, 8.428, None), (138, 8.393, None), (142, 8.346, None), (158, 8.202, None),
      (166, 8.142, None), (184, 8.005, None), (197, 7.916, None), (208, 7.868, None), (232, 7.615, None),
      (235, 7.591, "U-235"), (238, 7.570, None)]


def fig_binding():
    fig, ax = plt.subplots(figsize=(6.0, 3.5))
    xs = [a for a, _, _ in BE]
    ys = [b for _, b, _ in BE]
    ax.plot(xs, ys, color=BLUE, lw=1.6, zorder=3)
    ax.plot(xs, ys, "o", color=BLUE, ms=3.2, zorder=4)
    ax.text(10, 1.1, "H-2", fontsize=8.3, va="center")
    ax.annotate("He-4 (extra stable)", xy=(4, 7.074), xytext=(22, 6.2), fontsize=8.3, va="center",
                arrowprops=dict(arrowstyle="-", color=INK, lw=0.7))
    ax.text(56, 9.24, "Fe-56", fontsize=8.3, ha="center", va="center")
    ax.text(235, 8.05, "U-235", fontsize=8.3, ha="center", va="center")
    ax.plot([56], [8.790], "o", color=ORANGE, ms=6, zorder=5)
    ax.text(56, 9.55, "most stable nuclei\n(the peak, near iron)", fontsize=8.4, ha="center", va="bottom",
            color=ORANGE, linespacing=1.15)
    arrow(ax, 8, 4.0, 46, 4.0, color=GREEN, lw=2.0, ms=14, z=6)
    ax.text(30, 3.55, "fusion: light nuclei join", fontsize=8.6, ha="center", va="top", color=GREEN)
    arrow(ax, 236, 4.0, 110, 4.0, color=RED, lw=2.0, ms=14, z=6)
    ax.text(173, 3.55, "fission: heavy nuclei split", fontsize=8.6, ha="center", va="top", color=RED)
    ax.text(150, 6.1, "both directions move toward the peak,\nso both release energy", fontsize=8.4,
            ha="center", va="center", color=MUTED, linespacing=1.15, fontstyle="italic")
    ax.set_xlim(0, 245)
    ax.set_ylim(0, 10.6)
    ax.set_xlabel("mass number, A", fontsize=9)
    ax.set_ylabel("binding energy per nucleon (MeV)", fontsize=9)
    ax.grid(color=GRID, lw=0.6)
    ax.set_axisbelow(True)
    plain_axes(ax)
    save(fig, "binding")


# ---------------------------------------------------------------- 21.3

SERIES = [("U-238", 92, 238), ("Th-234", 90, 234), ("Pa-234", 91, 234), ("U-234", 92, 234), ("Th-230", 90, 230),
          ("Ra-226", 88, 226), ("Rn-222", 86, 222), ("Po-218", 84, 218), ("Pb-214", 82, 214), ("Bi-214", 83, 214),
          ("Po-214", 84, 214), ("Pb-210", 82, 210), ("Bi-210", 83, 210), ("Po-210", 84, 210), ("Pb-206", 82, 206)]


def fig_series():
    fig, ax = plt.subplots(figsize=(6.0, 4.6))
    for (_, z0, a0), (_, z1, a1) in zip(SERIES, SERIES[1:]):
        alpha = a1 < a0
        arrow(ax, z0, a0, z1, a1, color=ORANGE if alpha else BLUE, lw=1.8, ms=11, z=3)
    for i, (lab, z, a) in enumerate(SERIES):
        last = i == len(SERIES) - 1
        ax.plot([z], [a], "o", ms=7.5, color=GREEN if last else "white", mec=INK, mew=1.1, zorder=5)
        side = {"U-238": "r", "U-234": "r", "Po-218": "r", "Po-214": "r", "Po-210": "r",
                "Pa-234": "b", "Bi-214": "b", "Bi-210": "b"}.get(lab, "l")
        dx, dy, ha = {"r": (0.32, 0, "left"), "l": (-0.32, 0, "right"), "b": (0, -1.8, "center")}[side]
        box = dict(facecolor="white", edgecolor="none", pad=0.6) if side == "b" else None
        ax.text(z + dx, a + dy, lab, fontsize=8.4, ha=ha, va="center", color=GREEN if last else INK,
                fontweight="bold" if last or i == 0 else "normal", bbox=box, zorder=6)
    ax.text(82, 203.9, "stable", fontsize=8.2, color=GREEN, ha="center", va="center", fontstyle="italic")
    handles = [plt.Line2D([], [], color=ORANGE, lw=2), plt.Line2D([], [], color=BLUE, lw=2)]
    ax.legend(handles, ["α decay (A − 4, Z − 2): 8 steps", "β⁻ decay (A same, Z + 1): 6 steps"], fontsize=8.4,
              loc="upper left", frameon=False)
    ax.set_xlim(80.6, 94.2)
    ax.set_ylim(202, 242)
    ax.set_xticks(range(81, 94))
    ax.set_xticklabels(["Tl\n81", "Pb\n82", "Bi\n83", "Po\n84", "At\n85", "Rn\n86", "Fr\n87", "Ra\n88", "Ac\n89",
                        "Th\n90", "Pa\n91", "U\n92", "Np\n93"], fontsize=8.2)
    ax.set_xlabel("atomic number, Z", fontsize=9)
    ax.set_ylabel("mass number, A", fontsize=9)
    ax.grid(color=GRID, lw=0.6)
    ax.set_axisbelow(True)
    plain_axes(ax)
    save(fig, "series")


def fig_halflife():
    fig, ax = plt.subplots(figsize=(6.0, 3.3))
    th = 5.27
    ts = [i * 0.1 for i in range(0, 301)]
    ax.plot(ts, [100 * 0.5 ** (t / th) for t in ts], color=BLUE, lw=2.2, zorder=3)
    for k in range(1, 5):
        t, p = k * th, 100 * 0.5 ** k
        ax.plot([t, t], [0, p], color=MUTED, lw=0.9, ls="--")
        ax.plot([0, t], [p, p], color=MUTED, lw=0.9, ls="--")
        ax.plot([t], [p], "o", color=ORANGE, ms=5.5, zorder=5)
        ax.text(t + 0.35, p + 2.5, f"{p:g}%", fontsize=8.6, color=ORANGE, va="bottom")
    ax.set_xticks([0] + [k * th for k in range(1, 5)])
    ax.set_xticklabels(["0", "5.27\n(1 half-life)", "10.54\n(2)", "15.81\n(3)", "21.08\n(4)"], fontsize=8.2)
    ax.set_yticks([0, 25, 50, 75, 100])
    ax.set_xlim(0, 30)
    ax.set_ylim(0, 105)
    ax.set_xlabel("time (years)", fontsize=9)
    ax.set_ylabel("cobalt-60 left (%)", fontsize=9)
    plain_axes(ax)
    save(fig, "halflife")


# ---------------------------------------------------------------- 21.4

def nucleus(ax, x, y, r, label, fc, tc="white", fs=8.6):
    ax.add_patch(Circle((x, y), r, facecolor=fc, edgecolor=INK, lw=1.0, zorder=4))
    ax.text(x, y, label, ha="center", va="center", fontsize=fs, color=tc, zorder=5, fontweight="bold")


def neutron(ax, x, y):
    ax.add_patch(Circle((x, y), 0.16, facecolor="white", edgecolor=INK, lw=1.0, zorder=6))


def fig_chain():
    fig, ax = canvas(7.4, 4.0, (-0.4, 15.6), (-0.8, 7.8))
    neutron(ax, 0.0, 3.5)
    arrow(ax, 0.2, 3.5, 1.05, 3.5, color=INK, lw=1.3, ms=10, z=5)
    nucleus(ax, 1.7, 3.5, 0.6, "U-235", BLUE)
    sp = [(3.7, 5.5, "Ba-141", ORANGE, 0.62), (3.7, 1.5, "Kr-92", VIOLET, 0.55)]
    for x, y, lab, c, r in sp:
        arrow(ax, 2.3, 3.5 + (0.3 if y > 3.5 else -0.3), x - r - 0.05, y, color=MUTED, lw=1.0, ms=9, z=3)
        nucleus(ax, x, y, r, lab, c, fs=7.4)
    targets = [(9.0, 6.4), (9.0, 3.5), (9.0, 0.6)]
    for tx, ty in targets:
        neutron(ax, 4.3, 3.5 + (ty - 3.5) * 0.18)
        arrow(ax, 4.5, 3.5 + (ty - 3.5) * 0.2, tx - 0.68, ty, color=INK, lw=1.3, ms=10, z=5)
        nucleus(ax, tx, ty, 0.55, "U-235", BLUE, fs=8.0)
        for k, dy in enumerate((0.45, 0.0, -0.45)):
            ex, ey = tx + 1.6, ty + dy * 1.6
            arrow(ax, tx + 0.58, ty + dy * 0.6, ex, ey, color=INK, lw=1.0, ms=8, z=5)
            neutron(ax, ex + 0.18, ey)
        ax.text(tx + 2.35, ty, "3 more n", fontsize=8.4, va="center", color=MUTED)
    ax.text(0.0, 3.05, "1 neutron\nin", fontsize=8.4, ha="center", va="top", color=INK, linespacing=1.1)
    ax.text(4.0, 4.5, "3 neutrons out", fontsize=8.4, ha="center", va="center", color=INK)
    for x, lab in ((1.0, "generation 1:\n1 fission"), (5.6, "\n"), (9.0, "generation 2:\n3 fissions"),
                   (13.3, "generation 3:\n9 fissions")):
        if lab.strip():
            ax.text(x, -0.55, lab, ha="center", va="center", fontsize=8.6, color=GREEN, linespacing=1.15)
    ax.text(13.3, 7.4, "1 → 3 → 9 → 27 → …", ha="center", fontsize=9, color=GREEN, fontweight="bold")
    save(fig, "chain")


# ---------------------------------------------------------------- 21.6

def fig_penetration():
    fig, ax = canvas(7.0, 2.9, (-0.6, 14.6), (-1.1, 5.1))
    rbox(ax, 0.6, 2.2, 1.6, 1.4, "radioactive\nsource", fc=SOFT_GRAY, ec=MUTED, fs=8.6)
    walls = [(4.6, 0.18, "paper", "#e9dfc4"), (8.0, 0.35, "aluminum\n(a few mm)", "#c9ced6"),
             (11.6, 0.8, "lead\n(several cm)", "#7c8494")]
    for x, w, lab, c in walls:
        ax.add_patch(Rectangle((x - w / 2, -0.15), w, 4.6, facecolor=c, edgecolor=INK, lw=0.9, zorder=2))
        ax.text(x, -0.4, lab, ha="center", va="top", fontsize=8.6, linespacing=1.1)
    rows = [(3.9, "α", ORANGE, 4.6 - 0.09), (2.2, "β", BLUE, 8.0 - 0.175), (0.5, "γ", VIOLET, 11.6 - 0.4)]
    for y, lab, c, stop in rows:
        arrow(ax, 1.55, y, stop - 0.02, y, color=c, lw=2.2, ms=13, z=3)
        ax.text(2.0, y + 0.3, lab, fontsize=10.5, color=c, fontweight="bold", va="bottom")
    ax.plot([11.2 + 0.8, 13.6], [0.5, 0.5], color=VIOLET, lw=1.0, ls=":", zorder=3)
    ax.text(13.7, 0.5, "a little\ngets through", fontsize=8.2, color=VIOLET, va="center", linespacing=1.1)
    save(fig, "penetration")


ALL = [fig_band, fig_binding, fig_series, fig_halflife, fig_chain, fig_penetration]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
