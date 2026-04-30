# Atlas Voice

Local-first, high-quality voice conversation interface for Atlas.

## Goal

A voice experience where:
- The user speaks naturally
- Atlas responds with expressive, non-robotic speech
- Everything runs locally — no recurring paid TTS service
- Quality approaches modern voice assistants

## Project Status

**Current milestone:** [Local TTS Evaluation](docs/milestone-01-local-tts-eval.md)

We're evaluating candidate TTS engines before building any application code.
The repo contains evaluation scaffolding, sample prompts, and setup tooling.

## Quick Start

```bash
# 1. Set up a Python venv and install dependencies
./scripts/setup.sh

# 2. Review sample prompts
cat samples/prompts.txt

# 3. Run TTS evaluation (once an engine is installed)
./scripts/evaluate.sh
```

## Repository Layout

```
atlas-voice/
├── README.md                 # This file
├── docs/
│   ├── architecture.md       # Target architecture and design decisions
│   └── milestone-01-local-tts-eval.md  # Current milestone plan
├── scripts/
│   ├── setup.sh              # Environment bootstrap
│   ├── evaluate.sh           # Run TTS evaluation across sample prompts
│   └── install-engine.sh     # Install a candidate TTS engine
├── samples/
│   └── prompts.txt           # Standard evaluation phrases
├── outputs/                  # Generated audio files (git-ignored)
└── Makefile                  # Convenience commands
```

## Candidate TTS Engines

| Engine | Type | Why consider it |
|--------|------|----------------|
| **Coqui XTTS v2** | Neural, multi-speaker, voice-cloning capable | Best open-source quality for expressive speech. Already partially present on this machine under drew's user. |
| **Piper** | Fast neural TTS (VITS-based) | Lightweight, very fast inference, good quality for a local fallback. Easy to install. |

See [architecture.md](docs/architecture.md) for the full voice stack design.

## System Prerequisites

Verified available on this machine:
- Python 3.10
- ffmpeg / ffplay
- espeak
- x86_64 Linux

## Design Principles

- **Local-first**: No cloud TTS APIs. No recurring fees.
- **Evaluate before building**: Prove TTS quality before wiring up a full app.
- **Clean installs**: Atlas user gets its own venv — don't depend on drew's environment.
- **Docs over cleverness**: Make it easy to pick up tomorrow without re-discovering context.
