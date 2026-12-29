"""Finite exact algebra checks only; no EYM evolution."""
import itertools, unittest
from fractions import Fraction as F
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def cross(a,b): return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
class Stress(unittest.TestCase):
 def test_flux_stress(self):
  vec=list(itertools.product(range(-2,3),repeat=3))
  for E,B in itertools.product(vec,repeat=2):
   rho=F(dot(E,E)+dot(B,B),2); S=cross(E,B)
   self.assertLessEqual(dot(S,S),rho*rho)
   for i,j in itertools.product(range(3),repeat=2):
    self.assertLessEqual(abs((rho if i==j else 0)-E[i]*E[j]-B[i]*B[j]),rho)
 def test_polarization(self):
  vec=list(itertools.product(range(-2,3),repeat=2))
  for x,y in itertools.product(vec,repeat=2):
   d=tuple(a-b for a,b in zip(x,y)); s=tuple(a+b for a,b in zip(x,y))
   self.assertEqual(dot(x,x)-dot(y,y),dot(d,s))
   self.assertLessEqual(dot(d,s)**2,dot(d,d)*dot(s,s))
 def test_integrated_error(self):
  for a,e in itertools.product(itertools.product(range(-2,3),repeat=3),itertools.product(range(3),repeat=3)):
   for b in itertools.product(*(range(x-y,x+y+1) for x,y in zip(a,e))):
    self.assertLessEqual(abs(sum(a)-sum(b)),sum(e))
 def test_sharpness(self):
  self.assertEqual(dot(cross((1,0,0),(0,1,0)),cross((1,0,0),(0,1,0))),1)
  self.assertEqual(cross((1,0,0),(1,0,0)),(0,0,0))
if __name__=='__main__': unittest.main(verbosity=2)
