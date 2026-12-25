#!/usr/bin/env python3
"""R7-D exact two-sided cylinders and tilted adaptive moment certificates."""
import json
from collections import defaultdict
from fractions import Fraction as F
from math import gcd,lcm
from pathlib import Path
from audit import CATALOGUE,materialize,step
from gfgcf import compose_affine,itinerary_class
from gfg10_density import build,root_upper
from gfg10pr import SHORTCUT,weighted_rows,WEIGHT_SCALE,DP_SCALE
from gfg10pr7 import cert_sparsity

DEN=1000

def power_upper(c,p,scale=WEIGHT_SCALE,den=DEN):
    """Exact ceiling of scale*c^(p/den); float is only a proposal."""
    target=scale**den*c**p
    k=int(scale*c**(p/den))
    while k**den<target:k+=1
    while k>0 and (k-1)**den>=target:k-=1
    assert k**den>=target and (k-1)**den<target
    return k

def tilt_bound(z,states,acts,b,p):
    cs=[z["m"]//gcd(z["m"],d) for d,s in states]
    weights={c:power_upper(c,p) for c in set(cs)}
    h=[DP_SCALE]*len(states)
    for _ in range(b):
        h=[max((weights[c]*sum(w*h[v] for v,w in terms)+WEIGHT_SCALE*den-1)
                //(WEIGHT_SCALE*den) for den,terms in row)
           for c,row in zip(cs,acts)]
    return max(h)

def certify(z,r):
    states,rows=build(z,1500,r["ignored_primes"])
    q,b=r["q"],r["block_steps"]
    acts=weighted_rows(rows,{a:root_upper(a,z["m"],q,WEIGHT_SCALE) for a in set(z["a"])})
    lo,hi=0,DEN
    while hi-lo>1:
        mid=(hi+lo)//2
        if tilt_bound(z,states,acts,b,mid)<DP_SCALE:lo=mid
        else:hi=mid
    assert lo>0
    num=tilt_bound(z,states,acts,b,lo)
    assert num<DP_SCALE
    delta,kappa=cert_sparsity(r)
    return dict(id=z["id"],name=z["name"],q=q,block_steps=b,modulus=z["m"],
                states=len(states),ignored_primes=r["ignored_primes"],sigma=[lo,DEN],
                tilted_upper_numerator=num,moment_scale=DP_SCALE,weight_scale=WEIGHT_SCALE,
                previous_kappa=list(kappa.as_integer_ratio()))

def aligned(z,u,v):
    """Exact start and center periods; None for incompatible splice."""
    c,d=itinerary_class(z,u),itinerary_class(z,v)
    if c is None or d is None:return None
    r,M=c;s,H=d
    A,B,D=compose_affine(z,u)
    assert A*M%D==0
    E=A*M//D
    y=(A*(r or M)+B)//D
    if (y-s)%gcd(E,H):return None
    return M*(H//gcd(E,H)),lcm(E,H)

def next_cylinder(z,x,M,E):
    r=x%z["m"]
    g=gcd(E,z["m"])
    c=z["m"]//g
    return step(z,x),M*c,z["a"][r]*(E//g)

def stop(z,x,N,b):
    M=E=1;w=[];y=x
    while M<N:
        for _ in range(b):
            w.append(y%z["m"])
            y,M,E=next_cylinder(z,y,M,E)
        assert len(w)<=8192,"audit horizon exceeded"
    A,B,D=compose_affine(z,w)
    assert (A*x+B)==D*y and A*M==D*E
    assert itinerary_class(z,w)[1]==M
    assert N<=M<z["m"]**b*N
    return tuple(w),M,F(A,D),y

def audit(z,r):
    seen={};pair_checks=split_checks=distinct_pairs=0
    seeds=set(range(1,65))|{z["m"]-1,z["m"],z["m"]+1,2*z["m"]+1}
    for x in sorted(seeds):
        path=[x];word=[]
        for _ in range(12):
            word.append(path[-1]%z["m"]);path.append(step(z,path[-1]))
        for L,H in ((1,1),(2,2),(3,3),(4,2),(2,4)):
            for start in range(13-L-H):
                u=tuple(word[start:start+L]);v=tuple(word[start+L:start+L+H])
                key=(u,v)
                M,C=aligned(z,u,v)
                assert itinerary_class(z,u+v)[1]==M
                split_checks+=1
                center=path[start+L]
                if key in seen:
                    other=seen[key];gap=abs(center-other)
                    assert gap%C==0
                    pair_checks+=1
                    distinct_pairs+=gap>0
                else:seen[key]=center
    stops=0;max_steps=0
    N=128
    classes=set()
    for x in sorted(seeds):
        w,M,G,y=stop(z,x,N,r["block_steps"])
        if x<=N:
            assert w not in classes
            classes.add(w)
        stops+=1;max_steps=max(max_steps,len(w))
    return dict(split_checks=split_checks,pair_checks=pair_checks,distinct_pairs=distinct_pairs,
                adaptive_stops=stops,max_sample_stop_steps=max_steps)

def report():
    prev=json.loads(Path(__file__).with_name("gfg10pr_evidence.json").read_text())
    rows=[]
    for z,r in [(materialize(x),r) for x,r in zip(CATALOGUE,prev["rows"])]+[(SHORTCUT,prev["shortcut"])]:
        rows.append(certify(z,r)|audit(z,r))
    cat=rows[:-1]
    keys=["split_checks","pair_checks","distinct_pairs","adaptive_stops"]
    return dict(systems=len(cat),uniform_sigma=list(min(F(*r["sigma"]) for r in cat).as_integer_ratio()),
                improved_sigma_vs_kappa=sum(F(*r["sigma"])>F(*r["previous_kappa"]) for r in cat),
                totals={k:sum(r[k] for r in cat) for k in keys},rows=cat,shortcut=rows[-1])

if __name__=="__main__":
    print(json.dumps(report(),indent=2))
