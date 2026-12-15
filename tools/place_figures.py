"""Chooses, for every figure, whether it sits where the text mentions it or moves to the top of the next page.

A figure stays in place when it fits in what's left of the page. Otherwise it floats to the next page and the
text keeps filling this one, the way printed books do it. Each choice shifts everything after it, so this
rebuilds until the choices stop changing. Every chapter PDF and the book get their own choices.

    python3 tools/place_figures.py          # every chapter, then the book
    python3 tools/place_figures.py 4 book   # only these
"""
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "figure-placement.json"
BOTTOM = 11 * 72 - 72  # US letter with 1in margins
ABOVE = 2.5 * 11  # the 2.5em gap above an in-text figure
QUERY = "(anchors: query(<fig-anchor>).map(it => it.value), floats: query(<fig-float>).map(it => it.value), chapters: query(heading.where(level: 1, outlined: true)).map(it => it.location().page()))"


def source(doc):
    return "chem2e.typ" if doc == "book" else f"chapters/ch{int(doc):02d}/ch{int(doc):02d}.typ"


def measure(doc):
    out = subprocess.run(
        ["typst", "eval", QUERY, "--in", source(doc), "--root", ".", "--format", "json"],
        cwd=ROOT, capture_output=True, text=True,
    )
    if out.returncode:
        sys.exit(out.stderr)
    return json.loads(out.stdout)


def choose(found, before):
    landed = {f["key"]: f["page"] for f in found["floats"]}
    openers = set(found["chapters"])
    choice, prev = {}, None
    for a in found["anchors"]:
        key = a["key"]
        # A figure never jumps ahead of one still waiting to be placed, so they keep their numbered order.
        waiting = prev is not None and prev["key"] in choice and prev["page"] == a["page"]
        if before.get(key) == "bottom":
            # At the bottom the text above it shifts, so it can look like it would fit in place when it doesn't.
            choice[key] = "bottom"
        elif waiting or a["y"] + ABOVE + a["need"] > BOTTOM - 0.5:
            # Typst puts a top float on its own page whenever the page has room for it. Printed books allow that,
            # except on a chapter's first page, where it would sit above the title. There it goes to the bottom.
            above_title = landed.get(key) == a["page"] in openers
            choice[key] = "bottom" if before.get(key) == "next" and above_title else "next"
        prev = a
    return choice


def chapter_of(key):
    return re.match(r"[a-z]+(\d+)", key).group(1)


def settle(doc, placement):
    """Decides figure by figure in reading order, like a typesetter going down the page.

    Changing one figure moves every later one, so each build only settles the first figure that changed
    in each chapter. Chapters start on a fresh page, so they don't affect each other.
    """
    current = dict(placement.get(doc) or start_from(doc, placement))
    flips = {}
    for builds in range(1, 200):
        placement[doc] = current
        OUT.write_text(json.dumps(placement, indent=1, sort_keys=True) + "\n")
        found = measure(doc)
        wanted = choose(found, current)
        changed = {}
        for a in found["anchors"]:
            key = a["key"]
            chapter = chapter_of(key)
            if chapter not in changed and wanted.get(key) != current.get(key):
                changed[chapter] = key
        if not changed:
            return builds, current
        for key in changed.values():
            flips[key] = flips.get(key, 0) + 1
            # A figure that keeps trading places with its neighbours goes to the next page, which can't leave a gap.
            new = "next" if flips[key] > 4 else wanted.get(key)
            if new is None:
                current.pop(key, None)
            else:
                current[key] = new
    sys.exit(f"{doc}: figure placement did not settle")


def start_from(doc, placement):
    # The book lays each chapter out exactly like the chapter's own PDF, so the chapters' choices are a good start.
    if doc != "book":
        return {}
    return {k: v for n in range(1, 22) for k, v in placement.get(str(n), {}).items()}


def main():
    docs = sys.argv[1:] or [str(n) for n in range(1, 22)] + ["book"]
    placement = json.loads(OUT.read_text()) if OUT.exists() else {}
    for doc in docs:
        # Start fresh so the result depends only on the notes, not on what an earlier run chose.
        placement[doc] = {}
        builds, chosen = settle(doc, placement)
        moved = sum(v == "next" for v in chosen.values())
        print(f"{source(doc)}: {moved} to the next page, {len(chosen) - moved} to the page bottom ({builds} builds)")


if __name__ == "__main__":
    main()
