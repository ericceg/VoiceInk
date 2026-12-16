# GPT-6.3 Astra dictation for VoiceInk

Use the `astra-dictation` branch. Build with [make local](BUILDING.md) or extract the VoiceInk-Astra artifact from a successful GitHub Actions build. These builds are ad hoc signed and do not update automatically.

1. Install a current Codex CLI (tested with 0.177.4). Run `codex login status`. If needed, run `codex login` and choose ChatGPT.
2. In VoiceInk open Models → Cloud → GPT-6.3 Astra → Use Astra. If a mode overrides transcription, select Astra in that mode too.
3. Leave separate AI enhancement off for single-pass dictation. Record and release your shortcut. Astra applies self-corrections and punctuation while preserving questions as dictated text.

Codex sends each finished recording, language hint and up to 200 vocabulary entries (potentially including names from screen context) to OpenAI. The integration does not attach screenshots. It uses an ephemeral thread and requires ChatGPT access to Astra. Normal Codex plan limits apply. No API key fallback. VoiceInk history settings still apply. For longer clips, increase the cloud transcription timeout.

## Standalone check

Run `scripts/astra/test.sh` to compile the adapter and check rejection of an unsigned session. Add `--live` to send a synthetic recording using your signed-in account. To transcribe a WAV directly from the repository root, run

```sh
swiftc VoiceInk/Infrastructure/Providers/Transcription/Cloud/AstraDictation.swift scripts/astra/Transcribe.swift -o astra-transcribe
./astra-transcribe recording.wav
```
