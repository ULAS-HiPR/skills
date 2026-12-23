#!/bin/sh
# Rebuilds zips/ from the three skill folders, one zip each, ready to upload to Claude.
set -e
cd "$(dirname "$0")"
mkdir -p zips
for skill in hipr-avionics pcb-layout hipr-board; do
  rm -f "zips/$skill.zip"
  zip -r -X -q "zips/$skill.zip" "$skill" -x '*.DS_Store'
done
