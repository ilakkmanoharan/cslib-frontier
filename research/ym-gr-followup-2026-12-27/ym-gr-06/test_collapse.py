"""Exact finite flux and sign regressions; not a trapped-surface solver."""
import itertools,unittest
class Collapse(unittest.TestCase):
 def test_prefix(self):
  for theta0 in range(-3,6):
   for q in itertools.product(range(4),repeat=4):
    for slack in itertools.product(range(2),repeat=4):
     theta=theta0
     for k,(a,b) in enumerate(zip(q,slack)):
      theta-=a+b
      self.assertLessEqual(theta,theta0-sum(q[:k+1]))
      if sum(q[:k+1])>theta0:self.assertLess(theta,0)
 def test_equal_threshold(self):
  self.assertEqual(5-sum([1]*5),0)
 def test_margin(self):
  for m,r,em,er in itertools.product(range(6),repeat=4):
   if 2*m-r>2*em+er:
    for real_m,real_r in itertools.product(range(m-em,m+em+1),range(r-er,r+er+1)):
     self.assertGreater(2*real_m,real_r)
 def test_averages_fail(self):
  thresholds=(2,2); flux=(5,0)
  self.assertGreater(sum(flux),sum(thresholds)); self.assertLess(flux[1],thresholds[1])
if __name__=='__main__': unittest.main(verbosity=2)
