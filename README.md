# GoNewsk

Headless news scraper powered by [Lightpanda](https://github.com/lightpanda-io/browser) (Zig, ~10x lighter than Chrome). Runs on Wolfi Linux packaged with apko + melange.

## Proxy

Credentials are never committed. Copy `proxy.example.py` shape into env vars:

- `PROXY_HOST` (default `isp.decodo.com`)
- `PROXY_PORT` (default `10000`)
- `PROXY_USERNAME`
- `PROXY_PASSWORD`

If `PROXY_USERNAME`/`PROXY_PASSWORD` are unset (still `USERNAME`/`PASSWORD`), proxy is disabled.

## Run

```sh
LIGHTPANDA_CDP=ws://127.0.0.1:9222 SOURCES_CSV=sources.csv ./gonewsk
```

Multi-container: Lightpanda advertises its own CDP URL, so when the
scraper runs in a different container you must start Lightpanda with
`--advertise-host <name-reachable-from-scraper>` (e.g. `--host 0.0.0.0
--advertise-host lp --port 9222`) or the scraper follows the advertised
`ws://127.0.0.1:9222/` and fails to connect.

## Build image

```sh
melange build melange.yaml
apko build apko.yaml gonewsk:latest gonewsk.tar
```

## APIs

- REST with sparse fieldsets: `GET /api/items?fields=id,title`
- JSON-RPC 2.0: `POST /rpc` (`list`, `get`)
- gRPC / ConnectRPC: see `proto/gonewsk.proto`
- tRPC: see `api/trpc.example.ts` (requires JS runtime)

## Experiment By

github.com/labsbytir

## Built for use by

tirPLM (powerful little machines)