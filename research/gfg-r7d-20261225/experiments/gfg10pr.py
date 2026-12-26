#!/usr/bin/env python3
"""Critical-pressure growth obstruction; exact rational certificates, not convergence.

All displayed exponents are selected and checked by integer powers. The optional
shortcut-Collatz row is a different clock for catalogue ID 0, not a 61st system.
"""
import argparse
import json
from fractions import Fraction
from math import gcd
from pathlib import Path
from audit import CATALOGUE, materialize, step
from gfg10_density import build, root_upper

WEIGHT_SCALE = 10**12
DP_SCALE = 10**80
EXPONENT_DEN = 1000
POWERS = (2, 3, 4, 6, 8)
LENGTHS = (1, 2, 4, 8, 16, 32, 64)

SHORTCUT = {"id": "0-shortcut", "name": "Collatz (shortcut clock)", "m": 2,
            "a": [1, 3], "b": [0, 2], "c": [1, 2]}

def weighted_rows(rows, weights, scale=WEIGHT_SCALE):
    return [[(scale*sum(c.values()),
              [(v, count*weights[a]) for (v,a),count in c.items()])
             for c in row] for row in rows]

def dp_bound(z, rows, q, b, scale=DP_SCALE, weight_scale=WEIGHT_SCALE):
    weights = {a:root_upper(a,z["m"],q,weight_scale) for a in set(z["a"])}
    acts = weighted_rows(rows,weights,weight_scale)
    h = [scale]*len(rows)
    for _ in range(b):
        h = [max((sum(w*h[v] for v,w in terms)+den-1)//den
                 for den,terms in row) for row in acts]
    return max(h)

def best_moment(z, rows):
    best = None
    for q in POWERS:
        weights = {a:root_upper(a,z["m"],q,WEIGHT_SCALE) for a in set(z["a"])}
        acts = weighted_rows(rows,weights)
        h = [DP_SCALE]*len(rows)
        for b in range(1,max(LENGTHS)+1):
            h = [max((sum(w*h[v] for v,w in terms)+den-1)//den
                     for den,terms in row) for row in acts]
            if b not in LENGTHS: continue
            r = max(h)
            if r >= DP_SCALE: continue
            if best is None or r**best[1]*DP_SCALE**b < best[2]**b*DP_SCALE**best[1]:
                best = (q,b,r)
    return best

def exponent_numerator(m,b,r,t,den=EXPONENT_DEN):
    """Largest grid delta=p/den<1 with (r/t)^den*m^(b*p)<=1."""
    z=r/t
    left=z.numerator**den
    right=z.denominator**den
    lo,hi=0,den
    while lo+1<hi:
        mid=(lo+hi)//2
        if left*m**(b*mid)<=right: lo=mid
        else: hi=mid
    return lo

def certify(z,ignored=()):
    graph=build(z,1500,ignored)
    assert graph is not None
    states,rows=graph
    best=best_moment(z,rows)
    assert best is not None
    q,b,num=best
    rho=Fraction(num,DP_SCALE)
    t=(99+rho)/100
    p=exponent_numerator(z["m"],b,rho,t)
    assert 0<p<EXPONENT_DEN
    delta=Fraction(p,EXPONENT_DEN)
    s=1/(1-delta)
    sparsity=min(q*delta/Fraction(q+1),Fraction(1,q+1))
    assert (rho/t)**delta.denominator*z["m"]**(b*delta.numerator)<=1
    return {"id":z["id"],"name":z["name"],"modulus":z["m"],"states":len(states),
            "ignored_primes":list(ignored),"q":q,"block_steps":b,
            "moment_upper_numerator":num,"moment_scale":DP_SCALE,"weight_scale":WEIGHT_SCALE,
            "threshold_t":[t.numerator,t.denominator],
            "density_exponent":[delta.numerator,delta.denominator],
            "escape_exponent":[s.numerator,s.denominator],
            "orbit_sparsity_exponent":[sparsity.numerator,sparsity.denominator]}

def rare_count_upper(N, h, cert):
    """Integer ceiling is unnecessary: the integer count is <= floor(bound)."""
    assert N>=1 and h>=1
    rho=Fraction(cert["moment_upper_numerator"],cert["moment_scale"])
    t=Fraction(*cert["threshold_t"])
    M=cert["modulus"]**(cert["block_steps"]*h)
    return int((N+M)*(rho/t)**h)

def coefficients(z,n,L):
    a=1
    for _ in range(L):
        a*=z["a"][n%z["m"]]
        n=step(z,n)
    return a

def is_bad(z,n,h,cert):
    L=cert["block_steps"]*h
    t=Fraction(*cert["threshold_t"])
    # P_L >= t^(q*h), not based on any future target-entry check.
    a=coefficients(z,n,L)
    return a*t.denominator**(cert["q"]*h)>=z["m"]**L*t.numerator**(cert["q"]*h)

def pressure_products(z, starts):
    """P_i for each step of a realized path; starts are the pre-step states."""
    p=[Fraction(1)]
    for x in starts: p.append(p[-1]*Fraction(z["a"][x%z["m"]],z["m"]))
    return p

def window_identity(prefix,K,L):
    """Exact rational check of the sliding-window telescoping identity."""
    assert K>=1 and L>=1 and K+L-1<len(prefix)
    left=Fraction(1)
    for j in range(K): left*=prefix[j+L]/prefix[j]
    right=Fraction(1)
    for i in range(L): right*=prefix[K+i]/prefix[i]
    return left,right

def affine_upper(z,n,prefix):
    """Exact (nonnegative-offset) suffix-pressure envelope, one per prefix."""
    cplus=max(0,max(z["m"]*b-a*r for r,(a,b) in enumerate(zip(z["a"],z["b"]))))
    C=Fraction(cplus,z["m"])
    total=Fraction(n); out=[total]
    for p in prefix[1:]:
        total+=C/p
        out.append(p*total)
    return out

def report():
    old=json.loads(Path(__file__).with_name("gfg10_density_evidence.json").read_text())
    rows=[certify(materialize(raw),o["ignored_primes"]) for raw,o in zip(CATALOGUE,old["rows"])]
    assert len(rows)==60
    return {"systems":len(rows),"all_positive_exponents":all(r["density_exponent"][0]>0 for r in rows),
            "uniform_escape_exponent":list(min(Fraction(*r["escape_exponent"]) for r in rows).as_integer_ratio()),
            "uniform_orbit_sparsity_exponent":list(min(Fraction(*r["orbit_sparsity_exponent"]) for r in rows).as_integer_ratio()),
            "rows":rows,"shortcut":certify(SHORTCUT)}

if __name__=="__main__":
    print(json.dumps(report(),indent=2))
