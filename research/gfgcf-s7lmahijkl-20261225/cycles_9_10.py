"""Exact period-independent profile and minimum-seed audit."""
import json,sys
from concurrent.futures import ThreadPoolExecutor
from audit import CATALOGUE,materialize
from gfg10pr7s import SHORTCUT
from obstruction import cycle_threshold
from pressure_height import descent_induction
def run(e,raw):
 z=materialize(raw)
 r=cycle_threshold(z,e,max_N=2**46)
 r.update(id=z['id'],name=z['name'],expansions=e)
 print(e,z['id'],r.get('N',r.get('last_N')),r['status'],file=sys.stderr,flush=True)
 return r
if __name__=='__main__':
 with ThreadPoolExecutor(max_workers=4) as p:
  rows=list(p.map(lambda q:run(*q),[(e,z) for e in (9,10) for z in [*CATALOGUE,SHORTCUT]]))
 print(json.dumps(rows,indent=2))
