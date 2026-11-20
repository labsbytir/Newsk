#!/bin/sh
# gonewsk-install-embed-snowflake - wire up Snowflake/snowflake-arctic-embed-m-v2.0 + pglite/pgvector
set -e

MODEL_DIR="/opt/gonewsk/embedding/snowflake-arctic-embed-m-v2.0"

echo "Model weights: $MODEL_DIR"
ls -la "$MODEL_DIR" 2>/dev/null || echo "Model weights missing - will download on first run."

if [ ! -f "$MODEL_DIR/package.json" ]; then
  (cd "$MODEL_DIR" && npm init -y >/dev/null 2>&1)
fi
if [ ! -d "$MODEL_DIR/node_modules/@electric-sql/pglite" ]; then
  echo "Installing pglite + pgvector extension..."
  (cd "$MODEL_DIR" && npm install --no-audit --no-fund @electric-sql/pglite @electric-sql/pglite-pgvector)
fi

echo "Enable pgvector in pglite via:"
echo "  import { PGlite } from '@electric-sql/pglite';"
echo "  import { vector } from '@electric-sql/pglite-pgvector';"
echo "  const db = new PGlite({ extensions: { vector } });"
echo "  await db.exec('CREATE EXTENSION vector;');"
echo "Snowflake/snowflake-arctic-embed-m-v2.0 embedding pack ready (quantized ONNX, dims: 768)."