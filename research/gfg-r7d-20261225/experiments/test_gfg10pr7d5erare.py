from unittest import TestCase,main
from itertools import product
from fractions import Fraction
from math import lcm
from gfg10pr7d5erare import *

def brute_census(z,depth,A,M,D,B,C):
    hits=0;centers=set()
    for seed in range(A,M+1):
        s=[seed]
        for j in range(2*depth):s.append(step(z,s[-1]))
        for p in range(1,depth+1):
            y=s[p]
            if not B<=y<=C or not 1<=y-seed<=D or any(x<=y for x in s[1:p]):continue
            for q in range(1,depth+1):
                z1=s[p+q];w=s[:p+q+1]
                if 1<=z1-y<=D and all(x>z1 for x in s[p+1:p+q]) and len(set(w))==len(w) and all(A<=x<=M for x in w):
                    hits+=1;centers.add(y)
    return hits,len(centers)

class AdjacentTests(TestCase):
    def test_crt_brute(self):
        for m,n in product(range(1,13),repeat=2):
            for a,b in product(range(m),range(n)):
                xs=[k for k in range(lcm(m,n)) if k%m==a and k%n==b]
                self.assertEqual(crt(a,m,b,n),(xs[0],lcm(m,n)) if xs else None)
    def test_signed_clip(self):
        for c,d in product(range(-10,11),repeat=2):
            xs=[t for t in range(-5,8) if c+d*t>=0]
            self.assertEqual(clip(-5,7,c,d),(min(xs),max(xs)) if xs else None)
    def test_release_census_independent(self):
        for z,depth,A,M,D,B,C in [(SHORTCUT,8,1,5000,d,1,5000) for d in (10,100,1000,5000)]+[(materialize(CATALOGUE[i]),4,1,1000,150,1,1000) for i in (1,2,12)]:
            a=census(z,depth,A,M,D,B,C)
            self.assertEqual((a['realizations'],a['distinct_centers']),brute_census(z,depth,A,M,D,B,C))
    def test_pair_direct(self):
        for z in [SHORTCUT,materialize(CATALOGUE[12])]:
            ws=[w for h in (1,2) for w in product(range(z['m']),repeat=h)]
            for w,v in product(ws,repeat=2):
                x=joint(bridge(z,w,1,60,30),bridge(z,v,1,60,30),1,60,True)
                self.assertEqual(x.get('centers',[]),brute_pair(z,w,v,1,60,30,1,60))
    def test_balanced_chains(self):
        for p in (11,84,1054):
            r=chain(p,8)
            self.assertEqual(r['states'],8*p+1)
            self.assertEqual(r['cylinder_bits'],8*p)
            self.assertLess(Fraction(r['excess_num'],r['excess_den']),Fraction(1,10))
    def test_catalogue(self):
        rows=audit_catalogue()
        self.assertEqual(len(rows),61)
        self.assertEqual(sum(sum(v for k,v in r.items() if k!='id') for r in rows),61*128)
        self.assertGreater(sum(r.get('incompatible',0) for r in rows),0)
if __name__=='__main__':main()
