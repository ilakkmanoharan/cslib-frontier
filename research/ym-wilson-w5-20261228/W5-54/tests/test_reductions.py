import unittest
from fractions import Fraction as F
class Tests(unittest.TestCase):
 def test_filter_energy(self):
  for n in range(1,40):
   for j in range(21):
    l=F(j,20); g=sum(l**k for k in range(n))/n
    self.assertLessEqual((1-l)*g*g,F(1,n))
 def test_filter_band(self):
  for n in range(1,40):
   for j in range(21):
    l=F(j,20); g=sum(l**k for k in range(n))/n
    self.assertGreaterEqual(g,l**(n-1))
    if l<1: self.assertLessEqual(g,1/(n*(1-l)))
 def test_resampling(self):
  for n in range(1,40):
   self.assertEqual(sum(F(0)**k for k in range(n))/n,F(1,n))
