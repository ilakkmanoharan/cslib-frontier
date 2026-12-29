"""Independent exact joint-row certificates and all-period one-sided cycle confinement."""
from math import gcd, lcm
from fractions import Fraction
from itertools import product
from audit import CATALOGUE, materialize, step
from gfg10pr7s import SHORTCUT
from gfg10pr7s7l import affine_states, trace, Incompatible
import json, random

def linear_row(A,B,D):
    """Solve A*n=B (mod D); None iff no integer solution."""
    g=gcd(A,D)
    if B%g: return None
    h=D//g
    return ((B//g)*pow(A//g,-1,h)%h if h>1 else 0,h)

def merge(x,y):
    if x is None or y is None: return None
    r,H=x; s,K=y; g=gcd(H,K)
    if (s-r)%g: return None
    q=K//g
    d=((s-r)//g)*pow(H//g,-1,q)%q if q>1 else 0
    return ((r+H*d)%(H*q),H*q)

def joint(z,w,branch=True):
    """Independent simultaneous CRT with a first failed row witness."""
    c=(0,1); m=z["m"]; ss=list(affine_states(z,w))
    rows=[(A,D*r-B,D*m) for (A,B,D),r in zip(ss,w)] if branch else [(A,-B,D) for A,B,D in ss[1:]]
    for j,(A,B,D) in enumerate(rows):
        row=linear_row(A,B,D); new=merge(c,row)
        if new is None:
            return None,{"row":j,"prior":c,"linear":(A,B,D),"reduced":row}
        c=new
    return c,None

def least_positive(c):
    if c is None: return None
    r,H=c
    return r or H

def blocks(z,side):
    """For b=2 use all edges in the residue overgraph; exact gcd relation."""
    m=z["m"]; a=z["a"]; b=z["b"]
    neutral=[r for r in range(m) if a[r]==m]
    assert all(a[b[r]%m]!=m for r in neutral), "neutral-neutral edge"
    k=2 if neutral else 1
    allowed=[r for r in range(m) if (a[r]<=m if side=="down" else a[r]>=m)]
    aset=set(allowed)
    for r in allowed:
        if k==1: yield (r,)
        else:
            g=gcd(a[r],m)
            for s in range(b[r]%g,m,g):
                if s in aset: yield (r,s)

def bound(z,side):
    """Every state on every cycle confined to this slope side is <= floor(M)."""
    ans=Fraction(0); count=0; witness=None
    for w in blocks(z,side):
        A,B,D=list(affine_states(z,w))[-1]
        assert A<D if side=="down" else A>D
        v=Fraction(B,D-A) if side=="down" else Fraction(-B,A-D)
        count+=1
        if v>ans: ans=v; witness=w
    return {"bound":ans.numerator//ans.denominator,"exact":str(ans),"blocks":count,"witness":witness}

def cycles(z,side,M):
    """Exhaustively enumerate cycles in mathematically certified interval."""
    a=z["a"];m=z["m"]; seen=set(); out=[]
    for n in range(1,M+1):
        if n in seen: continue
        path=[]; pos={}; x=n
        while 1<=x<=M and x not in seen and x not in pos and (a[x%m]<=m if side=="down" else a[x%m]>=m):
            pos[x]=len(path);path.append(x);x=step(z,x)
        if x in pos:
            c=path[pos[x]:];i=c.index(min(c));out.append(c[i:]+c[:i])
        seen.update(path);seen.add(n)
    return sorted(out)

def audit():
    rng=random.Random(20261225); result=[]
    for raw in CATALOGUE+[SHORTCUT]:
        z=materialize(raw); m=z["m"]; unit=all(gcd(a,m)==1 for a in z["a"])
        different=0; rejected=0; cases=0
        for i in range(80):
            n=rng.randrange(1,10**7);x=n;w=[]
            for j in range(12):
                w.append(x%m);x=step(z,x)
            if i%2: w[rng.randrange(len(w))]=rng.randrange(m)
            c,cert=joint(z,w); ic,_=joint(z,w,False)
            try:
                t=list(trace(z,w))[-1];expected=(t.r,t.H)
            except Incompatible: expected=None
            assert c==expected,(raw["id"],w,c,expected)
            if unit: assert c==ic
            if c!=ic: different+=1
            if c is None: rejected+=1
            cases+=1
        d={"id":z["id"],"name":z["name"],"unit":unit,"cases":cases,"weaker_integrality":different,"incompatible":rejected}
        for side in ("down","up"):
            b=bound(z,side); cs=cycles(z,side,b["bound"])
            b["cycles"]=cs
            b["competing"]=[c for c in cs if set(c)!=set(z["c"])]
            d[side]=b
        result.append(d)
    return result

if __name__=="__main__":
    print(json.dumps(audit(),indent=2))

def interval_count(lo,hi,c):
    if lo>hi or c is None: return 0
    r,H=c
    return (hi-r)//H-(lo-1-r)//H

def cell_intersection(cells):
    lo=max(c[0] for c in cells);hi=min(c[1] for c in cells)
    residue=(0,1)
    for _,_,c in cells:
        residue=merge(residue,c)
    return interval_count(lo,hi,residue)

def union_count(cells):
    """Exact finite union cardinal by inclusion-exclusion (small witness sets)."""
    from itertools import combinations
    return sum((-1)**(k+1)*cell_intersection(s)
               for k in range(1,len(cells)+1) for s in combinations(cells,k))

def packing_certificate(z,w,U,indices):
    """All injective survivors of w with positive seed <= U need distinct cells.
    The suffix cylinders need not have identical words, lengths or moduli.
    """
    ss=list(affine_states(z,w)); cells=[]
    for i in indices:
        A,B,D=ss[i]
        c,_=joint(z,w[i:])
        lo=max(1,-(-(A+B)//D));hi=(A*U+B)//D
        cells.append((lo,hi,c))
    count=union_count(cells)
    return {"cells":cells,"capacity":count,"required":len(indices),
            "excluded":count<len(indices)}

