"""Exact integer tests only; no evidence of universal convergence is inferred."""
import itertools, json, random
from functools import lru_cache

def S(x): return (3*x+1)//2 if x%2 else x//2

def count(M,h,L):
    a,b,q=M,3*M+1,2*M
    @lru_cache(None)
    def walk(k,p,d):
        if p>=h*d: return 1<<k
        if not k: return 0
        return walk(k-1,p*a,d*q)+walk(k-1,p*b,d*q)
    return walk(L,1,1)

def hit(M,h,w):
    p=d=1
    for v in w:
        if p>=h*d: return True
        p *= 3*M+1 if v else M
        d *= 2*M
    return p>=h*d

def parity(n,L):
    w=[]
    for i in range(L):
        w.append(n%2)
        n=S(n)
    return tuple(w)

def main():
    word_censuses=word_evaluations=0
    for M,h,L in itertools.product([1,2,5,17,32], [1,2,3,5,10], range(11)):
        N=count(M,h,L)
        actual=sum(hit(M,h,w) for w in itertools.product((0,1),repeat=L))
        assert N==actual and h*(2*M)**L*N<=(4*M+1)**L
        word_censuses+=1
        word_evaluations+=1<<L
    residues=0
    for L in range(13):
        seen={parity(n,L) for n in range(1<<L)}
        assert len(seen)==1<<L
        residues+=len(seen)
    rng=random.Random(80406)
    envelope_checks=hit_checks=0
    for i in range(2000):
        n=rng.randrange(1,10**10)
        L=rng.randrange(1,41)
        h=rng.randrange(1,8)
        M=rng.randrange(1,n+1)
        p=d=1; x=n
        for k in range(L):
            if x<M: break
            p *= 3*M+1 if x%2 else M
            d *= 2*M
            x=S(x)
            assert d*x<=n*p
            envelope_checks+=1
            if x>=h*n:
                assert h*d<=p
                assert hit(M,h,parity(n,L))
                hit_checks+=1
    crossings=0
    for k in range(1,13):
        B=1<<k
        for x in range(B):
            assert 2*S(x)+2<=3*B and S(x)<2*B
            crossings+=1
    all_odd=[]
    for L in range(1,21):
        n=(1<<L)-1
        x=n
        for k in range(1,L+1):
            assert x%2
            x=S(x)
            assert x==((n+1)*3**k)//2**k-1
        all_odd.append(L)
    samples=[{'M':M,'h':h,'L':L,'hit_words':count(M,h,L),'total_words':1<<L} for M,h,L in [(32,4,12),(128,8,16),(1024,16,24)]]
    print(json.dumps(dict(word_censuses=word_censuses,word_evaluations=word_evaluations,distinct_parity_residues=residues,orbit_envelope_checks=envelope_checks,actual_hit_checks=hit_checks,dyadic_crossing_checks=crossings,all_odd_prefix_lengths=len(all_odd),samples=samples),indent=2))
if __name__=='__main__':main()
