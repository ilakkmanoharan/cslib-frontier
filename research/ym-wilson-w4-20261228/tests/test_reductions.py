from fractions import Fraction as F
from itertools import product
import unittest
class W4(unittest.TestCase):
 def test_posterior_overlap(self):
  for n in range(2,30):
   e=F(1,n)
   self.assertEqual(F(1,2)+e,(1+2*e)/2)
 def test_good_event(self):
  for n in range(2,50):
   w=F(1,n); self.assertGreaterEqual((1+2*w)/2,F(1,2))
 def test_variance_bound(self):
  for a,b in product(range(1,10),repeat=2):
   w=[F(a,a+b+1),F(b,a+b+1),F(1,a+b+1)]
   deficit=1-3*min(w); chi=3*sum((x-F(1,3))**2 for x in w)
   self.assertLessEqual(deficit**2,2*chi)
 def test_minorization_loss(self):
  for n in range(1,100):
   e=F(1,n); self.assertEqual(1-(1-e)**2,2*e-e**2)
 def test_product_single_sites(self):
  for n in range(1,20): self.assertEqual(sum(F(1,n)*F(1,n) for _ in range(n)),F(1,n))
 def test_resolvent_energy(self):
  for a0,x0 in product(range(1,21),range(0,21)):
   a,x=F(a0,20),F(x0,20)
   self.assertLessEqual(x*(a/(a+x))**2,a/4)
 def test_spectral_split(self):
  for i in range(1,20):
   rho=F(i,20); L=3; a=F(1,100)
   g=rho*(a/(a+2*a))**2+(1-rho)*(a/(a+4*a))**2
   self.assertGreaterEqual(g,rho/F((1+L)**2)); self.assertGreaterEqual(rho,g-F(1,(1+L)**2))
 def test_resampling_filter(self):
  for n in range(2,50):
   a=F(1,n); self.assertEqual(a/(1+a),F(1,n+1))
 def test_edge_bound(self):
  for u,v in product(range(-8,9),repeat=2): self.assertLessEqual(2*abs(u*v),u*u+v*v)
 def test_degree_bound(self):
  for u,v,w in product(range(-3,4),repeat=3):
   # path graph: diagonal and only adjacent covariance terms
   self.assertLessEqual(u*u+v*v+w*w+2*(u*v+v*w),3*(u*u+v*v+w*w))
 def test_physical_time(self):
  for n,k in product(range(1,15),repeat=2):
   lam=F(n,15); self.assertLessEqual(1-lam**k,k*(1-lam))
 def test_four_dimensional_score_scaling(self):
  for n in range(1,50):
   a=F(1,n); self.assertEqual(n**4*a**8,a**4)
if __name__=='__main__': unittest.main()
