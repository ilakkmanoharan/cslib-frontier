import json, sys
from concurrent.futures import ThreadPoolExecutor
from audit import CATALOGUE,materialize
from gfg10pr7s import SHORTCUT
from obstruction import cycle_threshold
from pressure_height import descent_induction

def run(e,raw,checker):
 z=materialize(raw)
 threshold=cycle_threshold(z,e,max_N=2**28)
 if threshold['status']=='threshold':
  threshold['descent']=descent_induction(z,threshold['N'],checker)
 threshold.update(id=z['id'],name=z['name'],expansions=e)
 print(e,z['id'],threshold.get('N',threshold.get('last_N')),threshold['status'],file=sys.stderr,flush=True)
 return threshold

def main():
 with ThreadPoolExecutor(max_workers=4) as p:
  rows=list(p.map(lambda q:run(*q,sys.argv[1]),[(e,z) for e in (7,8) for z in [*CATALOGUE,SHORTCUT]]))
 print(json.dumps(rows,indent=2))
if __name__=='__main__':main()
