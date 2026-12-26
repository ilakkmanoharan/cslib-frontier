#!/usr/bin/env python3
"""Exact mixed-radix lifting and pointwise finite-prefix obstruction certificates."""
from dataclasses import dataclass
from math import gcd, lcm
from itertools import product
from fractions import Fraction
from audit import CATALOGUE, materialize, step
from gfgcf import itinerary_class, compose_affine, prime_factors, valuation
from gfg10pr7s import SHORTCUT, prime_block_certificate

@dataclass(frozen=True)
class Cylinder:
    r: int = 0
    H: int = 1
    y: int = 0
    delta: int = 1
    digit: int = 0
    radix: int = 1

class Incompatible(ValueError):
    pass

def extend(z, c, s):
    """All prefix seeds r+H*t map to y+delta*t; solve next residue exactly."""
    m = z["m"]
    if not 0 <= s < m:
        raise ValueError("invalid symbol")
    g = gcd(c.delta, m)
    q = m // g
    diff = s - c.y
    if diff % g:
        raise Incompatible("next residue not compatible")
    d = (diff//g)*pow(c.delta//g, -1, q)%q if q > 1 else 0
    y = c.y + c.delta*d
    assert y % m == s
    result = Cylinder(c.r+c.H*d, c.H*q, step(z,y),
                      z["a"][s]*(c.delta//g), d, q)
    assert 0 <= result.r < result.H and result.delta > 0
    return result

def trace(z, word):
    c = Cylinder()
    yield c
    for s in word:
        c = extend(z, c, s)
        yield c

def peak_modulus(z, word):
    """Independent modulus of any nonempty cylinder; no compatibility assertion."""
    H=A=D=1
    for s in word:
        D*=z["m"]
        H=lcm(H,D//gcd(A,D))
        A*=z["a"][s]
    return H

def affine_states(z, word):
    """Triples for every endpoint including the original seed."""
    A,B,D=1,0,1
    yield A,B,D
    m=z["m"]
    for s in word:
        a,b=z["a"][s],z["b"][s]
        A,B,D=a*A,a*B+(m*b-a*s)*D,D*m
        yield A,B,D

def ceildiv(a,b):
    assert b>0
    return -((-a)//b)

def positive_candidate(c, lo=1):
    return c.r + c.H*max(0,ceildiv(lo-c.r,c.H))

def least_injective_survivor(z, word):
    """Exact minimum seed for this finite word, non-descent, avoidance, injectivity.
    None denotes no seed, not an unknown outcome. Does not enumerate seeds.
    """
    try:
        c=list(trace(z,word))[-1]
    except Incompatible:
        return None
    triples=list(affine_states(z,word))
    lo,hi=1,None
    banned=set()
    for A,B,D in triples:
        slope=A-D
        if slope>0:
            lo=max(lo,ceildiv(-B,slope))
        elif slope<0:
            cap=B//(-slope)
            hi=cap if hi is None else min(hi,cap)
        elif B<0:
            return None
        for x in z["c"]:
            n,rem=divmod(D*x-B,A)
            if rem==0 and n>0: banned.add(n)
    for j,(Aj,Bj,Dj) in enumerate(triples):
        for Ai,Bi,Di in triples[:j]:
            a=Aj*Di-Ai*Dj
            b=Bj*Di-Bi*Dj
            if a==0:
                if b==0: return None
            else:
                n,rem=divmod(-b,a)
                if rem==0 and n>0: banned.add(n)
    n=positive_candidate(c,lo)
    while n in banned:
        n+=c.H
    return None if hi is not None and n>hi else n

def matching_seed_floor(z, word, i, j, ell):
    """Necessary lower bound on a positive injective seed, None if impossible.
    Exact accumulated affine cancellation + exact shared-cylinder modulus.
    """
    if not (0 <= i < j and ell > 0 and j+ell <= len(word)):
        raise ValueError("bad positions")
    w=word[i:i+ell]
    if w!=word[j:j+ell]:
        raise ValueError("not matching blocks")
    c=list(trace(z,w))[-1]
    ss=list(affine_states(z,word[:j]))
    Ai,Bi,Di=ss[i]; Aj,Bj,Dj=ss[j]
    a=Aj*Di-Ai*Dj; b=Bj*Di-Bi*Dj; Q=c.H*Di*Dj
    if a==0: return 1 if abs(b)>=Q else None
    return max(1,ceildiv(Q-abs(b),abs(a)))

def cycle_template(z, word):
    """No seed cutoff. Return fixed seed for this exact word or neutral family.
    Neutral identity is separately excluded for catalogues by modulus growth.
    """
    if not word: raise ValueError("empty template")
    try: c=list(trace(z,word))[-1]
    except Incompatible: return {"kind":"none"}
    A,B,D=compose_affine(z,word)
    if A==D:
        return {"kind":"identity","r":c.r,"H":c.H} if B==0 else {"kind":"none"}
    n,rem=divmod(B,D-A)
    if rem or n<=0 or (n-c.r)%c.H: return {"kind":"none"}
    x=n
    for s in word:
        assert x%z["m"]==s
        x=step(z,x)
    assert x==n
    return {"kind":"seed","n":n}

def orbit_word(z,n,L):
    w=[]
    for _ in range(L):
        w.append(n%z["m"]); n=step(z,n)
    return w

def short_radix_certificate(z):
    """A nonnegative prime deficit certificate of length at most two."""
    for cap in (1,2):
        for p in prime_factors(z["m"]):
            c=prime_block_certificate(z,p,cap)
            if c is not None: return c
    raise ValueError("no two-step radix certificate")

def report():
    rows=[]
    for z in map(materialize,[*CATALOGUE,SHORTCUT]):
        counts={"prefix_checks":0,"nontrivial_radix":0,"radix_one":0,"nonzero_digits":0,"target_period":0}
        for n in (1,2,7,27,97,1000001,2**47+25):
            w=orbit_word(z,n,18)
            radices=[]
            for k,c in enumerate(trace(z,w)):
                assert (c.r,c.H)==itinerary_class(z,w[:k])
                assert c.H==peak_modulus(z,w[:k]) and c.r==n%c.H
                assert c.y+c.delta*((n-c.r)//c.H)==iterate(z,n,k)
                counts["prefix_checks"]+=1
                if k:
                    radices.append(c.radix)
                    counts["nontrivial_radix"]+=c.radix>1
                    counts["radix_one"]+=c.radix==1
                    counts["nonzero_digits"]+=c.digit>0
            assert all(a*b>1 for a,b in zip(radices,radices[1:]))
        # Verify one complete target-cycle word. All rotations follow by determinism.
        n=z["c"][0];w=orbit_word(z,n,len(z["c"]))
        assert cycle_template(z,w)=={"kind":"seed","n":n}
        counts["target_period"]=len(z["c"])
        rows.append({"id":z["id"],"name":z["name"],"modulus":z["m"],
            "unit":all(gcd(a,z["m"])==1 for a in z["a"]),
            "two_step_radix_certificate":short_radix_certificate(z),**counts})
    return {"scope":"60 reconstructed maps plus shortcut","rows":rows,
            "prefix_checks":sum(r["prefix_checks"] for r in rows),
            "nonunit_catalogue_count":sum(not r["unit"] for r in rows[:-1]),
            "radix_one_steps":sum(r["radix_one"] for r in rows),
            "max_certificate_block":max(r["two_step_radix_certificate"]["block"] for r in rows),
            "target_cycle_templates":len(rows)}

def iterate(z,n,k):
    for _ in range(k): n=step(z,n)
    return n

if __name__=="__main__":
    import json
    print(json.dumps(report(),indent=2))
