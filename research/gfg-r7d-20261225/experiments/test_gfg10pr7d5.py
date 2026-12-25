import json, unittest
from fractions import Fraction as F
from pathlib import Path
from audit import CATALOGUE, materialize,step
from gfg10pr import SHORTCUT
from gfg10pr7d import stop
from gfg10pr7d5 import parameters,weight_upper,horizon,correction,audit

DATA=json.loads(Path(__file__).with_name("gfg10pr7d_evidence.json").read_text())

class D5(unittest.TestCase):
    def test_all_strict_slack(self):
        for d in DATA["rows"]+[DATA["shortcut"]]:
            rho,s,k=parameters(d)
            self.assertGreater(k,0)
            self.assertLess(s+k,1)
            self.assertEqual(k*d["block_steps"]*(d["modulus"]-1).bit_length(),1-rho)

    def test_full_translated_shortcut_frontier(self):
        r=DATA["shortcut"]
        for N in (3,9,17,32):
            period=1<<(N-1).bit_length()
            for A in (1,79,12345):
                W={}
                for x in range(A,A+period):
                    w,M,G,y=stop(SHORTCUT,x,N,1)
                    self.assertNotIn(w,W)
                    self.assertEqual(M,period)
                    W[w]=(M,G)
                self.assertEqual(len(W),period)
                self.assertLessEqual(sum(weight_upper(r,w,M,G) for w,(M,G) in W.items()),1)

    def test_exact_local_correction(self):
        for z in (SHORTCUT,materialize(CATALOGUE[9]),materialize(CATALOGUE[15])):
            C=correction(z)
            for seed in range(1,65):
                x=seed
                for _ in range(12):
                    r=x%z["m"]
                    y=step(z,x); self.assertGreater(y,0)
                    self.assertLessEqual(F(y)*z["m"],z["a"][r]*(x+C))
                    x=y

    def test_horizon_and_translated_collision(self):
        for z,r in [(SHORTCUT,DATA["shortcut"]), (materialize(CATALOGUE[9]),DATA["rows"][9])]:
            for A in (10,10**8):
                for N in (2,8,31):
                    words=set()
                    for x in range(A,A+N):
                        w,M,G,y=stop(z,x,N,r["block_steps"])
                        self.assertGreaterEqual(M,N)
                        self.assertLessEqual(len(w),horizon(r,N))
                        self.assertNotIn(w,words);words.add(w)

if __name__=="__main__": unittest.main()
