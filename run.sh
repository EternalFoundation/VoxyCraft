#!/usr/bin/env bash
# Rodar direto, sem Flatpak:  pip install -r requirements.txt
cd "$(dirname "$0")" && exec python3 -m voxelcraft "$@"
