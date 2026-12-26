#!/bin/bash
# Usage: ./png-to-ico.sh input.png [output.ico]
# Creates a multi-size .ico from a 1024x1024 (or larger) PNG using ImageMagick.

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 input.png [output.ico]" >&2
  exit 1
fi

input="$1"
output="${2:-${input%.*}.ico}"

if [[ ! -f "$input" ]]; then
  echo "Error: file not found: $input" >&2
  exit 1
fi

# Recommended sizes for Windows icons
sizes="256,128,64,48,32,16"

echo "Creating $output from $input..."
magick "$input" -background none -define icon:auto-resize="$sizes" "$output"

echo "Done: $output"
identify "$output" 2>/dev/null || true
