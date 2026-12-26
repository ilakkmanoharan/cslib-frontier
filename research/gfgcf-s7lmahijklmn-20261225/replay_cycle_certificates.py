"""Recompute every published threshold proof and every distinct below-threshold cover.
Use recorded N to avoid repeating the threshold-doubling search.
Build: gcc -O3 cylinder_descent.c -o /tmp/gfgmn-cover
       g++ -O3 menger_profiles.cpp -o /tmp/gfgmn-menger
Run:   python replay_cycle_certificates.py /tmp/gfgmn-cover /tmp/gfgmn-menger
"""
import json,sys,subprocess
from concurrent.futures import ProcessPoolExecutor
from audit import CATALOGUE,materialize
from gfg10pr7s import SHORTCUT,certificate
from capacity import grouped,bounds_for
from obstruction import contraction_limit,possible_profile
from pressure_height import descent_induction
from menger_threshold import round_interval,S
Z={z['id']:materialize(z) for z in [*CATALOGUE,SHORTCUT]}
def threshold(args):
 r,exe=args;z=Z[r['id']];m=z['m'];e=r['expansions'];N=r['N'];B=bounds_for(grouped(z),m,N)
 assert all(z['a'][z['b'][i]%m]!=m for i,a in enumerate(z['a']) if a==m)
 d=contraction_limit(m,B,e);assert d==r['contractions']
 if r['id']==11:
  assert m not in B
  ups=[round_interval(x) for a,x in B.items() if a>m];dns=[round_interval(x) for a,x in B.items() if a<m]
  assert all(x[0]>S for x in ups) and all(x[1]<S for x in dns)
  inp=' '.join(map(str,[e,d,len(ups),len(dns),*[v for x in ups+dns for v in x]]))
  assert inp==r['input']
  out=subprocess.run([exe],input=inp,text=True,capture_output=True,check=True)
  assert list(map(int,out.stdout.split()))==[0,r['visited']]
 else:
  assert possible_profile(m,B,e,d,certificate(z)) is None
 return r['id'],e
def cover(args):
 r,exe=args;out=descent_induction(Z[r['id']],r['N'],exe)
 assert out==r['cover']
 return r['id'],r['N']
if __name__=='__main__':
 a=json.load(open('cycle_audit.json'));u={(r['id'],r['N']):r for r in a}
 with ProcessPoolExecutor(max_workers=6) as pool:
  t=list(pool.map(threshold,[(r,sys.argv[2]) for r in a]))
  c=list(pool.map(cover,[(r,sys.argv[1]) for r in u.values()]))
 print(f'PASS: replayed {len(t)} threshold exclusions and {len(c)} distinct exact covers.')
