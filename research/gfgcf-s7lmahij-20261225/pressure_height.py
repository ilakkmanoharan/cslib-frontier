"""Exact finite certificates supporting H-I-J; no infinite-convergence inference."""
from fractions import Fraction as F
from collections import Counter
from math import gcd, prod, lcm
from audit import CATALOGUE, materialize, step
from gfg10pr7s import SHORTCUT, certificate, separation_modulus
from obstruction import cycle_threshold
import json, subprocess, sys

def centered_affine(z,r,h):
    m=z['m'];a=z['a'][r];b=z['b'][r]
    return F(m*b-a*r,m)+(1-F(a,m))*h

def best_center(z):
    """Maximum number of branch offsets simultaneously made zero by a single rational center."""
    m=z['m']; counts=Counter(); neutral=0
    for r,(a,b) in enumerate(zip(z['a'],z['b'])):
        if a==m:
            neutral+=b==r
        else:
            counts[F(m*b-a*r,a-m)]+=1
    h=min(counts,key=lambda h:(-counts[h],abs(h),h)) if counts else F(0)
    return h, counts[h]+neutral

def graph_potential(z):
    """Choose an allowed successor and solve the exact rational coboundary on
    its functional subgraph. Other edges may also have zero residual."""
    m=z['m']; a=z['a']; b=z['b']
    f=[b[r]%gcd(a[r],m) for r in range(m)]
    slopes=[F(a[r],m) for r in range(m)]
    offsets=[F(m*b[r]-a[r]*r,m) for r in range(m)]
    h=[None]*m
    for r in range(m):
        if h[r] is not None: continue
        path=[]; at={}; x=r
        while h[x] is None and x not in at:
            at[x]=len(path);path.append(x);x=f[x]
        if h[x] is None:
            S=F(1);C=F(0)
            for y in path[at[x]:]:
                S=slopes[y]*S;C=slopes[y]*C-offsets[y]
            assert S!=1
            h[x]=C/(1-S)
        for y in reversed(path):
            val=(h[f[y]]+offsets[y])/slopes[y]
            if h[y] is not None: assert h[y]==val
            h[y]=val
    assert all(slopes[r]*h[r]-offsets[r]==h[f[r]] for r in range(m))
    G=set(gcd(v,m) for v in a)
    counts={g:Counter((h[r],r%g) for r in range(m)) for g in G}
    n=[counts[gcd(a[r],m)][(h[f[r]],f[r])] for r in range(m)]
    assert min(n)>=1
    return h,dict(zero_edges=sum(n),branching_vertices=sum(v>1 for v in n),
                  potential_values=len(set(h)),denominator=str(lcm(*(v.denominator for v in h))))

def variable_center_audit(z,n,L,cs,h):
    m=z['m'];q=lcm(*(x.denominator for x in h));x=n;P=F(1);S=F(0)
    initial=F(n)+h[n%m];quiet=0;Q=1;Y=q*x+int(q*h[x%m]);t0=0;A=D=1
    for t in range(L+1):
        hx=F(x)+h[x%m]
        assert hx/P==initial+S
        assert (q*hx/P).numerator%separation_modulus(cs,t)==0
        if t==L:break
        r=x%m;xx=step(z,x);a=z['a'][r];c=F(m*z['b'][r]-a*r,m)
        s=F(a,m);delta=c+h[xx%m]-s*h[r];P*=s;S+=delta/P
        if delta==0:
            A*=a;D*=m;yy=q*xx+int(q*h[xx%m])
            assert D*yy==A*Y
            assert Y%separation_modulus(cs,t+1-t0)==0
            quiet+=1
        else:
            t0=t+1;Y=q*xx+int(q*h[xx%m]);A=D=1
        x=xx
    return L+1,quiet

def future_records(products,rho):
    """Finite-horizon analog only: tilted suffix minima, not certificates of infinite records."""
    assert products and rho>1
    records=[]; v=None
    for t in range(len(products)-1,-1,-1):
        x=products[t]/rho**t
        if v is None or x<=v: records.append(t);v=x
    return sorted(records)

def exact_height(z,n,L,cs,h):
    """Verify reduced numerator separation and corrected offset telescoping, every prefix."""
    m=z['m']; A=D=1; x=n; S=F(0); centered=F(0); P=F(1); H0=F(n)+h
    checks=blocks=0; quiet_start=0; quiet_y=h.denominator*x+h.numerator
    quiet_A=quiet_D=1
    for t in range(L+1):
        H=F(D*x,A)
        assert H==n+S
        Hc=(F(x)+h)/P
        assert Hc==H0+centered
        Q=separation_modulus(cs,t)
        assert H.numerator%Q==0
        # Common denominator of h. Normalize the integer-shifted state.
        scaled=Hc*h.denominator
        assert scaled.numerator%Q==0
        checks+=1
        if t==L: break
        r=x%m;a=z['a'][r];c=F(m*z['b'][r]-a*r,m)
        d=centered_affine(z,r,h)
        xx=step(z,x); P*=F(a,m); A*=a;D*=m
        S+=c/P;centered+=d/P
        if d==0:
            quiet_A*=a;quiet_D*=m
            y=h.denominator*xx+h.numerator
            assert quiet_D*y==quiet_A*quiet_y
            Qb=separation_modulus(cs,t+1-quiet_start)
            assert quiet_y%Qb==0
            if quiet_y: assert Qb<=abs(quiet_y)
            blocks+=1
        else:
            quiet_start=t+1;quiet_y=h.denominator*xx+h.numerator
            quiet_A=quiet_D=1
        x=xx
    return checks,blocks

def sample_audit():
    rows=[]
    for raw in [*CATALOGUE,SHORTCUT]:
        z=materialize(raw);cs=certificate(z);h,count=best_center(z)
        assert count==sum(centered_affine(z,r,h)==0 for r in range(z['m']))
        tests=quiet=graph_tests=graph_quiet=0
        pot,graph=graph_potential(z)
        for n in (1,2,7,27,97,1001,1000001):
            a,b=exact_height(z,n,72,cs,h);tests+=a;quiet+=b
            a,b=variable_center_audit(z,n,72,cs,pot);graph_tests+=a;graph_quiet+=b
        rows.append(dict(id=z['id'],name=z['name'],m=z['m'],center=str(h),
                         homogeneous_branches=count,prime_certificates=cs,
                         height_checks=tests,homogeneous_prefix_checks=quiet,
                         graph_potential=graph,graph_height_checks=graph_tests,graph_homogeneous_prefix_checks=graph_quiet))
    return rows

def descent_induction(z,N,checker):
    m=z['m']; c=z['c']
    assert all(step(z,x)==c[(i+1)%len(c)] for i,x in enumerate(c))
    data=' '.join(map(str,[m,len(c),N,*z['a'],*z['b'],*c]))+'\n'
    p=subprocess.run([checker],input=data,text=True,capture_output=True,check=True)
    result=json.loads(p.stdout)
    assert result['success'] and result['checked']==N-1 and result['N']==N
    return result

def cycles(checker):
    rows=[]
    for e in (5,6):
        for raw in [*CATALOGUE,SHORTCUT]:
            z=materialize(raw)
            upper=2**25 if e==5 and z['id']==22 else 2**22 if e==6 and z['id']==11 else 2**21
            r=cycle_threshold(z,e,max_N=upper)
            assert r['status']=='threshold', (e,z['id'],r)
            r['descent']=descent_induction(z,r['N'],checker)
            r.update(id=z['id'],name=z['name'],expansions=e)
            rows.append(r);print(e,z['id'],r['N'],file=sys.stderr,flush=True)
    return rows

def main():
    checker=sys.argv[1]
    result={'scope':'60 reconstructed maps and shortcut Collatz clock',
            'height_and_center':sample_audit(),'cycles':cycles(checker)}
    json.dump(result,sys.stdout,indent=2)

if __name__=='__main__':main()
