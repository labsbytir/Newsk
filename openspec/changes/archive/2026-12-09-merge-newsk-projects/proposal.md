# Merge Newsk projects into one monorepo

## Why

The Newsk product is split across five repositories plus a submodule, so a change
to one product (OS image, collector, data, editor, newsroom services, website)
requires coordinated edits and releases in several places. One monorepo makes the
whole product navigable, versioned and testable together.

## What changes

- Import `NewskData`, `Ghostpack`, `EmDash`, `GoNewsk` and the newsk.dev website
  (`Newsk` repo `website` branch) into `labsbytir/Newsk` on the `sandbox` branch,
  keeping each project's history.
- Replace the `experiments/GoNewsk` git submodule with vendored source.
- Reorganize the tree: `website/`, `data/`, `ghostpack/`, `emdash/`, `os/`
  (NewskOS), `assets/`.
- Rebrand `GoNewsk` to `NewskOS`: binary, Go module, env vars, Wolfi packages,
  npm package, GHCR tags, Cloudflare worker/R2/queue names, proto package.
- Move per-project CI into the root `.github/workflows/` and update paths.
- Add a README to every top-level project and a monorepo overview README.
- Record the old-to-new package/name mapping in `docs/migration.md`.

## Non-goals

- Deleting or archiving the source GitHub repositories.
- Renaming already-published registry resources (old names stay resolvable;
  new publishes use NewskOS names).
- Rewriting upstream forks beyond the Newsk branding already present.
- Changing scraper behavior.

## Impact

- Repo: `labsbytir/Newsk` (branch `sandbox`).
- Deployed resources referenced by CI: GHCR images, npm package, Cloudflare
  workers, R2 bucket, KV namespace, queues, GitHub releases.
- No source data is deleted: source repos stay, and the imported history is
  preserved via `git subtree`.
