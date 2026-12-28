import unittest
from fractions import Fraction as F
class Tests(unittest.TestCase):
 def test_weighted_rows(self):
  d1,d2,c=F(4,5),F(1,5),F(1,4)
  self.assertGreater(d1+c,1)
  self.assertEqual(d1+c/3,F(53,60))
  self.assertEqual(d2+3*c,F(19,20))
  self.assertEqual(d1*d2-c*c,F(39,400))
 def test_budget(self):
  for k in range(1,5):
   for eta in range(20):
    for c in range(5):
     v=eta//k; a=c*eta+v
     self.assertLessEqual(k*a,(k*c+1)*eta)
 def test_average_overlap_not_enough(self):
  T=[[F(1,2),F(1,2),0,0],[F(1,2),F(1,2),0,0],[0,0,1,0],[0,0,0,1]]
  perm=[1,0,3,2]; f=[0,0,1,-1]
  self.assertEqual(sum(min(T[i][j],T[i][perm[j]]) for i in range(4) for j in range(4))/4,F(1,2))
  self.assertEqual([sum(T[i][j]*f[j] for j in range(4)) for i in range(4)],f)
