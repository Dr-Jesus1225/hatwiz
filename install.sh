#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/Dr-Jesus1225/hatwiz/main"
TARGET_DIR="${PREFIX:-}/bin"
TARGET="$TARGET_DIR/hatwiz"

if [[ -z "${PREFIX:-}" || "${PREFIX}" != *com.termux* ]]; then
    echo "Please run this installer inside Termux."
    exit 1
fi

for cmd in curl; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Installing $cmd..."
        pkg install -y "$cmd"
    fi
done

if ! command -v ffmpeg >/dev/null 2>&1; then
    echo "Installing FFmpeg..."
    pkg install -y ffmpeg
fi

mkdir -p "$TARGET_DIR"
TMP_FILE="$(mktemp "$TARGET_DIR/.hatwiz.XXXXXX")"
trap 'rm -f "$TMP_FILE"' EXIT

echo "Downloading the latest HatWiz..."
curl -fL --retry 3 "$REPO_RAW/hatwiz" -o "$TMP_FILE"
chmod 755 "$TMP_FILE"
mv -f "$TMP_FILE" "$TARGET"
trap - EXIT

echo
echo "HatWiz is installed/updated."
echo "Run it with: hatwiz"
