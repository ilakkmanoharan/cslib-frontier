#!/usr/bin/env python3
"""Exact finite regressions, no random sampling or floating comparisons."""
import json, math
def step(n): return n//2 if n%2==0 else (3*n+1)//2
def inspect(n,L):
    x=n; o=0; word=0; floor=n
    for i in range(L):
        b=x%2; o+=b; word|=b<<i; x=step(x); floor=min(floor,x)
    return word,o,floor,x
rows=[]; checks=0
for m in range(5,18):
    B=1<<m; k=m//8; L=8*k; hist={}; accepted=survivors=0
    for n in range(B,2*B):
        w,o,lo,x=inspect(n,L)
        hist[w]=hist.get(w,0)+1
        accepted+=o>=5*k
        if lo>=n:
            survivors+=1
            assert o>=5*k
        y=step(n)
        if n<2*B<=y:
            assert n%2==1 and 4*B<=3*n+1 and 2*B<=2*n
        checks+=1
    A=sum(math.comb(L,i) for i in range(5*k,L+1))
    assert len(hist)==1<<L and set(hist.values())=={1<<(m-L)}
    assert accepted==A*(1<<(m-L))
    assert 84375**k*accepted<=B*65536**k
    assert survivors<=accepted
    rows.append(dict(m=m,k=k,L=L,shell_size=B,accepted=accepted,nondecreasing_prefix=survivors))
print(json.dumps(dict(seed_checks=checks,shells=rows,scope="finite regressions only"),indent=2))
