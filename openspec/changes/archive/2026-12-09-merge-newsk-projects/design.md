# Design

## Import source of truth

| Project | Source repo | Branch | Monorepo path |
|---|---|---|---|
| Newsk core / OS images | `labsbytir/Newsk` | `sandbox` | `os/images/` |
| NewskOS collector | `labsbytir/GoNewsk` | `sandbox` | `os/` |
| News source data | `labsbytir/NewskData` | `sandbox` | `data/` |
| Ghost newsroom services | `labsbytir/Ghostpack` | `main` | `ghostpack/` |
| Editor fork | `labsbytir/EmDash` | `sandbox` | `emdash/` |
| newsk.dev website | `labsbytir/Newsk` | `website` | `website/` |

`experiments/GoNewsk` was pinned to GoNewsk `04360b9`; the sandbox tip is a
descendant, so vendoring the sandbox tip preserves the pinned content too.

## History

Each imported repo is merged with `git subtree` (or an equivalent
`read-tree --prefix` merge), so per-project history stays reachable in the
monorepo. The source branches are staged under a temporary prefix when the
target directory already exists (`os/`), then moved with `git mv`.

## Rebrand map (GoNewsk → NewskOS)

| Old | New |
|---|---|
| `GoNewsk` (project name) | `NewskOS` |
| `gonewsk` (binary, package, image tag) | `newskos` |
| `GO_NEWSK_*` env vars | `NEWSKOS_*` |
| `github.com/labsbytir/GoNewsk` (Go module) | `github.com/labsbytir/Newsk/os` |
| `@labsbytir/gonewsk` npm | `@labsbytir/newskos` |
| `gonewsk-embed-*` Wolfi packages | `newskos-embed-*` |
| `gonewsk-upload` / `gonewsk-verify` workers | `newskos-upload` / `newskos-verify` |
| `gonewsk-data` R2 bucket | `newskos-data` |
| `gonewsk-uploads` / `gonewsk-verify` queues | `newskos-uploads` / `newskos-verify` |
| `proto/gonewsk.proto`, package `gonewsk.v1` | `proto/newskos.proto`, `newskos.v1` |
| `ghcr.io/labsbytir/newsk:*` | unchanged (base image) |

Upstream names (Lightpanda, Wolfi, Decodo, Bright Data) are not rebranded.

## CI

Only root `.github/workflows/` runs on GitHub. Per-project workflow files are
migrated there with `newskos-`, `ghostpack-`, `emdash-` prefixes and
`working-directory` / path filters. Nested workflow copies are removed after
migration; their content stays in git history.

## Preservation before deletion

- Tag the pre-merge `sandbox` tip.
- Import by subtree so every source commit is in the monorepo graph.
- Verify the submodule pin is an ancestor of the imported GoNewsk branch before
  removing the submodule.
- Keep the source GitHub repos; delete nothing remote.
