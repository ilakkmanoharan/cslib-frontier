import json, unittest, tempfile, subprocess, pathlib
from record_graph import *
from pressure_height import descent_induction
from audit import CATALOGUE
from records import COUNTERMODEL
class TestKL(unittest.TestCase):
 def test_menger(self):
  z=materialize(CATALOGUE[11]);w=[(5,12),(14,),(5,3)]
  self.assertEqual(joint_cells(z,w[:2]),(25,2000,25,None))
  self.assertEqual(joint_cells(z,w[1:]),(6474,8000,6474,None))
  self.assertIsNone(joint_cells(z,w))
 def test_two_by_five(self):
  z=materialize(CATALOGUE[17]);w=[(1,8),(1,),(1,)]
  self.assertEqual(joint_cells(z,w[:2]),(71,500,71,None))
  self.assertEqual(joint_cells(z,w[1:]),(81,100,81,None))
  self.assertIsNone(joint_cells(z,w))
 def test_all_graphs(self):
  r=json.loads(pathlib.Path('record_graph.json').read_text());self.assertEqual(len(r),61)
  self.assertEqual(sum(x['cells'] for x in r),78482)
  self.assertEqual(sum(x['logical_edges'] for x in r),3114511253)
  self.assertTrue(all(x['cyclic_cells']>0 for x in r))
 def test_exact_thresholds(self):
  rows=json.loads(pathlib.Path('cycle_cover.json').read_text());self.assertEqual(len(rows),122)
  for r in rows:
   self.assertEqual(r['status'],'threshold')
   self.assertTrue(r['cover']['success'])
   self.assertEqual(r['cover']['checked'],r['N']-1)
  self.assertEqual(sum(r['cover']['checked'] for r in rows),597261246)
 def test_cover_vs_direct(self):
  with tempfile.TemporaryDirectory() as p:
   exe=str(pathlib.Path(p)/'c')
   subprocess.run(['cc','-O2','-std=c11','cylinder_descent.c','-o',exe],check=True)
   for raw in (CATALOGUE[0],CATALOGUE[11],CATALOGUE[17],CATALOGUE[42],SHORTCUT):
    z=materialize(raw);r=descent_induction(z,200,exe)
    self.assertEqual(r['checked'],199)
    for n in range(1,200):
     x=n
     for _ in range(20000):
      if x<n or x in z['c']:break
      x=step(z,x)
     else:self.fail("direct check failed")
 def test_countermodel(self):
  z=COUNTERMODEL
  self.assertTrue(all(step(z,x)>x and step(z,x)%2==0 for x in range(2,100,2)))
  # It is precisely the density-decay assumption, not negative uniform mean,
  # which excludes this example's dense expanding invariant progression.
  self.assertEqual(step(z,1),1)
if __name__=='__main__':unittest.main()
