#!/usr/bin/env python3
"""Exact lattice-strip and bridge-budget certificate for R-F/R-G.
No floating-point decisions, no global Collatz claim.
"""
from fractions import Fraction as F
from math import prod
from pathlib import Path
import json
from audit import CATALOGUE, materialize, step
from gfg10pr import SHORTCUT
from gfg10pr7d5er import logint, logratio, signed_bounds, corrections, S, shortcut_sieve
HERE=Path(__file__).parent

def floor_sum(n,m,a,b):
    """Sum floor((a*i+b)/m), i=0..n-1; Euclidean recursion; signed a,b."""
    assert n>=0 and m>0
    ans=0
    while True:
        qa,a=divmod(a,m); qb,b=divmod(b,m)
        ans+=(n*(n-1)//2)*qa+n*qb
        y=a*n+b
        if y<m:return ans
        n,b=divmod(y,m)
        m,a=a,m

def sum_floor(p,r,offset=F(0)):
    # Sum floor(r*i+offset), i=1..p.
    from math import lcm
    m=lcm(r.denominator,offset.denominator)
    a=r.numerator*(m//r.denominator)
    b=offset.numerator*(m//offset.denominator)
    return floor_sum(p,m,a,a+b)

def count_band(P,lo,hi,low_offset=F(0),high_offset=F(0)):
    """Count (p,o) in an exact closed rational strip, 1<=p<=P.
    Require hi*p+high_offset>=lo*p+low_offset for all p.
    """
    if P<=0:return 0
    if lo>hi and low_offset==high_offset:return 0
    assert hi+high_offset>=lo+low_offset
    assert hi*P+high_offset>=lo*P+low_offset
    return P+sum_floor(P,hi,high_offset)+sum_floor(P,-lo,-low_offset)

def first_pair(P,lo,hi,low_offset=F(0),high_offset=F(0)):
    def count(x):return count_band(x,lo,hi,low_offset,high_offset)
    if lo>hi and low_offset==high_offset:return None
    if count(P)==0:return None
    l=0;h=P
    while h-l>1:
        mid=(l+h)//2
        if count(mid):h=mid
        else:l=mid
    low=lo*h+low_offset
    high=hi*h+high_offset
    o=-((-low.numerator)//low.denominator)
    assert o<=high
    return dict(p=h,o=o,first_excluded_prefix=h-1)

def shortcut_band(A):
    """A lower bound on every cycle state, not necessarily strict."""
    l2,u2=logint(2);l3,u3=logint(3)
    # Positive gap p log 2 - o log 3 <= o/(3A).
    lo=F(l2*3*A,u3*3*A+S)
    hi=F(u2,l3)
    return lo,hi

def shortcut_count(A,P):
    lo,hi=shortcut_band(A)
    return dict(minimum_floor=A,period_cap=P,candidate_pairs=count_band(P,lo,hi),
                first=first_pair(P,lo,hi))

def run_count(A,P,R):
    """All maximal odd runs contribute <1/A each. Necessary strip.
    Intersecting with shortcut band is separate; here use wider R/A strip.
    """
    l2,u2=logint(2);l3,u3=logint(3)
    lo,hi=F(l2,u3),F(u2,l3)
    off=-F(R*S,A*u3)
    return dict(minimum_floor=A,period_cap=P,odd_run_cap=R,
                candidate_pairs=count_band(P,lo,hi,off),
                first=first_pair(P,lo,hi,off))
def two_slope_band(z,A):
    a,b=sorted(set(z['a']));m=z['m'];ds=corrections(z)
    groups=[[d for aa,d in zip(z['a'],ds) if aa==v] for v in (a,b)]
    l0,u0=signed_bounds(groups[0],[F(a,m)]*len(groups[0]),A)
    l1,u1=signed_bounds(groups[1],[F(b,m)]*len(groups[1]),A)
    blo,bhi=logratio(m,a);rlo,rhi=logratio(b,a)
    dlo=rhi+u1-u0;dhi=rlo+l1-l0
    # Necessary p*(blo-u0) <= o*dlo, o*dhi <= p*(bhi-l0).
    lo,hi=F(0),F(1)
    for L,D,is_ge in [(blo-u0,dlo,True),(bhi-l0,dhi,False)]:
        if D==0:
            if (is_ge and L>0) or (not is_ge and L<0):return F(1),F(0)
        elif (D>0)==is_ge:lo=max(lo,F(L,D))
        else:hi=min(hi,F(L,D))
    return lo,hi

def catalogue_count(z,A,P):
    lo,hi=two_slope_band(z,A)
    return dict(id=z['id'],name=z['name'],period_cap=P,minimum_floor=A,
                candidate_pairs=count_band(P,lo,hi),first=first_pair(P,lo,hi))

def bridge_audit(z):
    """Exact affine bridge relation on actual finite orbit windows.
    For each realized word from x to y, endpoints for same residues differ
    by integer spacing E=G*M. Modulus update M'=M*m/gcd(m,E).
    """
    from math import gcd
    C=corrections(z);m=z['m'];checks=0;neutral=0;pos=0;neg=0;shifts=0;odd_end=0
    for seed in [10**12+17*i+z['id'] if isinstance(z['id'],int) else 10**12+17*i for i in range(1,33)]:
        x=seed;M=1;E=1;G=F(1)
        rs=[]
        for L in range(1,17):
            r=x%m;rs.append(r);x=step(z,x);a=z['a'][r]
            t=m//gcd(m,E);M*=t;E=E*t*a//m;G*=F(a,m)
            assert G*M==E
            # Exact arithmetic translation certificate for adjacent cylinder seed.
            y=seed+M
            for rr in rs:
                assert y%m==rr;y=step(z,y)
            assert y-x==E
            assert (y-(seed+M))-(x-seed)==E-M
            shifts+=1
            checks+=1
            if G==1:neutral+=1
            elif G>1:pos+=1
            else:neg+=1
    return dict(id=z['id'],checks=checks,neutral=neutral,positive_gain=pos,negative_gain=neg,shift_checks=shifts)

def discrete_bridge_budget(B,D,spans,errors,gains):
    """Exact ordinary-proof interface. 'errors' are upper bounds for |log correction|.
    Test bad-width inequality; nonpositive gains require d<=2B*e.
    """
    assert B>0 and D>0 and len(spans)==len(errors)==len(gains)
    assert all(0<d<=D for d in spans)
    assert all(e>=0 for e in errors)
    assert all(d<=2*B*e for d,e,g in zip(spans,errors,gains) if g<=0)
    E=sum(errors,F(0))
    bad=sum(d for d,e in zip(spans,errors) if e>F(D,B))
    nonpos=sum(d for d,g in zip(spans,gains) if g<=0)
    good=[d for d,e,g in zip(spans,errors,gains) if e<=F(D,B) and g>0]
    assert bad<=B*E and nonpos<=2*B*E
    assert sum(good)>=sum(spans)-2*B*E
    assert len(good)*D>=sum(spans)-2*B*E
    return bad,nonpos,len(good)

def budget_audit():
    import random
    rng=random.Random(20261225);count=0;positive=0
    for _ in range(4096):
        B=rng.randrange(2,10000);D=rng.randrange(1,B+1)
        n=rng.randrange(1,30)
        ds=[rng.randrange(1,D+1) for _ in range(n)]
        gs=[rng.choice((-1,0,1)) for _ in ds]
        es=[(F(d,2*B) if g<=0 else F(0))+F(rng.randrange(4),4*B) for d,g in zip(ds,gs)]
        bad,nonpos,num=discrete_bridge_budget(B,D,ds,es,gs)
        positive+=num>0;count+=1
    return dict(cases=count,cases_with_good_bridges=positive)

def main():
    maps=list(map(materialize,CATALOGUE))
    A0=10_000_000_001
    internal=shortcut_count(A0,1_000_000)
    prior=json.loads((HERE/'gfg10pr7d5er_evidence.json').read_text())
    assert internal['candidate_pairs']==prior['shortcut']['unresolved_count']
    assert internal['first']['p']==prior['shortcut']['contiguous_exclusion_through']+1
    A=2**71 # Published Barina cutoff: all starting values below 2^71.
    external=[shortcut_count(A,p) for p in (10**12,10**15,10**18)]
    runs=[run_count(A,10**20,r) for r in (1,10,91,1000,1000000)]
    twos=[catalogue_count(z,10_000_001,10**12) for z in maps if len(set(z['a']))==2]
    # Reconcile initial 100k strip against previous exact count of pairs.
    old={r['id']:r for r in prior['two_slope_catalogue']}
    for z in maps:
        if len(set(z['a']))==2:
            v=catalogue_count(z,10_000_001,100000)
            assert v['candidate_pairs']==old[z['id']]['candidate_period_count_pairs']
    audit=[bridge_audit(z) for z in maps+[SHORTCUT]]
    print(json.dumps(dict(internal_shortcut=internal,external_shortcut=external,odd_run_pressure=runs,
                          two_slope_catalogue=twos,bridge_checks=audit,budget_audit=budget_audit()),indent=2))
if __name__=='__main__':main()
