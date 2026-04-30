#!/usr/bin/env bash
# Atlas Voice — TTS Evaluation Script
# Reads prompts from samples/prompts.txt, generates audio with the selected engine,
# and saves outputs for comparison.
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
VENV_DIR="$PROJECT_DIR/.venv"
PROMPTS_FILE="$PROJECT_DIR/samples/prompts.txt"

# Defaults
ENGINE="xtts"
PLAY_AUDIO=false
SPEAKER="default"

# Parse args
while [[ $# -gt 0 ]]; do
    case "$1" in
        --engine) ENGINE="$2"; shift 2 ;;
        --play)   PLAY_AUDIO=true; shift ;;
        --speaker) SPEAKER="$2"; shift 2 ;;
        -h|--help)
            echo "Usage: $0 [--engine xtts|piper] [--play] [--speaker NAME]"
            echo ""
            echo "Options:"
            echo "  --engine   TTS engine to use (default: xtts)"
            echo "  --play     Play each audio file after generation"
            echo "  --speaker  Speaker/voice name (engine-specific)"
            exit 0
            ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

# Setup
if [ ! -d "$VENV_DIR" ]; then
    echo "ERROR: No venv found. Run ./scripts/setup.sh first."
    exit 1
fi
source "$VENV_DIR/bin/activate"

TIMESTAMP=$(date +%Y%m%d-%H%M%S)
OUTPUT_DIR="$PROJECT_DIR/outputs/$ENGINE/$TIMESTAMP"
mkdir -p "$OUTPUT_DIR"

echo "=== Atlas Voice TTS Evaluation ==="
echo "Engine:  $ENGINE"
echo "Output:  $OUTPUT_DIR"
echo "Prompts: $PROMPTS_FILE"
echo ""

# Read prompts (skip comments and blank lines)
PROMPT_NUM=0
while IFS= read -r line; do
    # Skip comments and blank lines
    [[ "$line" =~ ^#.*$ ]] && continue
    [[ -z "${line// }" ]] && continue

    PROMPT_NUM=$((PROMPT_NUM + 1))
    PADDED=$(printf "%03d" $PROMPT_NUM)
    OUTPUT_FILE="$OUTPUT_DIR/sample_${PADDED}.wav"

    echo "[$PADDED] \"$line\""

    case "$ENGINE" in
        xtts)
            # Coqui TTS CLI — uses XTTS v2 model
            tts --text "$line" \
                --model_name "tts_models/multilingual/multi-dataset/xtts_v2" \
                --language_idx "en" \
                --out_path "$OUTPUT_FILE" \
                2>&1 | tail -1
            ;;
        piper)
            # Piper TTS — requires a model file
            PIPER_MODEL="${PIPER_MODEL:-$PROJECT_DIR/models/piper/en_US-lessac-medium.onnx}"
            if [ ! -f "$PIPER_MODEL" ]; then
                echo "  ERROR: Piper model not found at $PIPER_MODEL"
                echo "  Set PIPER_MODEL env var or download a model first."
                continue
            fi
            echo "$line" | piper --model "$PIPER_MODEL" --output_file "$OUTPUT_FILE"
            ;;
        *)
            echo "  ERROR: Unknown engine '$ENGINE'"
            exit 1
            ;;
    esac

    if [ -f "$OUTPUT_FILE" ]; then
        SIZE=$(du -h "$OUTPUT_FILE" | cut -f1)
        echo "  → $OUTPUT_FILE ($SIZE)"

        if [ "$PLAY_AUDIO" = true ] && command -v ffplay &>/dev/null; then
            ffplay -nodisp -autoexit "$OUTPUT_FILE" 2>/dev/null
        fi
    else
        echo "  ✗ Failed to generate audio"
    fi
    echo ""
done < "$PROMPTS_FILE"

echo "=== Evaluation complete ==="
echo "Generated $PROMPT_NUM samples in: $OUTPUT_DIR"
echo ""
echo "Next: listen to the samples and record notes in:"
echo "  $OUTPUT_DIR/notes.md"

# Create a notes template
cat > "$OUTPUT_DIR/notes.md" << 'NOTES'
# TTS Evaluation Notes

**Engine:** (filled by script)
**Date:** (filled by script)

## Overall Impressions

- Naturalness (1-5):
- Expressiveness (1-5):
- Latency:
- CPU/Memory usage:

## Per-Sample Notes

| # | First words | Quality | Notes |
|---|------------|---------|-------|
| 001 | | | |
| 002 | | | |
| 003 | | | |

## Decision

Continue with this engine? Why / why not?
NOTES

# Fill in the engine and date
sed -i "s/(filled by script)/$ENGINE/" "$OUTPUT_DIR/notes.md"
sed -i "0,/(filled by script)/s//$TIMESTAMP/" "$OUTPUT_DIR/notes.md"

echo "Notes template created at: $OUTPUT_DIR/notes.md"
