"""Deterministic synthetic algebra/geometric-model checks; no GR PDE or detector data."""
from fractions import Fraction as F
from decimal import Decimal as D, localcontext
from itertools import product
import random, math, json
from pathlib import Path
rng=random.Random(3800)
def q():return F(rng.randint(-200,200),rng.randint(1,31))
counts={"quadrature":0,"phase_rotation":0,"frame_and_odd":0,"truncated_energy":0,"radial_exact":0,"radial_tail_decimal":0,"shift_model_numeric":0}
for _ in range(500):
    a,b,c,d=q(),q(),q(),q()
    v=(a+d)**2+(b-c)**2+(a-d)**2+(b+c)**2
    assert v==2*(a*a+b*b+c*c+d*d) and v>=2*(c*c+d*d)
    counts["quadrature"]+=1
    t=q(); C=(1-t*t)/(1+t*t); S=2*t/(1+t*t)
    assert C*C+S*S==1 and (C*a-S*b)**2+(S*a+C*b)**2==a*a+b*b
    counts["phase_rotation"]+=1
    e=F(rng.randint(1,50),100); u=q()
    N=lambda e:e*e*b+e**3*c
    U=lambda e:(1+e*e*a)*N(e)
    assert U(e)-N(e)==e**4*(a*b+e*a*c)
    assert (U(e)-U(-e))/(2*e**3)==c+e*e*a*c
    assert (1+e*a)*N(e)==e*e*b+e**3*(c+a*b)+e**4*a*c
    assert e*e*b*(u+e*e*a)+e**3*c*(u+e*e*a)-N(e)*u==e**4*(b*a+e*c*a)
    r,s=e**4*q(),e**4*q(); C=max(abs(r),abs(s))/e**4
    assert abs((r-s)/(2*e**3))<=C*e
    counts["frame_and_odd"]+=5
    assert N(e)**2+N(-e)**2==2*(e**4*b*b+e**6*c*c)
    assert N(e)**2-N(-e)**2==4*e**5*b*c
    counts["truncated_energy"]+=2
    R0=F(rng.randint(1,100),10); M=R0*F(rng.randint(-25,25),100); r=R0+abs(q())
    val=4*M*M/(r*(r-2*M))
    assert r/(r-2*M)-1-2*M/r==val
    assert 0<=val<=8*M*M/(r*r)
    counts["radial_exact"]+=2
def dec(f):return D(f.numerator)/D(f.denominator)
with localcontext() as ctx:
    ctx.prec=70
    max_ratio=D(0)
    for _ in range(500):
        R0=F(rng.randint(1,100),10); M=R0*F(rng.randint(-25,25),100); R=R0*F(rng.randint(100,100000),100)
        r0,m,r=map(dec,(R0,M,R)); rem=2*m*((1-2*m/r).ln()-(1-2*m/r0).ln())
        tail=-2*m*(1-2*m/r).ln()
        assert 0<=rem<=8*m*m/r0+D("1e-60")
        assert 0<=tail<=8*m*m/r+D("1e-60")
        if m: max_ratio=max(max_ratio,tail/(8*m*m/r))
        counts["radial_tail_decimal"]+=2
# Test explicit smooth periodic model in a fixed L2 period, demonstrating translation bound.
n=4096; grid=[2*math.pi*i/n for i in range(n)]
base=lambda u:math.cos(u)+.2*math.sin(3*u)
cub=lambda u:.7*math.sin(u)-.1*math.cos(2*u)
norm=lambda xs:math.sqrt(2*math.pi*sum(x*x for x in xs)/n)
N2prime=math.sqrt(math.pi*(1+.6**2)); N3prime=math.sqrt(math.pi*(.7**2+.2**2))
errors=[]
for e in [0.2,0.1,0.05,0.025,0.0125]:
    shift=.3*e*e
    err=norm([e*e*(base(u+shift)-base(u))+e**3*(cub(u+shift)-cub(u)) for u in grid])
    bound=.3*e**4*N2prime+.3*e**5*N3prime
    assert 0<err<=bound*(1+1e-10)
    errors.append({"epsilon":e,"error":err,"bound":bound,"error_over_e4":err/e**4});counts["shift_model_numeric"]+=1
result={"counts":counts,"total":sum(counts.values()),"max_radial_tail_bound_ratio":str(max_ratio),"periodic_shift_model":errors,"scope":"Synthetic exact rational, high-precision radial model and smooth periodic retiming checks. No coupled Einstein–scalar solution or observational evidence."}
Path(__file__).with_name("rs38_results.json").write_text(json.dumps(result,indent=2)+"\n")
print(json.dumps(result,indent=2))
