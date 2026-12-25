import json,sys
from concurrent.futures import ThreadPoolExecutor
from audit import CATALOGUE,materialize
from gfg10pr7s import SHORTCUT
from pressure_height import descent_induction
M={z['id']:materialize(z) for z in [*CATALOGUE,SHORTCUT]}
def run(r):
 if r['status']=='threshold':
  r['cover']=descent_induction(M[r['id']],r['N'],sys.argv[1])
 print(r['expansions'],r['id'],r.get('N'),r.get('cover'),file=sys.stderr,flush=True)
 return r
if __name__=='__main__':
 with ThreadPoolExecutor(max_workers=4) as p:
  rows=list(p.map(run,json.load(open('thresholds.json'))))
 print(json.dumps(rows,indent=2))
