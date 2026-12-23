# HatWiz

A lightweight Termux MP4-to-MP3 converter powered by FFmpeg.

## Installation

    pkg update
    pkg install git
    termux-setup-storage
    git clone https://github.com/Dr-Jesus1225/hatwiz.git
    cd hatwiz
    bash install.sh

## Usage

Run:

    hatwiz

Enter an MP4 file path, or enter 0 to exit.

The MP3 is saved beside the original video. If the output already exists, you can overwrite it, save with a random suffix, or cancel.

Requires FFmpeg. The original video is never modified.
