import unittest, json
from fractions import Fraction as F
from pathlib import Path
from audit import CATALOGUE, materialize, step
from gfg10pr import SHORTCUT
from gfg10pr7d5e import constants, cycle_check
from gfg10pr7d5e_cycle_bounds import cycle_bounds
from gfg10pr7d import stop

def evidence(name):
    return json.loads(Path(__file__).with_name(name).read_text())
class D5ETests(unittest.TestCase):
    def test_exact_parameter_threshold(self):
        p=evidence("gfg10pr7d_evidence.json")
        for z,r in list(zip(map(materialize,CATALOGUE),p["rows"]))+[(SHORTCUT,p["shortcut"])]:
            d=constants(z,r); C=F(*d["absolute_correction"]); A=d["tail_minimum_threshold"]
            self.assertLessEqual(C*d["horizon_log_constant"]/A,F(*d["eta"])/2)
            self.assertLessEqual(2*C,A)
            self.assertGreater(F(*d["decay"]),0)
            self.assertEqual(F(*d["decay"]),1-F(*d["beta"]))
            self.assertIn(cycle_check(z)["gain_sign"],[-1,0,1])
    def test_small_independent_rank_exit(self):
        # Direct arbitrary-precision Python, rejecting zero and non-discharge.
        for z in map(materialize,CATALOGUE):
            target=set(z["c"])
            for n in range(1,1001):
                x=n
                for _ in range(100000):
                    if x<n or x in target:break
                    x=step(z,x)
                self.assertGreater(x,0)
                self.assertTrue(x<n or x in target,(z["id"],n))
    def test_unit_stop_horizon(self):
        p=evidence("gfg10pr7d_evidence.json")
        for z,r in list(zip(map(materialize,CATALOGUE),p["rows"]))+[(SHORTCUT,p["shortcut"])]:
            d=constants(z,r)
            if not d["unit_coefficients"]: continue
            for N in (2,9,41):
                for n in (1,99991):
                    w,M,G,y=stop(z,n,N,r["block_steps"])
                    self.assertEqual(M,z["m"]**len(w))
                    self.assertLessEqual(len(w),(N-1).bit_length()+r["block_steps"])
    def test_recorded_cutoff_and_period_identity(self):
        p=evidence("gfg10pr7d5e_cutoff_evidence.json")
        self.assertEqual(len(p["rows"]),60)
        self.assertEqual(sum(r["certified_prefix"] for r in p["rows"]),600000000)
        self.assertTrue(all(r["first_failure"]==0 and r["certified_prefix"]==p["bound"] for r in p["rows"]))
        s=evidence("gfg10pr7d5e_shortcut_evidence.json")
        c=evidence("gfg10pr7d5e_cycle_evidence.json")
        self.assertEqual(s["certified_prefix"],c["verified_bound"])
        self.assertEqual(c["unresolved"],[])
        self.assertEqual(c["eliminated_periods"],30000)
        # Independent small cycle bound replay.
        r=cycle_bounds(100,300000000)
        self.assertEqual(r["unresolved"],[])
if __name__=="__main__": unittest.main()
