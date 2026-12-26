import unittest
from itertools import combinations, product
from capacity import *
class Tests(unittest.TestCase):
 def test_weighted_hall_equivalence(self):
    C=[(1,1,(0,1)),(1,1,(0,1)),(2,4,(0,2))]
    self.assertEqual(hall_capacity(C)['indices'],(0,1))
    self.assertLess(weighted_capacity(C,[1,1,0]),2)
    D=[(1,4,(1,2)),(1,4,(0,2)),(3,3,(0,1))]
    self.assertIsNone(hall_capacity(D))
    for weights in product(range(3),repeat=3):
        self.assertGreaterEqual(weighted_capacity(D,weights),sum(weights))
 def test_quota_strength(self):
    C=[(1,3,(0,1)),(1,3,(0,1)),(4,8,(0,1))]
    bands=[(1,3,1),(4,8,3)]
    self.assertIsNone(hall_capacity(C))
    self.assertEqual(hall_capacity(C,bands)['indices'],(0,1))
    self.assertLess(weighted_capacity(C,[2,2,0],bands),4)
 def test_images(self):
    rng=random.Random(20261225)
    for raw in CATALOGUE[:33]+[SHORTCUT]:
        z=materialize(raw)
        for _ in range(8):
            C=[];S=set()
            for i in range(3):
                lo=rng.randrange(1,20);hi=lo+rng.randrange(25);H=rng.randrange(1,12);r=rng.randrange(H)
                C.append((lo,hi,(r,H)));S.update(n for n in range(lo,hi+1) if n%H==r)
            for k in range(3):
                D=image_cells(z,C);S={step(z,x) for x in S}
                pts={x for lo,hi,(r,H) in D for x in range(lo,hi+1) if x%H==r}
                self.assertEqual(pts,S);C=D
 def test_dynamic_strength(self):
    z=materialize(CATALOGUE[0]);w=[0,0,0];C=cells_for(z,w,8);J=[C[0],C[3]]
    self.assertEqual(union_count(J),2)
    self.assertEqual(dynamic_capacity(z,J,1),1)
 def test_isolation(self):
    z=materialize(CATALOGUE[0]);w=[0,0,0];C=cells_for(z,w,8)
    for i in isolated_prefix(z,w,8):self.assertEqual(interval_count(*C[i]),1)
 def test_root(self):
    for n in range(20):
        for d in range(1,6):
            for q in range(1,5):
                x=Fraction(n,d);r=ceil_root_rat(x,q)
                self.assertGreaterEqual(r**q,x)
                if r:self.assertLess((r-1)**q,x)
 def test_audit(self):
    C=audit();self.assertEqual(len(C),61);self.assertEqual(sum(r['pair_checks'] for r in C),73200)
    self.assertEqual(sum(r['cell_checks'] for r in C),9760)
    self.assertEqual(sum(r['isolation_checks'] for r in C),9089)
    self.assertEqual(sum(r['basin']['checked'] for r in C),82259)
    self.assertTrue(all(r['basin']['success'] for r in C))
    self.assertEqual(len(sparsity_audit()),61)
if __name__=='__main__':unittest.main()
