#!/usr/bin/env bash
# Gera voxelcraft.flatpak. Requer: flatpak, flatpak-builder e acesso à internet.
#   Debian/Ubuntu: sudo apt install flatpak flatpak-builder
set -euo pipefail
cd "$(dirname "$0")"
ID=org.voxelcraft.VoxelCraft
flatpak remote-add --user --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak-builder --user --force-clean --install-deps-from=flathub \
    --repo=repo build-dir flatpak/$ID.yml
flatpak build-bundle repo voxelcraft.flatpak $ID
echo
echo "Pronto: voxelcraft.flatpak"
echo "Instalar: flatpak install --user voxelcraft.flatpak"
echo "Jogar:    flatpak run $ID"
