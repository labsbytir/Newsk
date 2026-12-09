# Tasks

## 0. Safety

- [ ] 0.1 Tag pre-merge `sandbox` tip as `pre-monorepo`.
- [ ] 0.2 Create tracking issue on `labsbytir/Newsk`.
- [ ] 0.3 Confirm `experiments/GoNewsk` pin `04360b9` is an ancestor of GoNewsk `sandbox`.

## 1. Imports

- [ ] 1.1 Move existing `os/` image definitions to `os/images/`.
- [ ] 1.2 Import GoNewsk `sandbox` into `os/` (subtree).
- [ ] 1.3 Import NewskData `sandbox` into `data/`.
- [ ] 1.4 Import Ghostpack `main` into `ghostpack/`.
- [ ] 1.5 Import EmDash `sandbox` into `emdash/`.
- [ ] 1.6 Import Newsk `website` branch into `website/`.
- [ ] 1.7 Remove `experiments/GoNewsk` submodule and `.gitmodules`.
- [ ] 1.8 Commit and push the import.

## 2. Rebrand GoNewsk → NewskOS

- [ ] 2.1 Rename Go module and internal imports.
- [ ] 2.2 Rename binary, npm package, proto, env vars, scripts.
- [ ] 2.3 Rename Wolfi packages and update apko image YAMLs.
- [ ] 2.4 Rename Cloudflare workers, R2 bucket, queues and update wrangler configs.
- [ ] 2.5 Update docs, README and GitHub URLs.
- [ ] 2.6 `go build ./...` and `go test ./...` pass.

## 3. CI and deployed packages

- [ ] 3.1 Migrate GoNewsk workflows to root `.github/workflows/newskos-*.yml`.
- [ ] 3.2 Migrate Ghostpack checks workflow.
- [ ] 3.3 Migrate EmDash workflows.
- [ ] 3.4 Update `build-base.yml` paths and package names.
- [ ] 3.5 Remove nested workflow copies.

## 4. Documentation

- [ ] 4.1 Rewrite root `README.md` as monorepo map.
- [ ] 4.2 README for `os/`, `data/`, `ghostpack/`, `emdash/`, `website/`.
- [ ] 4.3 `docs/migration.md` with old→new name/resource mapping.
- [ ] 4.4 Update cross-repo references (submodule URL, NewskList links, image URLs).

## 5. Verification

- [ ] 5.1 Subagent audit: every source file accounted for.
- [ ] 5.2 Subagent audit: no stale `GoNewsk`/`gonewsk`/old path references.
- [ ] 5.3 Subagent audit: README present for every project.
- [ ] 5.4 Data-preservation check before deleting any staging directory.
- [ ] 5.5 `openspec validate merge-newsk-projects` passes.
- [ ] 5.6 Commit by commit, push to `sandbox`.
