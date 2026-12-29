"""Exact rational discrete trial-state and quadratic-bound checks; not QFT."""
import unittest,itertools
from fractions import Fraction as F
class Spectral(unittest.TestCase):
 def test_scaled_bound(self):
  for d,e,n in itertools.product(range(1,8),range(5),range(1,7)):
   if d<=e:continue
   for a in range(d*n,d*n+5):
    for b in range(a-e*n,a-e*n+5):
     self.assertGreaterEqual(b,(d-e)*n)
 def test_relative_bound(self):
  for d,n in itertools.product(range(1,8),range(1,7)):
   eta=F(1,4);eps=F(1,8);q0=d*n+1;q1=(1-eta)*q0-eps*n
   self.assertGreaterEqual(q1,((1-eta)*d-eps)*n)
 def test_discrete_triangle_trial(self):
  # Integer triangular bump of width 2L. Energy = sum squared increments.
  previous=None
  for L in (2,4,8,16,32,64,128,256):
   u=[min(i,2*L-i) for i in range(2*L+1)]
   norm=sum(z*z for z in u); kin=sum((a-b)**2 for a,b in zip(u,u[1:]))
   potential=F(1,L*L)*norm
   ratio=(kin+potential)/norm
   self.assertLessEqual(ratio,F(4,L*L))
   if previous is not None:self.assertLess(ratio,previous)
   previous=ratio
  self.assertLess(previous,F(1,10000))
 def test_floor_with_positive_mass(self):
  for m,n,k in itertools.product(range(1,5),range(1,6),range(4)):
   self.assertGreaterEqual(F(k+m*m*n,n),m*m)
if __name__=='__main__': unittest.main(verbosity=2)
