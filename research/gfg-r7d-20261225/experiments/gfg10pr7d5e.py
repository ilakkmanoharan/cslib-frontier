#!/usr/bin/env python3
"""Exact D5E parameter and cycle pressure audit; real analysis is in the paper."""
from fractions import Fraction as F
from math import gcd
from pathlib import Path
import json, sys
from audit import CATALOGUE, materialize, step
from gfg10pr import SHORTCUT
from gfg10pr7d5 import parameters

def ceil(f):
    return -(-f.numerator//f.denominator)

def constants(z,r):
    rho,sigma,xi=parameters(r)
    s=sigma+xi
    q,b=r["q"],r["block_steps"]
    eta=min(F(1,2),q*s/2)
    beta=1-s+eta/q
    assert 0<beta<1 and 0<eta<1
    k=ceil(1/(1-rho))
    # H_N <= D ln N (N >= 2); shortcut has unit modulus doubling at each step.
    unit=all(gcd(a,z["m"])==1 for a in z["a"])
    D=2*(b+1) if unit else 8*b*k
    corr=[F(z["m"]*v-a*j,a) for j,(a,v) in enumerate(zip(z["a"],z["b"]))]
    C=max(map(abs,corr))
    A=max(1,ceil(2*C),ceil(2*C*D/eta))
    assert A>=2*C and C*D/A<=eta/2
    # Uniform inverse-power correction exponent.
    # Conservative rational constants are exact; K is specified in the paper.
    u=beta*eta/2
    assert u>0
    return dict(id=z["id"],s=list(s.as_integer_ratio()),eta=list(eta.as_integer_ratio()),
                beta=list(beta.as_integer_ratio()),decay=list((1-beta).as_integer_ratio()),
                horizon_log_constant=D,absolute_correction=list(C.as_integer_ratio()),
                tail_minimum_threshold=A,
                positive_corrections=all(c>=0 for c in corr),
                unit_coefficients=unit)

def cycle_check(z):
    c=z["c"]
    assert len(c)==len(set(c)) and min(c)>0
    product=F(1); correction=F(1)
    for j,x in enumerate(c):
        y=step(z,x)
        assert y==c[(j+1)%len(c)]
        g=F(z["a"][x%z["m"]],z["m"])
        product*=g
        correction*=F(y,x)/g
    assert product*correction==1
    return dict(period=len(c),gain_sign=(product>1)-(product<1))

def main():
    maps=list(map(materialize,CATALOGUE))
    if "--rules" in sys.argv:
        print(len(maps))
        for z in maps:
            print(z["id"],z["m"],len(z["c"]))
            print(*z["a"]);print(*z["b"]);print(*z["c"])
        return
    ev=json.loads(Path(__file__).with_name("gfg10pr7d_evidence.json").read_text())
    rows=[constants(z,r)|cycle_check(z) for z,r in zip(maps,ev["rows"])]
    shortcut=constants(SHORTCUT,ev["shortcut"])|cycle_check(SHORTCUT)
    print(json.dumps(dict(systems=len(rows),minimum_uniform_decay=list(min(F(*r["decay"]) for r in rows).as_integer_ratio()),
                          nonnegative_unit_count=sum(r["positive_corrections"] and r["unit_coefficients"] for r in rows),
                          rows=rows,shortcut=shortcut),indent=2))
if __name__=="__main__":main()
