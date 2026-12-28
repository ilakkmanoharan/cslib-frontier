import unittest
from fractions import Fraction as F
from itertools import product
from collections import Counter

def shift(x,j,n): return tuple((v+(k==j))%n for k,v in enumerate(x))
def geometry(n,d):
    sites=list(product(range(n), repeat=d)); edges=[(x,j) for x in sites for j in range(d)]
    ei={e:i for i,e in enumerate(edges)}
    ps=[]
    for x in sites:
        for j in range(d):
            for k in range(j+1,d):
                ps.append((ei[x,j],ei[shift(x,j,n),k],ei[shift(x,k,n),j],ei[x,k]))
    return sites,edges,ei,ps
def bits(indices): return sum(1<<i for i in indices)
def matvec(a,x): return [sum(v*w for v,w in zip(row,x)) for row in a]
class WilsonTests(unittest.TestCase):
    def test_cut_gauge_geometry(self):
        sites,edges,ei,ps=geometry(2,2)
        sheet=bits([i for i,(x,j) in enumerate(edges) if j==0 and x[0]==1])
        self.assertEqual(sheet.bit_count(),2)
        for plaquette in ps:
            self.assertEqual((sheet&bits(plaquette)).bit_count()%2,0)
        for x in sites:
            gauge=bits([i for i,(y,j) in enumerate(edges) if x==y or x==shift(y,j,2)])
            for plaquette in ps:
                self.assertEqual((gauge&bits(plaquette)).bit_count()%2,0)
    def test_exact_gauge_averaged_temporal_dominance(self):
        sites,edges,ei,ps=geometry(2,2)
        masks=set()
        for spin in product(range(2),repeat=len(sites)):
            h=dict(zip(sites,spin)); masks.add(bits(i for i,(x,j) in enumerate(edges) if h[x]!=h[shift(x,j,2)]))
        self.assertEqual(len(masks),8)
        sheet=bits(i for i,(x,j) in enumerate(edges) if j==0 and x[0]==1)
        num=len(edges); power=F(3,2)
        # r=e^(2 beta), K proportional to sum r^agree.
        ks=[sum(power**(num-(delta^g).bit_count()) for g in masks) for delta in range(1<<num)]
        for delta,v in enumerate(ks):
            twisted=ks[delta^sheet]; eps=power**(-sheet.bit_count())
            self.assertGreaterEqual(twisted,eps*v)
            self.assertGreaterEqual(v,eps*twisted)
            for g in masks: self.assertEqual(v,ks[delta^g])
            self.assertEqual(min(v,twisted),min(ks[delta^sheet],ks[delta]))
    def test_minorization_character(self):
        for n in range(2,8):
            weights=[F(i+1,n*(n+1)//2) for i in range(n)]
            low=min(weights); mass=n*low
            self.assertEqual(sum(w-low for w in weights),1-mass)
            self.assertGreater(mass,0)
    def test_center_pair_energy(self):
        for u,v in product(range(-8,9),repeat=2):
            self.assertLessEqual(4*v*v,2*(u-v)**2+2*(u+v)**2)
    def test_4d_incidence(self):
        for n in (3,4):
            sites,edges,_,ps=geometry(n,4); counts=Counter()
            self.assertEqual(len(ps)*2,len(edges)*3)
            for p in ps:
                self.assertEqual(len(set(p)),4)
                for i in p:
                    for j in p:
                        if i!=j: counts[i]+=1
            self.assertEqual(set(counts.values()),{18})
    def test_local_Z2_conditional_influence(self):
        r=F(51,50)
        probs=[r**i/(r**i+r**(6-i)) for i in range(7)]
        for i in range(6): self.assertLessEqual(abs(probs[i+1]-probs[i]),(r-1)/(r+1))
    def test_influence_row_recursion(self):
        c=[[F(0),F(1,5),F(1,5)],[F(1,5),F(0),F(1,5)],[F(1,5),F(1,5),F(0)]]
        rho=F(2,5); x=[F(1)]*3
        for l in range(1,12):
            x=matvec(c,x)
            self.assertEqual(x,[rho**l]*3)
    def test_random_scan_contraction(self):
        for m in range(1,30):
            for rho in (F(0),F(1,5),F(9,10)):
                step=1-(1-rho)/m
                self.assertLess(step,1)
                self.assertGreaterEqual(step,0)
    def test_gap_power(self):
        for rho in (F(0), F(1,4), F(8,9)):
            for b in range(1,20):
                self.assertGreaterEqual(1-rho**b,1-rho)
    def test_bare_action_moment(self):
        for x in [F(i,10) for i in range(21)]:
            for k in range(1,12): self.assertLessEqual(x**k,2**(k-1)*x)
    def test_rare_event_first_not_second(self):
        for n in range(1,100):
            self.assertEqual(F(1,n)*n,1)
            self.assertEqual(F(1,n)*n*n,n)
    def test_partition_concavity_discrete(self):
        # Algebraic secant inequality for decreasing nonnegative slopes.
        for n in range(1,50):
            slopes=[F(1,i+1) for i in range(n)]
            self.assertLessEqual(n*slopes[-1],sum(slopes))
    def test_finite_gram_null_and_shift(self):
        for norm,trans,overlap in product(range(10),repeat=3):
            if trans<=norm and error_nonnegative(norm,trans,overlap):
                self.assertLessEqual(norm+trans-2*overlap,2*(norm-overlap))
    def test_rational_rotation(self):
        self.assertEqual(F(3,5)**2+F(4,5)**2,1)
        self.assertNotEqual(F(3,5)+F(4,5),1)
    def test_spectral_band_violation(self):
        for q in (F(1,2),F(3,4)):
            for w in (F(1,10), F(3,7)):
                p=(1+q)/2
                self.assertGreater(p*w,q*w)
def error_nonnegative(n,t,o):return n+t-2*o>=0
if __name__=="__main__": unittest.main()
