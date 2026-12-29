#!/usr/bin/env python3
"""Exact signed-center enumeration + independent separable tidal coefficient quadrature.
No full Einstein evolution, detector data, or numerical proof of continuum PDE."""
from fractions import Fraction as Q
from itertools import product, permutations
import json, math
import numpy as np
from scipy.integrate import quad

def exact_centers():
    p=Q(3,4); E=Q(5,4); k=Q(21,20); c=Q(29,20)
    centers=[(sg*e,x,Q(0),z) for e,x,z in [(E,p,Q(0)),(E,-p,Q(0)),(c,Q(0),k),(c,Q(0),-k)] for sg in [-1,1]]
    target=(k,Q(0),Q(0),k)
    solutions=[]; gaps=[]
    for trip in product(centers,repeat=3):
        total=tuple(sum(v[i] for v in trip) for i in range(4))
        gap=max(abs(a-b) for a,b in zip(total,target))
        if gap==0: solutions.append(trip)
        else: gaps.append(gap)
    wanted=((E,p,Q(0),Q(0)),(E,-p,Q(0),Q(0)),(-c,Q(0),Q(0),k))
    assert set(solutions)==set(permutations(wanted))
    gap=min(gaps); assert gap>0
    return {"signed_centers":len(centers),"ordered_triples":len(centers)**3,
            "exact_matches":len(solutions),"minimum_other_Linf_gap":str(gap),
            "sufficient_box_halfwidth":float(gap)/(3*math.sqrt(3)),
            "TT_coefficient_per_gamma_amplitudes":str(-12*p*p/(2*E*c-1))}

def chi(x,R):
    z=abs(x)/R
    if z<=.5: return 1.,0.
    if z>=1: return 0.,0.
    a=math.exp(-1/(z-.5)); b=math.exp(-1/(1-z))
    # b/(a+b); a' = a/(z-.5)^2, b' = -b/(1-z)^2
    val=b/(a+b)
    d=-a*b*(1/(z-.5)**2+1/(1-z)**2)/(a+b)**2 if a*b>0 else 0.
    return val,d*math.copysign(1,x)/R

def moments(a,R):
    def g(x):
        v,d=chi(x,R); q=math.exp(-a*x*x)
        return q*v,q*(d-2*a*x*v)
    X0=2*quad(lambda x:g(x)[0]**3,0,R,epsabs=1e-12,points=[R/2])[0]
    X1=2*quad(lambda x:g(x)[0]*g(x)[1]**2,0,R,epsabs=1e-12,points=[R/2])[0]
    return X0,X1

def tidal(N,R=4.,a=1.0,b=.5,c=.8,k=.25,eta=.25,gamma=.1):
    x0,x1=moments(a,R); y0,y1=moments(b,R)
    diff=x1*y0-x0*y1
    def z(x):
        v,_=chi(x,R)
        return v*math.exp(-c*x*x)*(1+eta*sum(2.**(-j*j)*math.cos(2.**j*x) for j in range(1,N+1)))
    zn=2*quad(lambda x:z(x)**3*math.cos(k*x),0,R,epsabs=1e-12,points=[R/2],limit=300)[0]
    lower=(1-eta)**3*2*quad(lambda x:(chi(x,R)[0]*math.exp(-c*x*x))**3*math.cos(k*x),0,R,epsabs=1e-12,points=[R/2])[0]
    tidal_second=48*math.pi*gamma*diff*zn
    assert diff>0 and zn>=lower>0 and tidal_second>0
    return {"N":N,"R":R,"k":k,"anisotropy_integral":diff,"axial_integral":zn,
            "axial_uniform_lower":lower,"tidal_second_time_derivative_per_epsilon_cubed":tidal_second,
            "uniform_lower_per_epsilon_cubed":48*math.pi*gamma*diff*lower}
def phase():
    nu=.4; C=1.7; delta=.02
    # transform s=log(1+t); residual integral ∫ exp(-νs) s ds
    val=quad(lambda s:C*delta*s*math.exp(-nu*s),0,np.inf,epsabs=1e-11)[0]
    return {"nu":nu,"C":C,"phase_gap":delta,"quadrature":val,"exact_bound":C*delta/nu**2}
def main():
    return {"scope":"Exact rational center arithmetic, separable numerical moment quadrature, phase-tail verification. Not nonlinear spacetime simulation.","centers":exact_centers(),"tidal":[tidal(N,R=R) for R in [4.,5.] for N in [1,3,5,8]],"phase":phase()}
if __name__=="__main__": print(json.dumps(main(),indent=2,sort_keys=True))
