#!/bin/bash
# Rebuild STLs, slice, renders.  Usage: ./build.sh
set -e
cd "$(dirname "$0")"
for p in front back cover; do openscad -o stl/orb-$p.stl -D "part=\"$p\"" orb.scad 2>&1 | grep -E "Volumes|WARN|ERR" || true; done
for prof in speed quality; do for p in front back cover; do
  prusa-slicer --export-gcode --load slicer/orb_mk3s_020_$prof.ini --center 125,105 -o gcode/orb-$p-$prof.gcode stl/orb-$p.stl >/dev/null 2>&1
  echo "$prof $p: $(grep -E '^; filament used \[g\]' gcode/orb-$p-$prof.gcode | cut -d= -f2) g, $(grep -E '^; estimated printing time \(normal' gcode/orb-$p-$prof.gcode | cut -d= -f2)"
done; done
