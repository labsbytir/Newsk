# Newsk

> tir labs News initiative: accessible tech for those who pursue journalism with limited resources.

Monorepo for the Newsk product: a news collector, the source directory, the
operating environment, the editor, newsroom services and the newsk.dev website.
Small machines, big coverage.

## Projects

| Path | Project | What it is |
|---|---|---|
| [`os/`](os/README.md) | NewskOS | Wolfi-based OS and headless news collector: REST/JSON-RPC/gRPC/tRPC APIs, Cloudflare upload/verify workers, embedding packs, Edge/Lite/Full image flavors |
| [`data/`](data/README.md) | NewskData | Worldwide directory of news media websites, updated weekly |
| [`emdash/`](emdash/README.md) | EmDash | Geany-based editor shipped in the Newsk desktop |
| [`ghostpack/`](ghostpack/README.md) | Ghostpack | Self-hosted Ghost newsroom companion (media worker, live discussions, Discord bot) |
| [`website/`](website/README.md) | newsk.dev | Static website, published with GitHub Pages |
| [`assets/`](assets/README.md) | | Shared brand assets (JetBrains Mono webfonts) |
| [`docs/`](docs/) | | Cross-project documentation and the migration record |

## Release tags

Each project is tagged in the monorepo with its own prefix:
`newskos-v*`, `emdash-v*`, `ghostpack-v*`, `data-v*`, `base-v*` (Newsk base image).

## Development

CI lives in `.github/workflows/` and runs per project with path filters:
`newskos-*`, `ghostpack-*`, `emdash-*`, `build-base`.

Owner: tir labs inc. · Creator: [github.com/pennytir](https://github.com/pennytir).
