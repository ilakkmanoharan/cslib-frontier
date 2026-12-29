"""Exact reverse local record cells, inverse degree and simultaneous CRT.
True reverse-record interpretation requires a strict infinite-record root."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd,lcm
import json,random
from audit import CATALOGUE,materialize,step
from gfg10pr7s import SHORTCUT
from gfgcf import compose_affine,intersect
from records import gap_cell,states,local_gap,word_of

def image(z,w):
    c=gap_cell(z,w)
    if c is None:return None
    _,H,x,hi=c;A,B,D=compose_affine(z,w)
    y,r=divmod(A*x+B,D);assert r==0
    d,r=divmod(A*H,D);assert r==0 and d>0
    return dict(w=tuple(w),x=x,H=H,y=y,d=d,Q=None if hi is None else (hi-x)//H)

def inverse(c,y):
    q,r=divmod(y-c['y'],c['d'])
    if r or q<0 or c['Q'] is not None and q>c['Q']:return None
    return c['x']+c['H']*q

def joint(cs):
    r,H=0,1;lo=1;hi=None
    for c in cs:
        res=intersect((r,H),(c['y']%c['d'],c['d']))
        if res is None:return None
        r,H=res;lo=max(lo,c['y'])
        if c['Q'] is not None:
            u=c['y']+c['d']*c['Q'];hi=u if hi is None else min(hi,u)
    first=lo+(r-lo)%H
    return None if hi is not None and first>hi else (first,H,hi)

def contains(j,y):
    return j is not None and y>=j[0] and (y-j[0])%j[1]==0 and (j[2] is None or y<=j[2])

def preimages(cs,y):
    out={}
    for c in cs:
        x=inverse(c,y)
        if x is not None:
            assert x<y and x not in out
            out[x]=c['w']
    return out

def reverse_tree(cs,y,depth):
    levels=[[y]];seen={y}
    for _ in range(depth):
        level=[]
        for v in levels[-1]:
            for x in preimages(cs,v):
                if x not in seen:seen.add(x);level.append(x)
        levels.append(sorted(level))
    return levels

def audit():
    out=[];rng=random.Random(20261225)
    for raw in [*CATALOGUE,SHORTCUT]:
        z=materialize(raw);m=z['m'];K=3 if m<=8 else 2 if m<=81 else 1
        cs=[c for k in range(1,K+1) for w in product(range(m),repeat=k)
            if (c:=image(z,w)) is not None]
        one=[c for c in cs if len(c['w'])==1 and c['Q'] is None]
        mu1=sum((Fraction(1,c['d']) for c in one),Fraction(0))
        mu=sum((Fraction(1,c['d']) for c in cs if c['Q'] is None),Fraction(0))
        assert mu1<1
        zero=next(y for y in range(1,100000) if all((y-c['y'])%c['d'] for c in one))
        # Any sufficiently large value in this residue class has no upward one-step inverse.
        period=lcm(*(c['d'] for c in one))
        pairchecks=0;witness=None
        for _ in range(100):
            a,b=rng.choices(cs,k=2);j=joint([a,b])
            if j is None and witness is None:witness=[a,b]
            actual=[rng.randrange(1,2000),a['y'],b['y']]
            if j is not None:actual.extend([j[0],j[0]+j[1]])
            for y in actual:
                assert contains(j,y)==(inverse(a,y) is not None and inverse(b,y) is not None)
                pairchecks+=1
        checks=0
        for y in [2,3,7,19,53,101,199]:
            actual={}
            for x in range(1,y):
                p=states(z,x,K)
                for k in range(1,K+1):
                    if p[k]==y and local_gap(p[:k+1]):
                        assert x not in actual;actual[x]=word_of(z,p[:k+1])
            assert preimages(cs,y)==actual;checks+=1
        levels=reverse_tree(cs,199,3)
        out.append(dict(id=z['id'],name=z['name'],K=K,cells=len(cs),
           unbounded=sum(c['Q'] is None for c in cs),mu1=str(mu1),muK=str(mu),
           zero_residue=zero%period,zero_period=period,zero_threshold=max([1]+[c['y']+c['d']*c['Q']+1 for c in cs if len(c['w'])==1 and c['Q'] is not None]),
           pair_checks=pairchecks,brute_root_checks=checks,example_incompatible=witness,tree_level_sizes=list(map(len,levels))))
    return out
if __name__=='__main__':print(json.dumps(audit(),indent=2))
