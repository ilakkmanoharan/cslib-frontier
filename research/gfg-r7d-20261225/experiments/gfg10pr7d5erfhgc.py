#!/usr/bin/env python3
"""Exact run-height and cyclic cylinder certificates. No universal orbit claim."""
from fractions import Fraction as F
from math import gcd
import json
from audit import CATALOGUE, materialize, step
from gfg10pr import SHORTCUT
from gfg10pr7d5er import generators
from gfg10pr7d5erfg import run_count

def branch_c(z,r):
    return z['m']*z['b'][r]-z['a'][r]*r

def run_constants(z):
    m=z['m']
    C=2
    integer=0
    for r,a in enumerate(z['a']):
        c=branch_c(z,r)
        C=max(C,abs(a-m),abs(c),(a+abs(c)+m-1)//m+1)
        if a%m==0:
            integer+=1
            assert z['b'][r]%m!=r
    return C,C.bit_length()+1,integer

def extend(z, cyl, r):
    """All realizations x=u+M*t have endpoint y+E*t. None means empty."""
    u,M,y,E=cyl;m=z['m'];a=z['a'][r]
    g=gcd(E,m);delta=r-y
    if delta%g:return None
    v=m//g
    t=0 if v==1 else (delta//g)*pow(E//g,-1,v)%v
    yr=y+E*t
    assert yr%m==r
    return u+M*t,M*v,step(z,yr),a*(E//g)

def cylinder(z,word):
    cyl=(0,1,0,1)
    for r in word:
        cyl=extend(z,cyl,r)
        if cyl is None:return None
    return cyl

def fixed_point(cyl):
    if cyl is None:return ('empty',None)
    u,M,y,E=cyl
    if E==M:return ('neutral-family',None) if y==u else ('neutral-inconsistent',None)
    if (u-y)%(E-M):return ('nonintegral',None)
    x=u+M*((u-y)//(E-M))
    return ('positive',x) if x>0 else ('nonpositive',x)

def trace(z,x,p):
    states=[]
    for _ in range(p):
        states.append(x);x=step(z,x)
    return states,x

def audit_map(z):
    C,nu,integer=run_constants(z)
    checks=0;runchecks=0;cycles=0;fixed={}
    for seed in [1,2,3,4,5,7,27,97]+[10**12+17*i for i in range(1,33)]:
        states,end=trace(z,seed,16)
        cyl=(0,1,0,1);word=[]
        for j,x in enumerate(states):
            r=x%z['m'];word.append(r);cyl=extend(z,cyl,r)
            u,M,y,E=cyl
            assert 0<=u<M and (seed-u)%M==0
            assert step(z,x)==y+E*((seed-u)//M)
            w,last=trace(z,seed+M,j+1)
            assert [s%z['m'] for s in w]==word and last==step(z,x)+E
            status,f=fixed_point(cyl);fixed[status]=fixed.get(status,0)+1
            if status=='positive':
                k,last=trace(z,f,j+1)
                assert [s%z['m'] for s in k]==word and last==f
            elif status=='neutral-family':
                f=u+M
                k,last=trace(z,f,j+1)
                assert [s%z['m'] for s in k]==word and last==f
            checks+=1
        i=0;allstates=states+[end]
        while i<len(states):
            r=states[i]%z['m'];j=i+1
            while j<len(states) and states[j]%z['m']==r:j+=1
            x=states[i];a=z['a'][r];m=z['m'];c=branch_c(z,r)
            L=(a-m)*x+c;d=m//gcd(a,m);k=j-i
            if L:
                assert d==1 or L%(d**k)==0
                assert (1<<k)<=C*(x+1)
                assert max(C*(v+1) for v in allstates[i:j+1])<=(C*(x+1))**nu
                runchecks+=1
            i=j
    # The declared cycle has exactly compatible fixed-point data.
    word=[x%z['m'] for x in z['c']]
    v=cylinder(z,word);u,M,y,E=v
    assert (z['c'][0]-u)%M==0
    assert y+E*((z['c'][0]-u)//M)==z['c'][0]
    return dict(id=z['id'],branches=z['m'],C=C,nu=nu,integer_slope_branches=integer,
                cylinder_checks=checks,run_checks=runchecks,fixed_status=fixed,
                declared_cycle_status=fixed_point(v)[0])

def period_cap(R,H):
    # alpha < 317/200 because 3^200<2^317, and log 2>1/2.
    assert 3**200 < 2**317
    S=sum(F(317,200)**j for j in range(R))
    t=1
    while 2**t<=4*S*(4*R+H*(1+t)):t+=1
    return 2**t-1,t

def shortcut_census(depth):
    """Exhaustive exact affine numerator recurrence over every binary word."""
    totals=[];front=[(1,0,0,0)] # P,C,o,word bits
    for p in range(1,depth+1):
        nxt=[];positive=primitive=0
        for P,C,o,w in front:
            for e in (0,1):
                a=1+2*e
                A=a*P;K=a*C+e*(1<<(p-1));s=o+e;v=w|(e<<(p-1))
                if p<depth:nxt.append((A,K,s,v))
                D=(1<<p)-A
                if D>0 and K>0 and K%D==0:
                    x=K//D;word=[(v>>i)&1 for i in range(p)]
                    states,end=trace(SHORTCUT,x,p)
                    assert end==x and [x%2 for x in states]==word
                    assert set(states)=={1,2}
                    positive+=1
                    primitive+=len(set(states))==p
        totals.append(dict(period=p,words=1<<p,positive_words=positive,primitive_words=primitive))
        front=nxt
    return totals

def main():
    maps=list(map(materialize,CATALOGUE))+[SHORTCUT]
    audits=[audit_map(z) for z in maps]
    H=generators(SHORTCUT)['H']
    rows=[]
    for R in range(1,51):
        P,t=period_cap(R,H)
        rows.append(dict(**run_count(2**71,P,R),power_exponent=t))
    out=dict(H=H,external_floor=2**71,period_caps=rows,
             max_consecutive_excluded_run_cap=next(r['odd_run_cap'] for r in rows if r['candidate_pairs'])-1,
             catalogue=audits,shortcut_words=shortcut_census(19))
    print(json.dumps(out,indent=2))
if __name__=='__main__':main()
