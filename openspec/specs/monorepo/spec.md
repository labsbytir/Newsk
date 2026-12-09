# monorepo Specification

## Purpose
TBD - created by archiving change merge-newsk-projects. Update Purpose after archive.

## Requirements

### Requirement: Single repository for Newsk products

The repository SHALL contain the website, OS/collector, data, Ghostpack and
EmDash projects under one root, each in its own top-level directory:
`website/`, `os/`, `data/`, `ghostpack/`, `emdash/`.

#### Scenario: Navigating the repository

- **WHEN** a contributor opens the repository root
- **THEN** the root README names each project, its directory and what it does
- **AND** each project directory contains a README describing how to build or use it.

### Requirement: NewskOS branding

The collector formerly named GoNewsk SHALL be named NewskOS everywhere in the
repository: executable and script names, Go module path, environment variable
prefix, Wolfi package names, npm package name, container image tags, Cloudflare
resource names, proto package and documentation.

#### Scenario: Searching for the old name

- **WHEN** the repository is searched for `GoNewsk`, `gonewsk` or `GO_NEWSK_`
- **THEN** no live code, configuration or documentation matches remain
  (historical changelogs and migration tables excepted).

### Requirement: Preserved source history

Every imported project's git history SHALL be reachable from the monorepo, and
no source content SHALL be deleted without being present in an imported commit
or in the original remote repository.

#### Scenario: Checking a removed submodule

- **WHEN** `experiments/GoNewsk` is removed
- **THEN** the previously pinned submodule commit is an ancestor of the imported
  `os/` history.

### Requirement: CI runs from the monorepo root

Project CI SHALL live in root `.github/workflows/` with correct path filters or
working directories, so pushes to the monorepo still build and publish the
same artifacts under NewskOS names.

#### Scenario: Pushing a change to the Go collector

- **WHEN** a file under `os/` changes
- **THEN** the NewskOS CI workflow runs the Go build and tests for that directory.
