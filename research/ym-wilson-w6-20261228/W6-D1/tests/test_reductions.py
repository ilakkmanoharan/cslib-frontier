import unittest, math
from fractions import Fraction as F
class Tests(unittest.TestCase):
 def test_product(self):
  for a in range(1,9):
   for b in range(1,9):
    for c in range(1,9):
     self.assertLessEqual(a*b*c, 64*min(a,b,c))
 def test_rare_tail(self):
  for n in (3,10,100):
   L=math.exp(-n); B=(1-L/n)/(1-1/n)
   self.assertAlmostEqual(L/n+B*(1-1/n),1)
   self.assertLessEqual(-math.log(L)/n-(1-1/n)*math.log(B),1)
   self.assertGreaterEqual(1/(n*L),math.exp(n)/n*(1-1e-12))
 def test_quadratic_bound(self):
  for q in (.1,.5,.9):
   for d in (.01,.5,3):
    z=1-q+q*math.exp(d)
    for p in (.5,1,2):
     f=math.log((1-q+q*math.exp(-p*d))*z**p)
     self.assertLessEqual(f,p*(p+1)*d*d/8+1e-12)
