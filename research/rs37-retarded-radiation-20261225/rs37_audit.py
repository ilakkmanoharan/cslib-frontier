"""Reproducible synthetic checks; no observational or PDE simulation data."""
from itertools import product, permutations
from fractions import Fraction as Q
from math import sqrt
import json, random
from pathlib import Path
p=(Q(3,4),Q(0),Q(0)); r=(Q(0),Q(0),Q(21,20))
def neg(v): return tuple(-a for a in v)
def add(*vs): return tuple(sum(z) for z in zip(*vs))
def dot(u,v): return sum(a*b for a,b in zip(u,v))
def n2(u): return dot(u,u)
centers=[p,neg(p),r,neg(r)]
energies={p:Q(5,4),neg(p):Q(5,4),r:Q(29,20),neg(r):Q(29,20)}
k0=neg(r); R=Q(21,20); counts={}; exact=0
for c,E in energies.items():
    assert 1+n2(c)==E**2; exact+=1
res=[]; off=[]; triples=[]
for C in product(centers, repeat=3):
    if add(*C)!=k0: continue
    triples.append(C)
    for signs in product((-1,1),repeat=3):
        freq=sum(s*energies[c] for s,c in zip(signs,C))
        if abs(freq)==R:
            res.append((C, signs))
            assert set(C)=={p,neg(p),neg(r)}
            assert all(s==(-1 if c==neg(r) else 1)*(1 if freq>0 else -1) for s,c in zip(signs,C))
        else: off.append(abs(abs(freq)-R))
        exact+=1
assert len(triples)==9 and len(res)==12 and min(off)==Q(2,5);exact+=3
for u,v in product(centers,repeat=2):
    for s,t in product((-1,1),repeat=2):
        D=1+n2(add(u,v))-(s*energies[u]+t*energies[v])**2
        assert D<=-3 if s==t else D>=1; exact+=1
def center_coeff():
    C=(p,neg(p),neg(r)); s=(1,1,-1); terms=[]
    for i in range(3):
        j,l=[q for q in range(3) if q!=i]
        u,v,w=C[i],C[j],C[l]
        d=1+n2(add(v,w))-(s[j]*energies[v]+s[l]*energies[w])**2
        # -u^T diag(1,-1,0)(v+w) times pair and stress factors
        pair=add(v,w); terms.append(12*(u[0]*pair[0]-u[1]*pair[1])/d)
    assert terms==[Q(-18,7),Q(-18,7),0] and sum(terms)==Q(-36,7)
    return [str(x) for x in terms]
terms=center_coeff(); exact+=2
rng=random.Random(3700)
def scale(a,u):return tuple(a*x for x in u)
def unit(u):return scale(1/sqrt(n2(u)),u)
def pol(k):
    z=unit(k); x=unit(add((1.,0.,0.),scale(-z[0],z)))
    y=(z[1]*x[2]-z[2]*x[1],z[2]*x[0]-z[0]*x[2],z[0]*x[1]-z[1]*x[0])
    return lambda u,v:dot(x,u)*dot(x,v)-dot(y,u)*dot(y,v)
def E(u):return sqrt(1+n2(u))
def perturb(u,h):return tuple(float(x)+rng.uniform(-h,h) for x in u)
def phase(u,v,k):
    w=add(k,neg(u),neg(v));return E(u)+E(v)-E(w)-sqrt(n2(k))
def coefficient(u,v,k):
    w=add(k,neg(u),neg(v)); C=(u,v,w); s=(1,1,-1); P=pol(k); total=0
    for i in range(3):
        j,l=[q for q in range(3) if q!=i]
        pair=add(C[j],C[l]);D=1+n2(pair)-(s[j]*E(C[j])+s[l]*E(C[l]))**2
        total+=12*P(C[i],pair)/D
    return total
max_c=-1e9; max_der=-1e9; min_gap=1e9
for _ in range(1000):
    u=perturb(p,0.001);v=perturb(neg(p),0.001);k=perturb(k0,0.001)
    w=add(k,neg(u),neg(v)); c=coefficient(u,v,k)
    der=u[2]/E(u)+w[2]/E(w)
    assert c<-18/7 and der<-.5
    max_c=max(max_c,c); max_der=max(max_der,der)
    for s in product((-1,1),repeat=3):
        if s in [(1,1,-1),(-1,-1,1)]:continue
        d=abs(abs(sum(a*E(b) for a,b in zip(s,(u,v,w))))-sqrt(n2(k)))
        min_gap=min(min_gap,d);assert d>.39
# Sample roots in phase coordinate (not a numerical coarea integration).
max_res=0
for _ in range(200):
    x=float(p[0])+rng.uniform(-.0001,.0001);y=rng.uniform(-.0001,.0001)
    v=perturb(neg(p),.0001);k=perturb(k0,.0001)
    lo,hi=-.01,.01
    assert phase((x,y,lo),v,k)>0>phase((x,y,hi),v,k)
    for _ in range(50):
        mid=(lo+hi)/2
        if phase((x,y,mid),v,k)>0:lo=mid
        else:hi=mid
    u=(x,y,(lo+hi)/2); resi=abs(phase(u,v,k));max_res=max(max_res,resi)
    assert resi<1e-12 and coefficient(u,v,k)<-18/7
result={"exact_checks":exact,"ordered_center_triples":len(triples),"signed_center_cases":len(triples)*8,"characteristic_assignments":len(res),"minimum_offshell_center_gap":str(min(off)),"center_singleton_coefficients_for_gamma_1":terms,"center_total_for_gamma_1":"-36/7","random_packet_samples":1000,"max_sampled_symmetrized_coefficient_for_gamma_1":max_c,"max_sampled_phase_derivative":max_der,"min_sampled_mixed_offshell_gap":min_gap,"sampled_phase_roots":200,"max_phase_root_residual":max_res,"scope":"Synthetic arithmetic and local phase tests only; no continuum formalization, coupled PDE evolution or observational data."}
Path(__file__).with_name("rs37_results.json").write_text(json.dumps(result,indent=2)+"\n")
print(json.dumps(result,indent=2))
