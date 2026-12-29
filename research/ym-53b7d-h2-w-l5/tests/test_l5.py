"""Exact finite algebraic calibrations, not Wilson lattice simulations."""
from fractions import Fraction as F
from itertools import product
import unittest
from math import prod

class LabelTests(unittest.TestCase):
    def test_free_action(self):
        for u,g in product(range(4),range(2)):
            x=(u,g); z=(u,1-g)
            self.assertNotEqual(x,z)
            self.assertEqual(x,(z[0],1-z[1]))
            self.assertEqual(x[0],z[0])
    def test_relative_increment_covariance(self):
        for g,h in product(range(2),repeat=2):
            self.assertEqual(g^(1-h),1-(g^h))
    def test_exact_orbit_pair_marginal(self):
        w={(u,v,r):F(1+u+v+3*r,28) for u,v,r in product(range(2),repeat=3)}
        w={i:x/sum(w.values()) for i,x in w.items()}
        for u,v in product(range(2),repeat=2):
            self.assertEqual(sum(w[u,v,r] for r in range(2)),
                             sum(w[u,v,1-r] for r in range(2)))

class SeedTests(unittest.TestCase):
    def test_binary_overlap(self):
        for n in range(2,40):
            for k in range(1,n):
                p=F(k,n); q=1-p
                m=2*min(p,q)
                self.assertLessEqual(m*m,4*p*q)
                self.assertLessEqual(4*p*q,2*m)
    def test_non_degenerate_event(self):
        p=[F(0),F(1,4),F(3,4),F(1)]
        weight=[F(1,8),F(3,8),F(3,8),F(1,8)]
        delta=F(1,4)
        eta=sum(w for w,x in zip(weight,p) if delta<=x<=1-delta)
        m=sum(w*2*min(x,1-x) for w,x in zip(weight,p))
        self.assertGreaterEqual(m,2*eta*delta)
    def test_hidden_charge(self):
        for n in range(2,31):
            epsilon=F(1,n*n)
            self.assertEqual(2*epsilon,2*min(epsilon,1-epsilon))
            self.assertLessEqual(2*epsilon,F(2,n))

class BudgetTests(unittest.TestCase):
    def test_dyadic_loss(self):
        for n in range(1,12):
            losses=[F(1,2**(j+3)) for j in range(n)]
            self.assertGreaterEqual(prod(1-x for x in losses),1-sum(losses))
            self.assertLess(sum(losses),F(1,4))
    def test_exception_budget(self):
        for ds in product(range(5), repeat=3):
            d=[F(x,16) for x in ds]; b=[x+F(1,32) for x in d]
            self.assertGreaterEqual(prod(1-x for x in d),1-sum(b))
    def test_single_bad_stage(self):
        for n in range(2,20):
            d=1-F(1,n)
            self.assertEqual(prod([1-d,F(1,2)]),F(1,2*n))

class ChargedTests(unittest.TestCase):
    def test_pair_energy(self):
        # symmetric two orbit probabilities: relative weights by orbit displacement and Z2 increment
        for a,b,c,d in product(range(1,4),repeat=4):
            norm=2*(a+b+c+d)
            w={(u,v,r):F((a,b,c,d)[2*(u^v)+r],norm) for u,v,r in product(range(2),repeat=3)}
            self.assertEqual(sum(w.values()),1)
            for x,y in product(range(-2,3),repeat=2):
                A=(x,y)
                D=sum(w[u,v,r]*(A[u]-(-1)**r*A[v])**2 for u,v,r in w)/2
                matched=sum(min(w[u,v,r],w[u,v,1-r])*A[v]**2 for u,v,r in w)
                self.assertGreaterEqual(D,matched/2) # |1-(-1)|^2/8
    def test_overlap_mass(self):
        for a,b,c,d in product(range(1,4),repeat=4):
            w=[F(t,a+b+c+d) for t in (a,b,c,d)]
            m=sum(min(w[j],w[j^1]) for j in range(4))
            self.assertTrue(0<=m<=1)
            self.assertEqual(m,2*(min(w[0],w[1])+min(w[2],w[3])))

class NeutralTests(unittest.TestCase):
    def test_scale_preserving_gap(self):
        for N in range(5,100):
            alpha=F(1,N); gamma=F(2,N)
            actual=min(alpha,gamma)
            C=gamma/alpha
            lower=1/(1/alpha+(1+C)/gamma)
            self.assertGreaterEqual(actual,lower)
            self.assertEqual(lower* N,F(2,5))
    def test_boundary_triangle_squared(self):
        for a,b,c in product(range(-4,5),range(-4,5),range(5)):
            # scalar form of the Cauchy bound (C=c^2)
            self.assertLessEqual((a+c*b)**2,(1+c*c)*(a*a+b*b))

class AssemblyTests(unittest.TestCase):
    def test_bernoulli_and_scaling(self):
        for N in range(2,90):
            for g in (F(1,N),F(1,N*N)):
                loss=1-(1-g)**N
                self.assertLessEqual(loss,N*g)
                self.assertGreaterEqual(g,loss/N)
    def test_physical_positive_vs_vanishing(self):
        for N in range(2,80):
            self.assertGreaterEqual(1-(1-F(1,N))**N,F(1,2))
            self.assertLessEqual(1-(1-F(1,N*N))**N,F(1,N))
    def test_ceil_bound(self):
        for a,tau in product((F(1,5),F(1,7),F(2,5)),(F(1),F(2,3))):
            ratio=tau/a
            b=(ratio.numerator+ratio.denominator-1)//ratio.denominator
            self.assertTrue(tau<=a*b<tau+a or a*b==tau)
            self.assertLessEqual(a*b,2*tau)
if __name__ == "__main__": unittest.main()
