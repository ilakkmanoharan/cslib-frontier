#!/usr/bin/env python3
"""Exact-integer audit; no universal convergence inference. Python standard library."""
from collections import Counter
from functools import reduce
from math import gcd, lcm, prod, log
import json, argparse

CATALOGUE = json.loads(r'''[{"id":0,"name":"Classical Collatz (ordinary)","m":2,"a":[1,6],"b":[0,4],"c":[1,4,2]},{"id":1,"name":"Ternary seven-cycle","m":3,"a":[1,4,4],"b":[0,4,3],"c":[4,8,11,15,5,7,12]},{"id":2,"name":"Sierpiński triangle","m":3,"a":[1,4,1],"b":[0,4,3],"c":[4,8,5]},{"id":3,"name":"Koch curve","m":4,"a":[1,1,7,5],"b":[0,3,4,7],"c":[3,7,12]},{"id":4,"name":"Cantor dust","m":4,"a":[1,1,5,5],"b":[0,2,6,8],"c":[1,2,6,11,18,26,36,9,4]},{"id":5,"name":"Vicsek fractal","m":5,"a":[1,7,8,9,1],"b":[0,6,9,8,5],"c":[1,6,13,26,41,62,105,21,34,11,20,4,5]},{"id":6,"name":"Hexaflake","m":7,"a":[1,11,1,2,8,8,5],"b":[0,2,6,5,12,6,9],"c":[1,2,6,9,7]},{"id":7,"name":"Sierpiński carpet","m":8,"a":[1,3,1,1,11,9,5,5],"b":[0,7,5,7,6,6,8,5],"c":[1,7,5,6,8]},{"id":8,"name":"Three-of-four Cantor product","m":9,"a":[1,2,17,2,7,10,11,16,1],"b":[0,3,5,6,9,7,13,14,5],"c":[5,7,14,17,6,13,16,30,12,8]},{"id":9,"name":"Pentaflake","m":6,"a":[1,4,7,2,3,7],"b":[0,16,5,8,3,10],"c":[1,16,9,10,6]},{"id":10,"name":"Gosper curve","m":7,"a":[1,2,2,1,10,5,13],"b":[0,15,15,14,19,12,1],"c":[2,15,19,22,21,3,14]},{"id":11,"name":"Menger sponge","m":20,"a":[1,9,31,13,32,39,6,13,7,23,1,6,16,7,39,15,3,8,7,15],"b":[0,18,14,8,26,33,54,53,43,10,52,13,6,58,8,46,48,37,25,21],"c":[46,66,72,54,86,78]},{"id":12,"name":"Terdragon","m":3,"a":[1,4,3],"b":[0,6,3],"c":[1,6,2,3]},{"id":13,"name":"Hilbert curve","m":4,"a":[1,5,4,4],"b":[0,3,4,4],"c":[1,3,4]},{"id":14,"name":"Sierpiński pentagon","m":5,"a":[1,9,3,3,1],"b":[0,8,7,4,9],"c":[2,7,10]},{"id":15,"name":"Sierpiński hexagon","m":6,"a":[1,4,2,11,1,6],"b":[0,8,9,4,6,1],"c":[2,9,15,26,17,13,16,8,11,7,12]},{"id":16,"name":"Minkowski sausage","m":8,"a":[1,2,1,8,1,4,3,15],"b":[0,4,15,2,3,10,2,3],"c":[1,4,3,2,15,18,17,8]},{"id":17,"name":"Two-by-five Cantor product","m":10,"a":[1,13,10,8,4,1,6,4,8,1],"b":[0,17,16,1,20,9,17,12,11,14],"c":[16,23,17]},{"id":18,"name":"Three-by-four Cantor product","m":12,"a":[1,1,8,12,17,5,4,3,10,5,1,5],"b":[0,9,1,1,8,16,3,5,17,8,3,1],"c":[1,9,8,17,21,13,10,3]},{"id":19,"name":"Four-by-five Cantor product","m":20,"a":[1,8,14,10,23,1,9,3,13,6,1,12,20,15,9,13,5,5,6,17],"b":[0,16,33,11,36,14,7,39,26,14,17,32,4,9,31,38,35,14,23,15],"c":[16,35,51,56,45]},{"id":20,"name":"Eleven-of-thirteen Cantor set","m":11,"a":[1,11,5,12,7,1,2,3,9,4,11],"b":[0,22,17,15,17,3,7,20,1,14,8],"c":[3,15,24,27,5]},{"id":21,"name":"Thirteen-of-fifteen Cantor set","m":13,"a":[1,8,2,6,2,8,16,5,1,6,1,7,6],"b":[0,15,19,6,17,1,23,13,1,13,4,18,6],"c":[1,15,21,2,19,39,3,6,23,5]},{"id":22,"name":"Three-by-five Cantor product","m":15,"a":[1,4,5,5,14,3,11,29,5,12,3,3,11,6,7],"b":[0,11,11,25,2,19,12,19,9,1,12,17,13,7,26],"c":[1,11,17,16,15]},{"id":23,"name":"Four-by-four Cantor product","m":16,"a":[1,5,6,2,10,5,3,23,3,7,3,16,1,2,13,10],"b":[0,19,10,18,21,3,21,6,4,29,16,1,28,1,5,7],"c":[4,21,8]},{"id":24,"name":"Quadratic Koch","m":5,"a":[1,7,3,2,4],"b":[0,7,9,5,1],"c":[1,7,12,15,3,5]},{"id":25,"name":"Revised Peano","m":9,"a":[1,11,5,4,7,2,8,5,4],"b":[0,11,13,9,3,3,2,6,7],"c":[2,13,10,22,17,11,18]},{"id":26,"name":"Revised Sierpiński arrowhead","m":3,"a":[1,4,1],"b":[0,9,1],"c":[1,9,3]},{"id":27,"name":"17-of-35 Cantor","m":17,"a":[1,21,4,15,12,7,8,8,2,4,4,7,3,15,7,14,5],"b":[0,16,14,34,28,2,19,6,5,33,28,14,7,4,28,3,11],"c":[18,37,64,49,31,35,58,30,19]},{"id":28,"name":"19-of-39 Cantor","m":19,"a":[1,22,3,3,5,9,2,16,13,4,13,2,2,4,16,5,2,8,5],"b":[0,12,7,37,6,30,13,18,5,27,23,19,20,21,13,17,2,26,3],"c":[1,12,20,34,22,40,13,21,10,23,11,19]},{"id":29,"name":"23-of-47 Cantor","m":23,"a":[1,26,18,14,15,21,15,2,14,4,12,18,12,18,7,10,10,4,18,14,8,2,2],"b":[0,24,16,14,39,10,10,17,25,17,24,24,42,37,17,8,3,19,26,23,9,8,12],"c":[1,24,50,69,3,14,17,19,23]},{"id":30,"name":"Hilbert octant","m":8,"a":[1,9,8,8,8,8,8,8],"b":[0,3,8,8,8,8,8,8],"c":[1,3,8]},{"id":31,"name":"Vicsek corners and center","m":9,"a":[10,1,10,1,10,1,10,1,10],"b":[0,2,4,2,6,4,8,4,10],"c":[2,4,6,8,10,3]},{"id":32,"name":"Ternary Cantor endpoints","m":3,"a":[4,1,4],"b":[0,2,3],"c":[3,4]},{"id":33,"name":"Binary Sierpinski triangle","m":4,"a":[1,1,1,5],"b":[0,2,3,4],"c":[1,2,3,4]},{"id":34,"name":"Deleted cells d=2","m":9,"a":[1,1,1,1,10,1,1,1,1],"b":[0,4,4,4,5,4,4,4,4],"c":[4,5]},{"id":35,"name":"Deleted cells d=3","m":27,"a":[1,1,1,1,28,1,1,1,1,1,28,1,28,28,28,1,28,1,1,1,1,1,28,1,1,1,1],"b":[0,13,13,13,5,13,13,13,13,13,11,13,13,14,15,13,17,13,13,13,13,13,23,13,13,13,13],"c":[13,14,15]},{"id":36,"name":"Deleted cells d=4","m":81,"family":"deleted","d":4,"c":[40,41,42,43,44,45]},{"id":37,"name":"Deleted cells d=5","m":243,"family":"deleted","d":5,"c":[121,122,123,124,125,126,127,128,129,130,131,132,133,134,135]},{"id":38,"name":"Deleted cells d=6","m":729,"family":"deleted","d":6,"c":{"range":[364,405]}},{"id":39,"name":"Deleted cells d=7","m":2187,"family":"deleted","d":7,"c":{"range":[1093,1215]}},{"id":40,"name":"Deleted cells d=8","m":6561,"family":"deleted","d":8,"c":{"range":[3280,3645]}},{"id":41,"name":"Deleted cells d=9","m":19683,"family":"deleted","d":9,"c":{"range":[9841,10935]}},{"id":42,"name":"Deleted cells d=10","m":59049,"family":"deleted","d":10,"c":{"range":[29524,32805]}},{"id":43,"name":"Thue-Morse d=2","m":4,"a":[1,5,5,1],"b":[0,2,3,1],"c":[1,2,3]},{"id":44,"name":"Thue-Morse d=3","m":8,"a":[1,9,9,1,9,1,1,9],"b":[0,2,3,1,5,1,1,8],"c":[1,2,3]},{"id":45,"name":"Thue-Morse d=4","m":16,"a":[1,17,17,1,17,1,1,17,17,1,1,17,1,17,17,1],"b":[0,2,3,1,5,1,1,8,9,1,1,12,1,14,15,1],"c":[1,2,3]},{"id":46,"name":"Thue-Morse d=5","m":32,"family":"thue-morse","d":5,"c":[1,2,3]},{"id":47,"name":"Thue-Morse d=6","m":64,"family":"thue-morse","d":6,"c":[1,2,3]},{"id":48,"name":"Thue-Morse d=7","m":128,"family":"thue-morse","d":7,"c":[1,2,3]},{"id":49,"name":"Thue-Morse d=8","m":256,"family":"thue-morse","d":8,"c":[1,2,3]},{"id":50,"name":"Thue-Morse d=9","m":512,"family":"thue-morse","d":9,"c":[1,2,3]},{"id":51,"name":"Thue-Morse d=10","m":1024,"family":"thue-morse","d":10,"c":[1,2,3]},{"id":52,"name":"Bedford-McMullen carpet","m":6,"a":[7,7,7,1,7,1],"b":[0,2,3,1,5,1],"c":[1,2,3]},{"id":53,"name":"Pascal cells modulo 3","m":9,"a":[10,1,1,10,10,1,10,19,10],"b":[0,3,3,4,5,3,7,15,9],"c":[3,4,5]},{"id":54,"name":"Fibonacci-word curve","m":13,"a":[1,14,1,1,14,1,14,1,1,14,1,1,14],"b":[0,2,1,1,5,1,7,1,1,10,1,1,13],"c":[1,2]},{"id":55,"name":"Paperfolding dragon","m":16,"a":[1,17,17,1,17,17,1,1,17,17,17,1,1,17,1,1],"b":[0,2,3,8,5,6,8,8,9,10,11,8,8,14,8,8],"c":[8,9,10,11]},{"id":56,"name":"Vicsek cross adjacency","m":5,"a":[3,3,9,3,3],"b":[0,2,4,2,3],"c":[2,4,3]},{"id":57,"name":"Rauzy substitution","m":7,"a":[1,8,1,15,1,8,1],"b":[0,2,3,7,3,6,3],"c":[1,2,3,7]},{"id":58,"name":"Sierpinski tetrahedron omitted-corner weights","m":8,"a":[1,1,1,9,1,9,9,17],"b":[0,3,3,4,3,6,7,15],"c":[3,4]},{"id":59,"name":"Koch turns at two scales","m":16,"a":[1,1,17,1,1,1,17,1,33,1,17,1,1,1,17,1],"b":[0,8,3,8,8,8,7,8,17,8,11,8,8,8,15,8],"c":[8,17,9]}]''')

def materialize(r):
    z = dict(r)
    m = z["m"]
    if isinstance(z["c"], dict):
        lo, hi = z["c"]["range"]
        z["c"] = list(range(lo, hi+1))
    if z.get("family") == "deleted":
        h = (m-1)//2
        def growing(r):
            k=0
            while r:
                r, t = divmod(r,3)
                k += t==1
            return k>=2
        z["a"] = [m+1 if growing(r) else 1 for r in range(m)]
        z["b"] = [0 if r==0 else r+1 if growing(r) else h for r in range(m)]
    if z.get("family") == "thue-morse":
        z["a"] = [m+1 if r.bit_count()%2 else 1 for r in range(m)]
        z["b"] = [0 if r==0 else r+1 if r.bit_count()%2 else 1 for r in range(m)]
    assert len(z["a"])==len(z["b"])==m
    return z

def step(z,n):
    q,r = divmod(n,z["m"])
    return z["a"][r]*q+z["b"][r]

def basin(z, bound, limit):
    cache = {n:0 for n in z["c"]}
    successes=0
    longest=0
    failures=[]
    for n in range(1,bound+1):
        x=n;path=[];seen=set()
        while x not in cache and len(path)<limit and x>0 and x not in seen:
            seen.add(x);path.append(x);x=step(z,x)
        if x not in cache:
            failures.append({"seed":n,"stopped_at":x,"steps":len(path)})
            continue
        t=cache[x]
        for y in reversed(path):
            t+=1
            cache[y]=t
        if cache[n] > limit:
            failures.append({"seed":n,"entry_time":cache[n],"reason":"entry exceeds step limit"})
            continue
        successes+=1
        longest=max(longest,cache[n])
    return {"successes":successes,"failures":failures,"max_entry_time":longest}

def audit(bound=10000, limit=100000):
    rules=list(map(materialize,CATALOGUE))
    assert len(rules)==60 and len({z["id"] for z in rules})==60
    periods=[];points2=set();points3=set();rows=[]
    for z in rules:
        a,b,c,m=z["a"],z["b"],z["c"],z["m"]
        assert min(a)>0 and b[0]>=0 and min(b[1:])>0
        assert min(c)>0 and len(set(c))==len(c)
        p=len(c);periods.append(p)
        assert all(step(z,x)==c[(i+1)%p] for i,x in enumerate(c))
        points2.update((x,c[(i+1)%p]) for i,x in enumerate(c))
        points3.update((x,c[(i+1)%p],c[(i+2)%p]) for i,x in enumerate(c))
        # For slope-only comparison substitute accelerated clock for classical Collatz.
        slope_a=[1,3] if z["id"]==0 else a
        unit=all(gcd(x,m)==1 for x in slope_a)
        counts=Counter(slope_a)
        negative_uniform_log_slope=prod(x**k for x,k in counts.items())<m**m
        expanding=sum(x>m for x in slope_a)
        rows.append({"id":z["id"],"name":z["name"],"modulus":m,"period":p,
                     "all_unit":unit,"negative_uniform_log_slope":negative_uniform_log_slope,
                     "expanding_branch_count":expanding,
                     "expansion_symbol_dimension": log(expanding)/log(m) if unit and expanding else None,
                     **basin(z,bound,limit)})
    # Countermodel: identical slopes, competing cycles.
    t=lambda n:n//2 if n%2==0 else (3*n+5)//2
    assert [t(x) for x in [1,4,2]]==[4,2,1]
    assert [t(x) for x in [5,10]]==[10,5]
    assert all((n,n+1) in points2 for n in range(40,45))
    L=lcm(*periods);P=prod(periods)
    return {"systems":len(rows),"seed_bound":bound,"step_limit":limit,
            "successes":sum(z["successes"] for z in rows),
            "failures":sum(len(z["failures"]) for z in rows),
            "cycle_states":sum(periods),"period_histogram":dict(sorted(Counter(periods).items())),
            "delay_points_2d":len(points2),"delay_points_3d":len(points3),
            "product_states":str(P),"synchronized_period":str(L),"product_cycles":str(P//L),
            "negative_uniform_log_slope":sum(z["negative_uniform_log_slope"] for z in rows),
            "all_unit_shortcut":sum(z["all_unit"] for z in rows),"rows":rows}

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--bound",type=int,default=10000)
    parser.add_argument("--steps",type=int,default=100000)
    args=parser.parse_args()
    if args.bound<1 or args.steps<1: parser.error("positive bound and step limit required")
    print(json.dumps(audit(args.bound,args.steps), indent=2))


