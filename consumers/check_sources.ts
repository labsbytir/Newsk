const fs = require("fs");
const path = require("path");

const REQUIRED_FIELDS = [
  "id", "name", "url", "country", "language", "type",
  "description", "ownership_structure", "year_founded", "founders",
  "topics", "updated_at",
];

const VALID_TYPES = new Set(["state-sponsored", "independent", "mixed"]);

function lastSunday(): Date {
  const today = new Date();
  today.setHours(0, 0, 0, 0);
  const day = today.getDay(); // Sunday=0 ... Saturday=6
  const daysBack = day === 0 ? 0 : day; // most recent Sunday incl. today
  const d = new Date(today);
  d.setDate(d.getDate() - daysBack);
  return d;
}

function parseDate(value: unknown, field: string, where: string): Date {
  if (typeof value !== "string") {
    throw new Error(`${where}: ${field} must be YYYY-MM-DD, got ${JSON.stringify(value)}`);
  }
  const d = new Date(value + "T00:00:00");
  if (isNaN(d.getTime()) || d.toISOString().slice(0, 10) !== value) {
    throw new Error(`${where}: ${field} must be YYYY-MM-DD, got ${JSON.stringify(value)}`);
  }
  return d;
}

interface Entry { [k: string]: unknown }

function validate(entry: unknown, where: string): string[] {
  const errors: string[] = [];
  if (!entry || typeof entry !== "object" || Array.isArray(entry)) {
    return [`${where}: entry is not an object`];
  }
  const e = entry as Entry;
  for (const field of REQUIRED_FIELDS) {
    if (!(field in e)) {
      errors.push(`${where}: missing required field ${field}`);
    } else if (e[field] === null || e[field] === "") {
      errors.push(`${where}: empty required field ${field}`);
    }
  }
  if (e["type"] && !VALID_TYPES.has(e["type"] as string)) {
    errors.push(`${where}: type must be one of ${[...VALID_TYPES].sort()}, got ${JSON.stringify(e["type"])}`);
  }
  if (e["updated_at"]) {
    parseDate(e["updated_at"], "updated_at", where);
  }
  if (e["founders"] !== undefined && !Array.isArray(e["founders"])) {
    errors.push(`${where}: founders must be an array of strings`);
  }
  if (e["topics"] !== undefined && !Array.isArray(e["topics"])) {
    errors.push(`${where}: topics must be an array of strings`);
  }
  if (e["name_changes"] !== undefined && e["name_changes"] !== null) {
    const ncs = e["name_changes"] as unknown[];
    ncs.forEach((nc, i) => {
      const obj = nc as Entry;
      for (const f of ["from", "to", "year"]) {
        if (!(f in obj)) {
          errors.push(`${where}: name_changes[${i}] missing ${f}`);
        }
      }
    });
  }
  return errors;
}

function loadSources(sourcesDir: string): { entries: Entry[]; errors: string[] } {
  const entries: Entry[] = [];
  const errors: string[] = [];
  for (const name of fs.readdirSync(sourcesDir).sort()) {
    if (name === "schema.json" || !name.endsWith(".json")) continue;
    const full = path.join(sourcesDir, name);
    let entry: unknown;
    try {
      entry = JSON.parse(fs.readFileSync(full, "utf-8"));
    } catch (exc) {
      errors.push(`${full}: ${(exc as Error).message}`);
      continue;
    }
    errors.push(...validate(entry, full));
    entries.push(entry as Entry);
  }
  return { entries, errors };
}

function changedSince(entries: Entry[], since: Date): Entry[] {
  return entries.filter((e) => {
    try {
      const updated = parseDate((e as Entry)["updated_at"], "updated_at", String((e as Entry)["id"]));
      return updated > since;
    } catch {
      return false;
    }
  });
}

function main(argv: string[]): number {
  const sourcesDir = argv[0];
  const sinceRaw = argv[1];
  const since = sinceRaw ? parseDate(sinceRaw, "previous-release-date", "CLI") : lastSunday();

  const { entries, errors } = loadSources(sourcesDir);
  if (errors.length) {
    for (const err of errors) {
      process.stderr.write(err + "\n");
    }
    return 1;
  }

  const changed = changedSince(entries, since);
  for (const e of changed) {
    process.stdout.write(`${e["id"]}\t${e["name"]}\t${e["url"]}\t${e["updated_at"]}\n`);
  }
  return 0;
}

if (require.main === module) {
  process.exit(main(process.argv.slice(2)));
}
