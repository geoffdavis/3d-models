# Enclosed volume of an ASCII STL (signed tetrahedra); 0 for an empty mesh.
import sys
vs = [tuple(map(float, l.split()[1:])) for l in open(sys.argv[1]) if l.strip().startswith('vertex')]
def vol(a, b, c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1]) - a[1]*(b[0]*c[2]-b[2]*c[0]) + a[2]*(b[0]*c[1]-b[1]*c[0])) / 6
print(round(abs(sum(vol(*vs[i:i+3]) for i in range(0, len(vs), 3))), 4))
