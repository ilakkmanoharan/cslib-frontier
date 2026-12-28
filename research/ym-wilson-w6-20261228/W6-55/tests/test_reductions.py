import unittest, math
from fractions import Fraction as F
class Tests(unittest.TestCase):
 def test_accumulation(self):
  for n in (4,10,100):
   a=F(1,n)
   self.assertEqual(sum([a*a]*n),a)
 def test_rotation_flux_diagnostic(self):
  A=.4; b12=.7; b13=.9
  def trace(t): return math.cos(A*(b12*math.cos(t)+b13*math.sin(t)))
  h=1e-6
  derivative=(trace(h)-trace(-h))/(2*h)
  self.assertAlmostEqual(derivative,-A*b13*math.sin(A*b12),places=8)
  self.assertGreater(abs(derivative),.01)
 def test_volume_weight_not_loop_weight(self):
  for n in (10,100,1000):
   a=F(1,n)
   self.assertEqual(sum([a]*n),1)
   self.assertEqual(a**4*sum([a]*n),a**4)
