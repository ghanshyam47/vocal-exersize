# Implementation notes

## Local-first behavior
The app defaults to local-only. `LocalVoiceAnalyzer` extracts basic signal features from mono 16-bit PCM WAV. `LocalAiCoach` returns deterministic coaching notes. No network call is made during recording or analysis.

## Gemini integration boundary
`GeminiCoach` is an optional cloud adapter and is deliberately not wired into the local flow. To activate it in a future version:
- Add explicit user opt-in and privacy explanation.
- Add runtime API key entry and secure storage.
- Add provider selection and request limits.
- Upload only the audio/transcript needed for the selected task.
- Avoid placing secrets in source code or a distributable APK.

## Suggested next improvements
1. Add recording playback and deletion per session.
2. Add a reliable voiced-frame pitch tracker and pitch history chart.
3. Add transcript integration and dedicated phoneme assessment.
4. Add export to CSV/JSON.
5. Add local speech recognition only after verifying supported Android model/device requirements.
6. Add exercise timer and guided TTS instructions.
