#!/usr/bin/env python3
"""Generalized functional graph convergence certificates (exact integer/rational arithmetic)."""
from collections import deque
from fractions import Fraction
from math import gcd
import argparse
import json
from audit import CATALOGUE, materialize, step


def prime_factors(n):
    out = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out


def valuation(a, p):
    assert a > 0 and p > 1
    v = 0
    while a % p == 0:
        a //= p
        v += 1
    return v


def successor_congruence(rule, r, modulus):
    """Exact existential edge r -> s iff s == residue mod divisor."""
    m = rule["m"]
    if modulus % m or not 0 <= r < modulus or modulus <= 0:
        raise ValueError("positive multiple of branch modulus and valid residue required")
    a = rule["a"][r % m]
    d = gcd(a * (modulus // m), modulus)
    return d, step(rule, r) % d


def residue_graph(rule, modulus, max_edges=1_000_000):
    specs = [successor_congruence(rule, r, modulus) for r in range(modulus)]
    if sum(modulus // d for d, _ in specs) > max_edges:
        raise ValueError("dense graph: use compressed successor congruences")
    return [list(range(s, modulus, d)) for d, s in specs]


def sccs(graph):
    """Iterative Kosaraju; graph vertices are 0..len(graph)-1."""
    n = len(graph)
    reverse = [[] for _ in graph]
    for u, edges in enumerate(graph):
        for v in edges:
            reverse[v].append(u)
    seen = set()
    finish = []
    for start in range(n):
        if start in seen:
            continue
        seen.add(start)
        stack = [(start, iter(graph[start]))]
        while stack:
            u, edges = stack[-1]
            v = next(edges, None)
            if v is None:
                finish.append(u)
                stack.pop()
            elif v not in seen:
                seen.add(v)
                stack.append((v, iter(graph[v])))
    seen.clear()
    out = []
    for start in reversed(finish):
        if start in seen:
            continue
        stack = [start]
        seen.add(start)
        component = []
        while stack:
            u = stack.pop()
            component.append(u)
            for v in reverse[u]:
                if v not in seen:
                    seen.add(v)
                    stack.append(v)
        out.append(sorted(component))
    return out


def condensation(graph):
    components = sccs(graph)
    owner = {v: i for i, c in enumerate(components) for v in c}
    edges = sorted({(owner[u], owner[v]) for u, ns in enumerate(graph)
                    for v in ns if owner[u] != owner[v]})
    return components, edges


def weighted_certificate(graph, slopes, rho):
    """Return positive rational h satisfying slope(u)*h[u] <= rho*h[v].
    None means no such potential for this chosen rho, not nonconvergence.
    """
    rho = Fraction(rho)
    slopes = list(map(Fraction, slopes))
    if not 0 < rho < 1 or len(slopes) != len(graph) or min(slopes, default=1) <= 0:
        raise ValueError("positive slopes and 0 < rho < 1 required")
    h = [Fraction(1) for _ in graph]
    for _ in range(len(graph)):
        new = h.copy()
        for u, ns in enumerate(graph):
            for v in ns:
                new[v] = max(new[v], h[u] * slopes[u] / rho)
        if new == h:
            return h
        h = new
    return None if any(h[u]*slopes[u] > rho*h[v]
                       for u, ns in enumerate(graph) for v in ns) else h


def compose_affine(rule, word):
    """T^len(n)=(A*n+B)/D on the exact specified residue word."""
    m = rule["m"]
    A, B, D = 1, 0, 1
    for r in word:
        if not 0 <= r < m:
            raise ValueError("invalid residue")
        a, b = rule["a"][r], rule["b"][r]
        A, B, D = a*A, a*B+(m*b-a*r)*D, m*D
    return A, B, D


def affine_congruence(a, b, m):
    """Solve a*x == b (mod m): (least residue, modulus) or None."""
    g = gcd(a, m)
    if b % g:
        return None
    d = m // g
    return ((b//g)*pow(a//g, -1, d) % d if d > 1 else 0, d)


def intersect(c1, c2):
    if c1 is None or c2 is None:
        return None
    r, h = c1
    s, k = c2
    t = affine_congruence(h, s-r, k)
    if t is None:
        return None
    q, d = t
    return (r+h*q) % (h*d), h*d


def itinerary_class(rule, word):
    """All positive seeds realizing a finite word form one exact congruence
    cylinder or the empty set, assuming the map preserves positivity."""
    m = rule["m"]
    A, B, D = 1, 0, 1
    c = (0, 1)
    for r in word:
        if not 0 <= r < m:
            raise ValueError("invalid residue")
        c = intersect(c, affine_congruence(A, D*r-B, D*m))
        if c is None:
            return None
        a, b = rule["a"][r], rule["b"][r]
        A, B, D = a*A, a*B+(m*b-a*r)*D, m*D
    return c


def periodic_candidate(rule, word):
    """Exact fixed-point candidate for a block with A != D; None if invalid.
    A == D requires separate translation analysis."""
    A, B, D = compose_affine(rule, word)
    if D == A:
        raise ValueError("neutral block: analyze translation separately")
    n, rem = divmod(B, D-A)
    if rem or n <= 0:
        return None
    x = n
    for r in word:
        if x % rule["m"] != r:
            return None
        x = step(rule, x)
    return n if x == n else None


def predecessors(rule, y):
    m = rule["m"]
    for r, (a, b) in enumerate(zip(rule["a"], rule["b"])):
        q, rem = divmod(y-b, a)
        x = m*q+r
        if rem == 0 and q >= 0 and x > 0:
            yield x


def reverse_layers(rule, depth, max_nodes=100_000):
    """Exact reverse distance balls, abort rather than silently truncate."""
    seen = set(rule["c"])
    level = sorted(seen)
    yield level
    for _ in range(depth):
        new = set()
        for x in level:
            for y in predecessors(rule, x):
                if y not in seen:
                    new.add(y)
                    if len(seen) + len(new) > max_nodes:
                        raise ValueError("reverse-reachability node budget exceeded")
        level = sorted(new)
        seen.update(level)
        yield level


def periodic_rigidity_certificate(rule):
    """Find prime p for which v_p(a_r)<=v_p(m) for all r.
    For integer block slope, every symbol must have equality. With all
    equality slopes <=1, the only integer slope is 1, requiring all neutral.
    Neutral cycles are rejected. Alternatively equality transitions may be
    acyclic even when one slope expands (ordinary Collatz).
    """
    m = rule["m"]
    a = rule["a"]
    for p in prime_factors(m):
        v = valuation(m, p)
        values = [valuation(x, p) for x in a]
        if max(values) > v:
            continue
        equal = [r for r, w in enumerate(values) if w == v]
        if all(a[r] <= m for r in equal):
            check = [r for r in equal if a[r] == m]
            method = "no-neutral-cycle"
        else:
            check = equal
            method = "no-equality-cycle"
        allowed = set(check)
        ix = {r: i for i, r in enumerate(check)}
        g = []
        for r in check:
            d, s = successor_congruence(rule, r, m)
            g.append([ix[t] for t in allowed if t % d == s])
        if any(len(c) > 1 or c[0] in g[c[0]] for c in sccs(g)):
            continue
        return {"prime": p, "valuation": v, "equal_residues": equal,
                "method": method, "acyclic_residues": check}
    return None


def deficit_certificate(rule, rigidity):
    """Prefer a uniform block deficit certificate; fall back to finite trap."""
    m = rule["m"]
    for p in prime_factors(m):
        e=valuation(m,p)
        vals=[valuation(a,p) for a in rule["a"]]
        if max(vals)>e:
            continue
        E=[r for r,v in enumerate(vals) if v==e]
        g = [[j for j,t in enumerate(E) if
              (t-step(rule,r)) % gcd(rule["a"][r],m) == 0] for r in E]
        if not any(len(c)>1 or c[0] in g[c[0]] for c in sccs(g)):
            return {"method": "acyclic-equality-graph", "prime":p,
                    "valuation":e, "equal_residues":E, "block_length":len(E)+1}
    if rigidity is None:
        return None
    E = rigidity["equal_residues"]
    if not E or any(rule["a"][r]>=m for r in E):
        return None
    lam = max(Fraction(rule["a"][r],m) for r in E)
    offset = max(abs(Fraction(rule["b"][r])-Fraction(rule["a"][r]*r,m)) for r in E)
    b = 1 + offset/(1-lam)
    bound = -(-b.numerator // b.denominator)
    if any(all(x%m in E for x in c) for c in bounded_cycles(rule,bound)):
        return None
    return {"method": "strict-equality-contraction", "prime":rigidity["prime"],
            "valuation":rigidity["valuation"], "equal_residues":E,
            "lambda":str(lam), "offset":str(offset), "trapping_bound":bound}

def bounded_cycles(rule, bound):
    """Exact SCC cycle census in induced graph on 1..bound.
    Exit edges are not closed artificially. Only cycles entirely inside
    this interval can be excluded."""
    done = bytearray(bound+1)
    cycles = []
    for start in range(1, bound+1):
        if done[start]:
            continue
        path, pos = [], {}
        x = start
        while 1 <= x <= bound and not done[x] and x not in pos:
            pos[x] = len(path)
            path.append(x)
            x = step(rule, x)
        if x in pos:
            c = path[pos[x]:]
            j = c.index(min(c))
            cycles.append(c[j:]+c[:j])
        for y in path:
            done[y] = 1
    return sorted(cycles)


def catalogue_report(bound=100_000):
    rows = []
    for raw in CATALOGUE:
        z = materialize(raw)
        m, a, c = z["m"], z["a"], z["c"]
        assert m >= 2 and min(a) > 0 and z["b"][0] >= 0 and min(z["b"][1:]) > 0
        assert min(c) > 0 and len(set(c)) == len(c)
        assert all(step(z, x) == c[(i+1)%len(c)] for i, x in enumerate(c))
        cert = periodic_rigidity_certificate(z)
        self_loop = next((r for r in range(m) if a[r] >= m and
                          (r-step(z, r)) % gcd(a[r], m) == 0), None)
        # A closed walk in residue graph need not lift as a repeated concrete orbit.
        noncontracting = None if self_loop is None else {
            "residue": self_loop, "slope_numerator": a[self_loop],
            "slope_denominator": m}
        if all(gcd(x, m) == 1 for x in a):
            scc_count = 1  # complete graph; avoid quadratic materialization
            method = "complete-coprime"
        else:
            scc_count = len(sccs(residue_graph(z, m)))
            method = "explicit-scc"
        obstructing_cycle = None if self_loop is None else [self_loop]
        if obstructing_cycle is None:
            # Only ordinary Collatz needs a two-edge witness in this catalogue.
            graph = residue_graph(z, m)
            obstructing_cycle = next(([r,s] for r, ns in enumerate(graph)
                for s in ns if r in graph[s] and a[r]*a[s] >= m*m), None)
        cs = bounded_cycles(z, bound)
        extra = [x for x in cs if set(x) != set(c)]
        rows.append({"id": z["id"], "name": z["name"], "modulus": m,
                     "period": len(c), "rigidity": cert,
                     "deficit": deficit_certificate(z,cert),
                     "residue_noncontracting_self_loop": noncontracting,
                     "residue_scc_count": scc_count, "residue_scc_method": method,
                     "obstructing_residue_cycle": obstructing_cycle,
                     "bounded_cycle_count": len(cs), "target_contained": max(c)<=bound,
                     "additional_bounded_cycles": extra})
    return {"bound": bound, "systems": len(rows),
            "periodic_rigidity_certificates": sum(r["rigidity"] is not None for r in rows),
            "infinite_deficit_certificates": sum(r["deficit"] is not None for r in rows),
            "uniform_block_deficit_certificates": sum(r["deficit"] is not None and r["deficit"]["method"]=="acyclic-equality-graph" for r in rows),
            "noncontracting_residue_self_loops": sum(r["residue_noncontracting_self_loop"] is not None for r in rows),
            "single_residue_scc": sum(r["residue_scc_count"] == 1 for r in rows),
            "noncontracting_residue_cycles": sum(r["obstructing_residue_cycle"] is not None for r in rows),
            "target_cycles_inside_bound": sum(r["target_contained"] for r in rows),
            "additional_bounded_cycles": sum(len(r["additional_bounded_cycles"]) for r in rows),
            "rows": rows}


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--bound", type=int, default=100_000)
    a = p.parse_args()
    if a.bound < 1:
        p.error("positive bound required")
    print(json.dumps(catalogue_report(a.bound), indent=2))
