#!/usr/bin/env python3
"""RS-29 reproducible numerical illustrations; not a spacetime solver.
Requires Python 3 and NumPy. Deterministic seed, no detector data."""
import json
import math
import numpy as np

def run_scalar(dt, n=96, duration=8.0):
    # Periodic 1D Fourier-Galerkin scalar, m=1, g=.15, projected nonlinear force.
    # A finite-dimensional comparison model, not the 3+1 Einstein-matter PDE.
    g = .15
    x = 2*np.pi*np.arange(n)/n
    k = np.fft.fftfreq(n, 1/n)
    keep = np.abs(k) <= 24
    high = (np.abs(k) >= 6) & keep
    def proj(z):
        return np.fft.ifft(np.fft.fft(z)*keep).real
    def force(u):
        return u*u*(3+u*u)/(1+u*u)**2
    def rhs(y):
        u,v = y
        return np.array([v, np.fft.ifft(-k*k*np.fft.fft(u)).real-u-g*proj(force(u))])
    def energy(y):
        u,v=y
        ux=np.fft.ifft(1j*k*np.fft.fft(u)).real
        return np.mean((v*v+ux*ux+u*u)/2+g*u**3/(1+u*u))
    def high_energy(y):
        u,v=y
        U,V=np.fft.fft(u)/n,np.fft.fft(v)/n
        return float(np.sum((abs(V[high])**2+(1+k[high]**2)*abs(U[high])**2)/2))
    def flux(y):
        u,v=y
        V,F=np.fft.fft(v)/n,np.fft.fft(force(u))/n
        return -g*float(np.real(np.vdot(V[high], F[high])))
    y=np.array([.15*np.cos(2*x)+.08*np.cos(3*x),np.zeros(n)])
    initial=energy(y); initial_hi=high_energy(y); maxerr=0.; total=0.; signed=0.; last=flux(y)
    for _ in range(round(duration/dt)):
        a=rhs(y); b=rhs(y+dt*a/2); c=rhs(y+dt*b/2); d=rhs(y+dt*c)
        y=y+dt*(a+2*b+2*c+d)/6
        f=flux(y); total+=dt*(abs(f)+abs(last))/2; signed+=dt*(f+last)/2; last=f
        maxerr=max(maxerr,abs(energy(y)-initial)/initial)
    final_hi=high_energy(y)
    residual=abs(final_hi-initial_hi-signed)
    assert maxerr < 2e-5 and residual < 1e-8
    return dict(dt=dt, initial_energy=float(initial), max_relative_energy_drift=float(maxerr),
                initial_high_energy=initial_hi, final_high_energy=final_hi,
                integrated_absolute_high_flux=total, integrated_signed_high_flux=signed,
                flux_balance_residual=residual)

def audit():
    rng=np.random.default_rng(29)
    p,q=rng.normal(size=(2,10000,3))
    m=1.0
    e,f=np.sqrt(m*m+np.sum(p*p,axis=1)),np.sqrt(m*m+np.sum(q*q,axis=1))
    plus=(e+f)**2-np.sum((p+q)**2,axis=1)
    minus=(e-f)**2-np.sum((p-q)**2,axis=1)
    assert plus.min()>=4-1e-11 and minus.max()<=1e-11
    E=math.sqrt(5); recoil=(4*E*E-1)/(4*E)
    assert abs((2*E-recoil)**2-recoil**2-1)<1e-12
    x=np.linspace(-100,100,100001)
    F=x*x*(3+x*x)/(1+x*x)**2
    Fp=2*x*(3-x*x)/(1+x*x)**3
    assert np.all(F>=0) and np.all(F<=3*x*x+1e-12)
    assert np.all(abs(Fp)<=6*abs(x)+1e-12)
    # Dirichlet cube truncated eigenvalue spectrum: comparison envelope only.
    lam=np.pi**2*np.sum(np.indices((25,25,25)).reshape(3,-1).T.__add__(1)**2,axis=1)
    B=1.03
    heat=[]
    for s in [.001,.01,.1]:
        lo=float(np.exp(-s*B**2*lam).sum())
        middle=float(np.exp(-s*lam).sum())
        hi=float(np.exp(-s*B**-6*lam).sum())
        assert lo<=middle<=hi
        heat.append(dict(s=s, lower=lo, flat=middle,upper=hi))
    runs=[run_scalar(.01),run_scalar(.005)]
    assert abs(runs[0]["final_high_energy"]-runs[1]["final_high_energy"])<1e-8
    return dict(scope="Numerical examples only; no detector data or Einstein evolution",
                seed=29, mass_shell_pairs=10000, sum_min=float(plus.min()),
                difference_max=float(minus.max()), recoil_null_frequency=recoil,
                scalar_force_grid_points=len(x), heat_envelope=heat, periodic_scalar_runs=runs,
                phase_slip={"delta":1/1024,"time":math.pi*1024,"difference":2.0},
                horizon_example={"r":2,"omega":1,"potential":.001,
                  "outer_derivative":-1/8+4*math.pi*.001, "area_upper_for_M_1_1":16*math.pi*1.1**2})
if __name__=="__main__":
    print(json.dumps(audit(),indent=2,sort_keys=True))
