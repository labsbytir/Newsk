# GoNewsk

![banner](./assets/banner.png)

[![Go](https://img.shields.io/badge/Go-1.24-00ADD8?logo=go)](https://go.dev)
[![Lightpanda](https://img.shields.io/badge/Lightpanda-1.0.4-orange)](https://github.com/lightpanda-io/browser)
[![Wolfi](https://img.shields.io/badge/Wolfi-Chainguard-blue)](https://www.chainguard.dev)
[![melange](https://img.shields.io/badge/melange-apko-green)](https://github.com/chainguard-dev/melange)
[![chromedp](https://img.shields.io/badge/chromedp-CDP-purple)](https://github.com/chromedp/chromedp)
[![License](https://img.shields.io/badge/License-MIT-yellow)](LICENSE)

> The world's media coverage in data.

A headless news scraper that turns a curated list of news sources into structured JSON.
The seed catalog comes from [NewskList](https://github.com/labsbytir/NewskList) (28k+
MediaCloud sources) and is then extended by hand. Built on
[Lightpanda](https://github.com/lightpanda-io/browser) (Zig, ~10x lighter than Chrome),
packaged on Wolfi Linux with melange + apko, and exposed over REST, JSON-RPC, gRPC
and tRPC.

Experiment By: [github.com/labsbytir](https://github.com/labsbytir)
Built by: tir labs inc.
Built for: [tirPLM](https://github.com/labsbytir) — minifying large processes into small machines.

## Quick start

```sh
# 1. Get the binary (private repo — needs a token)
TOKEN=$(gh auth token)
ID=$(curl -s -H "Authorization: Bearer $TOKEN" https://api.github.com/repos/labsbytir/GoNewsk/releases/latest \
  | python3 -c "import json,sys; print([a['id'] for a in json.load(sys.stdin)['assets'] if a['name']=='gonewsk-linux-amd64'][0])")
curl -L -H "Authorization: Bearer $TOKEN" -H "Accept: application/octet-stream" \
  https://api.github.com/repos/labsbytir/GoNewsk/releases/assets/$ID -o gonewsk
chmod +x gonewsk

# 2. Start Lightpanda (advertise-host matters when scraper runs in another container)
lightpanda serve --host 0.0.0.0 --advertise-host 127.0.0.1 --port 9222 &

# 3. Run
SOURCES_CSV=sources.csv LIGHTPANDA_CDP=ws://127.0.0.1:9222/ ./gonewsk
# → results.jsonl
```

Or run the whole thing in a container:

```sh
podman load -i gonewsk-image.tar
podman run --rm -v "$PWD:/data" -e SOURCES_CSV=/data/sources.csv -e OUTPUT=/data/results.jsonl gonewsk:test
```

## What it does

- Reads a curated CSV of sources (seeded from NewskList, then added to by hand).
- Drives Lightpanda over CDP (chromedp) to fetch each source's homepage.
- Writes one JSON line per source: `{ url, title, text, fetched }`.
- Serves the collected data over four APIs (below).

## Proxy

Two providers supported. Pick one via env:

- **Decodo** (default): set `PROXY_USERNAME`/`PROXY_PASSWORD` (leave as `USERNAME`/`PASSWORD` to disable).
- **Bright Data**: set `BRIGHTDATA_API_KEY`/`BRIGHTDATA_API_TOKEN` for SDK access, or `BRIGHTDATA_CUSTOMER`+`BRIGHTDATA_ZONE`+`BRIGHTDATA_PASSWORD` (or `BRIGHTDATA_CDP_URL`) to route CDP through Bright Data's Browser API.

Proxy is applied to Lightpanda via `--http-proxy`. Examples: `examples/scrape.sh`, `examples/webshare.py`.

## Configuration

| Env var | Default | Notes |
|---|---|---|
| `SOURCES_CSV` | `sources.csv` | Input catalog (curated) |
| `OUTPUT` | `results.jsonl` | Output path |
| `LIGHTPANDA_CDP` | `ws://127.0.0.1:9222` | Lightpanda CDP URL |
| `PROXY_HOST` / `PROXY_PORT` | `isp.decodo.com` / `10000` | Proxy host/port |
| `PROXY_USERNAME` / `PROXY_PASSWORD` | `USERNAME` / `PASSWORD` | Leave as placeholders to disable |

## APIs

Run `go run ./cmd/api` (or the `gonewsk` binary with `SERVE=1`) to expose:

- **REST (sparse fieldsets):** `GET /api/items?fields=id,title`
- **JSON-RPC 2.0:** `POST /rpc` with `{"jsonrpc":"2.0","method":"list","id":1}`
- **gRPC / ConnectRPC:** see `proto/gonewsk.proto` (compiled Go or Rust binary, <15MB)
- **tRPC:** see `api/trpc.example.ts` (requires a JS runtime in the image)

## Container manager

See [docs/dockerman.md](docs/dockerman.md) and https://dockerman.app/en/docs.

## Build from source

```sh
# Go binary
go build -o gonewsk .

# Wolfi image
melange build melange.yaml --arch x86_64,aarch64 --signing-key melange.rsa
apko build apko.yaml gonewsk:latest gonewsk.tar \
  --repository-append packages --keyring-append melange.rsa.pub --arch x86_64,aarch64
podman load -i gonewsk.tar
```

Lightpanda is built from source in CI (`.github/workflows/build-lightpanda.yml`); the
melange pipeline pins a released binary (bumped by `update-packages.yml`).

## License

MIT. See [ATTRIBUTION.md](ATTRIBUTION.md) for upstream credits (Lightpanda, Wolfi).