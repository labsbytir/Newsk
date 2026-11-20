#!/bin/sh
# dangerzone-convert - sanitize downloaded documents via Dangerzone.
# Runs on the HOST (remote machine), not inside the Newsk image:
# Dangerzone needs its own container runtime + Debian/Fedora packages
# (see https://docs.dangerzone.rocks/latest/reference/supported-platforms/).
# Usage: dangerzone-convert IN_DIR OUT_DIR
set -e
if [ $# -ne 2 ]; then
  echo "usage: dangerzone-convert IN_DIR OUT_DIR" >&2
  exit 1
fi
if ! command -v dangerzone-cli >/dev/null 2>&1; then
  echo "dangerzone-convert: dangerzone-cli not found, skipping (install from https://dangerzone.rocks)" >&2
  exit 0
fi
mkdir -p "$2"
for f in "$1"/*; do
  [ -f "$f" ] || continue
  case "$f" in
    *.pdf|*.docx|*.doc|*.xlsx|*.xls|*.pptx|*.ppt|*.odt|*.ods|*.odp|*.epub|*.jpg|*.jpeg|*.png|*.gif|*.tiff|*.tif)
      base=$(basename "$f")
      dangerzone-cli --output-filename "$2/${base%.*}.safe.pdf" "$f" || echo "failed: $f" >&2
      ;;
  esac
done
echo "sanitized -> $2"