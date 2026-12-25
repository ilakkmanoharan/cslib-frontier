#!/usr/bin/env python3
"""GFG-10P-R7: exact prime-deficit separation and finite-word pressure barriers.

No universal convergence claim; all reported bounds are exact integer certificates.
"""
from fractions import Fraction
from math import gcd, prod, lcm
from audit import CATALOGUE, materialize, step
from gfgcf import prime_factors, valuation, itinerary_class, compose_affine
import json

SHORTCUT={"id":"0-shortcut","name":"Classical Collatz (shortcut)","m":2,
          "a":[1,3],"b":[0,2],"c":[1,2]}


def prime_block_certificate(z,p,cap=64):
    """Best exact min deficit / length among 1..cap on residue overgraph.
    None means no positive uniform certificate by this method."""
    m=z["m"]
    e=valuation(m,p)
    weights=[e-valuation(a,p) for a in z["a"]]
    if min(weights)<0: return None  # conservative: omit primes with possible surplus
    if min(weights)==max(weights):
        return {"prime":p,"block":1,"deficit":weights[0]} if weights[0]>0 else None
    # Uniform edge specification for T(mq+r) mod m.
    succ=[list(range(z["b"][r]%gcd(a,m),m,gcd(a,m))) for r,a in enumerate(z["a"])]
    dp=weights[:]
    best=None
    for b in range(1,cap+1):
        d=min(dp)
        if d>0 and (best is None or d*best["block"]>best["deficit"]*b):
            best={"prime":p,"block":b,"deficit":d}
        dp=[weights[r]+min(dp[s] for s in succ[r]) for r in range(m)]
    return best


def certificate(z,cap=64):
    cs=[c for p in prime_factors(z["m"]) if (c:=prime_block_certificate(z,p,cap)) is not None]
    if not cs: raise ValueError("no positive certified separation rate")
    return cs


def growth_certificate(z,cap=64):
    """Best exact maximum block product per step in the residue overgraph.
    All maps checked here have U>1. No density/probability assumption."""
    m=z["m"]; weights=z["a"]
    if all(gcd(a,m)==1 for a in weights):
        return {"block":1,"numerator":str(max(weights)),"denominator":str(m)}
    succ=[list(range(z["b"][r]%gcd(a,m),m,gcd(a,m))) for r,a in enumerate(weights)]
    dp=weights[:];best=(1,max(weights))
    for b in range(1,cap+1):
        U=max(dp)
        # m per step cancels, compare roots by exact powers.
        if U**best[0]<best[1]**b:best=(b,U)
        dp=[weights[r]*max(dp[s] for s in succ[r]) for r in range(m)]
    b,U=best
    return {"block":b,"numerator":str(U),"denominator":str(m**b)}


def rate_comparison(cs,growth):
    """Exact common-length proof of beta > (6/5)*g (natural logs)."""
    H=lcm(growth["block"],*(c["block"] for c in cs))
    G=separation_modulus(cs,H)
    U=Fraction(int(growth["numerator"]),int(growth["denominator"]))**(H//growth["block"])
    assert U>1
    assert G**5*U.denominator**6>U.numerator**6
    return {"common_length":H,"separation":str(G),
            "growth_numerator":str(U.numerator),"growth_denominator":str(U.denominator),
            "certified_ratio_lower":"6/5"}


def separation_modulus(cs,length):
    assert length>=0
    return prod(c["prime"]**(c["deficit"]*(length//c["block"])) for c in cs)


def word(z,n,length):
    out=[]
    for _ in range(length):
        out.append(n%z["m"]);n=step(z,n)
    return out


def orbit(z,n,length):
    out=[]
    for _ in range(length):
        out.append(n);n=step(z,n)
    return out


def exact_prefix_denominator(z,w):
    a,_,d=compose_affine(z,w)
    return d//gcd(a,d)


def window_packing(z,states,length,cs=None):
    """Check the exact bound on distinct starts. The words need not all be different."""
    if not states or len(set(states))!=len(states): raise ValueError("distinct nonempty starts required")
    cs=certificate(z) if cs is None else cs
    Q=separation_modulus(cs,length)
    groups={}
    for x in states:
        w=tuple(word(z,x,length))
        groups.setdefault(w,[]).append(x)
    spread=max(states)-min(states)
    bound=len(groups)*(1+spread//Q)
    for xs in groups.values():
        assert all((x-xs[0])%Q==0 for x in xs)
    assert len(states)<=bound
    return {"starts":len(states),"distinct_words":len(groups),"spread":spread,
            "modulus":str(Q),"packing_bound":bound}


def shortcut_sparse_zero_word(blocks):
    return [symbol for j in range(blocks) for symbol in ([1]*(3**(j+1))+[0])]


def sparse_zero_certificate(blocks=5):
    """Finite exact prefix witnesses. Infinite exclusion is by run length proof."""
    w=shortcut_sparse_zero_word(blocks)
    r,H=itinerary_class(SHORTCUT,w)
    assert H==2**len(w)
    n=r if r>2 else r+H
    x=n;A=D=1
    for s in w:
        assert x%2==s
        A*=SHORTCUT["a"][s];D*=2
        x=step(SHORTCUT,x)
        assert A>=D and x>=n>2
    start=sum(3**(i+1)+1 for i in range(blocks-1))
    ell=3**blocks
    # n+1 >= 2^ell * (2/3)^start from x_start+1 >= 2^ell.
    lower=Fraction(2**(ell+start),3**start)
    return {"blocks":blocks,"length":len(w),"last_run_start":start,
            "last_run_length":ell,"word_modulus":str(H),"least_residue":str(r),
            "positive_witness":str(n),"seed_plus_one_lower_numerator":str(lower.numerator),
            "seed_plus_one_lower_denominator":str(lower.denominator)}


def report():
    rows=[]
    for raw in [*CATALOGUE,SHORTCUT]:
        z=materialize(raw)
        cs=certificate(z)
        growth=growth_certificate(z); comparison=rate_comparison(cs,growth)
        # Exact check of finite-word divisibility against affine denominator
        # and actual CRT cylinder, across six seed choices and multiple lengths.
        checks=0
        for n in (1,2,7,27,97,1000001):
            for L in (1,2,5,12,32,64):
                w=word(z,n,L)
                Q=separation_modulus(cs,L)
                r,H=itinerary_class(z,w)
                assert n%H==r and H%Q==0 and exact_prefix_denominator(z,w)%Q==0
                checks+=1
        # Distinct positive starts; their finite words can be compared
        # independently of whether the starts form a single orbit.
        pack=window_packing(z,list(range(1,129)),12,cs)
        rows.append({"id":z["id"],"name":z["name"],"m":z["m"],
            "prime_blocks":cs,"growth_block":growth,"rate_comparison":comparison,"q_64":str(separation_modulus(cs,64)),
            "finite_checks":checks,"packing_example":pack})
    return {"scope":"60 reconstructed catalogue maps plus shortcut clock",
            "block_cap":64,"rows":rows,
            "sparse_zero_prefixes":[sparse_zero_certificate(j) for j in range(1,6)]}

if __name__=="__main__":
    print(json.dumps(report(),indent=2))
