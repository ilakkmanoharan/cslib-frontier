import unittest
from itertools import product
from math import gcd
from gfg10pr7d5erare6 import *
class E6(unittest.TestCase):
    def test_mechanical(self):
        for p in range(2,19):
            for o in range(1,p):
                for t in range(p):
                    w=mechanical(p,o,t)
                    self.assertTrue(cycle_balanced(w))
                    self.assertEqual(sum(w),o)
                    if gcd(p,o)==1:
                        self.assertEqual(w,rot(mechanical(p,o,0),t*pow(o,-1,p)%p))
    def test_balance_equivalence(self):
        for p in range(1,9):
            for w in product((0,1),repeat=p):
                brute=all(max(v)-min(v)<=1 for k in range(1,p+1) for v in [[sum(rot(w,i)[:k]) for i in range(p)]])
                self.assertEqual(cycle_balanced(w),brute)
                if brute:self.assertIn(w,[mechanical(p,sum(w),t) for t in range(p)])
    def test_swap(self):
        for p in range(2,9):
            for w in product((0,1),repeat=p):
                for i in range(p):
                    for j in range(i+1,p):
                        if (w[i],w[j])==(0,1):
                            v,h=swap_middle(w,i,j)
                            self.assertGreater(h,0)
                            self.assertEqual(affine(w)[2]-affine(v)[2],2**i*3**sum(w[j+1:])*h)
    def test_factor_bound(self):
        for seed in range(1,64):
            for L in range(2,20):
                N=L+2
                if factor_threshold(seed,L,N):
                    xs=trace(seed,L+N)
                    if len(set(xs[:N]))==N:
                        self.assertEqual(len({tuple(x%2 for x in xs[i:i+L]) for i in range(N)}),N)
    def test_spacing(self):
        for seed in range(1,100):
            xs=trace(seed,70)
            for p,q in [(1,1),(2,3),(3,5)]:
                spacing_check(contexts(xs,p,q,range(p,len(xs)-q)))
    def test_exact_affine(self):
        for n in range(1,300):
            xs=trace(n,12);w=tuple(x%2 for x in xs[:-1]);a,d,c=affine(w)
            self.assertEqual(d*xs[-1],a*n+c)
if __name__=='__main__':unittest.main()
