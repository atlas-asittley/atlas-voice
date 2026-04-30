#!/usr/bin/env bash
# Atlas Voice — Environment Setup
# Creates a clean Python venv and installs base dependencies.
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
VENV_DIR="$PROJECT_DIR/.venv"

echo "=== Atlas Voice Setup ==="
echo "Project: $PROJECT_DIR"
echo ""

# Check Python
if ! command -v python3 &>/dev/null; then
    echo "ERROR: python3 not found. Install Python 3.10+."
    exit 1
fi

PYTHON_VERSION=$(python3 --version 2>&1)
echo "Found: $PYTHON_VERSION"

# Check system tools
for tool in ffmpeg ffplay espeak; do
    if command -v "$tool" &>/dev/null; then
        echo "Found: $tool"
    else
        echo "WARNING: $tool not found. Some features may not work."
    fi
done
echo ""

# Create venv
if [ -d "$VENV_DIR" ]; then
    echo "Venv already exists at $VENV_DIR"
else
    echo "Creating venv at $VENV_DIR ..."
    python3 -m venv "$VENV_DIR"
    echo "Venv created."
fi

# Activate and install base deps
source "$VENV_DIR/bin/activate"
echo "Upgrading pip..."
pip install --upgrade pip --quiet

echo ""
echo "=== Setup complete ==="
echo ""
echo "To activate the environment:"
echo "  source $VENV_DIR/bin/activate"
echo ""
echo "Next steps:"
echo "  ./scripts/install-engine.sh xtts    # Install XTTS v2"
echo "  ./scripts/install-engine.sh piper   # Install Piper"
