import csv
import json
import os
import re
import sys
from pathlib import Path

OUT_ROOT = Path("sources")
CSV_PATH = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("sources.csv")
TODAY = sys.argv[2] if len(sys.argv) > 2 else "2026-11-20"

def slugify(value: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", value.lower()).strip("-")

ALPHA3_TO_ALPHA2 = {
    "BIH": "BA", "BLR": "BY", "DNK": "DK", "EST": "EE",
    "IRL": "IE", "ISR": "IL", "LBY": "LY", "MEX": "MX",
    "MNE": "ME", "SRB": "RS", "SVN": "SI", "UKR": "UA",
}

def normalize_country(cc: str, state: str) -> str:
    state = (state or "").strip()
    if "-" in state:
        return state.split("-", 1)[0].strip().upper()
    cc = (cc or "").strip().upper()
    if len(cc) == 2:
        return cc
    if len(cc) == 3:
        return ALPHA3_TO_ALPHA2.get(cc, cc[:2])
    return cc[:2] if cc else ""

def name_of(row: dict) -> str:
    for key in ("Title", "domain", "name"):
        v = (row.get(key) or "").strip()
        if v:
            return v
    return ""

def url_of(row: dict) -> str:
    for key in ("The Link", "url", "link"):
        v = (row.get(key) or "").strip()
        if v:
            return v
    domain = (row.get("domain") or "").strip()
    if domain:
        return domain if domain.startswith("http") else f"http://{domain}"
    return ""

def story_count_of(row: dict):
    for key in ("Content per Week", "cnt", "story_count"):
        v = (row.get(key) or "").strip()
        if v.isdigit():
            return int(v)
    return None

def language_of(row: dict):
    for key in ("Primary Language", "language"):
        v = (row.get(key) or "").strip()
        if v:
            return v
    return None

def entry_id(name: str, cc: str) -> str:
    return f"{slugify(name)}--{cc.lower()}"

def main() -> int:
    OUT_ROOT.mkdir(parents=True, exist_ok=True)
    # Read all rows first so we can dedupe by (domain, country) and prefer
    # rows that carry a Publication State (more location detail).
    with open(CSV_PATH, newline="", encoding="utf-8-sig") as f:
        rows = list(csv.DictReader(f))
    rows.sort(key=lambda r: 0 if (r.get("Publication State") or "").strip() else 1)

    counts = 0
    countries = set()
    seen = set()
    for row in rows:
        name = name_of(row)
        cc = normalize_country(row.get("Publication Country") or row.get("countrycode") or row.get("country"),
                                  row.get("Publication State") or "")
        url = url_of(row)
        if not name or not cc or not url:
            continue
        key = (slugify(name), cc)
        if key in seen:
            continue
        seen.add(key)
        countries.add(cc)
        out_dir = OUT_ROOT / cc
        out_dir.mkdir(parents=True, exist_ok=True)
        entry = {
            "id": entry_id(name, cc),
            "name": name,
            "url": url,
            "country": cc,
            "language": language_of(row),
            "story_count": story_count_of(row),
            "updated_at": TODAY,
            "founders": [],
            "name_changes": [],
            "topics": [],
            "feed_url": None,
            "type": None,
            "description": None,
            "ownership_structure": None,
            "year_founded": None,
            "timezone": None,
            "local_collect_time": None,
            "last_verified": None,
            "notes": "",
        }
        with open(out_dir / f"{entry['id']}.json", "w", encoding="utf-8") as fh:
            json.dump(entry, fh, ensure_ascii=False, separators=(",", ":"))
            fh.write("\n")
        counts += 1
    print(f"Wrote {counts} entries across {len(countries)} countries into {OUT_ROOT}/<CC>/<id>.json")
    print(f"Deduped {len(rows) - counts} duplicate (name, country) pairs.")
    return 0

if __name__ == "__main__":
    sys.exit(main())
