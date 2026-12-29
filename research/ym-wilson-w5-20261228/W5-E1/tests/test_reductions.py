import unittest
from fractions import Fraction as F
from itertools import product
class Tests(unittest.TestCase):
 def test_weighted_row(self):
  for rows in product(range(4),repeat=3):
   for weights in product(range(4),repeat=3):
    self.assertLessEqual(sum(r*w for r,w in zip(rows,weights)),max(rows)*sum(weights))
 def test_two_weight_pair(self):
  for x,y in product(range(-8,9),repeat=2):
   self.assertLessEqual(2*x*y,x*x+y*y)
 def test_diagonal_only(self):
  G=[[F(1,2),F(1,2)],[F(1,2),F(1,2)]]
  self.assertEqual(sum(G[0]),1)
  self.assertEqual(sum(sum(row) for row in G),2)
 def test_geometric_row(self):
  q=F(1,3)
  for n in range(2,50):
   self.assertLessEqual(sum(2*q**j for j in range(1,n)),2*q/(1-q))
