"""Exact thresholds and lower-state covers, one result per expansion-count/map."""
import json,sys,os
from concurrent.futures import ProcessPoolExecutor,as_completed
from audit import CATALOGUE,materialize
from gfg10pr7s import SHORTCUT
from obstruction import cycle_threshold
from pressure_height import descent_induction
def threshold(t):
 e,raw=t;z=materialize(raw);r=cycle_threshold(z,e,max_N=2**38,max_d=160)
 return dict(r,id=z['id'],name=z['name'],expansions=e)
def cover(t):
 r,z,checker=t
 try:return dict(r,cover=descent_induction(z,r['N'],checker))
 except Exception as ex:return dict(r,cover_error=str(ex))
if __name__=='__main__':
 mode=sys.argv[1];workers=int(sys.argv[2])
 zs={z['id']:materialize(z) for z in [*CATALOGUE,SHORTCUT]}
 if mode=='threshold':
  ts=[(e,z) for e in (13,14) for z in [*CATALOGUE,SHORTCUT]]
  fn=threshold
 else:
  prior=[json.loads(s) for s in open('thresholds.jsonl')]
  # Share same exact cover across counts when threshold identical.
  uniq={(r['id'],r['N']):r for r in prior if r['status']=='threshold'}
  ts=[(r,zs[r['id']],sys.argv[3]) for r in uniq.values()];fn=cover
 with ProcessPoolExecutor(max_workers=workers) as p:
  fut=[p.submit(fn,t) for t in ts]
  for f in as_completed(fut):
   try:r=f.result()
   except Exception as ex:r={'error':str(ex)}
   print(json.dumps(r),flush=True)
