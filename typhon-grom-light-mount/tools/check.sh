#!/bin/sh
# OpenSCAD warning, single-body, overhang and plug fit checks for the light mounts.
# usage: tools/check.sh [extra openscad args, e.g. --backend=manifold]
cd "$(dirname "$0")" || exit 1
t=$(mktemp -d)
for p in rear front front_flat fit_test; do
  openscad "$@" -D "part=\"$p\"" --export-format=asciistl -o "$t/$p.stl" ../grom_light_mount.scad >"$t/log" 2>&1 || cat "$t/log"
  w=$(grep -E 'WARNING|ERROR' "$t/log")
  if [ -n "$w" ]; then echo "$p: $w"; else echo "$p: no OpenSCAD warnings"; fi
  python3 -I overhangs.py "$t/$p.stl"
done
echo "bodies: want 2, 1, 1 and 3"
python3 -I bodies.py "$t/rear.stl" "$t/front.stl" "$t/front_flat.stl" "$t/fit_test.stl"
# end plug in its seat (want 0), and moved 1 mm up (want > 0)
for d in 0 1; do
  rm -f "$t/seat.stl"
  openscad "$@" -D "shift=$d" --export-format=asciistl -o "$t/seat.stl" seat.scad >/dev/null 2>&1
  if grep -q vertex "$t/seat.stl" 2>/dev/null; then v=$(python3 -I volume.py "$t/seat.stl"); else v=0; fi
  echo "end plug overlap, $d mm off: $v mm3"
done
# front mount over the finger's width in the tower's valley (want about 0), and moved 2 mm up (want > 0)
for d in 0 2; do
  rm -f "$t/valley.stl"
  openscad "$@" -D "shift=$d" --export-format=asciistl -o "$t/valley.stl" valley.scad >/dev/null 2>&1
  if grep -q vertex "$t/valley.stl" 2>/dev/null; then v=$(python3 -I volume.py "$t/valley.stl"); else v=0; fi
  echo "valley covered, mount $d mm up: $v mm2"
done
# front mount against the tower (want 0), and moved 1 mm back (want > 0)
for d in 0 1; do
  rm -f "$t/gap.stl"
  openscad "$@" -D "shift=$d" --export-format=asciistl -o "$t/gap.stl" gap.scad >/dev/null 2>&1
  if grep -q vertex "$t/gap.stl" 2>/dev/null; then v=$(python3 -I volume.py "$t/gap.stl"); else v=0; fi
  echo "front mount into the tower, $d mm back: $v mm3"
done
rm -rf "$t"
