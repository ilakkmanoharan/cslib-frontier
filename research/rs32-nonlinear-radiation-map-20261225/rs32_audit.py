"""RS-32 synthetic reproducibility audit. No continuum constraint, PDE or detector simulation."""
import json
import math
import mpmath as mp

mp.mp.dps = 70
d = mp.mpf
a,b,c,f,L = map(d, ["0.3","0.4","0.1","0.7","0.5"])
U=L*(a+b); W=L*c; Z=L*(a+5*b)*U
Q=L*((a+5*b)*W+5*c*U-c*f*f)
rows=[]
for e in map(d,["0.1","0.05","0.025","0.0125","0.00625","-0.0125"]):
    def T(x):
        return 1+L*(e**2*a*x+(e**2*b+e**3*c/(1+e**2*f*f))*x**5)
    x=d(1)
    for it in range(1000):
        y=T(x)
        if abs(y-x)<d("1e-65"):
            x=y
            break
        x=y
    else:
        raise RuntimeError("fixed-point convergence failure")
    p=1+e**2*U+e**3*W+e**4*Z
    residual=abs(T(p)-p)
    err=abs(x-p)
    # Bound contraction on [1/2,3/2].
    q=L*(abs(e**2*a)+5*abs(e**2*b+e**3*c/(1+e**2*f*f))*d("1.5")**4)
    assert q<d(".5") and d(".5")<=p<=d("1.5") and d(".5")<=x<=d("1.5")
    assert err <= residual/(1-q)+d("1e-60")
    rows.append(dict(e=str(e),fixed_point=mp.nstr(x,18),q=float(q),
        abs_error=float(err),residual=float(residual),signed_error_over_e5=float((x-p)/e**5)))
assert abs(rows[4]["signed_error_over_e5"]-float(Q))<0.01

# A smooth bump with exactly normalized integral; change of variables s=e^2 t.
chi=lambda s: mp.exp(-1/((s-1)*(2-s))) if 1<s<2 else d(0)
normal=mp.quad(chi,[1,d("1.5"),2])
late=[]
for e in map(d,["0.2","0.1","0.05","-0.1"]):
    val=mp.quad(lambda t: e**5*chi(e*e*t)/normal,[1/e**2,d("1.5")/e**2,2/e**2])
    assert abs(val-e**3)<d("1e-58")
    late.append(dict(e=str(e),support_start=float(1/e**2),integral=float(val),expected=float(e**3)))

# Normalized L2 Gaussian B, exact overlap exp(-shift^2/4).
delays=[]
for e in [.1,.05,.025]:
    for ell in [1.,10.,1/(2*e*e),5/(2*e*e)]:
        sh=2*e*e*ell
        distance=math.sqrt(2*(-math.expm1(-sh*sh/4)))
        delays.append(dict(e=e,logR=ell,shift=sh,relative_L2_distance=distance))

# Euclidean synthetic waveform example with a nonzero interference term.
dot=lambda x,y: sum(i*j for i,j in zip(x,y))
add=lambda x,y: [i+j for i,j in zip(x,y)]
scale=lambda s,x: [s*i for i in x]
norm=lambda x: math.sqrt(dot(x,x))
B=[1.,.3]; A=[.4,.8]; C=[.2,-.1]; err=[.1,-.2]; D=norm(err)
odd=[]
for e in [.1,.05,.025,.0125]:
    common=add(scale(e**2,B),scale(e**4,C))
    np=add(add(common,scale(e**3,A)),scale(e**5,err))
    nm=add(add(common,scale(-e**3,A)),scale(-e**5,err))
    gap=norm(add(np,scale(-1,nm)))
    lower=2*e**3*norm(A)-2*D*e**5
    assert gap>=lower-1e-15
    energy=dot(np,np)-dot(nm,nm)
    odd.append(dict(e=e,gap=gap,lower=lower,energy_gap=energy,energy_gap_over_e5=energy/e**5,
                    leading_energy_gap_over_e5=4*dot(B,A)))

out=dict(scope="scalar contraction and synthetic waveform audit only; not numerical relativity",
    U=float(U),W=float(W),Z=float(Z),predicted_fifth_coefficient=float(Q),
    scalar_contraction=rows,escaping_source=late,optical_delay=delays,odd_waveform=odd)
print(json.dumps(out,indent=2))
