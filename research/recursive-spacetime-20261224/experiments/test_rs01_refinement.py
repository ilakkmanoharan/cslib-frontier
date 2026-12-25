"""Exact weighted subdivision, perturbation and shortcut controls."""
from fractions import Fraction as F
from heapq import heappush, heappop
import unittest

def distance(edges, source, target):
    adj = {}
    for u,v,w in edges:
        if w <= 0: raise ValueError("positive weights required")
        adj.setdefault(u, []).append((v,w))
        adj.setdefault(v, []).append((u,w))
    dist = {source: F(0)}
    queue = [(F(0),source)]
    while queue:
        d,u = heappop(queue)
        if d != dist[u]: continue
        if u == target: return d
        for v,w in adj.get(u,[]):
            nd = d+w
            if v not in dist or nd < dist[v]:
                dist[v] = nd
                heappush(queue,(nd,v))
    raise ValueError("unreachable")

def subdivide(edges, stage, factors=None):
    result = []
    for i,(u,v,w) in enumerate(edges):
        m = f"s{stage}:{i}"
        factor = F(1) if factors is None else factors[i]
        result.extend([(u,m,w*factor/3),(m,v,2*w*factor/3)])
    return result

class TestRefinement(unittest.TestCase):
    base = [("a","b",F(3)),("b","c",F(4)),("a","c",F(10))]
    def test_recursive_invariance(self):
        edges = self.base
        for stage in range(4):
            edges = subdivide(edges,stage)
            for u in "abc":
                for v in "abc":
                    self.assertEqual(distance(edges,u,v),distance(self.base,u,v))
    def test_nonuniform_bound(self):
        edges = subdivide(self.base,0,[F(1,2),F(3,2),F(5,4)])
        for u in "abc":
            for v in "abc":
                d = distance(self.base,u,v)
                self.assertTrue(d/2 <= distance(edges,u,v) <= 3*d/2)
    def test_crosslink_shortcut(self):
        edges = subdivide(self.base,0)
        self.assertLess(distance(edges+[("a","c",F(1))],"a","c"),distance(self.base,"a","c"))
    def test_reject_zero(self):
        with self.assertRaises(ValueError): distance([("a","b",F(0))],"a","b")
