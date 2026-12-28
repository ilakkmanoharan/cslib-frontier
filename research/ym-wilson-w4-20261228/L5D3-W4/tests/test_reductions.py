from fractions import Fraction as F
from itertools import product
import unittest
class W4(unittest.TestCase):
 def test_posterior_overlap(self):
  for n in range(2,30):
   e=F(1,n)
   self.assertEqual(F(1,2)+e,(1+2*e)/2)
 def test_good_event(self):
  for n in range(2,50):
   w=F(1,n); self.assertGreaterEqual((1+2*w)/2,F(1,2))
 def test_variance_bound(self):
  for a,b in product(range(1,10),repeat=2):
   w=[F(a,a+b+1),F(b,a+b+1),F(1,a+b+1)]
   deficit=1-3*min(w); chi=3*sum((x-F(1,3))**2 for x in w)
   self.assertLessEqual(deficit**2,2*chi)
if __name__=='__main__': unittest.main()
