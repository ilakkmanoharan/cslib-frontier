from fractions import Fraction as F
from itertools import product
import unittest
class W4(unittest.TestCase):
 def test_resolvent_energy(self):
  for a0,x0 in product(range(1,21),range(0,21)):
   a,x=F(a0,20),F(x0,20)
   self.assertLessEqual(x*(a/(a+x))**2,a/4)
 def test_spectral_split(self):
  for i in range(1,20):
   rho=F(i,20); L=3; a=F(1,100)
   g=rho*(a/(a+2*a))**2+(1-rho)*(a/(a+4*a))**2
   self.assertGreaterEqual(g,rho/F((1+L)**2)); self.assertGreaterEqual(rho,g-F(1,(1+L)**2))
 def test_resampling_filter(self):
  for n in range(2,50):
   a=F(1,n); self.assertEqual(a/(1+a),F(1,n+1))
if __name__=='__main__': unittest.main()
