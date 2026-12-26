"""Auditable upper/lower fixed-point products; no floating point.
Menger has no neutral slope. Every candidate with e expansions has 1..d contractions,
by the same exact ratio-count ceiling; prime-deficit filtering is not required.
"""
import json,sys,subprocess
from fractions import Fraction as F
from audit import materialize,CATALOGUE
from capacity import grouped,bounds_for
from obstruction import contraction_limit
S=2**48
def round_interval(q):
 a,b=q
 return a.numerator*S//a.denominator, -(-b.numerator*S//b.denominator)
def run(e,exe):
 z=materialize(CATALOGUE[11]);m=z['m'];g=grouped(z)
 assert m not in g
 for k in range(15,39):
  N=2**k; B=bounds_for(g,m,N);d=contraction_limit(m,B,e)
  if d is None:continue
  ups=[round_interval(x) for a,x in B.items() if a>m];dns=[round_interval(x) for a,x in B.items() if a<m]
  if any(x[0]<=S for x in ups) or any(x[1]>=S for x in dns):continue
  inp=' '.join(map(str,[e,d,len(ups),len(dns),*[v for x in ups+dns for v in x]]))
  p=subprocess.run([exe],input=inp,text=True,capture_output=True,check=True)
  possible,visited=map(int,p.stdout.split())
  print(e,N,d,possible,visited,file=sys.stderr,flush=True)
  if not possible:return dict(id=11,name=z['name'],expansions=e,N=N,contractions=d,
                              status='threshold',method='outward-rounded fixed-point profile sieve',visited=visited,input=inp)
 return dict(id=11,name=z['name'],expansions=e,status='unresolved')
if __name__=='__main__':
 for e in map(int,sys.argv[2:]):print(json.dumps(run(e,sys.argv[1])),flush=True)
