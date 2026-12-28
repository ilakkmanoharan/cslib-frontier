"""Exact integer regression; not a proof of infinite convergence."""
from fractions import Fraction
import json
A=(1,7,11,13,17,19,23,25,31,35,37,41,43,47,49,55,59,61,65,67,71,73,79,83,89,91,95)
def step(n): return (3*n+1)//2 if n%2 else n//2
def odd_successor(n):
    n=step(n)
    while n%2==0: n//=2
    return n
def project(x):
    assert x>0 and x%2 and x%3
    if x%8!=5: return x,0
    z=(x-1)//4
    if z%3: 
        u,r=project(z); return u,r+2
    if z%8!=5: return x,0
    u,r=project((z-1)//4); return u,r+4
def verify():
    assert len(A)==27 and len(set(A))==27
    checked=0; minimal={}
    for x in range(1,100001,2):
        assert (x%3!=0 and x%8!=5 or x%96 in (13,37,61))==(x%96 in A)
        if not x%3: continue
        u,r=project(x); assert 0<u<=x and u%96 in A
        z=x
        for _ in range(r):
            z=step(z); assert z%2==0
        assert step(z)==step(u)
        y=odd_successor(x)
        minimal.setdefault(y,x)
        assert u==minimal[y]
        checked+=1
    visits=0; prefixes=0
    for seed in range(1,3001):
        x=seed; seen=set(); reps=set(); odd=[]
        while x not in seen and len(seen)<10000:
            seen.add(x)
            if x%2: odd.append(x)
            x=step(x)
        # Omit terminal odd visit; its tail might end after the unique prefix.
        for x in odd[:-1]:
            if x%3:
                u,_=project(x); assert u not in reps; reps.add(u); visits+=1
        vals=sorted(reps)
        for i,u in enumerate(vals): assert u>=96*(i//27)+A[i%27]
        prefixes+=1
    c0=sum((Fraction(1,3*a) for a in A),Fraction(2,3))
    for m in range(1,301):
        s=sum((Fraction(1,3*(96*(i//27)+A[i%27])) for i in range(m)),Fraction(0))
        h=sum((Fraction(1,t) for t in range(1,(m-1)//27+1)),Fraction(0))
        assert s<=c0+Fraction(3,32)*h
    return {"residue_classes_checked":100000//2,"allowed_odd_projection_checks":checked,"finite_injective_prefixes":prefixes,"distinct_completed_odd_tail_checks":visits,"exact_rational_packing_checks":300,"scope":"finite tests only","result":"PASS"}
if __name__=="__main__": print(json.dumps(verify(),indent=2))
