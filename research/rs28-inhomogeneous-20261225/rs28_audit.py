"""RS-28 independent checks: 3-D conformal constraint, matched nonlinear
source, radial puncture horizon and compact-source TT reduction.
Python 3; numpy, scipy, sympy. Finite quadrature, NOT a full Einstein evolution."""
import os
os.environ.setdefault("OPENBLAS_NUM_THREADS","1")
os.environ.setdefault("OMP_NUM_THREADS","1")
import numpy as np
from scipy.signal import fftconvolve
from scipy.integrate import cumulative_trapezoid, trapezoid, quad
import sympy as S
KAPPA=1.; MU2=1.; G=.5

def V(u,g=G): return MU2*u*u/2+g*u**3/(1+u*u)
def F(u,g=G): return MU2*u+g*u*u*(3+u*u)/(1+u*u)**2

def bump(s):
    # smooth plateau |s|<=1/2, compact support |s|<1.
    a=np.abs(s); y=np.zeros_like(a); dy=np.zeros_like(a)
    y[a<=.5]=1
    i=(a>.5)&(a<1); q=a[i]; A=np.exp(-1/(1-q)); B=np.exp(-1/(q-.5))
    y[i]=A/(A+B)
    dy[i]=(-A*B*((1-q)**-2+(q-.5)**-2)/(A+B)**2)*np.sign(s[i])
    return y,dy

def symbolic():
    p,W,Vv,k,D=S.symbols('p W V k D',positive=True)
    rhs=k*p*W/8+k*p**5*Vv/4
    assert S.simplify(8*rhs/p**5-k*(W/p**4+2*Vv))==0
    x,y,B=S.symbols('x y B',real=True)
    assert S.expand(x**5-y**5-(x-y)*(x**4+x**3*y+x*x*y*y+x*y**3+y**4))==0
    M,c,r=S.symbols('M c r',positive=True)
    psi=1+c+M/(2*r); rh=M/(2*(1+c))
    H=S.simplify((2/r+4*S.diff(psi,r)/psi)/psi**2)
    assert S.simplify(H.subs(r,rh))==0
    assert S.simplify((r*psi**2).subs(r,rh)-2*M*(1+c))==0
    t,g,d,k=S.symbols('t g d k',real=True)
    h=-k*g*d*t**4/2
    assert S.simplify(S.diff(h,t,2)+6*k*g*d*t*t)==0
    print("Symbolic: Hamiltonian reduction, fifth-power factor, puncture mean curvature/area, localized TT early-time source PASS")

def solve_cart(n,amp=.08,g=G):
    extent=1.25; x=np.linspace(-extent,extent,n); h=x[1]-x[0]
    X,Y,Z=np.meshgrid(x,x,x,indexing='ij')
    r=np.sqrt(X*X+Y*Y+Z*Z)
    chi,dchi=bump(r)
    k=4.
    wave=np.cos(k*X)+.4*np.cos(k*Y)
    phi=amp*chi*wave
    invr=np.divide(1.,r,out=np.zeros_like(r),where=r>0)
    dx=amp*(dchi*X*invr*wave-chi*k*np.sin(k*X))
    dy=amp*(dchi*Y*invr*wave-.4*chi*k*np.sin(k*Y))
    dz=amp*dchi*Z*invr*wave
    grad2=dx*dx+dy*dy+dz*dz
    A=KAPPA*grad2/8; B=KAPPA*V(phi,g)/4
    C=.5 # exact Newton operator sup norm for support in unit ball
    alpha=C*A.max(); beta=C*B.max()
    q=alpha+80*beta
    assert 2*alpha+32*beta<1 and q<1
    u=np.arange(-(n-1),n)*h; xx,yy,zz=np.meshgrid(u,u,u,indexing='ij')
    rr=np.sqrt(xx*xx+yy*yy+zz*zz)
    kernel=np.divide(h**3/(4*np.pi),rr,out=np.zeros_like(rr),where=rr>0)
    # Volume-equivalent spherical self-cell quadrature; refine n to test.
    kernel[n-1,n-1,n-1]=.5*(3*h**3/(4*np.pi))**(2/3)
    psi=np.ones_like(phi)
    for it in range(200):
        new=1+fftconvolve(A*psi+B*psi**5,kernel,mode='same')
        err=np.max(np.abs(new-psi)); psi=new
        if err<2e-13: break
    src=A*psi+B*psi**5
    residual=np.max(np.abs(psi-1-fftconvolve(src,kernel,mode='same')))
    lap=sum(np.roll(psi,1,axis=j)+np.roll(psi,-1,axis=j)-2*psi for j in range(3))/h**2
    interior=(slice(2,-2),)*3
    pde=np.sqrt(np.mean((-lap[interior]-src[interior])**2))
    mass=2*h**3*np.sum(src)/(4*np.pi)
    curvature=KAPPA*(grad2/psi**4+2*V(phi,g))
    assert residual<1e-11 and psi.min()>=1-1e-12 and psi.max()<2
    assert curvature.min()>=-1e-12
    print(f"cart n={n}, A={amp}, g={g}: q_analytic_bound={q:.9g}, iter={it+1}, discrete_fixed_residual={residual:.3g}, FD_PDE_RMS={pde:.9g}, psi_center={psi[n//2,n//2,n//2]:.10g}, ADM_quadrature={mass:.10g}, R_peak={curvature.max():.9g}")
    return psi, mass, pde, phi, grad2, (dx,dy,dz),h

def convergence():
    errors=[]; masses=[]
    for n in (25,37,49):
        _,m,err,*_=solve_cart(n);errors.append(err);masses.append(m)
    assert errors[2]<errors[1]<errors[0]
    print("FD Hamiltonian residual decreases under Cartesian refinement",errors)
    print("ADM mass quadrature sequence",masses)
    # Matched g vs 0: conformal difference is cubic in amp.
    ds=[]
    for a in (.08,.04,.02):
        p1,*_=solve_cart(37,a,G);p0,*_=solve_cart(37,a,0.)
        d=np.max(np.abs(p1-p0));ds.append(d)
        print(f"matched-conformal g-minus-free amp={a}: sup={d:.9g}; divided by amp^3={d/a**3:.9g}")
    assert 6<ds[0]/ds[1]<10 and 6<ds[1]/ds[2]<10

def radial(n):
    M=.6; R0=1.2; R1=2.4; a=.035
    r=np.linspace(R0,R1,n); s=(r-(R0+R1)/2)/((R1-R0)/2)
    chi,dchi=bump(s)
    phi=a*chi; grad=a*dchi/((R1-R0)/2)
    A=KAPPA*grad*grad/8; B=KAPPA*V(phi)/4
    P=1+M/(2*R0); C=R1**2/2
    q=C*(max(A)+5*max(B)*(P+1)**4)
    assert q<1 and C*(max(A)*(P+1)+max(B)*(P+1)**5)<1
    base=1+M/(2*r); w=np.zeros_like(r)
    def integrate(src):
        m=cumulative_trapezoid(r*r*src,r,initial=0)
        inv=cumulative_trapezoid(r*src,r,initial=0)
        return m/r + inv[-1]-inv,m[-1],inv[-1],m
    for it in range(200):
        psi=base+w
        ww,_,_,_=integrate(A*psi+B*psi**5)
        err=max(abs(ww-w));w=ww
        if err<2e-14: break
    psi=base+w; ww,Cmass,c,mr=integrate(A*psi+B*psi**5)
    res=max(abs(ww-w))
    rh=M/(2*(1+c)); areal=2*M*(1+c); ADM=M+2*Cmass
    assert res<1e-11 and rh<R0 and R0>M/2+2*Cmass
    assert min(r*(1+w)-M/2-2*mr)>0
    assert ADM>=areal/2
    print(f"puncture n={n}: q_bound={q:.9g}, fixed_res={res:.3g}, c={c:.12g}, C={Cmass:.12g}, rho_h={rh:.12g}, R_h={areal:.12g}, ADM={ADM:.12g}, mass_gap={ADM-areal/2:.12g}")
    return np.array([c,Cmass,rh,areal,ADM])

def localized_tt():
    # F(x)=b(x/Lx)b(y/Ly)b(z/Lz), b smooth even compact.
    # Fourier at q=(0,0,qz): D = integral F(F_x^2-F_y^2)cos(qz z).
    Lx=.5; Ly=1.; Lz=.8; qz=.75
    def b(s): return float(bump(np.array([s]))[0][0])
    def db(s): return float(bump(np.array([s]))[1][0])
    I=quad(lambda s:b(s)**3,-1,1,points=[-.5,.5],epsabs=1e-12)[0]
    J=quad(lambda s:b(s)*db(s)**2,-1,1,points=[-.5,.5],epsabs=1e-12)[0]
    Q=quad(lambda s:b(s)**3*np.cos(qz*Lz*s),-1,1,points=[-.5,.5],epsabs=1e-12)[0]
    D=I*J*Q*Lz*(Ly/Lx-Lx/Ly)
    assert D>0
    print(f"localized TT: I={I:.10g}, J={J:.10g}, Q={Q:.10g}, D={D:.10g}, h_cubic/t^4/eps^3={-KAPPA*G*D/2:.10g}; matched free g=0 gives zero")
    print("This is a Fourier TT Cauchy perturbation, not a far-zone observed strain.")

if __name__=="__main__":
    symbolic();convergence()
    a=radial(401);b=radial(801);c=radial(1601)
    assert np.max(abs(c-b))<=np.max(abs(b-a))+1e-10
    localized_tt()
    print("PASS: finite constraint, horizon and localized-source audits; no nonlinear 3+1 evolution or detector validation claimed.")
