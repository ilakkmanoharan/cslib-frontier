#!/usr/bin/env python3
"""Deterministic exact regression, not evidence of universal Collatz."""
import json
from itertools import product
from math import gcd

def step(n): return (3*n+1)//2 if n%2 else n//2

def prefix(n,k):
    bits=[]
    for _ in range(k):
        bits.append(n%2)
        n=step(n)
    return tuple(bits),n

def odd_run(n, word):
    for a in word:
        z=3*n+1
        if z%(1<<a) or (z>>a)%2!=1: return False
        n=z>>a
    return True

def affine(w):
    count=sum(w)
    C=sum(e*2**j*3**sum(w[j+1:]) for j,e in enumerate(w))
    return 2**len(w)-3**count,C

def rotations(w): return [w[j:]+w[:j] for j in range(len(w))]

def balanced(w):
    p=len(w); ww=w+w
    return all(max(sum(ww[j:j+l]) for j in range(p))-min(sum(ww[j:j+l]) for j in range(p))<=1
               for l in range(1,p+1))

out={"max_binary_length":12,"binary_patterns":0,"translation_checks":0,"interval_checks":0,
     "accelerated_valuation_patterns":0,"cyclic_words_checked":0,"primitive_balanced_words":0,
     "primitive_balanced_positive_cycles":0,"single_seed_residue_stability_checks":0}
for k in range(1,13):
    M=1<<k
    d={prefix(n,k)[0]:n for n in range(M)}
    assert len(d)==M
    out["binary_patterns"]+=M
    for b,r in d.items():
        _,y=prefix(r,k)
        for t in (1,3,17):
            w,z=prefix(r+M*t,k)
            assert w==b and z==y+3**sum(b)*t
            out["translation_checks"]+=1
        for lo in (M+3,10**6+37,10**10+101):
            n=lo+(r-lo)%M
            assert lo<=n<lo+M and prefix(n,k)[0]==b
            out["interval_checks"]+=1
    for n in (1,3,27,97,511):
        r=d[prefix(n,k)[0]]
        assert r==n%M
        out["single_seed_residue_stability_checks"]+=1
    for w in product((0,1), repeat=k):
        out["cyclic_words_checked"]+=1
        rots=rotations(w)
        if len(set(rots))!=k or not balanced(w): continue
        out["primitive_balanced_words"]+=1
        o=sum(w)
        if 0<o<k:
            assert gcd(o,k)==1
            q0=tuple((o*(j+1))//k-(o*j)//k for j in range(k))
            q1=tuple((o*(j+1)+1)//k-(o*j+1)//k for j in range(k))
            assert q0 in rots and q1 in rots
            diff=[j for j in range(k) if q0[j]!=q1[j]]
            assert len(diff)==2 and diff[1]==diff[0]+1
            a=diff[0]; b=sum(q0[a+2:])
            D,C0=affine(q0); _,C1=affine(q1)
            assert abs(C0-C1)==2**a*3**b
        D,C=affine(w)
        if D>0 and C>0 and C%D==0:
            n=C//D
            if prefix(n,k)==(w,n):
                assert k==2 and 1 in (n, step(n))
                out["primitive_balanced_positive_cycles"]+=1
for k in range(1,5):
    for word in product(range(1,5), repeat=k):
        A=sum(word); M=1<<(A+1)
        C=sum(3**(k-1-j)*2**sum(word[:j]) for j in range(k))
        r=((2**A-C)*pow(3**k,-1,M))%M
        for t in (1,1024):
            n=r+t*M
            assert n%2==1 and odd_run(n,word)
        out["accelerated_valuation_patterns"]+=1
# All-one finite cylinders are nonzero and grow without bound.
for k in range(1,25):
    assert prefix((1<<k)-1,k)[0]==(1,)*k
out["all_one_countermodel_prefixes"]=24
print(json.dumps(out, indent=2, sort_keys=True))
