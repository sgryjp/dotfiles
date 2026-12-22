#!/bin/sh
set -eu

# Replace the positional arguments for this script with the Pi extension
# sources.
set -- \
  "npm:@gotgenes/pi-subagents@21.8.1" \
  "npm:@tifan/pi-recap@0.5.0" \
  "npm:@tmustier/pi-usage-extension@0.9.4" \
  "npm:pi-compact-tools@0.16.2" \
  "npm:pi-intercom@0.19.0"

for extension in "$@"; do
  pi install "$extension"
done
