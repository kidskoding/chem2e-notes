# Chem 2e notes. Run `just` to see every command.
# Needs: just, typst, python3 with matplotlib.

set shell := ["bash", "-euo", "pipefail", "-c"]

# list the commands
default:
    @just --list

# build one chapter's PDF (e.g. `just build 4`)
build ch:
    c=$(printf "%02d" {{ ch }}); typst compile --root . "chapters/ch$c/ch$c.typ"

# rebuild a chapter's PDF every time you save (e.g. `just watch 4`)
watch ch:
    c=$(printf "%02d" {{ ch }}); typst watch --root . "chapters/ch$c/ch$c.typ"

# build every chapter's PDF
build-all:
    for f in chapters/ch*/ch*.typ; do echo "building $f"; typst compile --root . "$f"; done

# redraw a chapter's figures (e.g. `just figures 4`, add --png for previews)
figures ch *args:
    c=$(printf "%02d" {{ ch }}); python3 "chapters/ch$c/figures/make_figures.py" {{ args }}

# redraw figures, then build the PDF
all ch: (figures ch) (build ch)

# open a chapter's PDF
open ch:
    c=$(printf "%02d" {{ ch }}); {{ if os() == "macos" { "open" } else { "xdg-open" } }} "chapters/ch$c/ch$c.pdf"

# delete figure previews
clean:
    rm -rf chapters/ch*/figures/_preview
