# Tasks

## 0. Safety

- [x] 0.1 Tag pre-merge `sandbox` tip as `pre-monorepo`.
- [x] 0.2 Create tracking issue on `labsbytir/Newsk` (#4).
- [x] 0.3 Confirm `experiments/GoNewsk` pin `04360b9` is an ancestor of GoNewsk `sandbox`.

## 1. Imports

- [x] 1.1 Move existing `os/` image definitions to `os/images/`.
- [x] 1.2 Import GoNewsk `sandbox` into `os/` (subtree).
- [x] 1.3 Import NewskData `sandbox` into `data/`.
- [x] 1.4 Import Ghostpack `main` into `ghostpack/`.
- [x] 1.5 Import EmDash `sandbox` into `emdash/`.
- [x] 1.6 Import Newsk `website` branch into `website/`.
- [x] 1.7 Remove `experiments/GoNewsk` submodule and `.gitmodules`.
- [x] 1.8 Commit and push the import.

## 2. Rebrand GoNewsk → NewskOS

- [x] 2.1 Rename Go module and internal imports.
- [x] 2.2 Rename binary, npm package, proto, env vars, scripts.
- [x] 2.3 Rename Wolfi packages and update apko image YAMLs.
- [x] 2.4 Rename Cloudflare workers, R2 bucket, queues and update wrangler configs.
- [x] 2.5 Update docs, README and GitHub URLs.
- [ ] 2.6 `go build ./...` and `go test ./...` pass. (blocked: no Go toolchain on this machine; covered by `newskos-ci.yml`)

## 3. CI and deployed packages

- [x] 3.1 Migrate GoNewsk workflows to root `.github/workflows/newskos-*.yml`.
- [x] 3.2 Migrate Ghostpack checks workflow.
- [x] 3.3 Migrate EmDash workflows.
- [x] 3.4 Update `build-base.yml` paths and package names.
- [x] 3.5 Remove nested workflow copies.

## 4. Documentation

- [x] 4.1 Rewrite root `README.md` as monorepo map.
- [x] 4.2 README for `os/`, `data/`, `ghostpack/`, `emdash/`, `website/`.
- [x] 4.3 `docs/migration.md` with old→new name/resource mapping.
- [x] 4.4 Update cross-repo references (submodule URL, NewskList links, image URLs).

## 5. Verification

- [x] 5.1 Subagent audit: every source file accounted for.
- [x] 5.2 Subagent audit: no stale `GoNewsk`/`gonewsk`/old path references.
- [x] 5.3 Subagent audit: README present for every project.
- [x] 5.4 Data-preservation check before deleting any staging directory.
- [x] 5.5 `openspec validate merge-newsk-projects` passes.
- [x] 5.6 Commit by commit, push to `sandbox`.
