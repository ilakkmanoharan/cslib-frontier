"""Deterministic checks for RS-39 restricted models, not numerical relativity."""
from fractions import Fraction as F
from itertools import product
from random import Random
import json, math
from pathlib import Path

rng=Random(3920261225)
counts={}
mins={}
for n in range(1,32,2):
    least=None
    count=0
    for a in range(n+1):
        for b in range(n-a+1):
            for c in range(n-a-b+1):
                d=n-a-b-c
                x=F(3,4)*(a-b)
                z=F(21,20)*(c-d)
                center=x*x+z*z
                assert center>=F(9,16)
                least=center if least is None else min(least,center)
                count+=1
    counts[f'odd_centers_n{n}']=count
    mins[str(n)]=str(least)
# Exact radial model, including sign and denominator bound.
max_ratio=F(0)
for _ in range(1500):
    r=F(rng.randint(4,1000),rng.randint(1,30))
    M=r*F(rng.randint(0,100),400)
    N=r*F(rng.randint(0,100),400)
    f=lambda m:4*m*m/(r*(r-2*m))
    diff=f(M)-f(N)
    assert diff==4*(M-N)*(r*(M+N)-2*M*N)/(r*(r-2*M)*(r-2*N))
    bound=16*(M+N)*abs(M-N)/(r*r)
    assert abs(diff)<=bound
    if bound: max_ratio=max(max_ratio,abs(diff)/bound)
counts['radial_rational']=1500
# Test order-nine sign matching of exact mass polynomials with even coefficients.
for _ in range(500):
    e=F(rng.randint(1,25),100)
    terms=[F(rng.randint(1,10),20) for _ in range(5)]
    def mass(e): return terms[0]*e**2+terms[1]*e**4+terms[2]*e**6+terms[3]*e**8+terms[4]*e**9
    assert mass(e)-mass(-e)==2*terms[4]*e**9
counts['signed_mass_polynomials']=500
# Numerical RK4 scalar screens with analytic weighted curvature norm b=|a|/R0.
def rk4(a,R0,T,steps):
    step=(T-R0)/steps;s=R0;D=R0;v=1.0;max_dev=0.0
    for _ in range(steps):
        f=lambda x,d,v:(v,-a*d/x**3)
        k1=f(s,D,v)
        k2=f(s+step/2,D+step*k1[0]/2,v+step*k1[1]/2)
        k3=f(s+step/2,D+step*k2[0]/2,v+step*k2[1]/2)
        k4=f(s+step,D+step*k3[0],v+step*k3[1])
        D+=step*(k1[0]+2*k2[0]+2*k3[0]+k4[0])/6
        v+=step*(k1[1]+2*k2[1]+2*k3[1]+k4[1])/6
        s+=step
        max_dev=max(max_dev,abs(D/s-1))
    return D/s,max_dev
jacobi=[]
for a in [-0.45,-0.2,-0.05,0.05,0.2,0.45]:
    b=abs(a)
    y,dev=rk4(a,1,25,6000)
    y2,dev2=rk4(a,1,25,12000)
    bound=b/(1-b)
    assert dev2<=bound+1e-10
    assert y2>=1-bound-1e-10 and abs(y-y2)<1e-9
    jacobi.append({'a':a,'b':b,'end_normalized_map':y2,'max_deviation':dev2,'bound':bound,'step_halving_error':abs(y-y2)})
counts['jacobi_ode_cases']=len(jacobi)
# Verify rate feasibility and balanced exponent exactly.
rates=[]
for k,p,d in product([F(1),F(2)], [F(i,4) for i in range(13)], [F(i,4) for i in range(1,13)]):
    s=(k+1)/(p+d)
    alpha=k-s*p; beta=s*d-1
    assert alpha==beta==(k*d-p)/(p+d)
    assert (alpha>0 and beta>0)==(p<k*d)
    if p<k*d and p and len(rates)<5:
        rates.append({'k':str(k),'p':str(p),'d':str(d),'s':str(s),'rate':str(alpha)})
counts['diagonal_exact']=2*13*12
result={'scope':'Synthetic discrete, exact algebra, representative scalar Jacobi ODEs and cutoff exponents. No actual spacetime simulation or detector data.', 'counts':counts,'total':sum(counts.values()),'minimum_center_squared':mins,'max_radial_bound_ratio':str(max_ratio),'jacobi':jacobi,'example_diagonal_rates':rates}
Path(__file__).with_name('rs39_results.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({'total':result['total'],'counts':counts,'max_radial_bound_ratio':float(max_ratio),'max_step_halving_error':max(v['step_halving_error'] for v in jacobi)},indent=2))
