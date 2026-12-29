#!/usr/bin/env python3
"""Exact finite-state fractional-moment upper bounds on survivor natural density.
No universal pointwise convergence inference; integer/rational arithmetic only.
"""
from collections import Counter, deque
from fractions import Fraction
from math import gcd
import argparse, json
from audit import CATALOGUE, materialize, step
from gfgcf import prime_factors, valuation, intersect


def smooth(a, primes):
    d = 1
    for p in primes:
        d *= p ** valuation(a,p)
    return d


def build(rule, cap=1500, ignore=()):
    """Exact conditional residue transitions if ignore=().
    For ignored primes, allow adversarial choice of their branch residue.
    This is a rigorous upper bound on conditional moments.
    """
    m = rule["m"]
    ps = [p for p in prime_factors(m) if p not in ignore]
    keep = smooth(m,ps)
    omit = m//keep
    states = [(1,0)]
    index = {states[0]:0}
    rows = []
    for d,s in states:
        g = gcd(d,m)
        by_action = {}
        for r in range(s%g,m,g):
            c = intersect((s,d),(r,m))
            assert c is not None
            x,l = c
            out = smooth(rule["a"][r]*(l//m),ps)
            key = (out,step(rule,x)%out)
            if key not in index:
                if len(states) >= cap:
                    return None
                index[key]=len(states)
                states.append(key)
            action = r%omit
            by_action.setdefault(action,Counter())[(index[key],rule["a"][r])] += 1
        assert len(by_action)==omit
        rows.append([dict(c) for c in by_action.values()])
    return states, rows


def root_upper(a,m,q,scale):
    """ceil(scale*(a/m)^(1/q)), exact via integer comparisons."""
    goal = a*scale**q
    lo,hi=0,scale
    while m*hi**q < goal:
        hi *= 2
    while hi-lo>1:
        x=(lo+hi)//2
        if m*x**q >= goal: hi=x
        else: lo=x
    assert m*hi**q>=goal and (hi==0 or m*(hi-1)**q<goal)
    return hi


def find_certificate(rule, rows, max_steps=48, scale=10**7):
    m=rule["m"]
    for q in [2,4,8,16,32,64]:
        w={a:root_upper(a,m,q,scale) for a in set(rule["a"])}
        # Use exact *outward rounded* fixed-point dynamic program.
        # h values represent upper bounds h/scale.
        h=[scale]*len(rows)
        for k in range(1,max_steps+1):
            nxt=[]
            for actions in rows:
                val=0
                for c in actions:
                    den=scale*sum(c.values())
                    num=sum(count*w[a]*h[v] for (v,a),count in c.items())
                    val=max(val,(num+den-1)//den)
                nxt.append(val)
            h=nxt
            bound=max(h)
            if bound<scale:
                return {"root_denominator":q,"block_steps":k,"scale":scale,
                        "upper_numerator":bound,"initial_upper_numerator":h[0]}
    return None


def report(cap=1500):
    rows=[]
    for raw in CATALOGUE:
        z=materialize(raw)
        graph=build(z,cap)
        ignored=[]
        if graph is None:
            # Only try ignoring primes with some valuation above the base.
            ignored=[p for p in prime_factors(z["m"]) if
                     max(valuation(a,p) for a in z["a"])>valuation(z["m"],p)]
            graph=build(z,cap,ignored)
        cert=find_certificate(z,graph[1]) if graph is not None else None
        rows.append({"id":z["id"],"name":z["name"],"states":len(graph[0]) if graph else None,
                     "ignored_primes":ignored,"certificate":cert})
    return {"systems":len(rows),"finite_exact_states":sum(r["states"] is not None and not r["ignored_primes"] for r in rows),
            "certified_density_decay":sum(r["certificate"] is not None for r in rows),"rows":rows}


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--cap",type=int,default=1500)
    args=parser.parse_args()
    print(json.dumps(report(args.cap),indent=2))
