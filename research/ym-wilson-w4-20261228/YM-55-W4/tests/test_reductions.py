from fractions import Fraction as F
from itertools import product
import unittest
class W4(unittest.TestCase):
 def test_edge_bound(self):
  for u,v in product(range(-8,9),repeat=2): self.assertLessEqual(2*abs(u*v),u*u+v*v)
 def test_degree_bound(self):
  for u,v,w in product(range(-3,4),repeat=3):
   # path graph: diagonal and only adjacent covariance terms
   self.assertLessEqual(u*u+v*v+w*w+2*(u*v+v*w),3*(u*u+v*v+w*w))
 def test_four_dimensional_score_scaling(self):
  for n in range(1,50):
   a=F(1,n); self.assertEqual(n**4*a**8,a**4)
if __name__=='__main__': unittest.main()
