#!/usr/bin/env python3
"""Validate publication JSON files and emit entries changed since a release date.

Usage:
    python check_sources.py <sources-dir> [previous-release-date]
        # previous-release-date defaults to last Sunday (ISO date, YYYY-MM-DD)
"""

import argparse
import json
import os
import sys
from datetime import date, datetime, timedelta

REQUIRED_FIELDS = [
    "id", "name", "url", "country", "language", "type",
    "description", "ownership_structure", "year_founded", "founders",
    "topics", "updated_at",
]

VALID_TYPES = {"state-sponsored", "independent", "mixed"}


def last_sunday() -> date:
    today = date.today()
    # weekday(): Monday=0 ... Sunday=6. Days back to most recent Sunday.
    return today - timedelta(days=(today.weekday() + 1) % 7)


def parse_date(value, field, path):
    try:
        return datetime.strptime(value, "%Y-%m-%d").date()
    except (ValueError, TypeError):
        raise ValueError(f"{path}: {field} must be YYYY-MM-DD, got {value!r}")


def validate(entry, path):
    errors = []
    if not isinstance(entry, dict):
        return [f"{path}: entry is not an object"]
    for field in REQUIRED_FIELDS:
        if field not in entry:
            errors.append(f"{path}: missing required field {field}")
        elif entry[field] in (None, ""):
            errors.append(f"{path}: empty required field {field}")
    if "type" in entry and entry["type"] not in VALID_TYPES:
        errors.append(f'{path}: type must be one of {sorted(VALID_TYPES)}, got {entry["type"]!r}')
    if "updated_at" in entry:
        parse_date(entry["updated_at"], "updated_at", path)
    if "founders" in entry and not isinstance(entry["founders"], list):
        errors.append(f"{path}: founders must be an array of strings")
    if "topics" in entry and not isinstance(entry["topics"], list):
        errors.append(f"{path}: topics must be an array of strings")
    if "name_changes" in entry and entry["name_changes"] is not None:
        for i, nc in enumerate(entry["name_changes"]):
            for f in ("from", "to", "year"):
                if f not in nc:
                    errors.append(f"{path}: name_changes[{i}] missing {f}")
    return errors


def load_sources(sources_dir):
    entries = []
    errors = []
    for name in sorted(os.listdir(sources_dir)):
        if name == "schema.json" or not name.endswith(".json"):
            continue
        path = os.path.join(sources_dir, name)
        try:
            with open(path, "r", encoding="utf-8") as fh:
                entry = json.load(fh)
        except (OSError, json.JSONDecodeError) as exc:
            errors.append(f"{path}: {exc}")
            continue
        errors.extend(validate(entry, path))
        entries.append(entry)
    return entries, errors


def changed_since(entries, since):
    result = []
    for entry in entries:
        try:
            updated = parse_date(entry["updated_at"], "updated_at", entry.get("id", "?"))
        except ValueError:
            continue
        if updated > since:
            result.append(entry)
    return result


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sources_dir", help="Directory of publication JSON files")
    parser.add_argument(
        "previous_release_date",
        nargs="?",
        help="ISO date (YYYY-MM-DD); defaults to last Sunday",
    )
    args = parser.parse_args(argv)

    since = parse_date(args.previous_release_date, "previous-release-date", "CLI") \
        if args.previous_release_date else last_sunday()

    entries, errors = load_sources(args.sources_dir)
    if errors:
        for err in errors:
            print(err, file=sys.stderr)
        return 1

    changed = changed_since(entries, since)
    for entry in changed:
        print(f"{entry['id']}\t{entry['name']}\t{entry['url']}\t{entry['updated_at']}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
