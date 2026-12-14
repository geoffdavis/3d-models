# List downward-facing faces steeper than 45 deg (as printed) that are not on the bed.
# usage: overhangs.py file.stl [flip]   (flip = part prints upside down)
import sys, math, collections
f, flip = sys.argv[1], len(sys.argv) > 2
vs = [tuple(map(float, l.split()[1:])) for l in open(f) if l.strip().startswith('vertex')]
zs = [v[2] for v in vs]; zmin, zmax = min(zs), max(zs)
bins = collections.defaultdict(float)
for i in range(0, len(vs), 3):
    a, b, c = vs[i:i+3]
    u = [b[k]-a[k] for k in range(3)]; w = [c[k]-a[k] for k in range(3)]
    n = [u[1]*w[2]-u[2]*w[1], u[2]*w[0]-u[0]*w[2], u[0]*w[1]-u[1]*w[0]]
    area = math.sqrt(sum(x*x for x in n)) / 2
    if area < 1e-9: continue
    down = (n[2] if flip else -n[2]) / (2*area)  # component pointing at the bed as printed
    z = (a[2]+b[2]+c[2]) / 3
    h = (zmax - z) if flip else (z - zmin)       # height above the bed as printed
    if down > math.cos(math.radians(45)) + 0.02 and h > 0.05:
        bins[round(h, 1)] += area
for h in sorted(bins): print(f'  {h:5.1f} mm above bed: {bins[h]:6.1f} mm^2')
print(f, 'total', round(sum(bins.values()), 1), 'mm^2')
