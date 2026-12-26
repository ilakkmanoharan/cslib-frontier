#!/usr/bin/env python3
"""AR-E6: exact centered-context packing, fixed-seed complexity and swap certificates."""
from collections import defaultdict, Counter
from itertools import product
from math import gcd
import json

def step(x): return (3*x+1)//2 if x&1 else x//2

def trace(x,n):
    out=[x]
    for _ in range(n):out.append(step(out[-1]))
    return out

def affine(w):
    a,d,c=1,1,0
    for e in w:
        a*=1+2*e;c=(1+2*e)*c+e*d;d*=2
    return a,d,c

def mechanical(p,o,t):
    assert 0<=o<=p and 0<=t<p
    return tuple(((i+1)*o+t)//p-(i*o+t)//p for i in range(p))

def rot(w,i):return w[i:]+w[:i]

def cycle_balanced(w):
    p=len(w);o=sum(w);h=[0]
    for e in w:h.append(h[-1]+p*e-o)
    # all cyclic windows have floor/ceiling density iff width < p
    return max(h)-min(h)<p

def swap_middle(w,i,j):
    assert i<j and w[i]==0 and w[j]==1
    w2=w[:i]+(1,)+w[i+1:j]+(0,)+w[j+1:]
    mid=w[i+1:j];A,D,C=affine(mid)
    gap=4*C+2*D-A
    return w2,gap

def factor_threshold(x,L,N):
    """N distinct states with starts 0..N-1 cannot have <N length-L factors."""
    return (x+1)*3**(N-1) < 2**(L+N-1)

def contexts(xs,p,q,indices):
    groups=defaultdict(list)
    for i in indices:
        assert p<=i and i+q<len(xs)
        left=tuple(x%2 for x in xs[i-p:i]);right=tuple(x%2 for x in xs[i:i+q])
        groups[(left,right)].append(xs[i])
    return groups

def spacing_check(groups):
    pairs=0
    for (l,r),a in groups.items():
        M=3**sum(l)*2**len(r)
        a=sorted(a)
        for x,y in zip(a,a[1:]):
            if x!=y:
                assert (y-x)%M==0
                pairs+=1
    return pairs

def prefix_suffix_gap(u,v,x,y,z):
    """For adjoining true words with starts x,y and endpoints y,z."""
    a=0
    for e,f in zip(u,v):
        if e!=f:break
        a+=1
    b=0
    for e,f in zip(reversed(u),reversed(v)):
        if e!=f:break
        b+=e
    assert (y-x)%2**a==0 and (z-y)%3**b==0
    return a,b

def audit():
    mechanical_cases=phase_swaps=0;max_den=0;first_nonbalanced=None
    # Verify ALL phases for each reduced rational slope up to 70.
    for p in range(2,71):
        for o in range(1,p):
            if gcd(p,o)!=1:continue
            w=mechanical(p,o,0);v=mechanical(p,o,1)
            i=next(i for i in range(1,p) if i*o%p==p-1)
            assert w[i-1:i+1]==(0,1) and v[i-1:i+1]==(1,0)
            assert v==rot(w,pow(o,-1,p))
            a,d,c=affine(w);_,_,c2=affine(v)
            assert c-c2==2**(i-1)*3**sum(w[i+1:])
            for t in range(p):
                ww=mechanical(p,o,t);assert ww==rot(w,t*pow(o,-1,p)%p)
                assert cycle_balanced(ww);mechanical_cases+=1
                if d>a and affine(ww)[2]%(d-a)==0:
                    assert (p,o)==(2,1)
            phase_swaps+=1
    # Exhaustive primitive cyclic classes of length <=15; test general swap identity.
    classes=swap_classes=balanced_classes=swaps=positive_fixed=0
    by_period={}
    for p in range(2,16):
        row=Counter()
        for w in product((0,1),repeat=p):
            if not 0<sum(w)<p:continue
            rr={rot(w,i) for i in range(p)}
            if len(rr)!=p or w!=min(rr):continue
            classes+=1;row['classes']+=1
            a,d,c=affine(w);D=d-a
            bal=cycle_balanced(w)
            if bal:balanced_classes+=1;row['balanced']+=1
            # Check some general-swap rotations by scanning each pair in the
            # canonical rotation; an adjacent boundary swap can be rotated.
            hit=False
            for i in range(p):
                for j in range(i+1,p):
                    if w[i]!=0 or w[j]!=1:continue
                    v,h=swap_middle(w,i,j)
                    assert h>0
                    delta=c-affine(v)[2]
                    assert delta==2**i*3**sum(w[j+1:])*h
                    swaps+=1
                    if v in rr:
                        hit=True
                        if D>0 and c%D==0:assert h%D==0
            if hit:swap_classes+=1;row['swap_rotation']+=1
            if D>0 and c%D==0:
                positive_fixed+=1;assert (p,sum(w))==(2,1)
            if not bal and not hit and first_nonbalanced is None:first_nonbalanced=''.join(map(str,w))
        by_period[str(p)]=dict(row)
    prefix_tests=spacing_tests=threshold_tests=trajectory_count=0
    for seed in range(1,4097):
        xs=trace(seed,128);trajectory_count+=1
        # Truncate before first collision: no claim that finite minima are true future minima.
        seen=set();k=0
        for x in xs:
            if x in seen:break
            seen.add(x);k+=1
        xs=xs[:k]
        for p,q in [(2,3),(4,4),(8,8),(12,6)]:
            if len(xs)>p+q:
                groups=contexts(xs,p,q,range(p,len(xs)-q))
                spacing_tests+=spacing_check(groups)
        for L in [8,12,20,32]:
            N=min(len(xs)-L,L+2)
            if N>=2 and factor_threshold(seed,L,N):
                words={tuple(x%2 for x in xs[i:i+L]) for i in range(N)}
                assert len(words)==N
                threshold_tests+=1
        rec=[];best=None
        for i in range(len(xs)-1,-1,-1):
            if best is None or xs[i]<best:rec.append(i);best=xs[i]
        rec.reverse()
        for i,j,k in zip(rec,rec[1:],rec[2:]):
            prefix_suffix_gap(tuple(x%2 for x in xs[i:j]),tuple(x%2 for x in xs[j:k]),xs[i],xs[j],xs[k]);prefix_tests+=1
    return dict(mechanical_phase_cases=mechanical_cases,reduced_slopes=phase_swaps,primitive_classes=classes,
                cyclic_balanced_classes=balanced_classes,canonical_swap_rotation_classes=swap_classes,swap_identities=swaps,
                positive_integral_primitive_classes=positive_fixed,first_canonical_no_swap_unbalanced=first_nonbalanced,
                classes_by_period=by_period,trajectory_count=trajectory_count,centered_spacing_checks=spacing_tests,
                adjacent_bridge_checks=prefix_tests,fixed_seed_factor_threshold_checks=threshold_tests,
                limitations="Finite checks only. No unrestricted divergent-orbit or cycle exclusion.")
if __name__=='__main__':print(json.dumps(audit(),indent=2,sort_keys=True))
