from fractions import Fraction as F
from itertools import product
import unittest
class W4(unittest.TestCase):
 def test_minorization_loss(self):
  for n in range(1,100):
   e=F(1,n); self.assertEqual(1-(1-e)**2,2*e-e**2)
 def test_product_single_sites(self):
  for n in range(1,20): self.assertEqual(sum(F(1,n)*F(1,n) for _ in range(n)),F(1,n))
 def test_physical_time(self):
  for n,k in product(range(1,15),repeat=2):
   lam=F(n,15); self.assertLessEqual(1-lam**k,k*(1-lam))
if __name__=='__main__': unittest.main()
