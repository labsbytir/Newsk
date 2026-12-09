# EmDash

EmDash is the editor shipped with the Newsk desktop: a fast, lightweight IDE
based on [Geany](https://www.geany.org/), branded and packaged for NewskOS.

Upstream's README is [`README.rst`](README.rst); build instructions are in
[`INSTALL`](INSTALL), and licensing in [`COPYING`](COPYING) (GPL-2.0-or-later).

## Newsk additions

- Rebranded UI and desktop entry (`emdash.desktop.in`).
- Harper language-server integration (`emdash-harper`).
- Tools plugin: Harper, WordPress publishing companion, mind-map view
  (`plugins/`, `tools/`).
- Wolfi packaging: [`melange.yaml`](melange.yaml) (packages `emdash` and
  `emdash-harper`) and [`apko.yaml`](apko.yaml).

## Build

Autotools or Meson, GTK-3:

```sh
NOCONFIGURE=1 ./autogen.sh
mkdir _build && cd _build && ../configure && make
# or
meson _build && ninja -C _build
```

The Linux build runs in CI as `.github/workflows/emdash-build.yml`. Upstream
CodeQL and Windows/MSYS2 workflows were not carried into the monorepo; they
remain in this project's git history.

Owner: tir labs inc. · Creator: [github.com/pennytir](https://github.com/pennytir).
