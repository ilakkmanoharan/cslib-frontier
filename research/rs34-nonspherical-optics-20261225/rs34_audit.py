"""RS-34 synthetic mathematical checks; no Einstein PDE/detector simulation."""
import json, itertools, random
import mpmath as mp
mp.mp.dps=60
rng=random.Random(3401)
tol=mp.mpf("1e-48")
def vec(): return [mp.mpf(rng.randint(-50,50))/10 for _ in range(3)]
def dot(p,q): return sum(a*b for a,b in zip(p,q))
def norm(p): return mp.sqrt(dot(p,p))
def plus(p,q,sign=1): return [a+sign*b for a,b in zip(p,q)]
def assertclose(x,y): assert abs(x-y) <= tol*(1+abs(x)+abs(y)),(x,y)
stats={}
# Exact null quadratic in outgoing branch including A=0 and C sign changes.
min_dis=mp.inf; max_err=mp.mpf(0)
for A,B,C in itertools.product(map(mp.mpf,["0","0.5","1","1.2"]),map(mp.mpf,["-0.7","-1","-1.4"]),map(mp.mpf,["-0.1","0","0.025","0.1","0.2"])):
    d=B*B-A*C
    assert d>=(-B)**2/2
    s=mp.sqrt(d); pr=C/(-B+s)
    assertclose(A*pr*pr+2*B*pr+C,0)
    assertclose(A*pr+B,-s)
    assert abs(pr)<=abs(C)/(-B)+tol
    min_dis=min(min_dis,d);max_err=max(max_err,abs(A*pr*pr+2*B*pr+C))
stats["optical_root"]={"cases":60,"min_discriminant":str(min_dis),"max_abs_eikonal_residual":str(max_err)}
# Translated optical cone and asymptotic residual.
count=0; maxratio=mp.mpf(0)
for r in map(mp.mpf,[2,4,16,128,1024]):
    for _ in range(20):
        a=vec(); a=[x/(1+norm(a)) for x in a]
        w=vec()
        if not norm(w): continue
        w=[x/norm(w) for x in w]
        d=norm(plus([r*x for x in w],a,-1));aw=dot(a,w)
        tail=r-d-aw
        assertclose(tail,-(dot(a,a)-aw*aw)/(d+r-aw))
        assert abs(tail)<=dot(a,a)/r+tol
        if norm(a): maxratio=max(maxratio,r*abs(tail)/dot(a,a))
        count+=1
stats["translated_cone"]={"cases":count,"max_scaled_tail_ratio":str(maxratio)}
count=0; mingap=mp.inf; max_identity=mp.mpf(0)
for _ in range(160):
    p,q=vec(),vec();a,b=norm(p),norm(q)
    if a*b==0:continue
    m=mp.mpf("0.7");ep=mp.sqrt(m*m+a*a);eq=mp.sqrt(m*m+b*b);P=max(a,b); E=mp.sqrt(m*m+P*P)
    k=norm(plus(p,q));j=norm(plus(p,q,-1))
    assert ep+eq-k>=4*m*m/(ep+eq+k)-tol
    assert j-abs(ep-eq)>=m*m*j/(E*(E+P))-tol
    c=dot(p,q)/(a*b)
    de=(a+b-k)*(a+b+k)-2*a*b*(1-c)
    assertclose(de,0)
    assertclose((j-abs(a-b))*(j+abs(a-b)),2*a*b*(1-c))
    if abs(a+b-k)>tol: assertclose(a*b*(1-c)/(a+b-k),(a+b+k)/2)
    mingap=min(mingap,ep+eq-k);max_identity=max(max_identity,abs(de));count+=1
stats["phase_gap"]={"cases":count,"min_same_sign_gap":str(mingap),"max_identity_residual":str(max_identity)}
# Jacobi matrix J diagonal, s0=1, J_a = s-a(s-2+1/s), T_a=2a/(s^3 J_a).
cases=0
for a in map(mp.mpf,["0.01","0.05","0.15","0.3"]):
    K=a/(1-a);assert K<mp.log(2)
    for s in map(mp.mpf,[1,2,4,16,128,1024]):
        J=(1-a)*s+2*a-a/s
        T=2*a/(s**3*J)
        assertclose(-2*a/s**3+T*J,0)
        assert 2-mp.exp(K)<=J/s<=mp.exp(K)
        Yinf=1-a
        bound=mp.exp(K)*(a/(1-a)/s**2+2*a/(1-a)*(1-1/s)/s)
        assert abs(J/s-Yinf)<=bound+tol
        cases+=1
stats["jacobi"]={"cases":cases,"model":"diagonal analytic Jacobi screen; K upper bound a/(1-a)"}
# Normal form exact identity using a fixed frequency and scalar profile b=(1+t)^-2.
for ph in map(mp.mpf,["0.03","0.2","1","4"]):
    for T in map(mp.mpf,["0.5","2","5"]):
        Q=lambda t:mp.exp(1j*t*ph)/((1+t)**2*1j*ph)
        G=lambda t:2*mp.exp(1j*t*ph)/((1+t)**3*1j*ph)
        f=lambda t:mp.exp(1j*t*ph)/(1+t)**2
        assertclose(mp.quad(f,[0,T]),Q(T)-Q(0)+mp.quad(G,[0,T]))
stats["normal_form"]={"cases":12}
# Projection invariance for synthetic angular bins with a derivative direction b.
cases=0
for _ in range(30):
    A,b=vec(),vec()
    if norm(b)==0:continue
    c=dot(A,b)/dot(b,b); P=plus(A,[c*v for v in b],-1)
    a=mp.mpf(rng.randint(-20,20))/5
    shifted=plus(A,[a*v for v in b],-1)
    assertclose(dot(P,b),0);assertclose(dot(shifted,shifted),dot(P,P)+(c-a)**2*dot(b,b))
    cases+=1
stats["retiming_quotient"]={"cases":cases}
print(json.dumps({"precision_digits":mp.mp.dps,"seed":3401,"status":"PASS","scope":"synthetic mathematical checks only","checks":stats},indent=2))
