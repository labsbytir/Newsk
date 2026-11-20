#!/bin/sh
# gonewsk-install-embed-snowflake - wire up Snowflake/snowflake-arctic-embed-m-v2.0 + pgvector
set -e

MODEL_DIR="/opt/gonewsk/embedding/snowflake-arctic-embed-m-v2.0"

echo "Installing sentence-transformers (python)..."
pip install --no-cache-dir sentence-transformers 2>/dev/null || pip3 install --no-cache-dir sentence-transformers

echo "Model weights: $MODEL_DIR"
ls -la "$MODEL_DIR" 2>/dev/null || echo "Model weights missing - will download on first run."

echo "pgvector extension available via: CREATE EXTENSION IF NOT EXISTS vector;"
echo "Snowflake/snowflake-arctic-embed-m-v2.0 embedding pack ready."