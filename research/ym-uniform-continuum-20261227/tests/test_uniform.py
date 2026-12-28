import unittest
from fractions import Fraction as F
from itertools import product
from math import prod
class UniformTests(unittest.TestCase):
    def test_product_transition_normalized(self):
        for n in range(1,8):
            p=F(1,5)
            self.assertEqual(sum(prod(p if x else 1-p for x in b) for b in product([0,1],repeat=n)),1)
    def test_exact_product_affinity(self):
        # p=1/5, q=4/5; each configuration contributes (2/5)^n.
        for n in range(1,9):
            self.assertEqual(sum(F(2,5)**n for _ in product([0,1],repeat=n)),F(4,5)**n)
    def test_sector_eigenvalues(self):
        for n in range(1,9):
            eig=[F(3,5)**sum(s) for s in product([0,1],repeat=n) if any(s)]
            self.assertEqual(1-max(eig),F(2,5))
            odd=[e for s,e in [(s,F(3,5)**sum(s)) for s in product([0,1],repeat=n)] if sum(s)%2]
            self.assertEqual(max(odd),F(3,5))
    def test_affinity_vanishes_exact_threshold(self):
        self.assertLess(F(4,5)**32,F(1,1000))
    def test_phase_path_telescope(self):
        for x,y,z in product(range(-4,5),repeat=3):
            self.assertEqual((x-y)+(y-z)+(z+x),2*x)
            self.assertLessEqual((2*x)**2,3*((x-y)**2+(y-z)**2+(z+x)**2))
    def test_two_edge_path(self):
        for x,y in product(range(-6,7),repeat=2):
            self.assertLessEqual(4*x*x,2*((x-y)**2+(y+x)**2))
    def test_sweep_arithmetic(self):
        for k in range(12):
            for w,v in product(range(20),repeat=2):
                if w<=v and w<=k*(v-w):self.assertLessEqual((k+1)*w,k*v)
    def test_commuting_product_sweep(self):
        for n in range(1,7):
            vals={b:F(sum((i+1)*x for i,x in enumerate(b))**2) for b in product((0,1),repeat=n)}
            mean=sum(vals.values())/len(vals)
            for j in range(n):
                vals={b:(vals[b]+vals[b[:j]+(1-b[j],)+b[j+1:]])/2 for b in vals}
            self.assertEqual(set(vals.values()),{mean})
    def test_single_coordinate_gap(self):
        for n in range(1,9):
            self.assertEqual(1-F(n-1,n),F(1,n))
    def test_witness_tail(self):
        for m,tail,r in product(range(12),repeat=3):
            if r<=m+tail and tail<r:self.assertGreater(m,0)
    def test_positive_discrete_form(self):
        for x,y in product(range(-5,6),repeat=2):
            self.assertGreaterEqual(2*x*x+2*x*y+2*y*y,0)
    def test_positive_time_lower_energy(self):
        for n in range(2,31):
            self.assertGreaterEqual((1-F(1,n*n))**n,1-F(1,n))
    def test_band_exclusion(self):
        for l,u,n in product(range(10),repeat=3):
            if u<l and n>0:self.assertGreater(l*n,u*n)
if __name__=='__main__':unittest.main()
