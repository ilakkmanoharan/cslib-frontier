import unittest
from itertools import product
from plateau import *
class TestPlateau(unittest.TestCase):
    def test_linear_crt_exhaustive(self):
        for A,B,D in product(range(-4,5),range(-4,5),range(1,8)):
            c=linear_row(A,B,D)
            for n in range(-12,13):
                self.assertEqual((A*n-B)%D==0,c is not None and (n-c[0])%c[1]==0)
        for H,K in product(range(1,6),repeat=2):
            for r,s in product(range(H),range(K)):
                c=merge((r,H),(s,K))
                for n in range(lcm(H,K)):
                    self.assertEqual(n%H==r and n%K==s,c is not None and n%c[1]==c[0])
    def test_unit_terminal(self):
        z=materialize(CATALOGUE[1])
        for w in product(range(3),repeat=5):
            c,_=joint(z,w)
            A,B,D=list(affine_states(z,w))[-1]
            self.assertEqual(c,linear_row(A,-B,D))
    def test_nonunit_failure(self):
        z=materialize(CATALOGUE[0])
        self.assertEqual(joint(z,[1],False)[0],(0,1))
        self.assertEqual(joint(z,[1])[0],(1,2))
        self.assertEqual(joint(z,[1,1])[0],None)
    def test_nonmatching_packing(self):
        z=materialize(CATALOGUE[1]); w=[1,2,2,0,2,1,0,1]
        c=packing_certificate(z,w,4,(0,1,7))
        self.assertEqual(c['capacity'],2)
        self.assertTrue(c['excluded'])
        self.assertEqual(least_positive(joint(z,w)[0]),4)
        for i in (0,1,7): self.assertTrue(interval_count(*c['cells'][(0,1,7).index(i)]))
    def test_union(self):
        cells=[(0,19,(1,2)),(3,16,(0,3)),(5,30,(2,7))]
        expected=len({n for n in range(31) if any(lo<=n<=hi and n%H==r for lo,hi,(r,H) in cells)})
        self.assertEqual(union_count(cells),expected)
    def test_full_catalogue(self):
        d=audit()
        self.assertEqual(len(d),61)
        self.assertEqual(sum(x['cases'] for x in d),4880)
        self.assertEqual(sum(x['weaker_integrality'] for x in d),595)
        self.assertEqual(sum(x['incompatible'] for x in d),235)
        self.assertEqual(sum(len(x[s]['competing']) for x in d for s in ('down','up')),0)
        self.assertEqual(sum(len(x['down']['cycles']) for x in d),8)
        self.assertEqual(max(x['down']['bound'] for x in d),29524)
        self.assertEqual(max(x['up']['bound'] for x in d),32)
if __name__=='__main__': unittest.main()
