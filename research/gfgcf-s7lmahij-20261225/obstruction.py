"""Exact finite certificates; no claim of arbitrary positive-integer convergence."""
from fractions import Fraction as F
from itertools import combinations_with_replacement as cwr
from math import prod
from capacity import grouped,bounds_for,basin_below,cells_for
from gfgcf import valuation
from gfg10pr7s import SHORTCUT,certificate
from audit import CATALOGUE,materialize,step
from plateau import joint, interval_count
from gfg10pr7s7l import affine_states
import json,sys

def contraction_limit(m,B,e):
    up=max(v[1] for a,v in B.items() if a>m)
    dn=max(v[1] for a,v in B.items() if a<m)
    z=max(F(1),B.get(m,(1,1))[1])
    q=dn*z
    if q>=1 or min(v[0] for v in B.values())<=0:return None
    p=(up*z)**e;d=0
    while p*q>=1:p*=q;d+=1
    return d

def possible_profile(m,B,e,dmax,cs,discarded=()):
    """Return possible cycle histogram, or None. Sound monotone pruning.
    A periodic admissible residue word has strictly positive prime deficit
    for each certified prime: repeat it arbitrarily and apply block bound.
    """
    up=sorted(a for a in B if a>m)
    down=sorted((a for a in B if a<m),key=lambda a:B[a][1],reverse=True)
    neutral=m in B
    # bounds sorted in U not necessarily in L: use suffix minimum L.
    pmin=[min(B[a][0] for a in down[j:]) for j in range(len(down))]
    primes=[c['prime'] for c in cs];vm=[valuation(m,p) for p in primes]
    v={a:[valuation(a,p) for p in primes] for a in B}
    def descend(rem,start,lo,hi,profile,k,h):
        if not rem:
            if profile not in discarded and lo<=1<=hi and all(k*ep>sum(v[a][i] for a in profile) for i,ep in enumerate(vm)):
                return profile
            return None
        if start>=len(down) or hi*B[down[start]][1]**rem<1 or lo*pmin[start]**rem>1:return None
        for j in range(start,len(down)):
            a=down[j];l,u=B[a]
            w=descend(rem-1,j,lo*l,hi*u,profile+(a,),k,h)
            if w is not None:return w
        return None
    for uu in cwr(up,e):
        l=prod(B[a][0] for a in uu);u=prod(B[a][1] for a in uu)
        for d in range(1,dmax+1):
            for h in range(e+d+1 if neutral else 1):
                nl,nu=B.get(m,(F(1),F(1)))
                w=descend(d,0,l*nl**h,u*nu**h,uu+(m,)*h,e+d+h,h)
                if w is not None:return list(w)
    return None

def cycle_threshold(z,e,max_N=2**23,max_d=120):
    m=z['m'];g=grouped(z);cs=certificate(z)
    assert all(z['a'][z['b'][r]%m]!=m for r,a in enumerate(z['a']) if a==m)
    # Restrict enumeration to threshold with finite certified count ceiling.
    limit=contraction_limit(m,{a:(F(a,m),F(a,m)) for a in g},e)
    N=2;hit=None
    while N<=max_N:
        B=bounds_for(g,m,N);d=contraction_limit(m,B,e)
        if d is not None and d<=limit and d<=max_d:
            hit=possible_profile(m,B,e,d,cs)
            if hit is None:return {'N':N,'contractions':d,'status':'threshold'}
        N*=2
    return {'status':'unresolved','last_N':N//2,'profile':hit,'limiting_ceiling':limit}

def exact_cycle_audit(e=2,seed_cap=2_000_000):
    rows=[]
    for raw in [*CATALOGUE,SHORTCUT]:
        z=materialize(raw)
        r=cycle_threshold(z,e,max_N=2**21)
        if r['status']=='threshold':
            r['basin']=basin_below(z,r['N'],seed_cap=seed_cap)
            r['excluded']=r['basin']['success']
        else:r['excluded']=False
        r.update(id=z['id'],name=z['name'],expansions=e)
        rows.append(r);print(r,flush=True,file=sys.stderr)
    return rows

def collision_seed(z,w,i,j,U):
    """Exact same-seed equality of two iterates within an observed word.
    Returns all / singleton / empty, with CRT compatibility and positive bound.
    """
    assert 0<=i<j<=len(w) and U>=1
    c,_=joint(z,w)
    if c is None:return {'kind':'empty','count':0}
    states=list(affine_states(z,w))
    A,B,D=states[i];a,b,d=states[j]
    coeff=A*d-a*D; rhs=b*D-B*d
    if coeff==0:
        k=interval_count(1,U,c) if rhs==0 else 0
        return {'kind':'all' if k else 'empty','count':k}
    if rhs%coeff:return {'kind':'empty','count':0}
    n=rhs//coeff
    return {'kind':'point','count':1,'seed':n} if 1<=n<=U and n%c[1]==c[0] else {'kind':'empty','count':0}

def projected_collision_audit():
    from itertools import combinations
    import random
    rng=random.Random(715)
    result=[]
    for raw in [*CATALOGUE,SHORTCUT]:
        z=materialize(raw);m=z['m'];count=hits=0
        for _ in range(12):
            U=120;n=rng.randrange(1,U+1);x=n;w=[]
            for t in range(10):w.append(x%m);x=step(z,x)
            seeds=[]
            for s in range(1,U+1):
                x=s;xs=[x];ww=[]
                for t in range(len(w)):ww.append(x%m);x=step(z,x);xs.append(x)
                if ww==w:seeds.append(xs)
            for i,j in combinations(range(11),2):
                r=collision_seed(z,w,i,j,U)
                b=sum(xs[i]==xs[j] for xs in seeds)
                assert r['count']==b,(raw['id'],w,i,j,r,b)
                count+=1;hits+=bool(b)
        result.append({'id':z['id'],'comparisons':count,'positive_collision_pairs':hits})
    return result

def profile_cycles(z,profile,word_cap=1_000_000):
    """Enumerate all residue words with a multiplier profile, up to rotation.
    Prune via residue overgraph; solve affine fixed point and check realized word.
    Return unresolved if the enumeration exceeds cap.
    """
    from collections import Counter
    from math import gcd
    m=z['m'];a=z['a'];b=z['b']; p=Counter(profile)
    # Anchor one occurrence of a rare slope; every cycle has such a rotation.
    groups={v:[r for r,x in enumerate(a) if x==v] for v in p}
    anchor=min(p,key=lambda v: (len(groups[v])*p[v],v))
    checked=visited=0;cycles=set();exhausted=True
    def rec(w,A,B,D):
        nonlocal checked,visited,exhausted
        if not exhausted:return
        visited+=1
        if visited>word_cap:exhausted=False;return
        if len(w)==len(profile):
            if (w[0]-b[w[-1]])%gcd(a[w[-1]],m):return
            checked+=1
            # All admissible periodic words have nonzero prime deficit,
            # so A != D for profiles admitted by the calling sieve.
            if A==D:
                if B==0:exhausted=False
                return
            if B%(D-A):return
            n=B//(D-A)
            if n<1:return
            x=n;xs=[]
            for r in w:
                if x%m!=r:return
                xs.append(x);x=step(z,x)
            if x!=n:return
            k=xs.index(min(xs));cycles.add(tuple(xs[k:]+xs[:k]))
            return
        prev=w[-1];g=gcd(a[prev],m)
        for v in p:
            if not p[v]:continue
            p[v]-=1
            for r in groups[v]:
                if (r-b[prev])%g:continue
                rec(w+[r],v*A,v*B+(m*b[r]-v*r)*D,m*D)
            p[v]+=1
    p[anchor]-=1
    for r in groups[anchor]:rec([r],a[r],m*b[r]-a[r]*r,m)
    p[anchor]+=1
    return {'exhausted':exhausted,'visited':visited,'words':checked,'cycles':sorted(cycles)}

def hybrid_threshold(z,e,N,profile_cap=100):
    m=z['m']; B=bounds_for(grouped(z),m,N);cs=certificate(z)
    d=contraction_limit(m,B,e)
    if d is None:return {'excluded':False,'reason':'no count ceiling'}
    done=set();results=[]
    while len(done)<profile_cap:
        w=possible_profile(m,B,e,d,cs,done)
        if w is None:return {'excluded_above':True,'N':N,'contractions':d,'profiles':results}
        r=profile_cycles(z,w);r['profile']=w;results.append(r)
        if not r['exhausted'] or any(min(c)>=N for c in r['cycles']):break
        done.add(tuple(w))
    return {'excluded_above':False,'N':N,'profiles':results}

def collision_cover(z,w,U,indices=None):
    from itertools import combinations
    c,_=joint(z,w);total=interval_count(1,U,c)
    if not total:return {'candidates':0,'excluded':True,'roots':[]}
    ix=list(range(len(w)+1)) if indices is None else sorted(set(indices))
    roots=set()
    for i,j in combinations(ix,2):
        r=collision_seed(z,w,i,j,U)
        if r['kind']=='all':return {'candidates':total,'excluded':True,'identity':True,'roots':[]}
        if r['kind']=='point':roots.add(r['seed'])
    return {'candidates':total,'excluded':len(roots)==total,'roots':sorted(roots)}

def band_quota(lo,hi,block,ratio):
    """Upper bound under the independently required x_(t+h)>=ratio*x_t.
    exact integer/rational computation; includes each time phase.
    """
    assert 0<lo<=hi and block>=1 and ratio>1
    n=1;p=F(lo)
    while p*ratio<=hi:p*=ratio;n+=1
    return min(hi-lo+1,block*n)

def reproduce():
    two=exact_cycle_audit(2);three=exact_cycle_audit(3);four=exact_cycle_audit(4)
    z=materialize(CATALOGUE[11]);r=hybrid_threshold(z,4,32768)
    if r.get('excluded_above'):
        r['basin']=basin_below(z,r['N']);r['excluded']=r['basin']['success']
    return {'two_expansion':two,'three_expansion':three,'four_expansion':four,
            'menger_hybrid_four':r,'joint_collision':projected_collision_audit()}

if __name__=='__main__':
    json.dump(reproduce(),sys.stdout,indent=2)
