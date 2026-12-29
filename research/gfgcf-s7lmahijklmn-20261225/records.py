"""Exact record-gap cylinders and finite-horizon tests; no infinite convergence inference."""
from fractions import Fraction as F
from math import gcd
from audit import CATALOGUE,materialize,step
from gfg10pr7s import SHORTCUT,certificate,separation_modulus
from gfgcf import itinerary_class,compose_affine
import json,random

def intersect_positive(lo,hi,a,b):
    """Intersect integer interval with a*x+b>0."""
    if a>0: lo=max(lo,(-b)//a+1)
    elif a<0:
        u=(b-1)//(-a);hi=u if hi is None else min(hi,u)
    elif b<=0:return None
    return None if hi is not None and hi<lo else (lo,hi)

def gap_cell(z,w):
    """Exact necessary local gap predicate: x_0 < x_k < x_j (0<j<k).
    Conditional on x_k being an infinite strict future record, this is sufficient
    for x_0 and x_k to be consecutive infinite strict future records.
    Return (least residue, modulus, inclusive lower, inclusive upper or None).
    """
    if not w: raise ValueError("nonempty word required")
    cyl=itinerary_class(z,w)
    if cyl is None:return None
    r,H=cyl
    states=[compose_affine(z,w[:j]) for j in range(len(w)+1)]
    A,B,D=states[-1]
    band=intersect_positive(1,None,A-D,B)
    if band is None:return None
    for a,b,d in states[1:-1]:
        band=intersect_positive(*band,a*D-A*d,b*D-B*d)
        if band is None:return None
    lo,hi=band
    first=lo+(r-lo)%H
    if hi is not None and first>hi:return None
    return r,H,first,hi

def contains(cell,x):
    return cell is not None and x>=cell[2] and (cell[3] is None or x<=cell[3]) and x%cell[1]==cell[0]

def states(z,n,k):
    xs=[n]
    for _ in range(k):xs.append(step(z,xs[-1]))
    return xs

def word_of(z,xs):return tuple(x%z['m'] for x in xs[:-1])

def local_gap(xs):
    return xs[0]<xs[-1] and all(x>xs[-1] for x in xs[1:-1])

def shift_cell(z,w,c):
    """Image of gap input cylinder under displacement x_k-x_0.
    Returns base displacement at its first positive feasible input, stride,
    and maximum parameter or None. Negative stride and neutral cases retained.
    """
    r,H,x,hi=c
    A,B,D=compose_affine(z,w)
    V,R=divmod((A-D)*x+B,D); assert R==0 and V>0
    S,R=divmod((A-D)*H,D); assert R==0
    return V,S,None if hi is None else (hi-x)//H

def finite_records(xs):
    v=None; out=[]
    for t in range(len(xs)-1,-1,-1):
        if v is None or xs[t]<v:out.append(t);v=xs[t]
    return list(reversed(out))

COUNTERMODEL={'id':'barrier','name':'Even-invariant countermodel','m':6,
              'a':[8,1,8,1,8,1],'b':[0,1,4,1,6,1],'c':[1]}

def audit():
    rng=random.Random(20261225)
    rows=[]
    for raw in [*CATALOGUE,SHORTCUT]:
        z=materialize(raw);cs=certificate(z);k0=min(c['block'] for c in cs);m=z['m']
        wordchecks=gapchecks=shiftchecks=groupchecks=0; maxgap=0; cert_gap=0
        for _ in range(18):
            seed=rng.randrange(1,10000) if _<9 else (1<<90)+rng.randrange(1,10000)
            xs=states(z,seed,64);seen=set();stop=len(xs)
            for ix,x in enumerate(xs):
                if x in seen:stop=ix;break
                seen.add(x)
            fs=finite_records(xs[:stop])
            for i,j in zip(fs,fs[1:]):
                w=word_of(z,xs[i:j+1]); c=gap_cell(z,w)
                assert contains(c,xs[i]) and local_gap(xs[i:j+1])
                V,S,U=shift_cell(z,w,c);q=(xs[i]-c[2])//c[1]
                assert xs[j]-xs[i]==V+S*q
                assert U is None or q<=U
                gapchecks+=1;shiftchecks+=1;maxgap=max(maxgap,j-i)
            # All sampled words, not only valid gaps; test membership against exact simulation
            for k in (1,2,3,5,8):
                u=rng.randrange(0,64-k+1);w=word_of(z,xs[u:u+k+1]); c=gap_cell(z,w)
                cyl=itinerary_class(z,w);assert cyl is not None
                start=xs[u]
                for v in (start,start+cyl[1],start+2*cyl[1],max(1,start-cyl[1]),1,27):
                    path=states(z,v,k)
                    actual=word_of(z,path)==w and local_gap(path)
                    assert contains(c,v)==actual
                    wordchecks+=1
            for i,j in zip(fs[::k0],fs[k0::k0]):
                if j-i<k0:continue
                w=word_of(z,xs[i:j+1]);A,B,D=compose_affine(z,w)
                Q=separation_modulus(cs,j-i);assert Q>1 and (D//gcd(A,D))%Q==0
                assert A!=D and xs[j]>xs[i]
                assert D*(xs[j]-xs[i])==(A-D)*xs[i]+B
                groupchecks+=1
        rows.append(dict(id=z['id'],name=z['name'],prime_block=k0,word_membership_checks=wordchecks,finite_gap_checks=gapchecks,displacement_checks=shiftchecks,group_checks=groupchecks,max_observed_finite_gap=maxgap))
    z=COUNTERMODEL
    ex=states(z,2,100)
    assert all(x%2==0 for x in ex) and all(a<b for a,b in zip(ex,ex[1:]))
    assert step(z,1)==1
    assert 8**3<6**6
    assert 3**5*3**6>4**6
    return {'scope':'60 reconstructed maps and shortcut Collatz clock','rows':rows,
            'countermodel':z,'countermodel_prime_certificate':certificate(z),
            'countermodel_first_12_states':ex[:12]}

if __name__=='__main__': print(json.dumps(audit(),indent=2))
