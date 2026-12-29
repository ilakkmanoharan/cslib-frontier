import unittest
from itertools import product
class Tests(unittest.TestCase):
 def test_sparse_gram(self):
  for a,b,c in product(range(-4,5),repeat=3):
   diag=a*a+b*b+c*c
   self.assertLessEqual(diag+2*(a*b+b*c),3*diag)
 def test_equal_radius_anisotropy(self):
  self.assertEqual(5**2,3**2+4**2)
  self.assertNotEqual(5**4,3**4+4**4)
 def test_scaling_bookkeeping(self):
  for n in range(1,50):
   # a=1/n, n^4 links, coefficient squared a^8, score squared n^2:
   self.assertEqual(n**4*n**2*n**2,n**8)
