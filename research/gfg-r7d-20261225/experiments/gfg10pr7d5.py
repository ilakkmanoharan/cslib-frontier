#!/usr/bin/env python3
"""R7-D5: depth-normalized adaptive budget and translated interval audit.
All comparisons in the audit are rational or exact integer comparisons.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import gcd
from pathlib import Path
import json
from audit import CATALOGUE, materialize, step
from gfg10pr import SHORTCUT, WEIGHT_SCALE
from gfg10_density import root_upper
from gfg10pr7d import stop

def parameters(r):
    rho=F(r["tilted_upper_numerator"],r["moment_scale"])
    sigma=F(*r["sigma"])
    m,b=r["modulus"],r["block_steps"]
    # ln m <= ceil(log_2 m) and -ln rho >= 1-rho.
    improvement=(1-rho)/(b*(m-1).bit_length())
    assert 0<rho<1 and 0<sigma<sigma+improvement<1
    return rho,sigma,improvement

def horizon(r,N):
    """Uniform stop bound via M^(1+1/q-sigma) >= rho^(-h).
    A conservative integer bound uses 1+1/q-sigma <= 2.
    Find h with rho^h * N^2 <= 1, using a Bernoulli bound to start.
    Use repeated squaring and exact rational comparisons (small N only).
    """
    if N<=1: return 0
    rho,_,_=parameters(r)
    # Instead of forming large rational powers, for k = ceil(1/(1-rho)),
    # rho^k <= 1/2 by (1/rho)^k >= 1+k*(1-rho)/rho >= 2.
    t=1/(1-rho)
    k=(t.numerator+t.denominator-1)//t.denominator
    return r["block_steps"]*k*2*(N-1).bit_length()

@lru_cache(maxsize=None)
def mod_weight(M,p):
    # Exact binary search avoids inaccurate floating power proposals when M is large.
    den=1000
    target=WEIGHT_SCALE**den*M**p
    lo,hi=0,1<<((target.bit_length()+den-1)//den)
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**den>=target: hi=mid
        else: lo=mid
    assert lo**den<target<=hi**den
    return F(hi,WEIGHT_SCALE)/M

@lru_cache(maxsize=None)
def gain_weight(G,q):
    return F(root_upper(G.numerator,G.denominator,q,WEIGHT_SCALE),WEIGHT_SCALE)

def weight_upper(r,w,M,G):
    rho,_,_=parameters(r)
    h=len(w)//r["block_steps"]
    assert h*r["block_steps"]==len(w)
    assert h>0
    return gain_weight(G,r["q"])*mod_weight(M,r["sigma"][0])/rho**h

def correction(z):
    # T(x)/(a_r*x/m) = 1 + (m*b_r-a_r*r)/(a_r*x).
    return max(F(max(0,z["m"]*b-a*r),a) for r,(a,b) in enumerate(zip(z["a"],z["b"])))

def audit(z,r):
    nwords=0; checks=0; maxdepth=0; C=correction(z)
    for A in (1,10**6+37,10**12+19):
        for N in (2,7,19):
            words={}
            for x in range(A,A+N):
                w,M,G,y=stop(z,x,N,r["block_steps"])
                assert w not in words and M>=N
                assert len(w)<=horizon(r,N)
                # Always check finite segment local correction, using its min.
                s=x; floor=x
                for _ in w:
                    s=step(z,s); floor=min(floor,s)
                assert s==y and floor>0
                # Compare rational product when practical; exact, no logs.
                assert G*x*(1+C/floor)**len(w)>=y
                words[w]=(M,G)
                maxdepth=max(maxdepth,len(w))
            # Each sample selects at most one seed per terminal word.
            # Upward-rounded finite sum of the depth-normalized weights.
            upper=sum((weight_upper(r,w,M,G) for w,(M,G) in words.items()),F(0))
            assert upper<=1,(z["id"],A,N,float(upper))
            nwords+=len(words);checks+=1
    rho,sigma,delta=parameters(r)
    return dict(id=z["id"],q=r["q"],block_steps=r["block_steps"],sigma=[sigma.numerator,sigma.denominator],
                improvement=[delta.numerator,delta.denominator],
                strengthened_sigma=[(sigma+delta).numerator,(sigma+delta).denominator],
                interval_checks=checks,distinct_terminal_words=nwords,max_sample_horizon=maxdepth)

def report():
    prev=json.loads(Path(__file__).with_name("gfg10pr7d_evidence.json").read_text())
    rows=[audit(materialize(z),r) for z,r in zip(CATALOGUE,prev["rows"])]
    shortcut=audit(SHORTCUT,prev["shortcut"])
    theta=min(F(*r["strengthened_sigma"]) for r in rows)
    return dict(systems=len(rows),strictly_improved=len(rows),minimum_strengthened_sigma=list(theta.as_integer_ratio()),
      totals={k:sum(r[k] for r in rows) for k in ("interval_checks","distinct_terminal_words")},
      rows=rows,shortcut=shortcut)
if __name__=="__main__":
    print(json.dumps(report(),indent=2))
