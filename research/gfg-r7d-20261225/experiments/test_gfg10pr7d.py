import json, unittest
from fractions import Fraction as F
from math import gcd,lcm
from pathlib import Path
from audit import CATALOGUE,materialize,step
from gfgcf import itinerary_class,compose_affine
from gfg10_density import build,root_upper
from gfg10pr import SHORTCUT,WEIGHT_SCALE,DP_SCALE
from gfg10pr7d import aligned,stop,power_upper,certify,DEN

class R7DTests(unittest.TestCase):
    def test_centers_brute_force(self):
        for z in [SHORTCUT,materialize(CATALOGUE[9]),materialize(CATALOGUE[15])]:
            groups={}
            for x in range(1,501):
                y=x;w=[]
                for k in range(4):
                    w.append(y%z["m"]);y=step(z,y)
                    if k==1:center=y
                u,v=tuple(w[:2]),tuple(w[2:])
                M,E=aligned(z,u,v)
                self.assertEqual(M,itinerary_class(z,w)[1])
                if (u,v) in groups:
                    a,c=groups[u,v]
                    self.assertEqual((x-a)%M,0)
                    self.assertEqual((center-c)%E,0)
                else:groups[u,v]=x,center

    def test_empty_splice(self):
        z=materialize(CATALOGUE[9])
        impossible=0
        for a in range(z["m"]):
            for b in range(z["m"]):
                e=aligned(z,(a,),(b,))
                self.assertEqual(e is None,itinerary_class(z,(a,b)) is None)
                impossible+=e is None
        self.assertGreater(impossible,0)

    def test_unit_cylinder(self):
        self.assertEqual(aligned(SHORTCUT,(1,1),(0,1,0)),(32,72))

    def test_root_rounding(self):
        for c in (1,2,6,59049):
            for p in (0,4,234,999):
                k=power_upper(c,p)
                self.assertLess((k-1)**DEN,WEIGHT_SCALE**DEN*c**p)
                self.assertGreaterEqual(k**DEN,WEIGHT_SCALE**DEN*c**p)

    def test_independent_fraction_dp(self):
        doc=json.loads(Path(__file__).with_name("gfg10pr7d_evidence.json").read_text())
        for z,r in [(SHORTCUT,doc["shortcut"])]+[(materialize(CATALOGUE[i]),doc["rows"][i]) for i in (9,15,17)]:
            states,rows=build(z,1500,r["ignored_primes"])
            h=[F(1)]*len(states)
            ws=WEIGHT_SCALE
            aweights={a:F(root_upper(a,z["m"],r["q"],ws),ws) for a in set(z["a"])}
            for _ in range(r["block_steps"]):
                h=[F(power_upper(z["m"]//gcd(z["m"],d),r["sigma"][0]),ws)*
                   max(sum(F(count)*aweights[a]*h[v] for (v,a),count in act.items())/sum(act.values()) for act in row)
                   for (d,s),row in zip(states,rows)]
            self.assertLessEqual(max(h),F(r["tilted_upper_numerator"],DP_SCALE))
            self.assertLess(max(h),1)

    def test_adaptive_complete_partition_shortcut(self):
        # All parity words at the threshold are attained by exactly one
        # representative and form a complete finite prefix antichain.
        for N in (2,3,8,17,64):
            W={}
            period=2**((N-1).bit_length())
            for x in range(1,period+1):
                w,M,G,_=stop(SHORTCUT,x,N,1);W[w]=(M,G)
            self.assertEqual(len(W),period)
            self.assertEqual(sum(F(1,M) for M,G in W.values()),1)
            for a in W:
                self.assertFalse(any(a[:len(b)]==b for b in W if a!=b))
            # Upper bounds on the exact weighted mass, by integer roots.
            mass=sum(F(root_upper(G.numerator,G.denominator,2,WEIGHT_SCALE),WEIGHT_SCALE)
                     *F(power_upper(M,50),WEIGHT_SCALE)/M for M,G in W.values())
            self.assertLessEqual(mass,1)

if __name__=="__main__": unittest.main()
