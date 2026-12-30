#!/usr/bin/env bash
set -euo pipefail

DEST_DIR="/Users/Shared/nudge"

if [ -d "$DEST_DIR" ]; then
  echo "Nudge directory exists, skipping creation"
else
  echo "Creating directory: $DEST_DIR"
  mkdir -p "$DEST_DIR"
  echo "Asset directory created successfully."
fi

# Grab latest asset images
echo "Downloading latest asset images"
/usr/bin/curl -fsSL "https://raw.githubusercontent.com/vercel/nudge/main/Assets/vercelmdm_dk.png" -o "$DEST_DIR/vercelmdm_dk.png"
/usr/bin/curl -fsSL "https://raw.githubusercontent.com/vercel/nudge/main/Assets/vercelmdm_lt.png" -o "$DEST_DIR/vercelmdm_lt.png"
echo "Done."
