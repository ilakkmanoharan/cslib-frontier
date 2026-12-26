"""Exact unbounded productive gap-cell graphs and joint multi-record CRT."""
from collections import defaultdict
from itertools import product
from math import gcd
import json, random
from audit import CATALOGUE, materialize, step
from gfg10pr7s import SHORTCUT
from gfgcf import compose_affine, itinerary_class, affine_congruence, intersect, sccs
from records import gap_cell, contains, intersect_positive, states, word_of, local_gap

def productive(z,w):
 c=gap_cell(z,w)
 if c is None or c[3] is not None: return None
 A,B,D=compose_affine(z,w)
 if A<=D:return None
 r,H,x,_=c
 y,rem=divmod(A*x+B,D);assert rem==0
 d,rem=divmod(A*H,D);assert rem==0 and d>0
 return (tuple(w),r,H,x,y,d)

def graph(z,K):
 """Cell -> auxiliary congruence node -> cell. For unbounded cells, each
 path of length two is exactly an existential transition, not a joint lift."""
 m=z['m']; cells=[]
 for k in range(1,K+1):
  for w in product(range(m),repeat=k):
   c=productive(z,w)
   if c is not None:cells.append(c)
 groups=defaultdict(list)
 for j,c in enumerate(cells):groups[c[2]].append(j)
 divisors={H:sorted({gcd(c[5],H) for c in cells}) for H in groups}
 aux={};g=[[] for c in cells]
 for H,ds in divisors.items():
  for d in ds:
   for j in groups[H]:
    key=(H,d,cells[j][1]%d)
    if key not in aux:aux[key]=len(g);g.append([])
    g[aux[key]].append(j)
 for i,c in enumerate(cells):
  for H in groups:
   d=gcd(c[5],H);key=(H,d,c[4]%d)
   if key in aux:g[i].append(aux[key])
 # Every source -> aux -> target corresponds to exactly one edge.
 logical=sum(len(g[v]) for i in range(len(cells)) for v in g[i])
 comps=sccs(g); cyclic=[]
 for comp in comps:
  base=[j for j in comp if j<len(cells)]
  if len(comp)>1 and base:cyclic.append(base)
 return cells,g,dict(cells=len(cells),auxiliary_nodes=len(aux),logical_edges=logical,
      stored_edges=sum(map(len,g)),cyclic_sccs=len(cyclic),cyclic_cells=sum(map(len,cyclic)))

def joint_cells(z,words):
 """All starting seeds for specified consecutive record-gap cells.
 The predicates are local only, not infinite future-record assertions."""
 w=tuple(r for q in words for r in q)
 c=itinerary_class(z,w)
 if c is None:return None
 band=(1,None);t=0
 for q in words:
  local=gap_cell(z,q)
  if local is None:return None
  r,H,lo,hi=local
  A,B,D=compose_affine(z,w[:t])
  c=intersect(c,affine_congruence(A,D*r-B,D*H))
  if c is None:return None
  band=intersect_positive(*band,A,B-D*(lo-1))
  if band is None:return None
  if hi is not None:
   band=intersect_positive(*band,-A,D*(hi+1)-B)
   if band is None:return None
  t+=len(q)
 r,H=c;lo,hi=band
 first=lo+(r-lo)%H
 if hi is not None and first>hi:return None
 return r,H,first,hi

def audit():
 rows=[];rng=random.Random(20261225)
 for raw in [*CATALOGUE,SHORTCUT]:
  z=materialize(raw);m=z['m'];K=3 if m<=8 else 2 if m<=81 else 1
  cells,g,stats=graph(z,K); checks=0;pairchecks=0;triple=None
  # Exact pairwise graph edges independently checked by joint CRT on sampled pairs.
  for _ in range(100):
   i=rng.randrange(len(cells));j=rng.randrange(len(cells))
   edge=any(j in g[v] for v in g[i])
   assert edge==(joint_cells(z,[cells[i][0],cells[j][0]]) is not None)
   pairchecks+=1
  for _ in range(300):
   i=rng.randrange(len(cells))
   if not g[i]:continue
   j=rng.choice(g[rng.choice(g[i])])
   if not g[j]:continue
   k=rng.choice(g[rng.choice(g[j])])
   ws=[cells[x][0] for x in (i,j,k)]
   joint=joint_cells(z,ws)
   if joint is None and triple is None:triple=[list(w) for w in ws]
  for _ in range(18):
   n=rng.randrange(1,100000);xs=states(z,n,12);w=word_of(z,xs)
   lengths=[rng.randrange(1,4) for i in range(4)]
   words=[];t=0
   for k in lengths:words.append(w[t:t+k]);t+=k
   cell=joint_cells(z,words)
   for x in (n,n+1,n+m,1,27):
    actual=True;y=x
    for q in words:
     path=states(z,y,len(q))
     if word_of(z,path)!=q or not local_gap(path):actual=False;break
     y=path[-1]
    assert actual==contains(cell,x)
    checks+=1
  # Universal expanding unit branch witness: arbitrarily long finite repetitions.
  witness=(1,0) if z['id']==0 else (next(r for r,a in enumerate(z['a']) if a>m and gcd(a,m)==1),)
  unit=productive(z,witness);assert unit
  assert joint_cells(z,[witness]*8) is not None
  rows.append(dict(id=z['id'],name=z['name'],max_cell_length=K,
    **stats,pair_checks=pairchecks,joint_checks=checks,triple_incompatibility=triple,
    expanding_unit_self_loop=list(witness)))
 return rows
if __name__=='__main__':print(json.dumps(audit(),indent=2))
