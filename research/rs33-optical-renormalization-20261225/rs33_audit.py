"""Synthetic radial-optical/normal-form checks only; no Einstein PDE solver."""
import json
from pathlib import Path
import mpmath as mp
mp.mp.dps = 60
R0 = mp.mpf(1)
def M(e): return mp.mpf('.3')*e**2+mp.mpf('.08')*e**3
def remainder(e,R): return 2*M(e)*(mp.log1p(-2*M(e)/R)-mp.log1p(-2*M(e)/R0))
def tail(e,R): return -2*M(e)*mp.log1p(-2*M(e)/R)
def residual(e,r): return 4*M(e)**2/(r*(r-2*M(e)))
def radial_flow(e,r,w): return mp.asinh(mp.sinh(w)*mp.exp(e**2*(1/R0-1/r)))
def flow_limit(e,w): return mp.asinh(mp.sinh(w)*mp.exp(e**2/R0))
optical=[]; transport=[]
for es in ['-.2','-.1','0','.1','.2']:
    e=mp.mpf(es)
    for R in map(mp.mpf,[1,2,10,100,1000]):
        assert 4*M(e)<R
        exact=R/(R-2*M(e))-1-2*M(e)/R
        assert abs(exact-residual(e,R)) < mp.mpf('1e-55')
        v=tail(e,R)
        assert 0<=v<=8*M(e)**2/R
        scaled = [R*abs(mp.diff(lambda x: tail(x,R),e,j)) for j in range(6)]
        optical.append(dict(e=str(e),R=str(R),tail=float(v),bound=float(8*M(e)**2/R),scaled_derivative_tail=[float(x) for x in scaled]))
        for w in map(mp.mpf,[-2,0,2]):
            z=radial_flow(e,R,w); zinf=flow_limit(e,w)
            assert abs(z-zinf)<=e**2/R
            ode=mp.diff(lambda r:radial_flow(e,r,w),R)-(e**2/R**2)*mp.tanh(z)
            assert abs(ode)<mp.mpf('1e-55')
            jac=mp.diff(lambda x:radial_flow(e,R,x),w)
            assert mp.exp(-e**2)<=jac<=mp.exp(e**2)
            ds=[R*abs(mp.diff(lambda x:flow_limit(x,w)-radial_flow(x,R,w),e,j)) for j in range(6)]
            transport.append(dict(e=str(e),R=str(R),u0=str(w),tail=float(abs(z-zinf)),scaled_derivative_tail=[float(x) for x in ds],jac=float(jac)))
normal=[]
e=mp.mpf('.2')
for T in [1,4,16,64]:
    T=mp.mpf(T)
    Q=lambda t:e**3*mp.sin(t)/(1+t)
    qprime=lambda t:e**3*(mp.cos(t)/(1+t)-mp.sin(t)/(1+t)**2)
    got=mp.quad(qprime,[0,T])
    assert abs(got-(Q(T)-Q(0)))<mp.mpf('1e-50')
    assert abs(Q(T))<=e**3/(1+T)
    normal.append(dict(T=float(T),integral=float(got),tail_bound=float(e**3/(1+T))))
# Independent coercivity and Lipschitz-slope sampling; analytic inequalities in paper.
m=mp.mpf(1); g=mp.mpf(1)/6
for k in range(-250,251):
    x=mp.mpf(k)/17
    v=m*m*x*x/2+g*x**3/(1+x*x)
    vdd=m*m+g*2*x*(3-x*x)/(1+x*x)**3
    assert 5*m*m*x*x/12<=v<=7*m*m*x*x/12
    assert m*m/2<=vdd<=3*m*m/2
summary=dict(scope="Synthetic radial exact identities and scalar model tests; no numerical relativity/detector data",precision_digits=mp.mp.dps,
 optical_cases=len(optical),transport_cases=len(transport),normal_form_cases=len(normal),potential_samples=501,
 optical_max_scaled_derivative_tail=[max(z['scaled_derivative_tail'][j] for z in optical) for j in range(6)],
 transport_max_scaled_derivative_tail=[max(z['scaled_derivative_tail'][j] for z in transport) for j in range(6)],
 optical=optical,transport=transport,normal_form=normal)
out=Path(__file__).with_name('rs33_results.json');out.write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps({k:v for k,v in summary.items() if k not in ['optical','transport','normal_form']},indent=2))
