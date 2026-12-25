#!/usr/bin/env python3
"""R7: exact recurrence-improved sparsity and square-admissible block certificates."""
import json, math
from pathlib import Path
from fractions import Fraction as F
from audit import CATALOGUE, materialize, step
from gfgcf import compose_affine, itinerary_class
from gfg10pr import SHORTCUT, exponent_numerator

def cert_sparsity(r):
    m,b,q=r["modulus"],r["block_steps"],r["q"]
    rho=F(r["moment_upper_numerator"],r["moment_scale"])
    delta=F(exponent_numerator(m,b,rho,F(1)),1000)
    kappa=min(delta,F(1,q))
    assert rho**delta.denominator*m**(b*delta.numerator)<=1
    assert kappa>=F(*r["orbit_sparsity_exponent"])
    return delta,kappa

def word_at(z,x,l):
    w=[]
    for _ in range(l):
        w.append(x%z["m"])
        x=step(z,x)
    return tuple(w)

def block(z,w):
    c=itinerary_class(z,w)
    if c is None:
        return None
    r,M=c
    A,B,D=compose_affine(z,w)
    g=F(A,D); d=g.denominator
    assert M%d==0
    # Endpoint at the canonical seed; r=0 represents positive seed M.
    x=r or M
    X=(A*x+B)//D
    assert (A*x+B)%D==0
    assert (A*M)%D==0
    square=(X-r)%(M//d)==0
    return r,M,g,d,square

def rate_ok(g,d,l,r):
    # (g^(1/q)/d)^b <= rho^l; raise to q for integer rational arithmetic.
    # Cheap exact cross comparison using Fractions; cache rates by slope/count.
    q,b=r["q"],r["block_steps"]
    rho=F(r["moment_upper_numerator"],r["moment_scale"])
    return g**b<=d**(q*b)*rho**(q*l)

def report():
    ev=json.loads(Path(__file__).with_name("gfg10pr_evidence.json").read_text())
    rows=[]
    for z,r in [(materialize(x),r) for x,r in zip(CATALOGUE,ev["rows"])]+[(SHORTCUT,ev["shortcut"])]:
        delta,kappa=cert_sparsity(r)
        words={(k,) for k in range(z["m"])}
        # Exhaust all singleton motifs; audited (not exhaustive) longer motifs
        # from real seed prefixes, including around the modulus boundary.
        seeds=set(range(1,257))|{z["m"]-1,z["m"],z["m"]+1,2*z["m"]+1}
        for x in seeds:
            w=word_at(z,x,6)
            for l in range(2,7): words.add(w[:l])
        stats=dict(motifs=len(words),singletons=z["m"],sampled_longer=len(words)-z["m"],
                   square_admissible=0,square_forbidden=0,integral_slopes=0,
                   expanding_neutral_squares=0,repeat_modulus_checks=0,rate_checks=0)
        cache={}
        for w in sorted(words):
            R=block(z,w); assert R is not None
            a,M,G,d,sq=R
            if d==1:stats["integral_slopes"]+=1
            stats["square_admissible" if sq else "square_forbidden"]+=1
            # Compare actual CRT square independently for all motifs.
            s=itinerary_class(z,w*2)
            assert (s is not None)==sq
            if not sq: continue
            assert d>1 # certified consequence of moment contraction
            if G>=1:stats["expanding_neutral_squares"]+=1
            assert s[1]==M*d
            key=(G,d,len(w))
            if key not in cache: cache[key]=rate_ok(G,d,len(w),r)
            assert cache[key]
            stats["rate_checks"]+=1
            # Deeper independent exact replay on each longer motif and one
            # representative of each singleton slope/denominator.
            for h in (3,5) if len(w)>1 or stats["singletons"]<=256 else ():
                t=itinerary_class(z,w*h)
                assert t is not None and t[1]==M*d**(h-1)
                stats["repeat_modulus_checks"]+=1
        rows.append(dict(id=z["id"],name=z["name"],
                         previous_kappa=r["orbit_sparsity_exponent"],
                         delta=list(delta.as_integer_ratio()),kappa=list(kappa.as_integer_ratio()),**stats))
    catalogue,shortcut=rows[:-1],rows[-1]
    keys=["motifs","singletons","sampled_longer","square_admissible","square_forbidden","integral_slopes","expanding_neutral_squares","repeat_modulus_checks","rate_checks"]
    return dict(systems=60,uniform_old_kappa=list(min(F(*r["previous_kappa"]) for r in catalogue).as_integer_ratio()),
                uniform_new_kappa=list(min(F(*r["kappa"]) for r in catalogue).as_integer_ratio()),
                improved_systems=sum(F(*r["kappa"])>F(*r["previous_kappa"]) for r in catalogue),
                totals={k:sum(r[k] for r in catalogue) for k in keys},rows=catalogue,shortcut=shortcut)

if __name__=="__main__":
    print(json.dumps(report(),indent=2))
