"""Exact discrete examples testing the comparison, not Einstein dynamics."""
import unittest,itertools
from fractions import Fraction as F
class Feedback(unittest.TestCase):
 def test_small_gain(self):
  for a,d,b,c in itertools.product(range(1,5),range(1,5),range(5),range(1,5)):
   if b*c>=a*d: continue
   w=(F(b,d)+F(a,c))/2
   delta=min(a-w*c,d-F(b,w))
   self.assertGreater(delta,0)
   for x,y in itertools.product(range(4),repeat=2):
    self.assertLessEqual(-a*x+b*y+w*(c*x-d*y),-delta*(x+w*y))
 def test_stable_euler(self):
  x,y=F(2),F(3); h=F(1,10)
  for _ in range(100):
   X=x+h*(-2*x+y); Y=y+h*(x-2*y)
   self.assertEqual(X+Y,(1-h)*(x+y))
   self.assertGreaterEqual(X,0);self.assertGreaterEqual(Y,0)
   x,y=X,Y
 def test_amplifying_euler(self):
  x=y=F(1); h=F(1,10)
  for _ in range(100):
   X=x+h*(-x+2*y); Y=y+h*(2*x-y)
   self.assertEqual(X+Y,(1+h)*(x+y))
   x,y=X,Y
 def test_telescoping(self):
  E=100; ds=[2,3,1,4,5]; fs=[1,0,1,2,0]
  for d,f in zip(ds,fs): E=E-d+f
  self.assertEqual(E+sum(ds),100+sum(fs))
if __name__=='__main__': unittest.main(verbosity=2)
