#!/usr/bin/env python3
"""Exact integer regressions; finite tests do not prove Collatz."""
from itertools import product
from collections import Counter
from json import dumps

def S(n):
    return (3*n+1)//2 if n%2 else n//2

def trajectory(n,k):
    out=[n]
    for _ in range(k): out.append(S(out[-1]))
    return out

def numerator(seq):
    c=o=0
    for e in reversed(seq): c=3**o*e+2*c; o+=e
    return c

counts=Counter()
for k in range(1,11):
    for w in product((0,1),repeat=k):
        r=y=o=0
        for j,e in enumerate(w):
            ell=(y%2!=e)
            r+=2**j*ell
            y=S(y+3**o*ell)
            o+=e
            assert r<2**(j+1)
            states=trajectory(r,j+1)
            assert tuple(x%2 for x in states[:-1])==w[:j+1] and states[-1]==y
            counts["canonical_lift_steps"]+=1
        assert 2**k*y==3**o*r+numerator(w)
        counts["words"]+=1
        base=trajectory(r,k)
        slopes=[3**sum(w[:i])*2**(k-i) for i in range(k+1)]
        assert len(set(slopes))==k+1
        collisions=set()
        for i in range(k+1):
            for j in range(i+1,k+1):
                delta=slopes[i]-slopes[j]
                diff=base[j]-base[i]
                if diff%delta==0 and diff//delta>=0: collisions.add(diff//delta)
                counts["slope_pairs"]+=1
        assert len(collisions)<=k*(k+1)//2
        for t in (0,1,2,1+max(collisions,default=0)):
            seq=trajectory(r+2**k*t,k)
            assert seq==[base[i]+slopes[i]*t for i in range(k+1)]
            if t not in collisions: assert len(set(seq))==k+1
            counts["translation_runs"]+=1
        for j in range(k-1):
            if w[j:j+2]==(0,1):
                wp=w[:j]+(1,0)+w[j+2:]
                assert numerator(w)-numerator(wp)==2**j*3**sum(w[j+2:])
                counts["swaps"]+=1
        d=2**k-3**sum(w)
        if d>0 and numerator(w)%d==0 and numerator(w)>0:
            x=numerator(w)//d
            assert tuple(t%2 for t in trajectory(x,k)[:-1])==w
            assert trajectory(x,k)[-1]==x
            counts["positive_cycle_words"]+=1
for n in range(1,1001):
    r=y=o=0
    seen=set()
    x=n
    peak=n
    for j in range(300):
        if x in seen: break
        seen.add(x)
        peak=max(peak,x)
        assert peak>=j+1
        assert (x**6)*2**(6*j)<=8*n**6*3**(6*o)*(2*o+1)
        if 1 not in seen:
            assert (x**6)*2**(6*j)<=n**6*3**(6*o)*(2*o+1)
        ell=(y%2!=x%2)
        r+=2**j*ell
        y=S(y+3**o*ell)
        o+=x%2
        assert r==n%2**(j+1)
        if 2**j>n: assert ell==0
        x=S(x)
        counts["distinct_prefix_budget_checks"]+=1
print(dumps(dict(counts),sort_keys=True,indent=2))
