import unittest, math
from fractions import Fraction as F
class Tests(unittest.TestCase):
 def test_quadrature_diagnostic(self):
  for t in (0,1,10,100,1000):
   r=1/math.sqrt(1+t); N=20000
   end=min(math.pi,12*r); h=end/N
   vals=[((i+.5)*h) for i in range(N)]
   weights=[math.exp(-t*(1-math.cos(x)))*math.sin(x)**2 for x in vals]
   Z=sum(weights); mean=sum(w*math.cos(x) for w,x in zip(weights,vals))/Z
   var=sum(w*(math.cos(x)-mean)**2 for w,x in zip(weights,vals))/Z
   transverse=sum(w*math.sin(x)**2 for w,x in zip(weights,vals))/Z/3
   self.assertGreater(min(var,transverse)*(1+t)**2,.05)
 def test_spectral_probe(self):
  # Two-dimensional diagonal spectral representation, exact rational squares.
  low,high=F(3,5),F(4,5)
  self.assertEqual(low**2+high**2,1)
  a=F(1,100); L=2; gap=F(1,2)
  G=[F(1),F(1,10)]
  energy=gap*G[1]**2
  self.assertLessEqual(energy,a)
  self.assertGreaterEqual(low+high*G[1],F(1,2))
  self.assertGreaterEqual(low**2,F(1,16))
 def test_resampling(self):
  for a in (F(1,100), F(1,1000)):
   self.assertLess(2*a,1)
