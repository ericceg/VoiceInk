#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
swiftc VoiceInk/Infrastructure/Providers/Transcription/Cloud/AstraDictation.swift \
    scripts/astra/Transcribe.swift -o "$work/astra-transcribe"
say -o "$work/sample.aiff" 'Um, I, I think, uh, move the meeting to Thursday, sorry, Friday at three. Can you send the agenda?'
afconvert -f WAVE -d LEI16@16000 "$work/sample.aiff" "$work/test recording.wav"
mkdir "$work/empty"
if CODEX_HOME="$work/empty" OPENAI_API_KEY=invalid "$work/astra-transcribe" "$work/test recording.wav" 2>"$work/error"; then
    echo "Unexpected transcription without ChatGPT login"
    exit 1
fi
grep -q 'codex login' "$work/error"
if [[ "${1:-}" == --live ]]; then
    text="$("$work/astra-transcribe" "$work/test recording.wav")"
    echo "$text"
    [[ "$text" == *Friday* && "$text" != *Thursday* && "$text" == *agenda* ]]
    raw="$("$work/astra-transcribe" --raw "$work/test recording.wav")"
    echo "$raw"
    [[ "$raw" == *Thursday* && "$raw" == *Friday* && "$raw" =~ [Uu]m && "$raw" =~ [Uu]h ]]
fi
