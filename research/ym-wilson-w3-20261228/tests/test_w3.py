import unittest
from fractions import Fraction as F
from itertools import product

def prefix(m,n,k):
    return {(j%m,j//m) for j in range(k)}
def boundary(m,n,S):
    return sum(((x,y) in S)!=(((x+dx)%m,(y+dy)%n) in S)
               for x,y in product(range(m),range(n)) for dx,dy in [(1,0),(0,1)])
def partitions(seq):
    if not seq:
        yield []
    else:
        a,*tail=seq
        for p in partitions(tail):
            yield [[a]]+p
            for i in range(len(p)):
                yield [b+[a] if j==i else b for j,b in enumerate(p)]

class W3Tests(unittest.TestCase):
    def test_sheet_prefix(self):
        for m in range(3,10):
            for n in range(m,12):
                for k in range(m*n+1):
                    S=prefix(m,n,k)
                    self.assertLessEqual(boundary(m,n,S),2*m+2)
    def test_nested_time_schedule(self):
        for m,n,b in product(range(3,8),range(3,8),range(1,10)):
            C=[prefix(m,n,i*m*n//b) for i in range(b+1)]
            self.assertEqual(sum(len(x^y) for x,y in zip(C,C[1:])),m*n)
    def test_central_sheet_plaquette_multiplier(self):
        for m,n in [(3,4),(5,7)]:
            for k in range(m*n+1):
                S=prefix(m,n,k)
                # Z2 center sign: product on two cut edges differs iff boundary
                changed=sum(((-1 if (x,y) in S else 1)*
                             (-1 if ((x+dx)%m,(y+dy)%n) in S else 1))==-1
                            for x,y in product(range(m),range(n)) for dx,dy in [(1,0),(0,1)])
                self.assertEqual(changed,boundary(m,n,S))
    def test_markov_product(self):
        for r in [F(0),F(1,3),F(7,8),F(1)]:
            for s in [F(0),F(1,2),F(9,10)]:
                P=lambda t: [[(1+t)/2,(1-t)/2],[(1-t)/2,(1+t)/2]]
                q=[[sum(P(r)[i][k]*P(s)[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
                self.assertEqual(q,P(r*s))
    def test_minorization(self):
        for r in [F(0),F(1,3),F(7,8)]:
            eps=1-r
            if r:
                residual=[((1+r)/2-eps/2)/r,((1-r)/2-eps/2)/r]
                self.assertEqual(residual,[1,0])
            else: self.assertEqual(eps,1)
    def test_bridge(self):
        for d in range(1,25):
            for i in range(d+1):
                q=F(i,d)
                self.assertEqual(1-q*q,(1-q)*(1+q))
                self.assertLessEqual(1-q*q,2*(1-q))
    def test_sparse_links(self):
        for d in [3,4]:
            N=6
            selected=set(product(range(0,N,3),repeat=d))
            for x in product(range(N),repeat=d):
                for j in range(1,d):
                    other=list(x); other[j]=(other[j]+1)%N
                    self.assertLessEqual(int(x in selected)+int(tuple(other) in selected),1)
    def test_moment_partitions(self):
        for n,expected in [(2,1),(4,4),(6,41)]:
            p=[p for p in partitions(list(range(n))) if all(len(b)>=2 for b in p)]
            self.assertEqual(len(p),expected)
        # Rademacher centered variable: k2=1, k4=-2, k6=16.
        k={2:1,3:0,4:-2,5:0,6:16}
        for n in [2,4,6]:
            total=0
            for p in partitions(list(range(n))):
                if all(len(b)>=2 for b in p):
                    v=1
                    for b in p: v*=k[len(b)]
                    total+=v
            self.assertEqual(total,1)
    def test_spectral_jensen(self):
        for q,r in [(F(1,2),F(3,4)),(F(0),F(1)),(F(4,5),F(9,10))]:
            for n in range(1,12):
                self.assertGreaterEqual((q**n+r**n)/2,((q+r)/2)**n)
    def test_centered_difference(self):
        for a in [F(1),F(1,2),F(1,3)]:
            for i in range(-4,5):
                x=i*a
                df=((x+a)**3-(x-a)**3)/(2*a)
                self.assertEqual(df-3*x*x,a*a)
    def test_rotation_summation_by_parts(self):
        for N in [3,4,5]:
            C={(x,y):F(x*x-y,3) for x,y in product(range(-N,N+1),repeat=2)}
            phi={(x,y):F(x*y+1,5) for x,y in product(range(-N+1,N),repeat=2)}
            def L(A,x,y):
                g=lambda x,y:A.get((x,y),F(0))
                return (x*(g(x,y+1)-g(x,y-1))-y*(g(x+1,y)-g(x-1,y)))/2
            self.assertEqual(sum(c*L(phi,x,y) for (x,y),c in C.items()),-sum(v*L(C,x,y) for (x,y),v in phi.items()))
    def test_hypercubic_not_rotational(self):
        self.assertEqual(F(3,5)**2+F(4,5)**2,1)
        self.assertNotEqual(F(3,5)+F(4,5),1)

if __name__=='__main__': unittest.main()
