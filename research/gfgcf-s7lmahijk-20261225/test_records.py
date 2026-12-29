import unittest,itertools,json
from records import *
from gfgcf import itinerary_class
from pathlib import Path

class RecordTests(unittest.TestCase):
 def test_strict_gap_cell_exhaustive_small_maps(self):
  for raw in [SHORTCUT,*CATALOGUE[:4],COUNTERMODEL]:
   z=materialize(raw)
   for k in (1,2,3):
    for w in itertools.product(range(z['m']),repeat=k):
     c=gap_cell(z,w)
     for n in range(1,90):
      xs=states(z,n,k)
      self.assertEqual(contains(c,n),word_of(z,xs)==w and local_gap(xs),(z['name'],w,n))
 def test_shift_cell(self):
  for raw in [SHORTCUT,*CATALOGUE[:5],COUNTERMODEL]:
   z=materialize(raw)
   for n in range(1,75):
    for k in (1,2,3,5):
     xs=states(z,n,k);w=word_of(z,xs);c=gap_cell(z,w)
     if contains(c,n):
      a,s,cap=shift_cell(z,w,c)
      self.assertEqual(a+s*((n-c[2])//c[1]),xs[-1]-xs[0])
 def test_duplicate_minima_not_local_gap(self):
  self.assertEqual(finite_records([1,3,2,2,4]),[0,3,4])
  self.assertFalse(local_gap([1,3,2,2]))
 def test_countermodel_exact(self):
  z=COUNTERMODEL
  self.assertEqual(step(z,1),1)
  self.assertEqual(certificate(z),[{'prime':3,'block':1,'deficit':1}])
  for y in range(1,1000):
   self.assertEqual(step(z,2*y),2*((4*y+2)//3))
   self.assertGreater(step(z,2*y),2*y)
  self.assertLess(8**3,6**6)
  self.assertGreater(3**11,4**6)
 def test_cycle_evidence_totals(self):
  r=json.loads(Path('complete_cycles.json').read_text())
  self.assertEqual(len(r),122)
  self.assertTrue(all(row['status']=='threshold' and row['descent']['success'] and row['descent']['checked']==row['N']-1 for row in r))
  self.assertEqual(sum(x['descent']['checked'] for x in r if x['expansions']==7),42968811)
  self.assertEqual(sum(x['descent']['checked'] for x in r if x['expansions']==8),405538539)
 def test_replay_records(self):
  self.assertEqual(audit(),json.loads(Path('records.json').read_text()))

if __name__=='__main__':unittest.main()
