"""Draws every figure for the Chapter 18 notes as SVG (run: python3 make_figures.py)."""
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



# ---------------------------------------------------------------- 18.1

METALLOIDS = {5, 14, 32, 33, 51, 52}
NONMETALS = {1, 2, 6, 7, 8, 9, 10, 15, 16, 17, 18, 34, 35, 36, 53, 54, 86}
RADIOACTIVE_P = {84, 85, 113, 114, 115, 116, 117, 118}


def fig_ptable_classes():
    fig, ax = canvas(7.0, 3.55, (-0.9, 18.2), (-7.95, 1.45))
    kinds = {
        "metal": ("#d6e6fa", BLUE),
        "metalloid": ("#fde6c4", YELLOW),
        "nonmetal": ("#fde0d0", ORANGE),
        "transition": ("#f2f3f6", "#c3c7d0"),
        "radioactive": ("#ffffff", "#c3c7d0"),
    }
    for z in range(1, 119):
        if 57 <= z <= 71 or 89 <= z <= 103:
            continue
        row, col = ptable_pos(z)
        representative = col <= 2 or col >= 12
        if not representative:
            k = "transition"
        elif z in METALLOIDS:
            k = "metalloid"
        elif z in NONMETALS:
            k = "nonmetal"
        elif z in RADIOACTIVE_P:
            k = "radioactive"
        else:
            k = "metal"
        fc, ec = kinds[k]
        x, y = col - 1, -row
        ls = "--" if k == "radioactive" else "-"
        ax.add_patch(Rectangle((x + 0.03, y + 0.03), 0.94, 0.94, facecolor=fc, edgecolor=ec, lw=0.6, ls=ls))
        tc = "#a2a7b3" if k in ("transition", "radioactive") else INK
        ax.text(x + 0.5, y + 0.55, SYMBOLS[z - 1], ha="center", va="center", fontsize=7.4, color=tc)
    for g, col in ((1, 1), (2, 2), (12, 12), (13, 13), (14, 14), (15, 15), (16, 16), (17, 17), (18, 18)):
        top = 1 if col in (1, 18) else (2 if col in (2, 13, 14, 15, 16, 17) else 4)
        ax.text(col - 0.5, -top + 1.12, str(g), ha="center", va="bottom", fontsize=7.5, color=MUTED)
    for p in range(1, 8):
        ax.text(-0.25, -p + 0.5, str(p), ha="right", va="center", fontsize=8, color=MUTED)
    ax.text(7.5, -2.35, "transition metals (Chapter 19)", ha="center", va="center", fontsize=8, color=MUTED,
            fontstyle="italic")
    items = [("metal", "representative metal"), ("metalloid", "metalloid"), ("nonmetal", "nonmetal"),
             ("radioactive", "radioactive, barely studied")]
    x = 0.4
    for k, lab in items:
        fc, ec = kinds[k]
        ax.add_patch(Rectangle((x, -7.75), 0.55, 0.55, facecolor=fc, edgecolor=ec, lw=0.8,
                               ls="--" if k == "radioactive" else "-"))
        ax.text(x + 0.75, -7.475, lab, ha="left", va="center", fontsize=8.5)
        x += 0.75 + len(lab) * 0.2 + 0.9
    save(fig, "ptable-classes")


# ---------------------------------------------------------------- 18.2

def fig_downs():
    fig, ax = canvas(6.6, 3.7, (-1.0, 17.6), (-0.9, 9.2))
    ax.add_patch(Rectangle((1.0, 0.5), 8.0, 5.0, facecolor=SOFT_ORANGE, edgecolor="none", zorder=0))
    ax.plot([1.0, 1.0, 9.0, 9.0], [6.6, 0.5, 0.5, 6.6], color=INK, lw=1.8, zorder=5, solid_capstyle="round")
    ax.text(5.0, -0.1, "molten NaCl + CaCl₂, about 600 °C", ha="center", va="top", fontsize=8.5, color=MUTED)
    ax.add_patch(Rectangle((4.4, 0.5), 1.2, 4.6, facecolor="#3d3d3d", edgecolor=INK, lw=0.8, zorder=3))
    ax.text(5.0, 3.0, "+", ha="center", va="center", fontsize=13, color="white", fontweight="bold", zorder=4)
    for xc in (1.55, 8.45):
        ax.add_patch(Rectangle((xc - 0.25, 1.4), 0.5, 3.4, facecolor="#9aa0ad", edgecolor=INK, lw=0.8, zorder=3))
        ax.text(xc, 3.1, "−", ha="center", va="center", fontsize=12, color="white", fontweight="bold", zorder=4)
    for xs in (3.6, 6.4):
        ax.plot([xs, xs], [1.4, 4.9], color=MUTED, lw=1.0, ls=(0, (1.5, 1.5)), zorder=2)
    ax.plot([3.6, 3.6, 4.15, 4.15], [4.9, 7.6, 7.6, 8.5], color=INK, lw=1.4, zorder=4)
    ax.plot([6.4, 6.4, 5.85, 5.85], [4.9, 7.6, 7.6, 8.5], color=INK, lw=1.4, zorder=4)
    ax.add_patch(Rectangle((3.62, 5.5), 2.76, 2.08, facecolor="#e6f4c9", edgecolor="none", zorder=1))
    for (bx, by) in ((4.1, 5.9), (5.9, 6.3), (4.8, 6.9), (5.4, 5.6), (4.3, 7.2)):
        ax.add_patch(Circle((bx, by), 0.17, facecolor="white", edgecolor="#5a9e2a", lw=0.8, zorder=3))
    arrow(ax, 5.0, 8.2, 5.0, 9.1, color="#5a9e2a", lw=1.5, ms=11)
    ax.text(5.35, 8.75, "Cl₂(g) out", ha="left", va="center", fontsize=9, color="#3f7d1c")
    for side in (-1, 1):
        x0 = 1.0 if side < 0 else 9.0
        xin = 3.6 if side < 0 else 6.4
        ax.add_patch(Rectangle((min(x0, xin), 5.5), abs(xin - x0), 0.5, facecolor="#c9ccd4", edgecolor="none",
                               zorder=1))
    arrow(ax, 9.0, 5.75, 10.6, 5.75, color=MUTED, lw=1.5, ms=11)
    ax.text(10.75, 5.75, "Na(l) out", ha="left", va="center", fontsize=9, color=INK)
    rbox(ax, 13.45, 3.6, 7.3, 1.05, "cathode (−):  2Na⁺ + 2e⁻ → 2Na(l)", fs=8.5, fc=SOFT_GRAY, ec=MUTED)
    rbox(ax, 13.45, 2.1, 7.3, 1.05, "anode (+):  2Cl⁻ → Cl₂(g) + 2e⁻", fs=8.5, fc="#eef7e4", ec="#5a9e2a")
    arrow(ax, 9.7, 3.6, 8.75, 3.6, color=MUTED, lw=1.0, ms=8)
    ax.text(7.2, 7.4, "liquid Na floats\nto the top", ha="left", va="center", fontsize=8, color=MUTED)
    ax.text(-0.1, 6.65, "iron screen\n(dotted) keeps\nNa and Cl₂ apart", ha="left", va="bottom", fontsize=8,
            color=MUTED)
    arrow(ax, 1.2, 6.55, 3.45, 4.5, color=MUTED, lw=0.9, ms=8, rad=-0.25)
    save(fig, "downs-cell")


# ---------------------------------------------------------------- 18.4

OXSTATES = [
    ("H", [1, -1]), ("C", [4, -4]), ("N", [5, 3, -3]), ("P", [5, 3, -3]), ("As", [5, 3, -3]),
    ("O", [-1, -2]), ("S", [6, 4, -2]), ("Se", [6, 4, -2]), ("F", [-1]),
    ("Cl", [7, 5, 3, 1, -1]), ("Br", [7, 5, 3, 1, -1]), ("I", [7, 5, 3, 1, -1]), ("Xe", [8, 6, 4, 2]),
]


def fig_oxstates():
    fig, ax = plt.subplots(figsize=(6.4, 3.1))
    plot_style(ax)
    ax.grid(axis="x", visible=False)
    groups = {"H": GREEN, "C": MUTED, "N": BLUE, "P": BLUE, "As": BLUE, "O": RED, "S": RED, "Se": RED,
              "F": ORANGE, "Cl": ORANGE, "Br": ORANGE, "I": ORANGE, "Xe": VIOLET}
    for i, (el, states) in enumerate(OXSTATES):
        c = groups[el]
        ax.plot([i, i], [min(states), max(states)], color=c, lw=2.2, alpha=0.35, solid_capstyle="round")
        ax.scatter([i] * len(states), states, s=34, color=c, edgecolor=INK, linewidth=0.5, zorder=3)
    ax.axhline(0, color=INK, lw=0.8)
    ax.set_xticks(range(len(OXSTATES)))
    ax.set_xticklabels([e for e, _ in OXSTATES])
    ax.set_yticks(range(-4, 9, 2))
    ax.set_ylim(-6.0, 8.8)
    ax.set_xlim(-0.6, len(OXSTATES) - 0.4)
    ax.set_ylabel("oxidation state")
    for x0, x1, lab in ((1.6, 4.4, "group 15"), (4.6, 7.4, "group 16"), (7.6, 11.4, "group 17")):
        ax.plot([x0, x1], [-4.75, -4.75], color=MUTED, lw=0.8)
        ax.text((x0 + x1) / 2, -4.9, lab, ha="center", va="top", fontsize=8, color=MUTED)
    save(fig, "oxidation-states")


def iso(p, az=-0.62, el=0.36):
    x, y, z = p
    ca, sa = math.cos(az), math.sin(az)
    x1, y1 = ca * x - sa * y, sa * x + ca * y
    ce, se = math.cos(el), math.sin(el)
    return x1, ce * z - se * y1, se * z + ce * y1


def fig_carbon():
    fig, (a1, a2) = plt.subplots(1, 2, figsize=(6.4, 2.55), gridspec_kw={"width_ratios": [1, 1.25]})
    for a in (a1, a2):
        a.set_aspect("equal")
        a.axis("off")
    fcc = [(0, 0, 0), (0, .5, .5), (.5, 0, .5), (.5, .5, 0)]
    pts = set()
    for (x, y, z) in fcc:
        for s in ((0, 0, 0), (.25, .25, .25)):
            for dx in (0, 1):
                for dy in (0, 1):
                    for dz in (0, 1):
                        p = (x + s[0] + dx, y + s[1] + dy, z + s[2] + dz)
                        if all(-1e-9 <= c <= 1 + 1e-9 for c in p):
                            pts.add(tuple(round(c, 3) for c in p))
    pts = sorted(pts)
    bonds = [(p, q) for i, p in enumerate(pts) for q in pts[i + 1:]
             if abs(math.dist(p, q) - math.sqrt(3) / 4) < 1e-3]
    proj = {p: iso((p[0] - .5, p[1] - .5, p[2] - .5)) for p in pts}
    corners = [(x, y, z) for x in (0, 1) for y in (0, 1) for z in (0, 1)]
    for c1 in corners:
        for c2 in corners:
            if c1 < c2 and sum(abs(u - v) for u, v in zip(c1, c2)) == 1:
                p1 = iso(tuple(u - .5 for u in c1))
                p2 = iso(tuple(u - .5 for u in c2))
                a1.plot([p1[0], p2[0]], [p1[1], p2[1]], color=GRID, lw=0.8, zorder=0)
    for p, q in bonds:
        (x1, y1, d1), (x2, y2, d2) = proj[p], proj[q]
        a1.plot([x1, x2], [y1, y2], color=MUTED, lw=1.6, zorder=1 + (d1 + d2))
    for p in pts:
        x, y, d = proj[p]
        inner = sum(1 for b in bonds if p in b) == 4
        a1.add_patch(Circle((x, y), 0.055, facecolor=BLUE if inner else "#3d3d3d", edgecolor=INK, lw=0.5,
                            zorder=5 + d))
    a1.set_xlim(-0.95, 0.95)
    a1.set_ylim(-0.82, 0.86)
    

    hexes = []
    for layer, (z, shift) in enumerate(((0.0, (0, 0)), (0.55, (0.5, math.sqrt(3) / 6)))):
        atoms = []
        for i in range(-3, 4):
            for j in range(-3, 4):
                bx, by = i + 0.5 * j, j * math.sqrt(3) / 2
                for ox, oy in ((0, 0), (0.5, math.sqrt(3) / 6)):
                    x, y = (bx + ox + shift[0]) * 0.36, (by + oy + shift[1]) * 0.36
                    if abs(x) < 0.95 and abs(y) < 0.6:
                        atoms.append((x, y, z))
        hexes.append(atoms)
    for k, atoms in enumerate(hexes):
        col = "#3d3d3d" if k == 0 else BLUE
        pr = [iso(a, az=-0.25, el=0.42) for a in atoms]
        for i, p in enumerate(atoms):
            for j in range(i + 1, len(atoms)):
                if abs(math.dist(p, atoms[j]) - 0.36 / math.sqrt(3)) < 1e-3:
                    a2.plot([pr[i][0], pr[j][0]], [pr[i][1], pr[j][1]], color=col, lw=1.3, alpha=0.85,
                            zorder=1 + 2 * k)
        for (x, y, d) in pr:
            a2.add_patch(Circle((x, y), 0.03, facecolor=col, edgecolor="none", zorder=2 + 2 * k))
    a2.annotate("", xy=(1.18, 0.5), xytext=(1.18, -0.05),
                arrowprops=dict(arrowstyle="<->", color=ORANGE, lw=1.1, shrinkA=0, shrinkB=0))
    a2.text(1.25, 0.22, "weak London\nforces between\nlayers", ha="left", va="center", fontsize=8, color=ORANGE)
    a2.set_xlim(-1.1, 1.95)
    a2.set_ylim(-0.5, 0.78)
    
    fig.subplots_adjust(wspace=0.08, bottom=0.1, top=0.99)
    fig.text(0.27, 0.04, "diamond: every C bonded to 4 C (sp³)", ha="center", va="center", fontsize=8.5)
    fig.text(0.70, 0.04, "graphite: every C bonded to 3 C (sp²)", ha="center", va="center", fontsize=8.5)
    save(fig, "diamond-graphite")


def fig_sulfur():
    fig, ax = plt.subplots(figsize=(6.4, 2.05))
    for s in ("top", "right", "left"):
        ax.spines[s].set_visible(False)
    ax.set_yticks([])
    bands = [
        (20, 96, "#fff2b8", "rhombic S₈\n(solid)"),
        (96, 119, "#ffe38a", ""),
        (119, 230, "#f7c768", "runny yellow\nliquid, S₈ rings"),
        (230, 445, "#b5651d", "rings break into\nlong chains: dark,\nthick liquid"),
        (445, 560, "#e9ecf2", "vapor:\nS₈, S₆, S₂"),
    ]
    for x0, x1, c, lab in bands:
        ax.add_patch(Rectangle((x0, 0), x1 - x0, 1, facecolor=c, edgecolor="white", lw=1.2))
        ax.text((x0 + x1) / 2, 0.5, lab, ha="center", va="center", fontsize=8,
                color="white" if c == "#b5651d" else INK, linespacing=1.15)
    for t, lab in ((96, "96"), (119, "119"), (230, "≈230"), (445, "445")):
        ax.plot([t, t], [-0.05, 1.05], color=INK, lw=0.7)
    ax.annotate("monoclinic S₈ (solid)", xy=(107.5, 0.8), xytext=(135, 1.22), ha="left", va="center", fontsize=8,
                arrowprops=dict(arrowstyle="-", color=MUTED, lw=0.8), annotation_clip=False)
    ax.set_xlim(20, 560)
    ax.set_ylim(0, 1.05)
    ax.set_xticks([96, 119, 230, 445])
    ax.set_xticklabels(["96", "119", "≈230", "445"])
    ax.set_xlabel("temperature (°C)")
    save(fig, "sulfur-heating")


# ---------------------------------------------------------------- 18.10

def fig_frasch():
    fig, ax = canvas(6.2, 4.2, (-6.5, 9.2), (-6.2, 4.6))
    ax.add_patch(Rectangle((-6.5, 2.0), 15.7, 0.08, facecolor=INK, edgecolor="none"))
    ax.text(-6.3, 2.35, "ground", ha="left", va="bottom", fontsize=8, color=MUTED)
    ax.add_patch(Rectangle((-6.5, -1.0), 15.7, 3.0, facecolor="#efe6d8", edgecolor="none", zorder=0))
    ax.add_patch(Rectangle((-6.5, -6.0), 15.7, 5.0, facecolor="#fff2b8", edgecolor="none", zorder=0))
    ax.text(-6.3, -5.7, "underground sulfur deposit", ha="left", va="bottom", fontsize=8.5, color="#8a6d00")
    walls = [(-1.6, SOFT_ORANGE), (-1.0, "#ffe38a"), (-0.4, SOFT_BLUE)]
    for half, fc in walls:
        ax.add_patch(Rectangle((half, -3.6), -2 * half, 7.4, facecolor=fc, edgecolor=INK, lw=1.0, zorder=2))
    ax.add_patch(Polygon([(-2.8, -4.6), (2.8, -4.6), (1.6, -3.4), (-1.6, -3.4)], closed=True,
                         facecolor="#ffd257", edgecolor="none", alpha=0.75, zorder=1))
    ax.text(0, -4.25, "melted sulfur", ha="center", va="center", fontsize=8, color="#8a6d00", zorder=3)
    arrow(ax, -1.3, 3.4, -1.3, -3.2, color=ORANGE, lw=1.6, ms=11, z=4)
    arrow(ax, 0.0, 3.4, 0.0, -3.2, color=BLUE, lw=1.6, ms=11, z=4)
    arrow(ax, 0.7, -3.2, 0.7, 4.3, color="#b08400", lw=1.6, ms=11, z=4)
    for (xs, ys) in ((-1.8, -3.75), (1.8, -3.75)):
        arrow(ax, xs * 0.85, -3.6, xs * 1.25, -4.0, color=ORANGE, lw=1.1, ms=8, z=4)
    ax.text(-2.1, 3.0, "superheated water\n170 °C, 10 atm", ha="right", va="center", fontsize=8.5, color=ORANGE)
    ax.text(-2.1, 0.6, "outer pipe: melts\nthe sulfur", ha="right", va="center", fontsize=8, color=MUTED)
    ax.text(2.0, 3.0, "compressed air\n(inner pipe)", ha="left", va="center", fontsize=8.5, color=BLUE)
    arrow(ax, 1.95, 3.0, 0.15, 2.4, color=BLUE, lw=0.9, ms=7)
    ax.text(2.0, 0.6, "molten sulfur + air\nfoam pushed up the\nmiddle pipe", ha="left", va="center", fontsize=8.5,
            color="#8a6d00")
    arrow(ax, 1.95, 0.6, 0.85, 0.6, color="#b08400", lw=0.9, ms=7)
    save(fig, "frasch")


ALL = [fig_ptable_classes, fig_downs, fig_oxstates, fig_carbon, fig_sulfur, fig_frasch]

if __name__ == "__main__":
    if "--png" in sys.argv:
        (OUT / "_preview").mkdir(exist_ok=True)
    only = [a for a in sys.argv[1:] if not a.startswith("--")]
    for f in ALL:
        if not only or f.__name__ in only:
            f()
