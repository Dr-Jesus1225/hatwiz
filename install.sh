#!/data/data/com.termux/files/usr/bin/bash
set -e

if [[ -z "${PREFIX:-}" ]]; then
    echo "Please run this installer inside Termux."
    exit 1
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
    pkg install -y ffmpeg
fi

mkdir -p "$PREFIX/bin"
cp "$(dirname "$0")/hatwiz" "$PREFIX/bin/hatwiz"
chmod 755 "$PREFIX/bin/hatwiz"

echo "HatWiz installed! Run it using: hatwiz"
