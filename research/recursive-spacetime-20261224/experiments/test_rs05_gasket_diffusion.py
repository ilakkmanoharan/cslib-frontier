"""Exact return traces for finite gasket and square-lattice walks."""
import collections
from fractions import Fraction
import math
import unittest

def gasket(level):
    edges={((0,0),(0,1)),((0,0),(1,0)),((0,1),(1,0))}
    for n in range(level):
        side=2**n
        edges={tuple(sorted(((u[0]+dx,u[1]+dy),(v[0]+dx,v[1]+dy))))
               for u,v in edges for dx,dy in [(0,0),(side,0),(0,side)]}
    return adjacency(edges)

def adjacency(edges):
    g=collections.defaultdict(set)
    for u,v in edges:
        g[u].add(v);g[v].add(u)
    return {u:tuple(sorted(vs)) for u,vs in g.items()}

def square(side):
    if side<3: raise ValueError("side >= 3")
    return adjacency({((i,j),((i+di)%side,(j+dj)%side))
                     for i in range(side) for j in range(side)
                     for di,dj in [(1,0),(0,1)]})

def returns(g, times):
    nodes=sorted(g); idx={v:i for i,v in enumerate(nodes)}
    neigh=[tuple(idx[v] for v in g[u]) for u in nodes]
    if any(len(v)>4 for v in neigh): raise ValueError("degree >4")
    times=set(times); T=max(times); n=len(nodes); trace={t:0 for t in times}
    for i in range(n):
        x=[0]*n;x[i]=1
        if 0 in times: trace[0]+=1
        for t in range(1,T+1):
            x=[(8-len(nb))*x[j]+sum(x[k] for k in nb) for j,nb in enumerate(neigh)]
            if t in times: trace[t]+=x[i]
    return {t:Fraction(v,n*8**t) for t,v in trace.items()}

def report():
    for level in (2,3,4):
        g=gasket(level); side=max(3,round(math.sqrt(len(g))))
        for label,h in [("gasket",g),("square",square(side))]:
            p=returns(h,(4,8,16,32))
            ds=[-2*math.log(float(p[2*t]/p[t]),2) for t in (4,8,16)]
            print(f"level={level} {label} N={len(h)} d_s={','.join(f'{v:.6f}' for v in ds)}")

class TestGasket(unittest.TestCase):
    def test_counts_and_symmetry(self):
        for n in range(5):
            g=gasket(n)
            self.assertEqual(len(g),(3**(n+1)+3)//2)
            self.assertEqual(sum(map(len,g.values()))//2,3**(n+1))
            for u,nb in g.items():
                self.assertLessEqual(len(nb),4)
                for v in nb: self.assertIn(u,g[v])
    def test_trace_zero_one(self):
        g=gasket(3); p=returns(g,(0,1,2))
        self.assertEqual(p[0],1)
        self.assertEqual(p[1],Fraction(sum(8-len(nb) for nb in g.values()),8*len(g)))
        self.assertGreater(p[2],0)
    def test_monotonic(self):
        for g in (gasket(2),square(5)):
            p=returns(g,range(9))
            self.assertTrue(all(p[t+1]<=p[t] for t in range(8)))
    def test_triangle_exact(self):
        # P=(5I+J)/8, eigenvalues 1,5/8,5/8.
        p=returns(gasket(0),range(8))
        for t in p:
            self.assertEqual(p[t],(1+2*Fraction(5,8)**t)/3)

if __name__=="__main__":
    report()
    unittest.main()
