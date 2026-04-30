# Atlas Voice — Architecture

## Target Voice Stack

```
┌─────────────┐
│  Microphone  │
└──────┬───────┘
       │ audio stream
       ▼
┌─────────────┐
│  STT Engine  │  (speech-to-text — future milestone)
└──────┬───────┘
       │ text
       ▼
┌─────────────────┐
│  Atlas / OpenClaw │  (the "brain" — generates response text)
└──────┬───────────┘
       │ text
       ▼
┌─────────────┐
│  TTS Engine  │  ◄── THIS IS THE CURRENT FOCUS
└──────┬───────┘
       │ audio
       ▼
┌─────────────┐
│   Speaker    │
└─────────────┘
```

## Current Focus: TTS Engine Selection

Before building any application plumbing, we need to answer one question:
**Which local TTS engine produces acceptable conversational speech quality?**

### Candidate: Coqui XTTS v2

- Multi-lingual, multi-speaker neural TTS
- Supports voice cloning from a short audio reference
- ~3–6 seconds generation time for a sentence on CPU (faster on GPU)
- Model size: ~1.8 GB
- License: MPL 2.0 (permissive for local use)
- Install: `pip install TTS` (the `coqui-tts` package)
- Docs: https://docs.coqui.ai/ / https://github.com/coqui-ai/TTS

**Known considerations:**
- The `drew` user has an XTTS v2 model cached at
  `/home/drew/.local/share/tts/tts_models--multilingual--multi-dataset--xtts_v2`
  but atlas cannot use that install directly (missing Python module).
- We'll install a clean copy in atlas's own venv.
- CPU inference may be slow for real-time conversation — acceptable for evaluation.

### Candidate: Piper

- VITS-based, fast neural TTS
- Pre-trained voice models downloadable individually (~20–100 MB each)
- Near-realtime on CPU
- No voice cloning — pick from available voices
- License: MIT
- Install: pre-built binary or `pip install piper-tts`
- Docs: https://github.com/rhasspy/piper

**Known considerations:**
- Much faster than XTTS but less expressive
- Good fallback if XTTS quality is fine but latency is a dealbreaker

## Future Components (Not Yet In Scope)

These are noted for context, not for building now:

- **STT engine**: Whisper (local) is the likely candidate
- **Conversation manager**: Ties STT → Atlas → TTS into a loop
- **Interruption handling**: Let the user cut in mid-response
- **Voice activity detection**: Know when the user starts/stops speaking
- **UI**: Could be a terminal app, a simple desktop GUI, or a Discord voice channel integration via OpenClaw

## Design Decisions

1. **Evaluate TTS quality before building the pipeline.**
   No point wiring up STT + conversation management if the TTS output sounds bad.

2. **Atlas user gets its own clean environment.**
   Don't symlink or share drew's installs. Use a venv under this project.

3. **Output audio files to `outputs/` for A/B comparison.**
   Keep generated samples organized by engine and date so we can compare quality.

4. **Don't clone TTS repos into this project.**
   Treat Coqui/Piper as pip-installable dependencies, not embedded code.

5. **OpenClaw integration comes later.**
   First prove the TTS works standalone. Then wire it into the OpenClaw voice pipeline.
