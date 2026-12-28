from fractions import Fraction as F
from itertools import product
import unittest
class W2(unittest.TestCase):
    def test_average_bound(self):
        # For arbitrary e,v feasible under scalar hypotheses, bound follows.
        grid=[F(i,12) for i in range(13)]
        checked=0
        for mu,d,e,v in product(grid,repeat=4):
            if d and v*d<=e and mu*(1-v)<=2*e+2*v:
                self.assertGreaterEqual(e,mu*d/(2*d+2+mu)); checked+=1
        self.assertGreater(checked,1000)
    def test_average_not_minimum(self):
        # Center permutation swaps 0/1 and 2/3; matrix symmetric stochastic.
        for eps in (F(1,10),F(1,100),F(1,1000)):
            p=[[1-3*eps,eps,eps,eps],[eps,1-3*eps,eps,eps],
               [eps,eps,F(1,2)-eps,F(1,2)-eps],[eps,eps,F(1,2)-eps,F(1,2)-eps]]
            c=[sum(min(row[j],row[j^1]) for j in range(4)) for row in p]
            self.assertEqual(min(c),4*eps)
            self.assertGreaterEqual(sum(c)/4,F(1,2))
    def test_weighted_cauchy(self):
        for p,q,r in product(range(-3,4),repeat=3):
            for w,v in product(range(1,5),repeat=2):
                self.assertLessEqual((r-p)**2,(F(1,w)+F(1,v))*(w*(q-p)**2+v*(r-q)**2))
    def test_hidden_separator(self):
        for eps in (F(1,2),F(1,10),F(1,100)):
            exy=F(0)
            for s,x,y in product((-1,1),repeat=3):
                exy+=F(1,2)*(1-eps if x==s else eps)*(1-eps if y==s else eps)*x*y
            self.assertEqual(exy,(1-2*eps)**2)
    def test_recursion(self):
        # Check exact deterministic sum/product and explicit duplicate leaf accounting.
        rs=[F(1,2**j) for j in range(2,12)]
        factor=F(1)
        for r in rs: factor/=1-r
        self.assertLess(factor,2)
        labels=['a','b','b','c']; energy={'a':F(1,7),'b':F(2,7),'c':F(3,7)}
        self.assertLessEqual(sum(energy[x] for x in labels),2*sum(energy.values()))
    def test_spectral_jensen(self):
        for x,y,w in product([F(i,5) for i in range(6)],repeat=3):
            for n,k in product(range(1,4),repeat=2):
                c=w*x**n+(1-w)*y**n
                self.assertGreaterEqual(w*x**(n*k)+(1-w)*y**(n*k),c**k)
    def test_rare_event(self):
        for n in range(2,20):
            self.assertEqual(F(1,n)*n,1)
            self.assertEqual(F(1,n)*n*n,n)
    def test_defect_budget(self):
        for xs in product(range(-3,4),repeat=4):
            for e in range(4):
                if all(abs(b-a)<=e for a,b in zip(xs,xs[1:])):
                    self.assertLessEqual(abs(xs[-1]-xs[0]),3*e)
    def test_semigroup(self):
        for lam in (F(1,2),F(2,3),F(9,10)):
            for m,n in product(range(1,8),repeat=2):
                self.assertEqual(lam**(m+n),lam**m*lam**n)
                self.assertLessEqual(lam**(m+n),lam**m)
if __name__=='__main__': unittest.main()
