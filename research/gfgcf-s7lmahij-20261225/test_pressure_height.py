from fractions import Fraction as F
import unittest, subprocess, os
from pressure_height import *
class PressureHeightTests(unittest.TestCase):
    def test_center(self):
        z=SHORTCUT
        self.assertEqual(centered_affine(z,1,F(1)),0)
        self.assertEqual(centered_affine(z,0,F(1)),F(1,2))
    def test_centered_height(self):
        z=materialize(CATALOGUE[1])
        for h in (F(-4),F(0),F(1,7),F(14,9)):
            self.assertEqual(exact_height(z,27,90,certificate(z),h)[0],91)
    def test_record_definition(self):
        p=[F(1),F(2),F(3),F(2),F(8),F(15)]
        rho=F(6,5)
        expected=[t for t in range(len(p)) if all(p[j]>=p[t]*rho**(j-t) for j in range(t,len(p)))]
        self.assertEqual(future_records(p,rho),expected)
    def test_dual_limit_barrier(self):
        for t in range(1,50):
            a,b=2**t,3**t
            x=(b+a-1)//a; h=F(a*x,b)
            self.assertTrue(1<=h<1+F(a,b))
            self.assertEqual(h.numerator%a,0)
    def test_small_induction(self):
        checker=os.environ.get('GFG_DESCENT')
        if not checker: self.skipTest('compile C and set GFG_DESCENT')
        for z in (materialize(CATALOGUE[1]),SHORTCUT):
            self.assertEqual(descent_induction(z,1000,checker)['checked'],999)
    def test_graph_potential(self):
        for raw in (CATALOGUE[1],CATALOGUE[11],CATALOGUE[22],SHORTCUT):
            z=materialize(raw); h,g=graph_potential(z)
            self.assertGreaterEqual(g['zero_edges'],z['m'])
            self.assertEqual(variable_center_audit(z,97,40,certificate(z),h)[0],41)
    def test_center_varies(self):
        z=materialize(CATALOGUE[11])
        h,count=best_center(z)
        self.assertEqual(count,sum(centered_affine(z,r,h)==0 for r in range(z['m'])))
        self.assertGreater(count,0)
if __name__=='__main__':unittest.main()
