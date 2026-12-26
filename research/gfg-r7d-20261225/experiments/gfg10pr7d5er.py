#!/usr/bin/env python3
"""D5E-R exact pressure interval, finite lift transfer, and arithmetic packing audit.
The analytic Matveev and future-minimum results are proved in the paper.
"""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
from math import prod
import json,re,sys
from audit import CATALOGUE,materialize,step
from gfg10pr import SHORTCUT

S=10**48
HERE=Path(__file__).parent
def ceil(x):return -(-x.numerator//x.denominator)
def cdiv(a,b):
    assert b>0
    return -(-a//b)
def log_series(v,J=64):
    """v in [1,2]; positive atanh series with strict geometric tail."""
    assert 1<=v<=2
    u=(v-1)/(v+1); power=u; z=F(0); r=u*u
    for j in range(J):
        z+=2*power/(2*j+1)
        power*=r
    return z,z+2*power/((2*J+1)*(1-r))
@lru_cache(None)
def logint(a):
    assert a>=1
    k=a.bit_length()-1
    l2,h2=log_series(F(2))
    lo,hi=log_series(F(a,1<<k))
    lo+=k*l2; hi+=k*h2
    return (lo*S).numerator//(lo*S).denominator,ceil(hi*S)
def logratio(a,b):
    l,h=logint(a); l2,h2=logint(b)
    return l-h2,h-l2

def odd_max(t):
    l2,u2=logint(2); l3,u3=logint(3)
    lo=t*l2//u3; hi=t*u2//l3
    if lo!=hi: # exact fallback at an ambiguous rational bracket
        while pow(3,hi)>=1<<t: hi-=1
        assert hi>=lo
        return hi
    return lo

def lift_transfer(H):
    """A strictly above each o/(3*(t log2-o log3)) forces descent."""
    l2,u2=logint(2); l3,u3=logint(3)
    maximum=(1,0,0)
    checks=0
    for t in range(1,H+1):
        o=odd_max(t)
        gap=t*l2-o*u3
        assert gap>0
        threshold=o*S//(3*gap)+1
        if threshold>maximum[0]:maximum=(threshold,t,o)
        checks+=1
    A=maximum[0]
    # Direct exact product check, independent of real-log argument.
    for t in range(1,H+1):
        o=odd_max(t)
        assert 3**o*(3*A+1)**o < (1<<t)*(3*A)**o
    htxt=(HERE/'gfg10pr7d5er_thresholds.hpp').read_text()
    ts=list(map(int,re.search(r'\{([0-9,]+)\}',htxt).group(1).split(',')))
    assert len(ts)==513 and ts[0]==0
    for t in range(1,513):
        assert 3**(ts[t]-1)<(1<<t)<3**ts[t]
    return dict(horizon=H,universal_minimum_threshold=A,
                max_threshold_period=maximum[1],max_threshold_odds=maximum[2],
                exact_product_checks=checks,threshold_table_checks=512)

def shortcut_sieve(B,P):
    """Necessary pressure condition for a hypothetical cycle with min >= B+1."""
    l2,u2=logint(2); l3,u3=logint(3)
    unresolved=[]; maximum=(0,0,0); excluded=0
    for p in range(1,P+1):
        o=p*u2//l3
        if o!=p*l2//u3:o=odd_max(p)
        gap=p*l2-o*u3
        assert gap>0
        # For any smaller admissible o the gap is larger and the budget smaller.
        upper=o*S//(3*gap)
        if upper>maximum[0]:maximum=(upper,p,o)
        if upper<=B:excluded+=1
        else:unresolved.append(dict(p=p,o=o,minimum_upper=upper))
    return dict(period_cap=P,seed_cutoff=B,excluded_periods=excluded,
                contiguous_exclusion_through=(unresolved[0]['p']-1 if unresolved else P),
                unresolved_count=len(unresolved),unresolved=unresolved,
                max_minimum_upper=list(maximum))

def corrections(z):
    m=z['m']
    return [F(m*b-a*r,a) for r,(a,b) in enumerate(zip(z['a'],z['b']))]
def signed_bounds(ds,slopes,A):
    """Sharper correction bound using both input and endpoint >= A.
    log(1+d/x) = -log(1-lambda*d/y).
    """
    lows=[]; highs=[]
    for d,lam in zip(ds,slopes):
        c=lam*d
        if d>=0:
            choices=[d/A]
            if c<A: choices.append(c/(A-c))
            lows.append(F(0)); highs.append(min(choices))
        else:
            choices=[-c/A]
            if -d<A: choices.append((-d)/(A+d))
            lows.append(-min(choices)); highs.append(F(0))
    return -ceil(-min(lows)*S),ceil(max(highs)*S)
def two_slope_sieve(z,B,P):
    a,b=sorted(set(z['a'])); m=z['m']; A=B+1
    ds=corrections(z); groups=[[d for aa,d in zip(z['a'],ds) if aa==v] for v in (a,b)]
    l0,u0=signed_bounds(groups[0],[F(a,m)]*len(groups[0]),A)
    l1,u1=signed_bounds(groups[1],[F(b,m)]*len(groups[1]),A)
    blo,bhi=logratio(m,a); rlo,rhi=logratio(b,a)
    dlo=rhi+u1-u0; dhi=rlo+l1-l0
    excluded=0; first=None; pairs=0; last=None
    for p in range(1,P+1):
        lower,upper=0,p
        # p*(blo-u0) <= o*dlo and o*dhi <= p*(bhi-l0).
        L,U=p*(blo-u0),p*(bhi-l0)
        if dlo>0: lower=max(lower,cdiv(L,dlo))
        elif dlo<0: upper=min(upper,(-L)//(-dlo))
        elif L>0: upper=-1
        if dhi>0: upper=min(upper,U//dhi)
        elif dhi<0: lower=max(lower,cdiv(-U,-dhi))
        elif U<0: upper=-1
        if lower>upper:excluded+=1
        else:
            pairs+=upper-lower+1
            if first is None:first=p
            last=p
    return dict(id=z['id'],name=z['name'],period_cap=P,seed_cutoff=B,
                excluded_periods=excluded,unresolved_periods=P-excluded,
                candidate_period_count_pairs=pairs,contiguous_exclusion_through=(first-1 if first else P),
                first_unresolved_period=first,last_unresolved_period=last)

def factor(n):
    f={};p=2
    while p*p<=n:
        while n%p==0:f[p]=f.get(p,0)+1;n//=p
        p+=1
    if n>1:f[n]=1
    return f
def matveev_constant(t,hs):
    # Integer conservative upper bound for 1.4 * 30^(t+3) * t^4.5 * product(heights).
    assert t==len(hs)>0
    return 2*30**(t+3)*t**5*prod(hs)
def generators(z):
    m=z['m']; aa=sorted(set(z['a']))
    # Exponents: word length and counts of all distinct coefficients except base.
    # G=(a0/m)^L * product((a/a0)^count_a).
    ratios=[F(aa[0],m)]+[F(a,aa[0]) for a in aa[1:]]
    ratios=[r for r in ratios if r!=1]
    h=[max(r.numerator,r.denominator).bit_length() for r in ratios]
    H=matveev_constant(len(h),h)
    # Prime decomposition alternative.
    fm=factor(m); vectors=[]
    for a in aa:
        fa=factor(a); vectors.append({p:fa.get(p,0)-fm.get(p,0) for p in fa.keys()|fm.keys()})
    ps=sorted({p for v in vectors for p,e in v.items() if e})
    E=max(abs(v.get(p,0)) for p in ps for v in vectors)
    Hp=matveev_constant(len(ps),[p.bit_length() for p in ps])
    # Choose small conservative (H, E) bound; representation fixed per map.
    if Hp<H:
        return dict(id=z['id'],representation='prime exponents',generators=ps,max_exponent_per_step=E,H=Hp)
    return dict(id=z['id'],representation='coefficient ratios',
                generators=[list(r.as_integer_ratio()) for r in ratios],max_exponent_per_step=1,H=H)
def window_audit(z):
    """Exact comparisons using the best valid input/endpoint product bounds."""
    ds=corrections(z); checks=0;nup=0;ndown=0;nneutral=0;unknown=0
    for seed in [10**12+37*i for i in range(1,33)]:
        n=seed;x=n;A=n;G=F(1);rs=[]
        for t in range(1,13):
            r=x%z['m'];rs.append(r)
            G*=F(z['a'][r],z['m']);x=step(z,x);A=min(A,x)
            assert A>0
            L=U=F(1);valid=True
            for r in rs:
                d=ds[r];c=F(z['a'][r],z['m'])*d
                if d>=0:
                    lows=[F(1)]; highs=[1+d/A]
                    if c<A:highs.append(1/(1-c/A))
                else:
                    lows=[1/(1-c/A)];highs=[F(1)]
                    if -d<A:lows.append(1+d/A)
                L*=max(lows);U*=min(highs)
            lo=G*L;hi=G*U
            assert lo<=F(x,n)<=hi
            if lo>1:assert x>n;nup+=1
            elif hi<1:assert x<n;ndown+=1
            elif G==1:nneutral+=1
            else:unknown+=1
            checks+=1
    return dict(id=z['id'],window_checks=checks,strict_increase=nup,strict_decrease=ndown,
                neutral=nneutral,inconclusive=unknown)

def main():
    lift=json.loads((HERE/'gfg10pr7d5er_lift_evidence.json').read_text())
    prior=json.loads((HERE/'gfg10pr7d5e_shortcut_evidence.json').read_text())
    assert lift['unresolved_at_cap']==0 and not lift['overflow']
    h=lift['maximum_survival_horizon']+1
    tr=lift_transfer(h); assert tr['universal_minimum_threshold']<=prior['certified_prefix']+1
    assert prior['certified_prefix']==prior['bound'] and lift['excluded_by_prefix']+lift['candidates_checked']==lift['seed_bound']
    maps=list(map(materialize,CATALOGUE))
    audit=[window_audit(z) for z in maps+[SHORTCUT]]
    twos=[two_slope_sieve(z,10000000,100000) for z in maps if len(set(z['a']))==2]
    print(json.dumps(dict(transfer=tr,combined_shortcut_cutoff=lift['seed_bound'],
           previous_direct_cutoff=prior['certified_prefix'],shortcut=shortcut_sieve(lift['seed_bound'],1000000),
           two_slope_catalogue=twos,diophantine_generators=[generators(z) for z in maps+[SHORTCUT]],
           window_audit=audit),indent=2))
if __name__=='__main__':main()
