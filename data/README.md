# NewskData

Worldwide directory of news media websites, updated weekly.

This is the source catalog used by the NewskOS collector and published as the
weekly dataset. Entries are one JSON object per publication, grouped by country
code under `sources/`, described by [`sources/schema.json`](sources/schema.json).

## Layout

| Path | What it is |
|---|---|
| `sources/` | One JSON file per publication, grouped by ISO country code |
| `sources/schema.json` | JSON Schema for a source entry |
| `sources.csv` | Flat export of the catalog |
| `db/schema.sql` | Database schema |
| `consumers/` | Example consumers (`check_sources.py`, `check_sources.ts`) |
| `scripts/` | Maintenance scripts (`csv_to_sources.py`) |

## Consumers

```sh
python consumers/check_sources.py sources            # validate all entries
python consumers/check_sources.py sources 2026-12-06 # entries changed since a release
```

Owner: tir labs inc.
