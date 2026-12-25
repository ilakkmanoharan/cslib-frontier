#!/usr/bin/env python3
"""RS-30 reproducible comparisons: exact null resonance, localized cubic density,
phase compensation, and radial constraint solve. Not a nonlinear GR evolution."""
import json, math
from fractions import Fraction as Q
import numpy as np
def resonance():
    m=Q(1); p=Q(3,4); E=Q(5,4); k=Q(21,20); E3=Q(29,20)
    assert E*E-p*p==E3*E3-k*k==m*m and 2*E-E3==k
    D=2*E*E3-m*m; C=-12*p*p/D
    assert D==Q(21,8) and C==Q(-18,7)
    return {'mass':str(m),'p':str(p),'E':str(E),'k':str(k),'E3':str(E3),'pair_denominator':str(D),'TT_plus_per_coupling_product':str(C)}
def energy(p): return np.sqrt(1+np.sum(p*p,axis=-1))
def bump(v,w):
    z=v/w; good=np.all(abs(z)<1,axis=-1)
    out=np.zeros(z.shape[0])
    out[good]=np.exp(np.sum(1-1/(1-z[good]**2),axis=-1))
    return out
def kernel(a,b,c): # signed spatial momenta, target direction z
    e=energy(a); f=energy(b); j=-energy(c)
    vec=[a,b,c]; freq=[e,f,j]
    out=np.zeros_like(e)
    for i in range(3):
        l=(i+1)%3; r=(i+2)%3
        pair=vec[l]+vec[r]; den=1-(freq[l]+freq[r])**2+np.sum(pair*pair,axis=-1)
        # polarization diag(1,-1,0)/2; factor 2 from symmetric gradient product
        out+=6*(vec[i][:,0]*pair[:,0]-vec[i][:,1]*pair[:,1])/den
    return out
def density(seed,n,w):
    # Integrate delta(omega_a+omega_b-omega_{a+b-K}-|K|) in a_x by bisection.
    rng=np.random.default_rng(seed); p=.75; k=1.05; K=np.array([0.,0.,k])
    z=rng.uniform(-w,w,(n,5)); b=z[:,2:]+np.array([-p,0,0])
    a=np.zeros((n,3)); a[:,1:]=z[:,:2]
    def gap(x):
        a[:,0]=x; c=a+b-K
        return energy(a)+energy(b)-energy(c)-k
    lo=np.full(n,p-w); hi=np.full(n,p+w)
    ok=(gap(lo)<=0)&(gap(hi)>=0)
    for _ in range(42):
        md=(lo+hi)/2; pos=gap(md)>0
        hi=np.where(pos,md,hi);lo=np.where(pos,lo,md)
    root=(lo+hi)/2; res=gap(root); c=a+b-K
    jac=a[:,0]/energy(a)-c[:,0]/energy(c)
    weight=bump(a-np.array([p,0,0]),w)*bump(b-np.array([-p,0,0]),w)*bump(c-np.array([0,0,-k]),w)
    active=ok&(weight>0)
    co=kernel(a,b,-c)
    assert np.all(jac[active]>0) and np.all(co[active]<0)
    vals=np.where(active,weight*co/jac,0.)
    v=(2*w)**5
    return {'seed':seed,'samples':n,'width':w,'active':int(active.sum()),'max_residual':float(np.max(abs(res[active]))),'kernel_min':float(co[active].min()),'kernel_max':float(co[active].max()),'unnormalized_density':float(v*vals.mean()),'mc_standard_error':float(v*vals.std(ddof=1)/math.sqrt(n))}
def phase():
    delta=1/1024; t=math.exp(math.pi/(16*delta)) # avoid overflow, smaller phase at huge t
    # exact phase-slip time represented in log coordinate, no overflow
    ell=np.linspace(0,math.pi/delta,10001)
    w=np.exp(1j*delta*ell); corrected=w*np.exp(-1j*delta*ell)
    return {'max_uncorrected_error':float(np.max(abs(w-1))), 'max_phase_corrected_error':float(np.max(abs(corrected-1)))}
def integrate(v,r):
    return np.r_[0,np.cumsum((v[1:]+v[:-1])*np.diff(r)/2)]
def radial(n,N,eps=.025,g=.15):
    r=np.linspace(0,3,n);z=r/3
    chi=np.where(z<1,(1-z*z)**6,0.)
    chip=-4*z*(1-z*z)**5
    j=np.arange(1,N+1); weights=2.**(-j*j); freq=2.**j
    f=eps*chi*np.sum(weights[:,None]*np.cos(freq[:,None]*r),axis=0)
    fp=eps*(chip*np.sum(weights[:,None]*np.cos(freq[:,None]*r),axis=0)-chi*np.sum((weights*freq)[:,None]*np.sin(freq[:,None]*r),axis=0))
    V=f*f/2+g*f**3/(1+f*f)
    a=np.pi*fp*fp;b=2*np.pi*V
    def newton(src):
        I=integrate(r*r*src,r);J=integrate(r*src,r)
        return np.divide(I,r,out=np.zeros_like(r),where=r>0)+J[-1]-J
    A=newton(a).max();B=newton(b).max();q=A+80*B
    assert 2*A+32*B<.25 and q<.625
    psi=np.ones_like(r)
    for it in range(100):
        new=1+newton(a*psi+b*psi**5)
        if np.max(abs(new-psi))<1e-13: psi=new;break
        psi=new
    residual=float(np.max(abs(psi-1-newton(a*psi+b*psi**5))))
    mass=2*integrate(r*r*(a*psi+b*psi**5),r)[-1]
    return {'N':N,'grid':n,'A':float(A),'B':float(B),'q_upper':float(q),'psi_max':float(psi.max()),'mass':float(mass),'residual':residual}
def main():
    dens=[density(30,40000,.025), density(31,80000,.025),density(32,40000,.0125)]
    assert all(d['unnormalized_density']+10*d['mc_standard_error']<0 for d in dens)
    return {'scope':'exact plane wave algebra + synthetic packet coarea quadrature + radial constraint iteration, not actual Einstein evolution or detector fit','exact':resonance(),'localized_density':dens,'phase':phase(),'radial':[radial(n,N) for n,N in [(2001,3),(4001,3),(4001,5)]]}
if __name__=='__main__': print(json.dumps(main(),indent=2,sort_keys=True))
