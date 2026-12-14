#!/bin/sh
# Single-body, overhang and tray/lid collision checks for the enclosure.
# usage: tools/check.sh [extra openscad -D args]
cd "$(dirname "$0")" || exit 1
t=$(mktemp -d)
# Any OpenSCAD warning (an undefined variable, say) can silently drop a part
# from the stack and make the fit checks pass for the wrong reason.
w=$(openscad --backend=manifold "$@" -D 'part="assembled"' --export-format=asciistl -o "$t/all.stl" ../minka_rf_enclosure.scad 2>&1 | grep -E 'WARNING|ERROR')
if [ -n "$w" ]; then echo "OpenSCAD warnings:"; echo "$w"; else echo "no OpenSCAD warnings"; fi
for p in tray lid; do openscad --backend=manifold "$@" -D "part=\"$p\"" --export-format=asciistl -o "$t/$p.stl" ../minka_rf_enclosure.scad 2>&1 | grep -iE 'warn|error|assert' | grep -v NoError; done
python3 -I overhangs.py "$t/tray.stl"
python3 -I overhangs.py "$t/lid.stl"
python3 -I bodies.py "$t/tray.stl" "$t/lid.stl"
openscad --backend=manifold "$@" --export-format=asciistl -o "$t/collide.stl" collide.scad 2>&1 | grep -iE 'warn|error' | grep -v NoError
echo "tray/lid overlap: $(python3 -I volume.py "$t/collide.stl") mm3"
# Stack fit, touching (0) and with 0.3 mm of clearance all round.
for i in 0 0.3; do
  for c in seated_tray seated_lid drop_in antenna_tray antenna_lid; do
    openscad --backend=manifold "$@" -D "check=\"$c\"" -D "infl=$i" --export-format=asciistl -o "$t/fit.stl" fit.scad 2>/dev/null
    if [ -s "$t/fit.stl" ] && grep -q vertex "$t/fit.stl"; then v=$(python3 -I volume.py "$t/fit.stl"); else v=0; fi
    printf '  fit %-13s margin %-3s: %s mm3\n' "$c" "$i" "$v"
  done
done
# The SMA jack and antenna 1 mm high and 1 mm low (sma_z_slop).
for c in tray lid; do for dz in -1 1; do
  rm -f "$t/fit.stl"; openscad --backend=manifold "$@" -D "dz=$dz" -D "target=\"$c\"" --export-format=asciistl -o "$t/fit.stl" slop.scad 2>/dev/null
  if grep -q vertex "$t/fit.stl" 2>/dev/null; then v=$(python3 -I volume.py "$t/fit.stl"); else v=0; fi
  printf '  fit jack %+d mm vs %-4s: %s mm3\n' "$dz" "$c" "$v"
done; done
# The lid's hold-down posts must reach the OLED shield: with the stack 0.3 mm
# higher they should overlap it (not 0).
openscad --backend=manifold "$@" -D 'check="press"' --export-format=asciistl -o "$t/fit.stl" fit.scad 2>/dev/null
if grep -q vertex "$t/fit.stl" 2>/dev/null; then v=$(python3 -I volume.py "$t/fit.stl"); else v=0; fi
echo "  lid posts reach the OLED shield: $v mm3 of overlap 0.3 mm higher (want > 0)"
rm -rf "$t"
