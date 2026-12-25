import unittest
from itertools import product
from audit import CATALOGUE,materialize,step
from gfg10pr import SHORTCUT
from gfg10pr7d5erfg import run_count
from gfg10pr7d5erfhgc import cylinder,fixed_point,trace,period_cap,run_constants,shortcut_census

class ArithmeticCertificates(unittest.TestCase):
    def test_arbitrary_words_against_brute_force(self):
        # Include impossible cylinders, nonunit and neutral slopes.
        maps=[SHORTCUT]+[materialize(row) for row in CATALOGUE if row['m']<=4]
        for z in maps:
            m=z['m']
            for p in range(1,5):
                for word in product(range(m),repeat=p):
                    c=cylinder(z,word)
                    found=[]
                    for x in range(m**p):
                        states,y=trace(z,x,p)
                        if tuple(s%m for s in states)==word:found.append(x)
                    if c is None:self.assertEqual(found,[])
                    else:
                        u,M,y,E=c
                        self.assertEqual(found,list(range(u,m**p,M)))
                        for x in found:
                            self.assertEqual(trace(z,x,p)[1],y+E*((x-u)//M))
    def test_fixed_point_classes(self):
        self.assertEqual(fixed_point(None),('empty',None))
        self.assertEqual(fixed_point((1,2,1,2)),('neutral-family',None))
        self.assertEqual(fixed_point((1,2,3,2)),('neutral-inconsistent',None))
        self.assertEqual(fixed_point((1,5,2,3)),('nonintegral',None))
        self.assertEqual(fixed_point((1,3,5,1)),('positive',7))
        self.assertEqual(fixed_point((1,3,1,1)),('positive',1))
        self.assertEqual(fixed_point((1,3,5,5)),('nonpositive',-5))
    def test_caps_and_counts(self):
        H=6220800000;P,t=period_cap(35,H)
        self.assertEqual(t,65)
        self.assertEqual(run_count(2**71,P,35)['candidate_pairs'],0)
        P,t=period_cap(36,H)
        self.assertEqual(run_count(2**71,P,36)['candidate_pairs'],1)
    def test_branch_special_cases(self):
        rows=[materialize(z) for z in CATALOGUE]+[SHORTCUT]
        self.assertEqual(sum(run_constants(z)[2] for z in rows),18)
        self.assertEqual(sum(z['m'] for z in rows),90996)
    def test_exhaustive_short_words(self):
        for row in shortcut_census(12):
            p=row['period']
            self.assertEqual(row['positive_words'],2 if p%2==0 else 0)
            self.assertEqual(row['primitive_words'],2 if p==2 else 0)
if __name__=='__main__':unittest.main()
