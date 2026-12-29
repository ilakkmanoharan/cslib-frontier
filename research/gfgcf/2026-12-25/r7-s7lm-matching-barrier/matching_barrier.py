"""Exact finite evidence for S7-L-M; no inference of infinite integer realizability."""
from fractions import Fraction
from math import gcd
from random import Random
import json
from audit import CATALOGUE, materialize, step
from gfg10pr7s import SHORTCUT
from gfg10pr7s7l import affine_states, peak_modulus, trace, orbit_word, least_injective_survivor

def normalized(z, word):
    return [(Fraction(a,d),Fraction(b,d)) for a,b,d in affine_states(z,word)]

def lcp(word,i,j):
    k=0
    while j+k<len(word) and word[i+k]==word[j+k]:
        k+=1
    return k

def score(z,word,i,j,k,states=None):
    if not (0<=i<j and k>0 and j+k<=len(word)) or word[i:i+k]!=word[j:j+k]:
        raise ValueError("not a matching factor")
    states=normalized(z,word) if states is None else states
    pi,qi=states[i];pj,qj=states[j]
    H=peak_modulus(z,word[i:i+k])
    return None if pi==pj else (H-abs(qj-qi))/abs(pj-pi)

def verify_word(z,word,seed=None):
    states=normalized(z,word); m=z["m"]
    stats={"slope_pairs":0,"neutral_pairs":0,"matching_pairs":0,"seed_floor_checks":0,"max_match":0,"positive_score_pairs":0}
    maximum=None
    for j,(pj,qj) in enumerate(states):
        for i,(pi,qi) in enumerate(states[:j]):
            gap=abs(pj-pi)
            if not gap:
                stats["neutral_pairs"]+=1;continue
            assert gap*m**(j-i)>=pi
            stats["slope_pairs"]+=1
            k=lcp(word,i,j)
            if not k: continue
            w=word[i:i+k]; H=peak_modulus(z,w)
            assert H<=m**k
            assert list(trace(z,w))[-1].H==H
            s=score(z,word,i,j,k,states)
            assert s<=Fraction(m**k,1)/gap
            stats["matching_pairs"]+=1
            stats["max_match"]=max(stats["max_match"],k)
            stats["positive_score_pairs"]+=s>0
            maximum=s if maximum is None else max(maximum,s)
            if seed is not None:
                xi=pi*seed+qi;xj=pj*seed+qj
                assert xi.denominator==xj.denominator==1
                assert (xi-xj)%H==0
                if xi!=xj:
                    assert s<=seed
                    stats["seed_floor_checks"]+=1
    stats["maximum_score"]=str(maximum) if maximum is not None else None
    return stats

def synthetic(z,length=120):
    """A reproducible finite control, not an iid infinite sample theorem."""
    rng=Random(7319+z["m"])
    m=z["m"]; a=z["a"]; expanding=max(range(m),key=lambda r:a[r])
    word=[];A=D=1
    for _ in range(length):
        r=expanding if rng.randrange(10)<9 else rng.randrange(m)
        if A*a[r]<=D*m:r=expanding
        A*=a[r];D*=m;word.append(r)
        assert A>D
    return word

def report():
    rows=[]
    for raw in [*CATALOGUE,SHORTCUT]:
        z=materialize(raw); m=z["m"]
        stats=verify_word(z,orbit_word(z,2**37+27,28),2**37+27)
        rows.append({"id":z["id"],"name":z["name"],"unit":all(gcd(a,m)==1 for a in z["a"]),"expanding":max(z["a"])>m,**stats})
    examples=[]
    for raw in [CATALOGUE[1],SHORTCUT]:
        z=materialize(raw); word=synthetic(z)
        witness=least_injective_survivor(z,word)
        assert witness is not None
        xs=[witness]
        for symbol in word:
            assert xs[-1]%z["m"]==symbol
            xs.append(step(z,xs[-1]))
        assert len(set(xs))==len(xs) and min(xs)==witness and not set(xs)&set(z["c"])
        examples.append({"id":z["id"],"length":len(word),"word":word,"least_prefix_witness":str(witness),**verify_word(z,word,witness)})
    return {"scope":"finite exact controls; no universal inference","systems":len(rows),"unit_expanding_systems":sum(r["unit"] and r["expanding"] for r in rows),"totals":{k:sum(r[k] for r in rows) for k in ["slope_pairs","neutral_pairs","matching_pairs","seed_floor_checks"]},"rows":rows,"synthetic_examples":examples}

if __name__=="__main__":
    print(json.dumps(report(),indent=2))
