"""Reproducible synthetic checks, not Lean kernel checks or detector data."""
import itertools, json, math, random, pathlib
from fractions import Fraction as F
import numpy as np
from scipy.integrate import quad, solve_ivp
from numpy.polynomial import Polynomial
rng = random.Random(4020261225)
checks = {}
def mark(group):
    checks[group] = checks.get(group,0)+1

# Center gaps, radius below threshold, all counts.
for n in range(1,32,2):
    for a in range(n+1):
        for b in range(n-a+1):
            for c in range(n-a-b+1):
                d=n-a-b-c
                sq=F(9,16)*(a-b)**2+F(441,400)*(c-d)**2
                assert sq>=F(9,16)
                mark('exact odd center gap')
for q in range(2,13):
    delta=F(1,q*10)
    for n in range(1,32,2):
        if n*delta<F(3,4):
            assert F(3,4)-n*delta>0
            mark('exact moment support margin')
# Exact signed coefficients and Volterra comparison.
for _ in range(1000):
    e=F(rng.randint(1,9),20); a,b,c,d,f,g=[F(rng.randint(-30,30),11) for j in range(6)]
    poly=lambda x: 1+x**2*a+x**3*b+x**4*c+x**5*d+x**6*f+x**7*g
    assert poly(e)-poly(-e)==2*(e**3*b+e**5*d+e**7*g)
    mark('exact signed initial algebra')
    r=F(rng.randint(1,200),5); budget=F(rng.randrange(1,99),100)
    j=budget*r*F(rng.randint(0,100),100); y=r-j
    assert (1-budget)*r<=y<=r and y>0
    mark('exact optical envelope')
    f,h=F(rng.randint(-30,30),7),F(rng.randint(-30,30),13)
    assert (e*f+e**2*h)**2-(-e*f+e**2*h)**2==4*e**3*f*h
    mark('exact signed scalar flux')
# Diagonal criterion, intermediate exponents / no-power obstruction.
feasible=blocked=0
for h in [F(j,8) for j in range(9)]:
    for p,k,d in itertools.product([F(0),F(1,4),F(1),F(2),F(5),F(10)], [F(1,4),F(1),F(2)], [F(1,8),F(1,2),F(1),F(2)]):
        s=(k+h)/(p+d); nu=(k*d-h*p)/(p+d)
        assert s>0 and k-s*p==s*d-h==nu
        if h*p<k*d:
            assert nu>0 and s*d>=nu; feasible+=1
        else:
            assert nu<=0; blocked+=1
        mark('exact balanced cutoff exponents')

# Numerical endpoint cancellation with random polynomial ring averages.
# Check integration-by-parts error against theorem's uniform derivative bound.
max_ratio=0.; max_quad_error=0.
for _ in range(40):
    G=Polynomial([rng.uniform(-1,1) for _ in range(rng.randint(1,7))])
    H=Polynomial([1,1])*G
    assert abs(H(-1))<1e-12
    dH=H.deriv(); ddH=dH.deriv()
    # Rigorous analytic upper bound for integral of absolute value on [-1,1],
    # using coefficientwise triangle inequality.
    C=abs(dH(1))+abs(dH(-1))+sum(abs(x)*2/(j+1) for j,x in enumerate(ddH.coef))
    for lam in [4.,8.,16.,32.,64.]:
        re,er=quad(lambda z:H(z)*math.cos(lam*(z-1)),-1,1,epsabs=1e-11,limit=300)
        im,ei=quad(lambda z:H(z)*math.sin(lam*(z-1)),-1,1,epsabs=1e-11,limit=300)
        err=abs(complex(re,im)-H(1)/(1j*lam))
        bound=C/lam**2
        assert err<=bound+2e-10
        max_ratio=max(max_ratio,err/max(bound,1e-30)); max_quad_error=max(max_quad_error,er+ei)
        mark('synthetic angular endpoint integral')

# ODE with given focusing budgets (not coupled PDE).
max_slack_violation=0.; max_refinement_diff=0.
for alpha in [0.25,0.5,1.,1.5,2.]:
    for b in [0.01,0.1,0.3,0.7]:
        C=b*alpha
        def fun(s,v):return [v[1],-C*s**(-2-alpha)*v[0]]
        grid=np.geomspace(1.,1000.,101)
        a=solve_ivp(fun,[1.,1000.],[1.,1.],t_eval=grid,rtol=1e-10,atol=1e-12)
        ar=solve_ivp(fun,[1.,1000.],[1.,1.],t_eval=grid,rtol=2e-12,atol=2e-14)
        assert a.success and ar.success
        max_refinement_diff=max(max_refinement_diff,float(np.max(np.abs(a.y-ar.y)/np.maximum(1,np.abs(ar.y)))))
        for s,y,v in zip(grid,a.y[0],a.y[1]):
            viol=max((1-b)*s-y,y-s,1-b-v,v-1,0)
            max_slack_violation=max(max_slack_violation,float(viol))
            assert viol<1e-6
            mark('synthetic focusing ODE envelope')
        # Difference to final computed slope bounded by analytic remaining integrable budget.
        for s,v in zip(grid,a.y[1]):
            bound=b*s**(-alpha)
            assert abs(v-a.y[1,-1])<=bound+1e-8
            mark('synthetic derivative-tail envelope')
out={'total_checks':sum(checks.values()),'checks':checks,'feasible_cutoff_cases':feasible,'obstructed_cutoff_cases':blocked,
     'angular_max_error_over_bound':max_ratio,'quadrature_reported_max_error':max_quad_error,
     'focusing_max_slack_violation':max_slack_violation,'focusing_refinement_max_relative_difference':max_refinement_diff,
     'scope':'exact arithmetic and synthetic numerical checks; not Lean kernel verification, continuum Einstein–scalar simulation, or observations'}
pathlib.Path(__file__).with_name('rs40_results.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out,indent=2))
