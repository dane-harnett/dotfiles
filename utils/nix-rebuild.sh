#!/bin/zsh

set -e

flake="${0:A:h}/../nix/.config/nix"

nix flake check --no-update-lock-file "$flake"
sudo darwin-rebuild switch --no-update-lock-file --flake "$flake#personal-m4mbp"
