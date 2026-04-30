# Atlas Voice

Planning repo for a higher-quality local voice conversation interface for Atlas.

## Goal

Create a voice experience closer to ChatGPT voice mode:
- user speaks naturally
- Atlas responds with high-quality speech
- minimal robotic TTS feel
- free/local-first
- no recurring subscription

## Current Constraints / Preferences

- Drew wants a **free** solution, not a recurring paid service.
- Buying/using a one-time product could be acceptable, but ongoing hosted TTS fees are not the goal.
- The built-in OpenClaw/basic TTS quality is too robotic for a real conversational experience.
- OpenClaw docs confirm existing voice-related pieces exist, but not yet in the quality/style desired.

## What We Verified

### OpenClaw capabilities
Atlas checked local OpenClaw docs and confirmed:
- Discord voice support exists
- STT/TTS pipeline support exists
- a realtime `/voiceclaw/realtime` endpoint exists
- but the documented realtime voice path uses Gemini Live, which may not match the desired stack/preferences

### Local voice tools on this machine
Atlas checked the machine and found:
- `ffmpeg` and `ffplay` are available
- `espeak` is available
- a Coqui/XTTS-related setup exists under `/home/drew`, including:
  - `/home/drew/.local/bin/tts`
  - `/home/drew/.local/bin/tts-server`
  - `/home/drew/.local/share/tts/tts_models--multilingual--multi-dataset--xtts_v2`
- however, that setup is **not currently usable by atlas** as-is
- trying to run the `tts` launcher failed with:
  - `ModuleNotFoundError: No module named 'TTS'`

## Likely Best Direction

Primary candidate:
- **Coqui XTTS v2** under the `atlas` user, installed cleanly and usable locally

Fallback candidate:
- **Piper** for a lighter/faster local TTS path if XTTS is too heavy or annoying

## Desired Architecture

Potential voice stack:
1. microphone input
2. speech-to-text
3. Atlas/OpenClaw as the brain
4. high-quality local TTS
5. speaker playback
6. later: interruption support / near-realtime flow / simple UI

## Recommended Next Steps

1. Inspect the old audiobook app and its environment more carefully
2. Rebuild or install a clean TTS environment for `atlas`
3. Test XTTS v2 quality and latency locally
4. Compare against Piper as a practical fallback
5. Decide whether to build:
   - a small local desktop app, or
   - a thin local voice client around OpenClaw
6. Only after that, wire full voice conversation flow end-to-end

## Notes

This repo is intentionally just a planning stub for now.
