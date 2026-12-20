#!/usr/bin/env bash
set -euo pipefail

echo "=== KivyForge Buildozer Helper (QuickCounter) ==="
echo "Note: Run inside Ubuntu 22.04 (GitHub Actions, Google Colab, PC, or proot-distro)."

if [ "$(uname -m)" = "aarch64" ]; then
  echo "WARNING: ARM64 host detected. On-device Termux/proot builds frequently fail with"
  echo "missing x86_64 NDK binaries or OOM (exit 137). GitHub Actions is strongly recommended."
fi

sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  build-essential git zip unzip openjdk-17-jdk python3-pip \
  autoconf libtool pkg-config zlib1g-dev libncurses5-dev \
  libncursesw5-dev libtinfo5 cmake libffi-dev libssl-dev \
  libltdl-dev automake ccache

python3 -m pip install --upgrade "pip<25" "setuptools<75" wheel
python3 -m pip install "buildozer==1.5.0" "Cython==0.29.36"

yes | buildozer android debug
echo "Build complete! Output APK is inside ./bin/"
ls -lh bin/*.apk
