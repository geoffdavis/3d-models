# Count connected bodies in an ASCII STL by union-finding triangles over shared vertices.
import sys
for f in sys.argv[1:]:
    vs = [tuple(l.split()[1:]) for l in open(f) if l.strip().startswith('vertex')]
    p = {}
    def find(x):
        while p.setdefault(x, x) != x:
            p[x] = p[p[x]]; x = p[x]
        return x
    for i in range(0, len(vs), 3):
        a = find(vs[i])
        for v in vs[i+1:i+3]: p[find(v)] = a
    print(f, len({find(v) for v in p}), 'bodies')
