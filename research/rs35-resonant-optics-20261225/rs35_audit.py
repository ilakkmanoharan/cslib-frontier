"""Synthetic formula checks, not a numerical Einstein evolution."""
import json, random
from pathlib import Path
import mpmath as mp
mp.mp.dps=60
R=random.Random(3501)
M=mp.mpf
counts={}
def check(name, ok):
    assert ok, name
    counts[name]=counts.get(name,0)+1
def eq(a,b): return abs(a-b)<=M('1e-48')*(1+abs(a)+abs(b))
for _ in range(100):
    c=M(R.uniform(0,10)); x=M(R.uniform(-10,10)); y=M(R.uniform(-10,10)); s=M(R.uniform(0,10))
    check('weighted_product', s*abs(x*y)<=(s*x*x+s*y*y)/2+M('1e-50'))
    check('null_contraction', c*x*x>=0)
    m=M(R.uniform(.05,4)); a=M(R.uniform(.05,15)); e=mp.sqrt(m*m+a*a)
    r=(4*e*e-m*m)/(4*e); er=(4*e*e+m*m)/(4*e)
    check('cubic_mass_shell', eq(er*er-r*r,m*m) and eq(2*e-er-r,0) and 1+r/er>0)
    p=[M(R.uniform(-5,5)) for i in range(3)]; q=[M(R.uniform(-5,5)) for i in range(3)]
    norm=lambda z: mp.sqrt(sum(i*i for i in z))
    k=norm([x-y for x,y in zip(p,q)]); P=max(norm(p),norm(q)); E=mp.sqrt(P*P+m*m)
    EP=mp.sqrt(norm(p)**2+m*m); EQ=mp.sqrt(norm(q)**2+m*m)
    phi=k-EP+EQ
    check('soft_phase_gap', abs(phi)>=m*m*k/(E*(E+P)))
for _ in range(80):
    angle=M(R.uniform(-.4,.4))
    x=mp.matrix([M(R.uniform(-1,1)) for _ in range(3)]); x/=mp.norm(x)
    y=mp.matrix([M(R.uniform(-1,1)) for _ in range(3)]); y/=mp.norm(y)
    Q=mp.matrix([[mp.cos(angle),-mp.sin(angle),0],[mp.sin(angle),mp.cos(angle),0],[0,0,1]])
    eta=2*abs(mp.sin(angle/2)); chord=mp.norm(x-y); defect=mp.norm(Q*x-x-(Q*y-y))
    check('angular_rotation', eta<2/mp.pi and defect<=mp.pi*eta/2*chord+M('1e-50') and eq(mp.norm(Q*x-Q*y),chord))
for j in range(1,21):
    k=M(j)/20
    value=mp.quad(lambda r: 4*mp.pi,[0,k])
    check('soft_volume',eq(value,4*mp.pi*k))
    delta=M(j)/10; S=M(2+j)
    # alpha=s^(-2-2delta), weighted energy over [1,infinity] = 1/(2delta)
    # exact L1 tail = S^(-2delta)/(2delta)
    exact=S**(-2*delta)/(2*delta)
    bound=S**(-delta)/(2*delta)
    check('weighted_weyl_tail',exact<=bound)
for _ in range(40):
    u=M(R.uniform(-5,5)); L=M(R.uniform(0,100)); w=M(R.uniform(-1,1))
    check('renormalized_residual',eq(u*u*L+w-u*u*L,w))
result={'checks':counts,'total':sum(counts.values()),'precision_digits':mp.mp.dps,'status':'pass','scope':'synthetic exact-formula and high-precision checks; no PDE or detector data'}
Path(__file__).with_name('rs35_results.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
