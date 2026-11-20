#!/bin/sh
# gonewsk-install-embed-minilm - wire up all-MiniLM-L6-v2 + pgvector
set -e

MODEL_DIR="/opt/gonewsk/embedding/all-minilm-l6-v2"

echo "Installing sentence-transformers (python)..."
pip install --no-cache-dir sentence-transformers 2>/dev/null || pip3 install --no-cache-dir sentence-transformers

echo "Model weights: $MODEL_DIR"
ls -la "$MODEL_DIR" 2>/dev/null || echo "Model weights missing - will download on first run."

echo "pgvector extension available via: CREATE EXTENSION IF NOT EXISTS vector;"
echo "all-MiniLM-L6-v2 embedding pack ready."