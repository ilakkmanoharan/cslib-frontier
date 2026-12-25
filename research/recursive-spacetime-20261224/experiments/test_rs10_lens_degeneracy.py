"""Mass-sheet identities in an exact 1D thin-lens toy model."""
from fractions import Fraction as F
import unittest

# beta = theta - theta^3: image solutions at -1, 0, 1 for beta=0.
def alpha(theta): return theta**3
def psi(theta): return theta**4/4
def source(theta): return theta-alpha(theta)
def alpha_mst(t,l): return l*alpha(t)+(1-l)*t
def psi_mst(t,l): return l*psi(t)+(1-l)*t*t/2
def fermat(t,b,p): return (t-b)**2/2-p

class TestMassSheet(unittest.TestCase):
    def test_image_roots(self):
        for l in (F(1,2),F(3,2),F(2)):
            for t in map(F,(-1,0,1)):
                self.assertEqual(t-alpha_mst(t,l),l*source(t))
                self.assertEqual(source(t),0)
    def test_general_source_scaling(self):
        for t in (F(-7,3),F(1,3),F(4,5)):
            self.assertEqual(t-alpha_mst(t,F(2,3)),F(2,3)*source(t))
    def test_fermat_difference(self):
        for b in (F(0),F(1,3),F(-2,5)):
            for l in (F(1,3),F(5,4),F(2)):
                t,s=F(2,3),F(-1,2)
                delta=fermat(t,b,psi(t))-fermat(s,b,psi(s))
                delta2=fermat(t,l*b,psi_mst(t,l))-fermat(s,l*b,psi_mst(s,l))
                self.assertEqual(delta2,l*delta)
    def test_distance_degeneracy(self):
        l=F(3,2); d=F(7)
        t,s=F(0),F(1)
        phi=fermat(t,F(0),psi(t))-fermat(s,F(0),psi(s))
        phi2=fermat(t,F(0),psi_mst(t,l))-fermat(s,F(0),psi_mst(s,l))
        self.assertEqual(d*phi,d/l*phi2)
