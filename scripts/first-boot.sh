#!/bin/sh
# gonewsk-first-boot - offered on first container boot.
# User picks which embedding package to install on top of the base image.
# Base (no embedding) is always available; the three embedding packs add
# a sentence-transformers model + postgresql + pgvector.

set -e

echo "GoNewsk first boot - choose an embedding pack:"
echo "  1) none    - base scraper only (no embedding)"
echo "  2) minilm  - all-MiniLM-L6-v2 + postgresql + pgvector"
echo "  3) bge     - BAAI/bge-small-en-v1.5 + postgresql + pgvector"
echo "  4) snowflake - Snowflake/snowflake-arctic-embed-m-v2.0 + postgresql + pgvector"
echo ""
read -r -p "Choice [1-4]: " choice

case "$choice" in
  1|none)
    echo "Base scraper selected. No embedding pack installed."
    ;;
  2|minilm)
    echo "Installing all-MiniLM-L6-v2 embedding pack..."
    apk add --no-cache gonewsk-embed-minilm
    gonewsk-install-embed-minilm
    ;;
  3|bge)
    echo "Installing BAAI/bge-small-en-v1.5 embedding pack..."
    apk add --no-cache gonewsk-embed-bge
    gonewsk-install-embed-bge
    ;;
  4|snowflake)
    echo "Installing Snowflake/snowflake-arctic-embed-m-v2.0 embedding pack..."
    apk add --no-cache gonewsk-embed-snowflake
    gonewsk-install-embed-snowflake
    ;;
  *)
    echo "Invalid choice. Base scraper only."
    ;;
esac

echo "First boot complete."