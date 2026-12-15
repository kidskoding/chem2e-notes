# Chem 2e notes. Run `just` to see every command.
# Needs: just, typst, python3 with matplotlib.

set shell := ["bash", "-euo", "pipefail", "-c"]

opener := if os() == "macos" { "open" } else { "xdg-open" }

# list the commands
default:
    @just --list

# build every chapter's PDF plus chem2e.pdf, or one chapter (e.g. `just build 4`)
build ch="": (place ch)
    @if [ -z "{{ ch }}" ]; then \
      for f in chapters/ch*/ch*.typ; do echo "building $f"; typst compile --root . "$f"; done; \
      echo "building chem2e.typ"; typst compile --root . chem2e.typ; \
    else \
      c=$(printf "%02d" {{ ch }}); typst compile --root . "chapters/ch$c/ch$c.typ"; \
    fi

# choose where each figure goes, for every chapter and the book or one chapter (e.g. `just place 4`)
place ch="":
    @python3 tools/place_figures.py {{ ch }}

# rebuild chem2e.pdf on every save, or one chapter (e.g. `just watch 4`)
watch ch="":
    @if [ -z "{{ ch }}" ]; then typst watch --root . chem2e.typ; \
    else c=$(printf "%02d" {{ ch }}); typst watch --root . "chapters/ch$c/ch$c.typ"; fi

# open chem2e.pdf, or one chapter's PDF (e.g. `just open 4`)
open ch="":
    @if [ -z "{{ ch }}" ]; then {{ opener }} chem2e.pdf; \
    else c=$(printf "%02d" {{ ch }}); {{ opener }} "chapters/ch$c/ch$c.pdf"; fi

# redraw a chapter's figures (e.g. `just figures 4`, add --png for previews)
figures ch *args:
    @c=$(printf "%02d" {{ ch }}); python3 "chapters/ch$c/figures/make_figures.py" {{ args }}

# redraw a chapter's figures, then build that chapter and chem2e.pdf
all ch: (figures ch) (build ch) (place "book")
    @echo "building chem2e.typ"; typst compile --root . chem2e.typ

# delete figure previews
clean:
    rm -rf chapters/ch*/figures/_preview
