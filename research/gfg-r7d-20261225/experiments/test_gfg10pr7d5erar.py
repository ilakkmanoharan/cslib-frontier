import unittest
from fractions import Fraction as F
from gfg10pr7d5erar import *

class RunExcursionTests(unittest.TestCase):
    def test_signed_multiple_counts(self):
        for lo in range(-9,10):
            for hi in range(lo,10):
                for d in range(1,8):
                    self.assertEqual(nonzero_multiples(lo,hi,d),sum(x!=0 and x%d==0 for x in range(lo,hi+1)))
    def test_shortcut_layers(self):
        for B in range(1,15):
            for M in range(B,80):
                for R in (1,3,10):
                    for k,a in enumerate(odd_layers(B,M,R),1):
                        brute=sum(B<=2**k*u-1<=M and B<=3**k*u-1<=M for u in range(1,M+2))
                        self.assertEqual(a,min(R,brute))
                    for k,a in enumerate(even_layers(B,M,R),1):
                        brute=sum(v%2==1 and 2**k*v<=M for v in range(B,M+1))
                        self.assertEqual(a,min(R,brute))
    def test_strip_counts(self):
        for B in (100,1000,10000):
            for R in (1,5,15):
                D=isqrt(B);M=B*B
                x=strip(B,D,M,R);P=x['period_cap']
                l,h,a,b=gap_band(B,D,R)
                brute=sum(max(0,(p*h+b).__floor__()-(p*l+a).__ceil__()+1) for p in range(1,P+1))
                self.assertEqual(x['candidate_pairs'],brute)
    def test_frontiers(self):
        for B in (10**6,10**12,10**18,2**71,10**30):
            r=frontier(B,isqrt(B),B*B)
            self.assertEqual(r['excluded']['candidate_pairs'],0)
            self.assertGreater(r['first_unexcluded']['candidate_pairs'],0)
            self.assertEqual(r['first_unexcluded']['R'],r['excluded']['R']+1)
    def test_catalogue(self):
        rows=audit_catalogue()
        self.assertEqual(len(rows),61)
        self.assertEqual(sum(r['segments'] for r in rows),3904)
        self.assertGreater(sum(r['finite_record_bridges'] for r in rows),27000)

if __name__=='__main__':unittest.main()
