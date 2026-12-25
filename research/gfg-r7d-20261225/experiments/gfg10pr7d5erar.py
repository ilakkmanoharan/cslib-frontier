#!/usr/bin/env python3
"""AR: exact two-ended run packing and record-gap pressure certificates."""
from fractions import Fraction as F
from collections import Counter
from math import gcd,isqrt
from functools import lru_cache
import json
from audit import CATALOGUE,materialize,step
from gfg10pr import SHORTCUT
from gfg10pr7d5erfhgc import branch_c
from gfg10pr7d5er import logint,S
from gfg10pr7d5erfg import count_band,first_pair

def ceildiv(a,b):return -(-a//b)

def nonzero_multiples(lo,hi,d):
    assert lo<=hi and d>0
    return hi//d-ceildiv(lo,d)+1-int(lo<=0<=hi)

def branch_layers(z,r,B,M,R):
    """Cap on k-th run layer; use both integral endpoint coordinates."""
    if not R:return []
    m=z['m'];a=z['a'][r];c=branch_c(z,r);g=gcd(a,m)
    A,d=a//g,m//g
    if d==1:
        assert z['b'][r]%m!=r
        return [R]
    lo,hi=sorted(((a-m)*B+c,(a-m)*M+c))
    X=max(abs(lo),abs(hi))
    ans=[];u=v=1
    while True:
        u*=A;v*=d
        if max(u,v)>X:break
        cap=min(R,nonzero_multiples(lo,hi,u),nonzero_multiples(lo,hi,v))
        if cap==0:break
        ans.append(cap)
    return ans

def run_cap(z,B,M,counts):
    return sum(sum(branch_layers(z,r,B,M,R)) for r,R in counts.items())

def odd_layers(B,M,R):
    """At least k odd steps: x+1=2^k u, kth endpoint+1=3^k u."""
    ans=[];a=b=1
    while 3*b<=M+1:
        a*=2;b*=3
        n=max(0,(M+1)//b-ceildiv(B+1,a)+1)
        if not n:break
        ans.append(min(R,n))
    return ans

def even_layers(B,M,R):
    """At least k even steps: last endpoint v is odd, 2^k*v<=M."""
    ans=[];a=1
    while a*2*B<=M:
        a*=2;hi=M//a
        n=max(0,(hi+1)//2-B//2)
        if not n:break
        ans.append(min(R,n))
    return ans

def shortcut_cap(B,M,R):
    return sum(odd_layers(B,M,R)),sum(even_layers(B,M,R))

@lru_cache(None)
def gap_band(B,D,R):
    l2,u2=logint(2);l3,u3=logint(3)
    return F(l2,u3),F(u2,l3),-F(R*S,B*u3),F(D*S,B*l3)

def strip(B,D,M,R,with_first=False):
    O,V=shortcut_cap(B,M,R);P=O+V
    args=gap_band(B,D,R)
    out=dict(B=B,D=D,M=M,R=R,odd_cap=O,even_cap=V,period_cap=P,
             candidate_pairs=count_band(P,*args))
    if with_first:out['first']=first_pair(P,*args)
    return out

def frontier(B,D,M):
    # Count monotonic in R because both the duration bound and strip width grow.
    lo=0;hi=1
    while strip(B,D,M,hi)['candidate_pairs']==0:lo=hi;hi*=2
    while lo+1<hi:
        mid=(lo+hi)//2
        if strip(B,D,M,mid)['candidate_pairs']:hi=mid
        else:lo=mid
    return dict(excluded=strip(B,D,M,lo,True),first_unexcluded=strip(B,D,M,hi,True))

def runs(z,states):
    """List (residue,start,end,length), includes terminal state."""
    q=[];i=0;m=z['m']
    while i<len(states)-1:
        r=states[i]%m;j=i+1
        while j<len(states)-1 and states[j]%m==r:j+=1
        q.append((r,states[i],states[j],j-i));i=j
    return q

def audit_segment(z,states):
    assert len(states)==len(set(states)) and len(states)>1
    B,M=min(states),max(states);m=z['m'];rs=runs(z,states);counts=Counter(r for r,*_ in rs)
    assert len(states)-1<=run_cap(z,B,M,counts)
    for r,x,y,k in rs:
        a=z['a'][r];c=branch_c(z,r);g=gcd(a,m);A,d=a//g,m//g
        X=(a-m)*x+c;Y=(a-m)*y+c
        assert X and Y and d**k*Y==A**k*X
        assert X%d**k==Y%A**k==0
        if a!=m:
            h=F(c,a-m)
            assert y+h==F(a,m)**k*(x+h)
        else:
            assert k==1 and y-x==F(c,m)
    for r,R in counts.items():
        layers=branch_layers(z,r,B,M,R)
        for k in range(1,max(k for rr,x,y,k in rs if rr==r)+1):
            actual=sum(rr==r and n>=k for rr,x,y,n in rs)
            assert k<=len(layers) and actual<=layers[k-1]
    return len(rs)

def finite_record_bridges(z,states):
    """Finite suffix minima, NOT claimed to be true infinite future minima."""
    minima=[];v=None
    for i in range(len(states)-1,-1,-1):
        if v is None or states[i]<v:
            minima.append(i);v=states[i]
    minima.reverse()
    for i,j in zip(minima,minima[1:]):
        if j>i:yield states[i:j+1]

def check_shortcut_bridge(states):
    x,y=states[0],states[-1];p=len(states)-1
    if p==1 or y%2==0:return False
    assert x%2==1 and y>x and all(v>y for v in states[1:-1])
    rs=runs(SHORTCUT,states);R=sum(r==1 for r,*_ in rs)
    assert rs[0][0]==1 and rs[-1][0]==0 and len(rs)==2*R
    o=sum(n for r,a,b,n in rs if r==1)
    O,V=shortcut_cap(x,max(states),R)
    assert o<=O and p-o<=V
    # Verify arithmetic correction product, no log floating point.
    corr=F(1)
    for r,a,b,n in rs:
        if r==1:
            t=F(a+1,a)*F(b,b+1)
            assert 1<t<=1+F(1,a)
            corr*=t
    assert F(3**o,2**p)*corr==F(y,x)
    lo,hi,offlo,offhi=gap_band(x,y-x,R)
    assert lo*p+offlo<=o<=hi*p+offhi
    return True

def audit_catalogue():
    rows=[]
    for z in list(map(materialize,CATALOGUE))+[SHORTCUT]:
        segments=bridges=run_total=shortcut=0
        # Deterministic mixed-size starting values; injective prefix before repeat.
        for seed in list(range(1,33))+[10**9+17*i for i in range(1,33)]:
            states=[seed];seen={seed}
            for _ in range(96):
                y=step(z,states[-1])
                if y in seen:break
                seen.add(y);states.append(y)
            if len(states)>1:
                run_total+=audit_segment(z,states);segments+=1
            for states2 in finite_record_bridges(z,states):
                run_total+=audit_segment(z,states2);bridges+=1
                if z is SHORTCUT and check_shortcut_bridge(states2):shortcut+=1
        rows.append(dict(id=z['id'],segments=segments,finite_record_bridges=bridges,runs=run_total,shortcut_compatibility_checks=shortcut))
    return rows

def main():
    rows=audit_catalogue()
    f=[frontier(B,isqrt(B),B*B) for B in [10**6,10**12,10**18,2**71,10**30]]
    print(json.dumps(dict(catalogue=rows,totals={k:sum(r[k] for r in rows) for k in ('segments','finite_record_bridges','runs','shortcut_compatibility_checks')},frontiers=f,odd_frontiers=[frontier(B,isqrt(B),B*B) for B in [10**6+1,10**12+1,10**18+1,2**71+1,10**30+1]]),indent=2))
if __name__=='__main__':main()
