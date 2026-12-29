"""Offline fixtures only: no network or actual Lean results fabricated."""
import importlib.util,json,os,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
import researchctl as r
import verify_isolated as vi

BASE=Path(__file__).resolve().parents[1]
class Workflow(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();self.root=r.state_dir(self.tmp.name)
        self.rec=r.intake(self.root,BASE/"examples/toy_prompt.txt","Fixture author");self.tid=self.rec["theory_id"]
    def tearDown(self):self.tmp.cleanup()
    def materialize(self):
        r.draft(self.root,self.tid,BASE/"examples/toy_plan.json",False,1024)
        return r.materialize(self.root,self.tid)
    def verification(self,a):
        # Synthetic receipt used for exercising validation *only*; never external delivery.
        return {"kind":"verification","atom_id":a["id"],"observed_at":r.now(),"source_sha256":a["source_sha256"],"statement_sha256":a["statement_sha256"],"declaration":a["declaration"],"toolchain":"fixture-only","checker_url":"https://example.invalid/fixture/check","verdict":"pass","axioms":["propext"],"statement_match":True,"checked_commit":"a"*40,"log_sha256":"b"*64}
    def test_intake_identical_and_exact_bytes(self):
        again=r.intake(self.root,BASE/"examples/toy_prompt.txt","Fixture author")
        self.assertEqual(self.rec,again);self.assertEqual(r.digest((self.root/"intake"/self.tid/"original.txt").read_bytes()),self.rec["source_sha256"])
        self.assertEqual(len(r.events(self.root)),1)
    def test_materialize_parent_and_atomic(self):
        m=self.materialize();self.assertEqual(len(m["parents"]),1);self.assertEqual(len(m["atoms"]),2)
        self.assertEqual([a["status"] for a in m["atoms"]],["candidate","open"])
        self.assertEqual(m,r.materialize(self.root,self.tid))
        self.assertTrue((self.root/m["atoms"][0]["paper"]).is_file())
        plan=r.pr_plan(self.root,self.tid);self.assertEqual(len(plan[0]["component_prs"]),2)
        self.assertEqual(plan[0]["component_prs"][1]["base"],plan[0]["component_prs"][0]["head"])
    def test_bad_shape_and_duplicate_keys(self):
        with self.assertRaises(r.WorkflowError):r.validate({"title":"x"},r.SCHEMA)
        with self.assertRaises(r.WorkflowError):r.strict_load('{"a":1,"a":2}')
    def test_gates_and_exact_target_dedup(self):
        a=self.materialize()["atoms"][0];v=self.verification(a)
        with self.assertRaises(r.WorkflowError):r.record(self.root,v,False)
        with self.assertRaises(r.WorkflowError):r.record(self.root,{**v,"axioms":["sorryAx"]},True)
        with self.assertRaises(r.WorkflowError):r.record(self.root,{**v,"source_sha256":"c"*64},True)
        with self.assertRaises(r.WorkflowError):r.record(self.root,{**v,"statement_match":False},True)
        r.record(self.root,v,True)
        e={"kind":"eligibility","atom_id":a["id"],"observed_at":r.now(),"target_key":"fixture-only/target","rules_url":"https://github.com/example/fixture/blob/main/RULES","official_target_url":"https://github.com/example/fixture","eligible":True,"reason":"synthetic test"}
        r.record(self.root,e,True)
        self.assertEqual(r.next_actions(self.root)[0]["action"],"official_submit_now")
        delivery={"kind":"official_submission","atom_id":a["id"],"observed_at":r.now(),"target_key":e["target_key"],"official_receipt_url":"https://github.com/example/fixture/pull/1","checked_commit":"a"*40,"source_sha256":a["source_sha256"]}
        with self.assertRaises(r.WorkflowError):r.record(self.root,{**delivery,"official_receipt_url":"https://github.com/example/fork/pull/1"},True)
        r.record(self.root,delivery,True)
        with self.assertRaises(r.WorkflowError):r.record(self.root,delivery,True)
        self.assertFalse(any(x["action"]=="official_submit_now" for x in r.next_actions(self.root)))
    def test_source_mutation_invalidates_delivery(self):
        a=self.materialize()["atoms"][0];r.record(self.root,self.verification(a),True)
        (self.root/a["source"]).write_text("changed")
        self.assertEqual(r.catalog(self.root)["atoms"][0]["status"],"candidate")
    def test_budget_default_and_bounded_reservation(self):
        with patch.dict(os.environ,{},clear=True):
            with self.assertRaises(r.WorkflowError):r.api_plan(self.root,"test",512)
        env={"LP_API_INPUT_USD_PER_MILLION":"1","LP_API_OUTPUT_USD_PER_MILLION":"3","LP_API_DAILY_USD":"0.10","LP_API_MONTHLY_USD":"1","LP_API_DAILY_CALLS":"1"}
        with patch.dict(os.environ,env,clear=True):
            r.reserve(self.root,b"small",512)
            with self.assertRaises(r.WorkflowError):r.reserve(self.root,b"small",512)
    def test_pr_police_dedup_new_head_and_resolution(self):
        p={"url":"https://github.com/example/fixture/pull/1","head_sha":"a"*40,"state":"open","check_state":"failure","review_state":"changes_requested","paper_url":None}
        self.assertEqual(len(r.police(self.root,[p])),1);self.assertEqual(r.police(self.root,[p]),[])
        p["head_sha"]="b"*40;self.assertEqual(len(r.police(self.root,[p])),1)
        self.assertEqual(len(r.catalog(self.root)["review_alerts"]),1)
        p.update(check_state="success",review_state="approved",paper_url="https://example.invalid/paper")
        r.police(self.root,[p]);self.assertEqual(r.catalog(self.root)["review_alerts"],[])
    def test_audit_parser(self):
        self.assertEqual(vi.audit("'Toy.pair_ext' does not depend on any axioms\n","Toy.pair_ext"),[])
        self.assertEqual(vi.audit("'Toy.pair_ext' depends on axioms: [propext, Quot.sound]\n","Toy.pair_ext"),["propext","Quot.sound"])
        with self.assertRaises(ValueError):vi.audit("'Toy.pair_ext' depends on axioms: [evil]\n","Toy.pair_ext")
    def test_state_private_and_secret_reject(self):
        d=self.root/"public";d.mkdir(mode=0o755)
        with self.assertRaises(r.WorkflowError):r.state_dir(str(d))
        with self.assertRaises(r.WorkflowError):r.check_no_secret("sk-proj-"+"x"*30)
if __name__=="__main__":unittest.main()
