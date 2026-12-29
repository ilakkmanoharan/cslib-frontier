"""Deterministic high-precision checks of restricted RS-36 formulas only."""
import json, random, mpmath as mp
mp.mp.dps=60
rng=random.Random(36)
counts={}
def ck(name, cond):
    assert cond,name
    counts[name]=counts.get(name,0)+1
def close(x,y):
    return abs(x-y) <= mp.mpf('1e-50')*(1+abs(x)+abs(y))
def q():
    return mp.mpf(rng.randint(-100,100))/13
for _ in range(100):
    m=abs(q())+1; g=q()/(1+abs(q()))*m*m/6; x=q()
    V=m*m*x*x/2+g*x**3/(1+x*x)
    ck('potential_nonnegative', V>=0)
    a=abs(q())+mp.mpf('.01'); u=q(); v=q()
    ck('weighted_young', 2*u*v <= a*u*u+v*v/a)
    aa=abs(q()); bb=abs(q())/20; cc=abs(q()); dd=abs(q())/20
    X=(aa+bb*cc)/(1-bb*dd); Y=(cc+dd*aa)/(1-bb*dd)
    ck('small_gain_sharp', close(X,aa+bb*Y) and close(Y,cc+dd*X))
    p=[q(),q(),q()]; r=[q(),q(),q()]
    ep=mp.sqrt(m*m+sum(z*z for z in p)); er=mp.sqrt(m*m+sum(z*z for z in r))
    ek=mp.sqrt(m*m+sum((z+w)**2 for z,w in zip(p,r)))
    ck('massive_phase_gap', ep+er-ek>=3*m*m/(ep+er+ek)-mp.mpf('1e-50'))
    e=mp.sqrt(m*m+x*x); R=(4*e*e-m*m)/(4*e); E=(4*e*e+m*m)/(4*e)
    D=2*e*E-m*m
    ck('cubic_shell_denominator', close(D,3*m*m/2+2*x*x))
    ck('cubic_channel_sum', close(2*x*x*(-6*g/D)*2,-24*g*x*x/D))
    eps=q()/100; f=q()
    lhs=m*m*eps**2*f**2/2+g*eps**3*f**3/(1+eps**2*f**2)
    ck('potential_remainder', close(lhs-(m*m*eps**2*f**2/2+g*eps**3*f**3),-g*eps**5*f**5/(1+eps**2*f**2)))
for j in range(1,41):
    # Exact homogeneous transport test: U(s) = U(1)s^{-p}.
    delta=mp.mpf(j)/100; p=3+delta; U=mp.mpf(j)/10
    for w in (2+2*delta,4+2*delta):
        gap=p-w/2; T=mp.mpf(2+j)
        integ=U*U*(1-T**(-2*gap))/(2*gap)
        ET=U*U*T**(-2*gap)
        ck('transport_energy_identity',close(ET+2*gap*integ,U*U))
print(json.dumps({'scope':'synthetic identities and inequalities; not a nonlinear Einstein solve or observation','precision_digits':60,'counts':counts,'total':sum(counts.values()),'status':'PASS'},indent=2))
