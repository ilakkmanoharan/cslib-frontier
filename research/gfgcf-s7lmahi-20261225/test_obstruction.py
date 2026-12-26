import unittest,json
from obstruction import *
class Tests(unittest.TestCase):
 def test_exact_pressure_band(self):
    self.assertEqual(band_quota(100,200,3,F(2)),6)
    self.assertEqual(band_quota(100,199,3,F(2)),3)
    self.assertEqual(band_quota(99,99,100,F(100,99)),1)
    for lo,hi in [(2,30),(7,800)]:
        xs=[1]
        for i in range(10):xs.append(2*xs[-1])
        self.assertLessEqual(sum(lo<=x<=hi for x in xs),band_quota(lo,hi,1,F(2)))
 def test_collision_cover(self):
    z=materialize(CATALOGUE[0])
    w=[0,0,0,1]
    # 8->4->2->1->4, first equal states occur at indices 1 and 4.
    self.assertEqual(collision_seed(z,w,1,4,8),{'kind':'point','count':1,'seed':8})
    self.assertTrue(collision_cover(z,w,8)['excluded'])
    self.assertFalse(collision_cover(z,[0],8)['excluded'])
 def test_neutral_prime_filter(self):
    z=materialize(CATALOGUE[11]);r=profile_cycles(z,[31,32,32,32,9,7])
    self.assertTrue(r['exhausted']);self.assertEqual(r['words'],0)
 def test_known_target_profile(self):
    z=materialize(CATALOGUE[0]);p=[z['a'][x%z['m']] for x in z['c']]
    r=profile_cycles(z,p)
    self.assertTrue(r['exhausted']);self.assertIn(tuple(z['c']),r['cycles'])
 def test_cycle_count_bound(self):
    B={1:(F(1,2),F(1,2)),3:(F(3,2),F(3,2))}
    self.assertEqual(contraction_limit(2,B,3),1)
 def test_sieve_against_brute(self):
    from itertools import combinations_with_replacement as cw
    for id in [0,1,8,12,22]:
        z=materialize(CATALOGUE[id]);m=z['m'];B=bounds_for(grouped(z),m,512);cs=certificate(z)
        if min(x[0] for x in B.values())<=0:continue
        up=[a for a in B if a>m];dn=sorted((a for a in B if a<m),key=lambda a:B[a][1],reverse=True)
        want=[]
        for uu in cw(sorted(up),2):
            for d in range(1,4):
                for dd in cw(dn,d):
                    for h in range(2+d+1 if m in B else 1):
                        w=uu+(m,)*h+dd
                        if prod(B[a][0] for a in w)<=1<=prod(B[a][1] for a in w) and all(len(w)*valuation(m,c['prime'])>sum(valuation(a,c['prime']) for a in w) for c in cs):
                            want.append(w)
        got=set()
        while (w:=possible_profile(m,B,2,3,cs,got)) is not None:got.add(tuple(w))
        self.assertEqual(got,set(want))
 def test_audit_evidence(self):
    with open('evidence.json') as f:r=json.load(f)
    for key in ['two_expansion','three_expansion','four_expansion']:
        self.assertEqual(len(r[key]),61)
    self.assertTrue(all(x['excluded'] for x in r['two_expansion']+r['three_expansion']))
    self.assertEqual([x['id'] for x in r['four_expansion'] if not x['excluded']],[11])
    m=r['menger_hybrid_four']
    self.assertTrue(m['excluded']);self.assertEqual(len(m['profiles']),74)
    self.assertTrue(all(p['exhausted'] and not p['cycles'] for p in m['profiles']))
    self.assertEqual(sum(x['comparisons'] for x in r['joint_collision']),40260)
if __name__=='__main__':unittest.main()
