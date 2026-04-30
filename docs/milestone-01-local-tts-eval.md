# Milestone 01: Local TTS Evaluation

## Objective

Install and evaluate candidate TTS engines locally under the `atlas` user.
Produce sample audio for the same set of phrases so quality can be compared.

## Success Criteria

- [ ] At least one TTS engine installed and producing audio in atlas's venv
- [ ] Sample audio generated for all phrases in `samples/prompts.txt`
- [ ] Audio files saved to `outputs/<engine>/<timestamp>/`
- [ ] Subjective quality notes recorded in `outputs/<engine>/notes.md`
- [ ] Decision documented: which engine to proceed with (or what to try next)

## Steps

### 1. Environment Setup

```bash
./scripts/setup.sh
```

This creates a Python venv at `.venv/` and installs base dependencies.

### 2. Install a TTS Engine

```bash
# For XTTS v2 (primary candidate):
./scripts/install-engine.sh xtts

# For Piper (fallback candidate):
./scripts/install-engine.sh piper
```

### 3. Run Evaluation

```bash
./scripts/evaluate.sh
```

This will:
1. Read each line from `samples/prompts.txt`
2. Pass it to the installed TTS engine
3. Save output WAV files to `outputs/<engine>/<date>/`
4. Optionally play each one back via ffplay

### 4. Listen and Take Notes

After generating samples:
- Listen to each output
- Note quality, naturalness, latency
- Record observations in `outputs/<engine>/notes.md`

### 5. Compare and Decide

Compare engines on:
- **Naturalness**: Does it sound like a person talking?
- **Expressiveness**: Can it convey tone, emphasis, questions?
- **Latency**: How long from text input to audio output?
- **Resource usage**: CPU/memory/disk during generation
- **Ease of use**: How painful was install/config?

## Evaluation Phrases

See `samples/prompts.txt` for the full list. The phrases cover:
- Short conversational responses
- Longer explanations
- Questions (proper intonation?)
- Emotional/expressive content
- Technical content with numbers and symbols

## What Comes After This Milestone

If a TTS engine passes quality bar:
→ Milestone 02: Wire TTS into a basic text-in → audio-out pipeline

If neither engine is good enough:
→ Research alternatives (StyleTTS2, Bark, etc.) or reconsider architecture
