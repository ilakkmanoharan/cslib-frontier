"""Exact heterogeneous cell capacities and one-expansion cycle certification."""
from fractions import Fraction
from itertools import combinations, combinations_with_replacement
from collections import Counter
from math import gcd, lcm
from audit import CATALOGUE, materialize, step
from gfg10pr7s import SHORTCUT, certificate, growth_certificate, separation_modulus, rate_comparison
from plateau import interval_count, cell_intersection, union_count, joint
from gfg10pr7s7l import affine_states, trace, Incompatible
import json, random

def clip(c,lo,hi):
    return max(c[0],lo),min(c[1],hi),c[2]

def overlap(c,d):
    """Pair overlap: bounded progression count using joint CRT."""
    return cell_intersection([c,d])

def union_in_band(cells,lo,hi):
    return union_count([clip(c,lo,hi) for c in cells])

def bands_capacity(cells,bands):
    """Bands must be disjoint and cover all cell intervals.
    Each tuple (lo,hi,cap) supplies a necessary orbit-count bound."""
    if not bands or bands[0][0]>min(c[0] for c in cells) or bands[-1][1]<max(c[1] for c in cells):
        raise ValueError("bands must cover cells")
    if any(lo>hi or cap<0 for lo,hi,cap in bands) or any(a[1]+1!=b[0] for a,b in zip(bands,bands[1:])):
        raise ValueError("bands must be adjacent")
    return sum(min(cap,union_in_band(cells,lo,hi)) for lo,hi,cap in bands)

def hall_capacity(cells,bands=None):
    """Find exact violated subset for small witness sets.
    With bands, this is the necessary and sufficient flow cut criterion
    for existence of a distinct representative assignment obeying quotas."""
    for k in range(1,len(cells)+1):
        for ix in combinations(range(len(cells)),k):
            s=[cells[i] for i in ix]
            c=bands_capacity(s,bands) if bands else union_count(s)
            if c<k: return {"indices":ix,"required":k,"capacity":c}
    return None

def weighted_capacity(cells,weights,bands=None):
    """Layer cake of (capped) Hall capacities; equivalent to all subset tests."""
    assert len(cells)==len(weights) and all(w>=0 for w in weights)
    v=0;prev=0
    for w in sorted(set(weights)-{0}):
        active=[c for c,h in zip(cells,weights) if h>=w]
        cap=bands_capacity(active,bands) if bands else union_count(active)
        v+=(w-prev)*cap;prev=w
    return v

def cells_for(z,w,U):
    out=[]
    for i,(A,B,D) in enumerate(affine_states(z,w)):
        c,_=joint(z,w[i:])
        out.append((max(1,-(-(A+B)//D)),(A*U+B)//D,c))
    return out

def isolated_prefix(z,w,U,cs=None):
    """Sufficient singleton indices using exact current prefix slopes and
    the certified suffix cylinder modulus, without repeated factors."""
    cs=certificate(z) if cs is None else cs
    L=len(w); out=[]
    for i,(A,B,D) in enumerate(affine_states(z,w)):
        if (U-1)*A < D*separation_modulus(cs,L-i): out.append(i)
    return out

def grouped(z):
    m=z['m']; g={}
    for r,(a,b) in enumerate(zip(z['a'],z['b'])):
        c=m*b-a*r
        if a not in g:g[a]=[0,0]
        g[a][0]=min(g[a][0],c);g[a][1]=max(g[a][1],c)
    return g

def bounds_for(g,m,N):
    return {a:(Fraction(a*N+lo,m*N),Fraction(a*N+hi,m*N)) for a,(lo,hi) in g.items()}

def down_limit(m,B):
    """Every cycle with exactly one strict expansion and min>=N
    has d<=limit strict contracting steps, if no consecutive neutral steps."""
    up=max(v[1] for a,v in B.items() if a>m)
    dn=max(v[1] for a,v in B.items() if a<m)
    ze=max(Fraction(1),B.get(m,(1,1))[1])
    q=dn*ze
    if q>=1:return None
    d=0;p=up*ze
    while p*q>=1:p*=q;d+=1
    return d

def possible_histogram(m,B,dlim,cs):
    """All possible slope-count profiles for one expansion, <=dlim contractions.
    Returns first unresolved profile or None; no words enumerated."""
    ups=[a for a in B if a>m]; downs=sorted(a for a in B if a<m)
    for d in range(1,dlim+1):
        for ds in combinations_with_replacement(downs,d):
            for a in ups:
                for h in range(d+2 if m in B else 1):
                    word=(a,)+ds+(m,)*h
                    k=len(word);A=1;lo=hi=Fraction(1)
                    # Proved uniform prime deficit rules out neutral slope products.
                    for v in word:
                        A*=v
                        l,u=B[v];lo*=max(Fraction(0),l);hi*=u
                    if A==m**k and separation_modulus(cs,k)>1:
                        continue
                    if lo<=1<=hi:return list(word)
    return None

def ratio_exclusion(z):
    """Exact adaptive threshold: for min>=N, all mixed cycles with exactly
    one expanding slope ruled out, independent of period if it terminates."""
    m=z['m'];g=grouped(z);cs=certificate(z)
    assert all(z['a'][z['b'][r]%m]!=m for r,a in enumerate(z['a']) if a==m)
    N=2
    # First reach the limiting strict slope count. Equality is retained.
    lim=down_limit(m,{a:(Fraction(a,m),Fraction(a,m)) for a in g})
    assert lim is not None
    while True:
        B=bounds_for(g,m,N);d=down_limit(m,B)
        if d is not None and d<=lim and min(v[0] for v in B.values())>0:break
        N*=2
        if N>2**40:raise RuntimeError("threshold cap")
    while True:
        hit=possible_histogram(m,B,d,cs)
        if hit is None:break
        N*=2
        if N>2**40:raise RuntimeError("threshold cap")
        B=bounds_for(g,m,N);d=down_limit(m,B)
    return {"N":N,"max_contractions":d,"groups":len(g),"max_neutral":d+1 if m in g else 0}

def basin_below(z,N,step_cap=20000,seed_cap=2_000_000):
    """Exact bounded entry check for all 1<=seed<N; never count a timeout
    or repeated non-target path as success."""
    if N-1>seed_cap:return {"checked":0,"success":False,"reason":"seed-cap"}
    known=set(z['c']);max_steps=0
    for n in range(1,N):
        x=n; path=[];seen=set()
        while x not in known and x>0 and x not in seen and len(path)<step_cap:
            path.append(x);seen.add(x);x=step(z,x)
        if x not in known:return {"checked":n-1,"success":False,"witness":n,"endpoint":x}
        max_steps=max(max_steps,len(path));known.update(path)
    return {"checked":N-1,"success":True,"max_uncached_path":max_steps}

def audit():
    rng=random.Random(20261225);out=[]
    for raw in CATALOGUE+[SHORTCUT]:
        z=materialize(raw);m=z['m'];cs=certificate(z);growth=growth_certificate(z);rc=rate_comparison(cs,growth)
        cnt=0;pairchecks=0;maxpair=0;isolated=0
        for _ in range(10):
            U=rng.randrange(7,3000);n=rng.randrange(1,U+1);x=n;w=[];xs=[n]
            for j in range(15):
                w.append(x%m);x=step(z,x);xs.append(x)
            C=cells_for(z,w,U);ii=isolated_prefix(z,w,U,cs)
            for i in ii:
                assert interval_count(*C[i])==1 and xs[i]>=C[i][0] and xs[i]<=C[i][1]
            isolated+=len(ii);cnt+=len(C)
            for i,j in combinations(range(len(C)),2):
                l,h=max(C[i][0],C[j][0]),min(C[i][1],C[j][1])
                if l>h:bound=0
                else:bound=1+(h-l)//max(separation_modulus(cs,len(w)-i),separation_modulus(cs,len(w)-j))
                p=overlap(C[i],C[j]);assert p<=bound
                pairchecks+=1;maxpair=max(maxpair,p)
        r=ratio_exclusion(z);ba=basin_below(z,r['N'])
        out.append({"id":z["id"],"name":z["name"],"isolation_checks":isolated,"cell_checks":cnt,"pair_checks":pairchecks,"max_pair_overlap":maxpair,"separation":cs,"growth":growth,"rate_comparison":rc,"one_expansion_threshold":r,"basin":ba})
        print(z['id'],r,ba,flush=True,file=__import__('sys').stderr)
    return out


def image_cells(z,cells):
    """Exact image of a finite union of arithmetic progression cells.
    Split each cell by actual residue branches, merge by CRT, transport endpoints."""
    from plateau import merge
    out=[];m=z['m']
    for l,h,c in cells:
        if c is None or l>h:continue
        r,H=c
        # Only residues compatible with this input cylinder are relevant.
        g=gcd(m,H)
        for s in range(r%g,m,g):
            q=merge(c,(s,m))
            if q is None:continue
            rr,K=q
            first=l+(rr-l)%K;last=h-(h-rr)%K
            if first>last:continue
            x=step(z,first);y=step(z,last);stride=z['a'][s]*(K//m)
            assert stride>0
            out.append((x,y,(x%stride,stride)))
    # exact duplicate removal; no approximation of partially overlapping cells
    return list(dict.fromkeys(out))

def dynamic_capacity(z,cells,h,bands=None):
    for _ in range(h):cells=image_cells(z,cells)
    if not cells:return 0
    return bands_capacity(cells,bands) if bands else union_count(cells)

def ceil_rat(x):
    return -(-x.numerator//x.denominator)

def ceil_root_rat(x,q):
    assert x>=0 and q>=1
    lo=0;hi=1
    while hi**q*x.denominator<x.numerator:hi*=2
    while lo<hi:
        mid=(lo+hi)//2
        if mid**q*x.denominator>=x.numerator:hi=mid
        else:lo=mid+1
    return lo

def sparsity_constant(z,cert):
    """Explicit safe constant from the R6 ordinary analytic proof.
    Requires independently verified prior fractional-moment certificate."""
    q=cert['q'];b=cert['block_steps'];m=z['m']
    rho=Fraction(cert['moment_upper_numerator'],cert['moment_scale'])
    delta=Fraction(*cert['density_exponent']);kap=Fraction(*cert['orbit_sparsity_exponent'])
    assert 0<rho<1 and kap>0 and kap*(1+Fraction(1,q))<=delta and kap*(q+1)<=1
    alpha=max(Fraction(1),Fraction(max(z['a']),m))
    plus=max(Fraction(0),max(Fraction(m*b0-a*r,m) for r,(a,b0) in enumerate(zip(z['a'],z['b']))))
    C1=m**ceil_rat(b*delta)
    C2=ceil_root_rat(plus*alpha**(b-1),q)*b/(1-rho)
    K=ceil_rat(1+2*(C1+C2))
    return K,kap

def sparsity_cap(N,K,kap):
    assert N>=1 and K>=1 and 0<kap<1
    power=1-kap
    return min(N,K*ceil_root_rat(Fraction(N**power.numerator),power.denominator))

def sparsity_audit():
    import pathlib
    raw=json.loads(pathlib.Path(__file__).with_name('sparsity_input.json').read_text())
    out=[]
    for z0,cert in zip(CATALOGUE+[SHORTCUT],raw['rows']+[raw['shortcut']]):
        z=materialize(z0);K,kap=sparsity_constant(z,cert)
        out.append({"id":z["id"],"K":str(K),"kappa":str(kap),"bound_at_10^12":str(sparsity_cap(10**12,K,kap))})
    return out

if __name__=="__main__":
    print(json.dumps({"catalogue":audit(),"sparsity":sparsity_audit()},indent=2))
