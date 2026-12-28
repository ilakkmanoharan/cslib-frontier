import unittest
from fractions import Fraction as F
from itertools import product
class Tests(unittest.TestCase):
 def test_multiplicative_budget(self):
  for x,y,z in product(range(1,6),repeat=3):
   self.assertLessEqual(x*y*z,(x+1)*(y+2)*(z+3))
 def test_exact_markov_count(self):
  for vals in product(range(4),repeat=4):
   for t in range(5):
    self.assertLessEqual(t*sum(v>=t for v in vals),sum(vals))
 def test_average_not_domination(self):
  for n in range(3,50):
   eps=F(1,n); common=(1+2*eps)/2
   self.assertGreaterEqual(common,F(1,2))
   self.assertEqual(2*eps,F(2,n))
 def test_charged_two_state(self):
  for n in range(3,40):
   eps=F(1,n); self.assertLessEqual((1-2*eps)**2,1-2*eps)
