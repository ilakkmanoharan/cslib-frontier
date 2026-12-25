import unittest
from itertools import product
from fractions import Fraction
from audit import materialize, CATALOGUE
from gfg10pr7s import SHORTCUT
from gfg10pr7s7l import affine_states, peak_modulus, orbit_word
from matching_barrier import normalized, score, lcp, verify_word, report

class MatchingBarrierTests(unittest.TestCase):
    def test_exact_denominator_gap(self):
        z=materialize(SHORTCUT)
        for word in product(range(2),repeat=7):
            s=normalized(z,word)
            for j,(pj,_) in enumerate(s):
                for i,(pi,_) in enumerate(s[:j]):
                    self.assertNotEqual(pi,pj)
                    self.assertGreaterEqual(abs(pj-pi)*2**(j-i),pi)
    def test_normalization(self):
        z=materialize(SHORTCUT);w=[1,1,0,1,1,0,1]
        xs=list(affine_states(z,w))
        i,j,k=0,3,4
        Ai,Bi,Di=xs[i];Aj,Bj,Dj=xs[j]
        H=peak_modulus(z,w[i:i+k])
        self.assertEqual(score(z,w,i,j,k),Fraction(H*Di*Dj-abs(Bj*Di-Bi*Dj),abs(Aj*Di-Ai*Dj)))
    def test_overlap(self):
        self.assertEqual(lcp([1,1,1,1,0],0,1),3)
    def test_invalid(self):
        with self.assertRaises(ValueError):score(materialize(SHORTCUT),[0,1],0,1,1)
    def test_signed_offset(self):
        z=materialize(SHORTCUT);w=[1,1,1,1,1]
        self.assertLess(score(z,w,2,3,1),Fraction(2,1)/abs(normalized(z,w)[3][0]-normalized(z,w)[2][0]))
    def test_neutral(self):
        z={"m":2,"a":[2,2],"b":[0,1],"c":[]}
        self.assertIsNone(score(z,[0,0],0,1,1))
    def test_nonunit(self):
        z=materialize(CATALOGUE[0]); r=verify_word(z,orbit_word(z,27,25),27)
        self.assertGreater(r["matching_pairs"],0)
    def test_catalogue_report(self):
        r=report()
        self.assertEqual(r["systems"],61)
        self.assertEqual(r["unit_expanding_systems"],47)
        self.assertEqual(len(r["synthetic_examples"]),2)
        self.assertGreater(r["totals"]["seed_floor_checks"],0)
if __name__=="__main__":unittest.main()
