#!/bin/sh
# Lager SVG-omriss for pepperkakeform.scad fra et bilde (PNG, JPEG, GIF, ...)
#
# Bruk: ./bilde2svg.sh bilde.png [ut.svg] [bredde_mm] [terskel_prosent]
#
# Mørke områder i bildet blir forma. Hull inni figuren fylles igjen, slik at
# bare ytterkanten blir igjen. Gjennomsiktig bakgrunn regnes som hvit.
# Krever ImageMagick (magick) og potrace.
#
# SPDX-License-Identifier: AGPL-3.0-or-later

set -eu

if [ $# -lt 1 ]; then
    echo "Bruk: $0 bilde.png [ut.svg] [bredde_mm] [terskel_prosent]" >&2
    exit 1
fi

input=$1
output=${2:-"${input%.*}.svg"}
width=${3:-80}
threshold=${4:-50}

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# [0] = første ramme i animerte GIF-er
magick "${input}[0]" \
    -background white -alpha remove -alpha off \
    -colorspace gray -threshold "${threshold}%" \
    -bordercolor white -border 1 \
    -fill red -draw "color 0,0 floodfill" \
    -fill black +opaque red \
    -fill white -opaque red \
    -shave 1x1 \
    "$tmp/bilde.pbm"

potrace --svg --tight --width "${width}mm" --output "$output" "$tmp/bilde.pbm"

echo "Skrev $output (${width} mm bred). Sett svg_file = \"$output\" i pepperkakeform.scad."
