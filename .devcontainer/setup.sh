#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends ffmpeg fonts-noto-core fonts-noto-cjk
npm ci --prefix skills/directing-stickman-videos
python -m pip install --user --upgrade pip
python -m pip install --user -r skills/directing-stickman-videos/scripts/requirements-cloud.txt

node skills/directing-stickman-videos/scripts/autopilot.mjs doctor
