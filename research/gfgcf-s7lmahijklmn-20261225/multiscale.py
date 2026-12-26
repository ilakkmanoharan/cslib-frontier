"""Exact last-exit progression covers and path-cell composition.
Finite tests do NOT decide infinite survivor membership."""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import gcd, lcm
import json, random
from audit import CATALOGUE,materialize,step
from gfg10pr7s import SHORTCUT
from gfgcf import intersect
from reverse_cells import image,inverse,joint,contains
from records import states,word_of,local_gap

def first_at_least(r,H,lo): return lo+(r-lo)%H

def progression_intersection(a,h,Q,b,k,S):
    """Both progression parameters start at zero; None cap means infinite."""
    ih=intersect((a%h,h),(b%k,k))
    if ih is None: return None
    r,H=ih; v=first_at_least(r,H,max(a,b))
    bounds=[u for u in (None if Q is None else a+h*Q,
                         None if S is None else b+k*S) if u is not None]
    cap=None if not bounds else (min(bounds)-v)//H
    return None if cap is not None and cap<0 else (v,H,cap)

def compose(c1,c2):
    """Compose exact consecutive local-gap cylinders at their shared state.
    An actual strict-survivor terminal turns both into genuine reverse edges."""
    meet=progression_intersection(c1['y'],c1['d'],c1['Q'],
                                  c2['x'],c2['H'],c2['Q'])
    if meet is None:return None
    v,M,Q=meet
    q=(v-c1['y'])//c1['d'];p=(v-c2['x'])//c2['H']
    return dict(x=c1['x']+c1['H']*q,H=c1['H']*(M//c1['d']),
                y=c2['y']+c2['d']*p,d=c2['d']*(M//c2['H']),Q=Q,
                mid=v,mid_stride=M,w=c1['w']+c2['w'])

def input_parameter(c,x):
    q,r=divmod(x-c['x'],c['H'])
    return q if r==0 and q>=0 and (c['Q'] is None or q<=c['Q']) else None

def last_exit(z,X,L=256):
    """Q_L(X) = {x in [1,X]: first L iterates all > X}.
    Exact disjoint progressions, arbitrary precision. X must contain target cycle.
    Returns first horizon with an empty family, or unresolved at cap.
    Nodes carry source progression x+h*q and current iterate y+d*q.
    """
    assert X>=max(z['c']) and L>=1
    m=z['m'];nodes=[(1,1,1,1,X)];counts=[]; splits=0; peak=1
    for t in range(1,L+1):
        nxt=[]
        for x,h,y,d,N in nodes:
            p=m//gcd(d,m)
            for j in range(min(N,p)):
                n=1+(N-1-j)//p; xx=x+h*j; yy=y+d*j
                r=yy%m; a=z['a'][r]; Y=step(z,yy)
                if n==1:D=0;H=0
                else:D=a*(d*p//m);H=h*p
                lo=0 if Y>X else (n if D==0 else (X-Y)//D+1)
                splits+=1
                if lo<n:nxt.append((xx+H*lo,H,Y+D*lo,D,n-lo))
        nodes=nxt;peak=max(peak,len(nodes));counts.append(sum(v[-1] for v in nodes))
        if not nodes:return dict(X=X,L=t,empty=True,counts=counts,splits=splits,peak=peak)
    return dict(X=X,L=L,empty=False,counts=counts,splits=splits,peak=peak,
                remaining=counts[-1],progressions=nodes[:10])

def brute_counts(z,X,L):
    orbit=[(n,n) for n in range(1,X+1)];out=[]
    for _ in range(L):
        orbit=[(n,step(z,y)) for n,y in orbit]
        orbit=[(n,y) for n,y in orbit if y>X]
        out.append(len(orbit))
    return out

def audit():
    rng=random.Random(20261226);out=[]
    for raw in [*CATALOGUE,SHORTCUT]:
        z=materialize(raw);m=z['m'];K=2 if m<=8 else 1
        cs=[c for k in range(1,K+1) for w in product(range(m),repeat=k)
            if (c:=image(z,w)) is not None]
        # Complete pair enumeration on small clocks; bounded deterministic sample otherwise.
        pairs=list(product(cs,repeat=2)) if len(cs)<=80 else [tuple(rng.choices(cs,k=2)) for _ in range(250)]
        compatible=checks=0; examples=[]
        for a,b in pairs:
            c=compose(a,b);compatible+=c is not None
            xs=[a['x'],b['x'],rng.randrange(1,1000)]
            if c is not None:
                xs.extend(c['x']+i*c['H'] for i in range(3) if c['Q'] is None or i<=c['Q'])
                if len(examples)<2:examples.append(c)
            for x in xs:
                q=input_parameter(a,x)
                mid=None if q is None else a['y']+q*a['d']
                p=None if mid is None else input_parameter(b,mid)
                k=None if c is None else input_parameter(c,x)
                assert (p is not None)==(k is not None)
                if k is not None:
                    assert c['mid']+k*c['mid_stride']==mid
                    assert c['y']+k*c['d']==b['y']+p*b['d']
                    traj=states(z,x,len(a['w'])+len(b['w']))
                    assert traj[-1]==c['y']+k*c['d']
                    assert local_gap(traj[:len(a['w'])+1]) and local_gap(traj[len(a['w']):])
                checks+=1
        # Exact finite last-exit tests; horizon is a cap, not a convergence claim.
        small=max(32,max(z['c'])); b=last_exit(z,small,32)
        brute=brute_counts(z,small,b['L']);assert brute==b['counts']
        levels=sorted(set(max(max(z['c']),X) for X in (256,1024,4096,16384)))
        barriers=[last_exit(z,X,512) for X in levels]
        out.append(dict(id=z['id'],name=z['name'],K=K,cells=len(cs),pairs=len(pairs),
                         compatible=compatible,membership_checks=checks,composition_examples=examples,
                         independent_brute_check=b,barriers=barriers))
        print(z['id'],len(pairs),[(q['X'],q['L'],q['empty']) for q in barriers],flush=True,file=__import__('sys').stderr)
    return out
if __name__=='__main__':print(json.dumps(audit(),indent=2))
