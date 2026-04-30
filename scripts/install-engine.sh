#!/usr/bin/env bash
# Atlas Voice — Install a TTS engine into the project venv
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
VENV_DIR="$PROJECT_DIR/.venv"

if [ ! -d "$VENV_DIR" ]; then
    echo "ERROR: No venv found. Run ./scripts/setup.sh first."
    exit 1
fi

source "$VENV_DIR/bin/activate"

ENGINE="${1:-}"

case "$ENGINE" in
    xtts)
        echo "=== Installing Coqui TTS (XTTS v2) ==="
        echo ""
        echo "This will install the 'TTS' package from PyPI."
        echo "The XTTS v2 model (~1.8 GB) will download on first use."
        echo ""
        pip install TTS
        echo ""
        echo "Verifying install..."
        python3 -c "import TTS; print(f'TTS version: {TTS.__version__}')"
        echo ""
        echo "=== XTTS installed ==="
        echo "Test it with: ./scripts/evaluate.sh --engine xtts"
        ;;

    piper)
        echo "=== Installing Piper TTS ==="
        echo ""
        pip install piper-tts
        echo ""
        echo "Verifying install..."
        python3 -c "import piper; print('Piper installed successfully')" 2>/dev/null || \
            echo "Note: piper module may use CLI entry point instead of Python import."
        echo ""
        echo "=== Piper installed ==="
        echo "You'll also need a voice model. Download one from:"
        echo "  https://github.com/rhasspy/piper/blob/master/VOICES.md"
        echo ""
        echo "Place .onnx + .onnx.json files in: $PROJECT_DIR/models/piper/"
        echo "Test it with: ./scripts/evaluate.sh --engine piper"
        ;;

    "")
        echo "Usage: $0 <engine>"
        echo ""
        echo "Available engines:"
        echo "  xtts   — Coqui XTTS v2 (high quality, larger, slower on CPU)"
        echo "  piper  — Piper TTS (fast, lighter, pre-trained voices)"
        exit 1
        ;;

    *)
        echo "Unknown engine: $ENGINE"
        echo "Available: xtts, piper"
        exit 1
        ;;
esac
