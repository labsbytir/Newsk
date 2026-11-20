#!/bin/sh
# gonewsk-install-embed-bge - wire up BAAI/bge-small-en-v1.5 + pgvector
set -e

MODEL_DIR="/opt/gonewsk/embedding/bge-small-en-v1.5"

echo "Installing sentence-transformers (python)..."
pip install --no-cache-dir sentence-transformers 2>/dev/null || pip3 install --no-cache-dir sentence-transformers

echo "Model weights: $MODEL_DIR"
ls -la "$MODEL_DIR" 2>/dev/null || echo "Model weights missing - will download on first run."

echo "pgvector extension available via: CREATE EXTENSION IF NOT EXISTS vector;"
echo "BAAI/bge-small-en-v1.5 embedding pack ready."