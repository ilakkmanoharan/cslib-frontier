import unittest
from fractions import Fraction as F
from random import Random
from gfg10pr7d5erfg import *
class RFG(unittest.TestCase):
    def test_floor_sum_signed(self):
        rng=Random(483)
        for _ in range(2048):
            n,m,a,b=rng.randrange(40),rng.randrange(1,60),rng.randrange(-80,81),rng.randrange(-80,81)
            self.assertEqual(floor_sum(n,m,a,b),sum((a*i+b)//m for i in range(n)))
    def test_strip_exact(self):
        rng=Random(112)
        for _ in range(300):
            lo,hi=sorted((F(rng.randrange(20),23),F(rng.randrange(20),23)))
            P=rng.randrange(1,40);off=-F(rng.randrange(9),47)
            expected=[(p,o) for p in range(1,P+1) for o in range(0,p+1) if lo*p+off<=o<=hi*p]
            # offset >= -1 and 0<=lo<=hi<=1, so nonnegative o automatic
            self.assertEqual(count_band(P,lo,hi,off),len(expected))
            first=first_pair(P,lo,hi,off)
            self.assertEqual(None if not expected else expected[0],None if first is None else (first['p'],first['o']))
    def test_internal_legacy(self):
        r=shortcut_count(10**10+1,10**6)
        self.assertEqual(r['candidate_pairs'],11)
        self.assertEqual(r['first']['p'],301994)
    def test_external_first(self):
        r=shortcut_count(2**71,10**12)
        self.assertEqual(r['first']['p'],114208327604)
        self.assertEqual(r['candidate_pairs'],42)
        self.assertEqual(shortcut_count(2**71,114208327603)['candidate_pairs'],0)
    def test_odd_run_exact(self):
        self.assertEqual(run_count(2**71,10**20,10)['candidate_pairs'],0)
        self.assertEqual(run_count(2**71,10**20,91)['candidate_pairs'],4)
    def test_neutral_charges(self):
        # One low-pressure/error-dominated bridge may not be charged twice.
        self.assertEqual(discrete_bridge_budget(100,10,[10,10,10],[F(1,5),F(1,100),F(1,100)],[0,1,1]),(10,10,2))
    def test_cylinder_shift(self):
        for z in [materialize(CATALOGUE[0]),materialize(CATALOGUE[9]),SHORTCUT]:
            self.assertEqual(bridge_audit(z)['checks'],512)
    def test_two_slope_legacy(self):
        z=materialize(CATALOGUE[42])
        self.assertEqual(catalogue_count(z,10**7+1,100000)['candidate_pairs'],0)
        self.assertEqual(catalogue_count(z,10**7+1,10**12)['first']['p'],644745)
if __name__=='__main__':unittest.main()
