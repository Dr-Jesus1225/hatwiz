# HatWiz

A lightweight Termux MP4-to-MP3 converter powered by FFmpeg.

## Install or update

Run this single command in Termux:

```bash
curl -fsSL https://raw.githubusercontent.com/Dr-Jesus1225/hatwiz/main/install.sh | bash
```

The same command installs HatWiz for the first time or replaces the existing `$PREFIX/bin/hatwiz` with the latest version. It also installs FFmpeg if it is missing. There is no in-app updater.

## Usage

Run:

```bash
hatwiz
```

Enter an MP4 file path, or enter `0` to exit.

The MP3 is saved beside the original video. If the output already exists, you can overwrite it, save with a random suffix, or cancel.

Requires FFmpeg. The original video is never modified.
