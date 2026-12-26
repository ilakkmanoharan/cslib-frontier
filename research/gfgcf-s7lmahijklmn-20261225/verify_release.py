"""Check all released case identities, audit totals and exact local reference comparisons."""
import json
from audit import CATALOGUE,materialize
from gfg10pr7s import SHORTCUT
from multiscale import brute_counts,last_exit
from return_graph import classify
expected={z['id'] for z in [*CATALOGUE,SHORTCUT]}
zmap={z['id']:materialize(z) for z in [*CATALOGUE,SHORTCUT]}
a=json.load(open('cycle_audit.json'))
assert len(a)==122 and {(r['id'],r['expansions']) for r in a}=={(i,e) for i in expected for e in (13,14)}
for r in a:
 c=r['cover'];assert r['status']=='threshold' and c['success'] and c['N']==r['N'] and c['checked']==r['N']-1
assert sum(r['cover']['checked'] for r in a)==2557128270
assert sum(r['cover']['nodes'] for r in a)==12639671
m=json.load(open('multiscale.json'));assert len(m)==61 and {r['id'] for r in m}==expected
for r in m:
 z=zmap[r['id']];b=r['independent_brute_check']
 assert brute_counts(z,b['X'],b['L'])==b['counts']
 for q in r['barriers']:assert q==last_exit(z,q['X'],q['L']) and q['empty']
assert sum(len(r['barriers']) for r in m)==237
g=json.load(open('return_graph.json'));assert len(g)==61 and {r['id'] for r in g}==expected
for r in g:
 assert all(r[k]==v for k,v in classify(zmap[r['id']],r['X'],r['L']).items())
 assert r['genuine_survivor_count']==0 and r['target_basin']==r['X']
assert sum(r['X'] for r in g)==1015845
print('PASS: 122 exact threshold/cover receipts; 237 reconstructed empty barriers; 61 independent exact return-graph classifications.')
