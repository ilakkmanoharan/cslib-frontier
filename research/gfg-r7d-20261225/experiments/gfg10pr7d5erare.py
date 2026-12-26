#!/usr/bin/env python3
"""AR-E: exact adjoining record cylinders and finite balanced-chain obstruction."""
from fractions import Fraction as F
from math import gcd,lcm
from itertools import product,combinations
from collections import Counter
import json
from audit import CATALOGUE,materialize,step
from gfg10pr import SHORTCUT
from gfg10pr7d5erfhgc import cylinder

def crt(a,m,b,n):
    g=gcd(m,n)
    if (b-a)%g:return None
    k=n//g
    t=0 if k==1 else ((b-a)//g)*pow(m//g,-1,k)%k
    p=m*k
    return ((a+m*t)%p,p)

def ceildiv(a,b): return -((-a)//b)

def clip(lo,hi,c,d):
    """Intersect integer interval with c+d*t >= 0."""
    if d>0:lo=max(lo,ceildiv(-c,d))
    elif d<0:hi=min(hi,c//(-d))
    elif c<0:return None
    return (lo,hi) if lo<=hi else None

def word_trace(z,u,w):
    xs=[u]
    for r in w:
        assert xs[-1]%z['m']==r
        xs.append(step(z,xs[-1]))
    return xs

def bridge(z,w,A,M,D):
    """Exact linear constraints for a bridge. Repetitions removed after joining.
    All states in [A,M], 1<=end-start<=D, interior>end."""
    if not w:return None
    cy=cylinder(z,w)
    if cy is None:return None
    u,m,y,e=cy
    xs=word_trace(z,u,w);ys=word_trace(z,u+m,w)
    ab=list(zip(xs,[b-a for a,b in zip(xs,ys)]))
    x,b=ab[0];y,e=ab[-1]
    I=(ceildiv(A-x,b),(M-x)//b)
    bounds=[]
    for c,d in ab:bounds.extend([(c-A,d),(M-c,-d)])
    bounds.extend([(y-x-1,e-b),(D-y+x,b-e)])
    bounds.extend((c-y-1,d-e) for c,d in ab[1:-1])
    for c,d in bounds:
        I=clip(*I,c,d)
        if I is None:return None
    return ab,I

def joint(left,right,B,C,with_points=False):
    """For two prefiltered words, exactly count injective joins with center in [B,C]."""
    if left is None or right is None:return dict(status='empty',count=0)
    u,I=left;v,J=right
    a,m=u[-1];b,n=v[0];sol=crt(a,m,b,n)
    if sol is None:return dict(status='crt',count=0)
    r,K=sol
    lo=max(B,a+m*I[0],b+n*J[0]);hi=min(C,a+m*I[1],b+n*J[1])
    t0,t1=ceildiv(lo-r,K),(hi-r)//K
    if t0>t1:return dict(status='interval',count=0)
    # All states are integer affine functions of the common cylinder parameter t.
    ul=(r-a)//m;ur=(r-b)//n
    states=[(c+d*ul,d*(K//m)) for c,d in u]
    states.extend((c+d*ur,d*(K//n)) for c,d in v[1:])
    forbidden=set()
    for (c,d),(e,f) in combinations(states,2):
        if d==f:
            if c==e:return dict(status='repeat',count=0)
        elif (e-c)%(d-f)==0:
            t=(e-c)//(d-f)
            if t0<=t<=t1:forbidden.add(t)
    count=t1-t0+1-len(forbidden)
    out=dict(status='compatible' if count else 'repeat',count=count,modulus=K,
             central_residue=r,root_exclusions=len(forbidden))
    if with_points:
        out['centers']=[r+K*t for t in range(t0,t1+1) if t not in forbidden]
    return out

def brute_pair(z,w,v,A,M,D,B,C):
    out=[]
    for x in range(A,M+1):
        s=[x]
        for r in w+v:
            if s[-1]%z['m']!=r:break
            s.append(step(z,s[-1]))
        else:
            j=len(w);y=s[j];end=s[-1]
            if (B<=y<=C and all(A<=n<=M for n in s) and len(s)==len(set(s))
                and 1<=y-x<=D and 1<=end-y<=D and all(n>y for n in s[1:j])
                and all(n>end for n in s[j+1:-1])):out.append(y)
    return sorted(out)

def census(z,depth,A,M,D,B,C):
    words=[w for k in range(1,depth+1) for w in product(range(z['m']),repeat=k)]
    compatible=[(w,b) for w in words if (b:=bridge(z,w,A,M,D)) is not None]
    stat=Counter();centers=set();hits=0;examples=[]
    for w,b in compatible:
        for v,c in compatible:
            x=joint(b,c,B,C,True);stat[x['status']]+=1
            if x['count']:
                hits+=x['count'];centers.update(x['centers'])
                if len(examples)<4:examples.append(dict(left=w,right=v,centers=x['centers']))
    return dict(depth=depth,A=A,M=M,D=D,B=B,C=C,words=len(words),individually_feasible_words=len(compatible),
                pairs=sum(stat.values()),status=dict(sorted(stat.items())),realizations=hits,distinct_centers=len(centers),examples=examples)

def record_words(cap):
    """Strict record-low positive gains, computed with integer power comparisons."""
    o=0;best=None;out=[]
    for p in range(1,cap+1):
        d=1<<p
        while 3**o<d:o+=1
        g=F(3**o,d)
        if best is None or g<best:
            best=g;out.append((p,o,g))
    return out

def balanced_word(p):
    o=0;w=[]
    for k in range(1,p+1):
        old=o
        while 3**o<1<<k:o+=1
        w.append(o-old)
    assert set(w)<= {0,1}
    return tuple(w)

def chain(p,K):
    w=balanced_word(p);A=3**sum(w);d=1<<p
    assert A>d
    o=0
    for j,e in enumerate(w,1):
        o+=e
        assert 1<<j < 3**o < 3*(1<<j)
        if j<p:assert 3**o*d>A*(1<<j)
    word=w*K
    u,m,y,E=cylinder(SHORTCUT,word);assert m==1<<len(word)
    # For exact large-x checks, select positive representative and double lift
    # until every adjacent bridge and the global injectivity checks pass.
    t=1
    while True:
        x=u+m*t;s=word_trace(SHORTCUT,x,word)
        # Per bridge, relative peak < 4, gap <= 2*(G-1)*start.
        ok=len(set(s))==len(s)
        for i in range(K):
            a=s[i*p];b=s[(i+1)*p];inside=s[i*p+1:(i+1)*p]
            ok=ok and a<b and all(c>b for c in inside) and max(s[i*p:(i+1)*p+1])<4*a
            ok=ok and (b-a)*d<=2*(A-d)*a
        if ok:break
        t*=2
    return dict(period=p,odd=sum(w),repetitions=K,excess_num=A-d,excess_den=d,
                cylinder_bits=m.bit_length()-1,start=str(x),record_end=str(s[-1]),
                peak=str(max(s)),states=len(s),lift=t,word=''.join(map(str,w)))

def audit_catalogue():
    rows=[]
    for z in list(map(materialize,CATALOGUE))+[SHORTCUT]:
        stat=Counter()
        for seed in range(1,65):
            xs=[seed]
            for _ in range(12):xs.append(step(z,xs[-1]))
            w=tuple(n%z['m'] for n in xs[:6]);v=tuple(n%z['m'] for n in xs[6:12])
            cy=cylinder(z,w);cv=cylinder(z,v)
            c=crt(cy[2],cy[3],cv[0],cv[1]);assert c and (xs[6]-c[0])%c[1]==0
            # Join the actual context when local record conditions hold; verify
            # arbitrary incompatible/colliding examples by swapping right words.
            for ww in (v,tuple(reversed(v))):
                cv=cylinder(z,ww)
                if cv is None:stat['empty_right']+=1;continue
                j=crt(cy[2],cy[3],cv[0],cv[1])
                whole=cylinder(z,w+ww)
                assert (j is None)==(whole is None)
                if j is None:stat['incompatible']+=1
                else:
                    r,period=j
                    u,m,y,e=whole
                    center=word_trace(z,u,w)[-1]
                    center2=word_trace(z,u+m,w)[-1]
                    assert center%period==r and center2-center==period
                    stat['compatible']+=1
        rows.append(dict(id=z['id'],**stat))
    return rows

def main():
    r=record_words(5000)
    # Demonstrate many finite consecutive bridges; these are NOT true infinite minima.
    selected=[next((row for row in r if row[2]-1<F(1,k)),None) for k in (10,100,1000)]
    chains=[chain(row[0],8) for row in selected if row is not None]
    rows=audit_catalogue()
    result=dict(catalogue=rows,summary=dict(Counter({k:sum(row.get(k,0) for row in rows) for k in ('compatible','incompatible','empty_right')})),
        balanced_record_gains=[dict(p=p,o=o,numerator=g.numerator,denominator=g.denominator) for p,o,g in r],chains=chains,
        shortcut=[census(SHORTCUT,8,1,5000,D,1,5000) for D in (10,100,1000,5000)],
        generalized=[census(materialize(CATALOGUE[i]),4,1,1000,150,1,1000) for i in (1,2,12)])
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
