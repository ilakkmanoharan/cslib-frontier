import unittest,json
from fractions import Fraction as F
from gfg10pr7d5er import (logint, log_series, S, odd_max, lift_transfer, shortcut_sieve,
    generators, signed_bounds, two_slope_sieve, corrections, window_audit, HERE)
from audit import CATALOGUE,materialize,step
from gfg10pr import SHORTCUT
class D5ERTests(unittest.TestCase):
    def test_log_brackets(self):
        for a in (1,2,3,5,7,19,59049,59050):
            l,u=logint(a)
            k=a.bit_length()-1
            x,y=log_series(F(a,1<<k),96); l2,h2=log_series(F(2),96)
            self.assertTrue(F(l,S)<=x+k*l2<=y+k*h2<=F(u,S))
        for p in range(1,513):
            o=odd_max(p)
            self.assertLess(3**o,1<<p);self.assertGreater(3**(o+1),1<<p)
    def test_transfer(self):
        r=lift_transfer(447)
        self.assertEqual(r['universal_minimum_threshold'],27114)
        self.assertEqual(r['exact_product_checks'],447)
        ev=json.loads((HERE/'gfg10pr7d5er_lift_evidence.json').read_text())
        self.assertEqual(ev['excluded_by_prefix']+ev['candidates_checked'],10_000_000_000)
        self.assertEqual(ev['unresolved_at_cap'],0)
    def test_sieve_small_independent_power(self):
        B=10000;P=2000;s=shortcut_sieve(B,P)
        undecided={r['p'] for r in s['unresolved']}
        # Independent exact-power necessary test from (1+1/(3A))^o.
        A=B+1
        for p in range(1,P+1):
            o=odd_max(p)
            if p not in undecided:
                self.assertLess(3**o*(3*A+1)**o, (1<<p)*(3*A)**o)
    def test_endpoint_correction_budget(self):
        for z in (materialize(CATALOGUE[41]),materialize(CATALOGUE[42]),SHORTCUT):
            A=10_000_001; ds=corrections(z)
            inds=sorted({0,len(ds)-1,*range(0,len(ds),max(1,len(ds)//16))})
            for i in inds:
                a,d=z['a'][i],ds[i]
                if d==0:continue
                l,u=signed_bounds([d],[F(a,z['m'])],A)
                self.assertLessEqual(l,0);self.assertGreaterEqual(u,0)
                c=F(a,z['m'])*d
                # Enclosure of log correction by independent rational logarithm series.
                x=max(F(A), (A-c)*z['m']/a)
                y=F(a,z['m'])*x+c
                corr=y/(F(a,z['m'])*x)
                self.assertGreater(corr,0)
                # log bounds from integer ratios
                ln,un=logint(corr.numerator);ld,ud=logint(corr.denominator)
                self.assertLessEqual(l,ln-ud);self.assertGreaterEqual(u,un-ld)
    def test_all_catalogue_generators_and_count(self):
        rows=[generators(materialize(z)) for z in CATALOGUE]
        self.assertEqual(len(rows),60)
        self.assertTrue(all(r['H']>0 and r['max_exponent_per_step']>0 for r in rows))
        rec=json.loads((HERE/'gfg10pr7d5er_evidence.json').read_text())
        self.assertEqual(rec['shortcut']['contiguous_exclusion_through'],301993)
        self.assertEqual(rec['shortcut']['excluded_periods'],999989)
        self.assertEqual(len(rec['two_slope_catalogue']),30)
        self.assertEqual(rec['shortcut']['unresolved_count'],11)
    def test_gap_bracket_count(self):
        # Abstract complete sequence rather than asserting an unproved record process.
        z=[7,10,15,21,29,40,56]; U,V=12,38
        points=[x for x in z if U<=x<=V]
        for i in range(len(z)-1):
            self.assertLessEqual(z[i+1],2*z[i])
        outside=[z[1]]+points+[z[-2]]
        H=max(b-a for a,b in zip(outside,outside[1:]))
        self.assertGreater((len(points)+1)*H,V-U)
    def test_window_sign(self):
        r=window_audit(SHORTCUT)
        self.assertEqual(r['window_checks'],384)
        self.assertGreater(r['strict_decrease'],0)
if __name__=='__main__':unittest.main()
