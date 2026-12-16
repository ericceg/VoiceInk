#!/bin/bash
# Build only the macOS slice on a fresh GitHub runner.
set -euo pipefail
revision=c331e9ca30b539cb5104150cabd654b6d6cd011c
work="$HOME/VoiceInk-Dependencies/whisper.cpp"
git init "$work"
cd "$work"
git fetch --depth=1 https://github.com/ggml-org/whisper.cpp.git "$revision"
git checkout --detach "$revision"

# Reuse upstream's flags, framework layout and library combination functions.
# Keep setup and the macOS CMake block from this specific revision.
sed -n '1,/^echo "Building for iOS simulator/p; /^echo "Building for macOS/,/^cmake --build build-macos/p' \
    build-xcframework.sh > build-mac.sh
cat >> build-mac.sh <<'MAC'
setup_framework_structure "build-macos" "${MACOS_MIN_OS_VERSION}" "macos"
combine_static_libraries "build-macos" "Release" "macos" "false"
xcodebuild -create-xcframework -framework "$PWD/build-macos/framework/whisper.framework" \
    -output "$PWD/build-apple/whisper.xcframework"
MAC
bash build-mac.sh
