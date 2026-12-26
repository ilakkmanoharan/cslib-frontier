"""Exact finite checks of the analytical criteria; NOT a Wilson simulation."""
from fractions import Fraction as F
from itertools import product, combinations
from math import isqrt
import unittest

def sqr(x):
    n,d=isqrt(x.numerator),isqrt(x.denominator)
    assert n*n==x.numerator and d*d==x.denominator
    return F(n,d)

def affinity(p,q):
    return sum((sqr(x*y) for x,y in zip(p,q)),F(0))

def parity(x):
    return (-1)**sum(x)

def kernel(x,y,eps):
    return (1+(1-2*eps)*parity(x)*parity(y))/F(2**len(x))

def marginal(row,states,S):
    q={}
    for y,p in zip(states,row):
        key=tuple(y[i] for i in S)
        q[key]=q.get(key,F(0))+p
    return q

class LocalMidpointTests(unittest.TestCase):
    def test_chord_sharp(self):
        for t in range(1,17):
            u=F(1,t*t); v=F(t*t)
            if t==1: continue
            w=(v-1)/(v-u)
            p=(w,1-w); q=(w*u,(1-w)*v)
            self.assertEqual(sum(q),1)
            self.assertEqual(affinity(p,q), F(2*t,1+t*t))
    def test_chord_pointwise(self):
        for t in range(2,12):
            lo,hi=F(1,t*t),F(t*t)
            for k in range(1,t*t+1):
                x=F(k,t)**2
                self.assertLessEqual((hi-x)/(hi-lo)/t+(x-lo)/(hi-lo)*t,F(k,t))
    def test_conditional_midpoint_identity(self):
        # Chosen joint masses so geometric means are rational.
        p=(F(9,16),F(1,16),F(3,16),F(3,16))
        q=(F(1,16),F(9,16),F(3,16),F(3,16))
        pm=(sum(p[:2]),sum(p[2:]))
        qm=(sum(q[:2]),sum(q[2:]))
        a0=affinity(pm,qm)
        r=[affinity(tuple(z/pm[j] for z in p[2*j:2*j+2]),
                    tuple(z/qm[j] for z in q[2*j:2*j+2])) for j in (0,1)]
        omega=[sqr(x*y)/a0 for x,y in zip(pm,qm)]
        self.assertEqual(affinity(p,q),a0*sum(x*y for x,y in zip(omega,r)))
        self.assertNotEqual(omega[0],omega[0]*r[0]/sum(x*y for x,y in zip(omega,r)))
    def test_union_deficit(self):
        for ds in product([F(0),F(1,8),F(1,4),F(1,2)],repeat=5):
            v=F(1)
            for d in ds: v*=1-d
            self.assertGreaterEqual(v,1-sum(ds))
    def test_hidden_charge_and_walsh(self):
        for n in range(2,7):
            states=list(product((0,1),repeat=n))
            eps=F(1,10)
            x=states[-1]
            row=[kernel(x,y,eps) for y in states]
            twist=[kernel(x,(1-y[0],)+y[1:],eps) for y in states]
            self.assertEqual(sum(row),1)
            self.assertTrue(all(p>0 for p in row))
            for j in range(n):
                S=tuple(i for i in range(n) if i!=j)
                self.assertEqual(marginal(row,states,S),marginal(twist,states,S))
                self.assertTrue(all(v==F(1,2**(n-1)) for v in marginal(row,states,S).values()))
            self.assertEqual(sum(p*parity(y) for p,y in zip(row,states)),(1-2*eps)*parity(x))
            for k in range(1,n):
                for S in combinations(range(n),k):
                    self.assertEqual(sum(p*(-1)**sum(y[i] for i in S) for p,y in zip(row,states)),0)
            self.assertEqual(affinity(row,twist)**2,4*eps*(1-eps))
    def test_affinity_squared_bound(self):
        for n in range(2,30):
            eps=F(1,n*n)
            self.assertEqual(4*eps*(1-eps),F(4*(n*n-1),n**4))
            self.assertLessEqual(2*eps, F(2,n*n))
    def test_dyadic_row_tail(self):
        for alpha in [F(1,8),F(1,4),F(1,2),F(3,4)]:
            for r in range(1,15):
                self.assertLessEqual(sum(alpha**n for n in range(r,r+16)), alpha**r/(1-alpha))
    def test_scaled_budget(self):
        for D in range(1,12):
            for a,b in product(range(D+1),repeat=2):
                self.assertGreaterEqual((D-a)*(D-b),D*(D-a-b))
if __name__=='__main__':
    unittest.main()
