# Monorepo migration record

Date: 2026-12-09 · Issue: [labsbytir/Newsk#4](https://github.com/labsbytir/Newsk/issues/4)

## Repositories merged

| Source | Branch imported | Monorepo path |
|---|---|---|
| `labsbytir/Newsk` (core, OS images, website) | `sandbox` + `website` | `os/images/`, `pi/`, `theme/`, `website/` |
| `labsbytir/GoNewsk` | `sandbox` | `os/` |
| `labsbytir/NewskData` | `sandbox` | `data/` |
| `labsbytir/Ghostpack` | `main` | `ghostpack/` |
| `labsbytir/EmDash` | `sandbox` | `emdash/` |

The newsk.dev website was found in `labsbytir/Newsk` (branch `website`, also in
`main`): a single `index.html` plus fonts, `CNAME` and credits.

Each import is a merge commit, so the full history of every project is reachable
from the monorepo. The pre-merge `sandbox` tip is tagged `pre-monorepo`.
Every source branch and tag is also preserved as an `archive/<repo>-<ref>` tag,
and the GoNewsk v0.1.0 release assets live in the monorepo release
[`archive/gonewsk-v0.1.0`](https://github.com/labsbytir/Newsk/releases/tag/archive/gonewsk-v0.1.0).
Source repositories were archived (read-only), not deleted, after this migration.

The `experiments/GoNewsk` submodule (pinned to `04360b9`) was removed only after
confirming that commit is an ancestor of the imported GoNewsk `sandbox` tip.

## GoNewsk → NewskOS rename

| Before | After |
|---|---|
| `GoNewsk` | `NewskOS` |
| `gonewsk` binary/scripts | `newskos` |
| `GO_NEWSK_*` env vars | `NEWSKOS_*` |
| Go module `github.com/labsbytir/GoNewsk` | `github.com/labsbytir/Newsk/os` |
| npm `@labsbytir/gonewsk` | `@labsbytir/newskos` |
| Wolfi packages `gonewsk`, `gonewsk-embed-*` | `newskos`, `newskos-embed-*` |
| Workers `gonewsk-upload`, `gonewsk-verify` | `newskos-upload`, `newskos-verify` |
| R2 bucket `gonewsk-data` | `newskos-data` |
| Queues `gonewsk-uploads`, `gonewsk-verify` | `newskos-uploads`, `newskos-verify` |
| Proto `gonewsk.proto`, package `gonewsk.v1` | `newskos.proto`, package `newskos.v1` |
| `/usr/bin/gonewsk-*`, `/opt/gonewsk/` | `/usr/bin/newskos-*`, `/opt/newskos/` |

Upstream names (Lightpanda, Wolfi, Geany, Ghost, Decodo, Bright Data) are not
rebranded.

## Deployed packages and resources

These were the published artifacts. Old versions remain on the registries; new
publishes use the new names.

| Kind | Old | New | Migration |
|---|---|---|---|
| npm | `@labsbytir/gonewsk` | `@labsbytir/newskos` | publish next release from `os/` |
| GHCR appliance | `ghcr.io/labsbytir/newsk` (pushed by `build-image.sh`) | `ghcr.io/labsbytir/newskos` | push next image; base image keeps `ghcr.io/labsbytir/newsk` |
| GHCR base | `ghcr.io/labsbytir/newsk` | unchanged | `build-base.yml` |
| Wolfi packages | `gonewsk*` | `newskos*` | rebuild with melange |
| GitHub releases | tags `v*`, assets `gonewsk-*` | tags `newskos-v*`, assets `newskos-*` | old releases stay |
| Cloudflare worker | `gonewsk-upload` | `newskos-upload` | deploy new worker, move KV binding |
| Cloudflare worker | `gonewsk-verify` | `newskos-verify` | deploy new worker |
| R2 bucket | `gonewsk-data` | `newskos-data` | copy objects to the new bucket |
| KV namespace | bound as `API_KEYS` | same binding, same id | no change |
| Queues | `gonewsk-uploads`, `gonewsk-verify` | `newskos-uploads`, `newskos-verify` | create new queues |
| npm registry | `npm.pkg.github.com` (`@labsbytir` scope) | unchanged | `.npmrc` kept |

Cloudflare rename steps:

```sh
npx wrangler deploy -c os/workers/upload/wrangler.toml
npx wrangler deploy -c os/workers/verify/wrangler.toml
```

Create `newskos-data`, copy the objects from `gonewsk-data`, then create the new
queues and redeploy both workers.

## Other changes

- Removed the committed `gonewsk-linux-amd64.tar.gz` build artifact from `os/`.
  Rebuild with `go build -o newskos-linux-amd64 .`; old archives remain in git
  history and in GitHub releases.
- Per-project workflow files moved to root `.github/workflows/` with path
  filters and working directories. Nested copies of migrated workflows were
  deleted (history retained).
- Release tags are namespaced per project: `newskos-v*`, `emdash-v*`,
  `ghostpack-v*`, `data-v*`, plus `base-v*` for the Newsk base image.
- EmDash's upstream CodeQL, Windows/MSYS2 and Dependabot config were not carried
  into the monorepo; they remain in EmDash history and upstream Geany.
