#!/bin/sh
# Collision, single-body and overhang checks for the case.
# usage: tools/check.sh [extra openscad -D args, e.g. -D zip_anchors=false]
cd "$(dirname "$0")" || exit 1
t=$(mktemp -d)
for p in tray lid; do openscad --backend=manifold "$@" -D "part=\"$p\"" --export-format=asciistl -o "$t/$p.stl" ../cjmcu4232_case.scad 2>&1 | grep -iE 'warn|error' | grep -v NoError; done
python3 -I overhangs.py "$t/lid.stl" flip
python3 -I overhangs.py "$t/tray.stl"
python3 -I bodies.py "$t/lid.stl" "$t/tray.stl"
openscad --backend=manifold "$@" --export-format=asciistl -o "$t/collide.stl" collide.scad 2>&1 | grep -iE 'warn|error' | grep -v NoError
echo "tray/lid overlap: $(python3 -I volume.py "$t/collide.stl") mm3"
rm -rf "$t"
