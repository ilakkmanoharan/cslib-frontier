# GFG-10P-R7-S7-L-M
Ordinary proof of exponential slope separation and a signed barrier against the matching-factor seed-floor approach. Counterexample to enlarged finite-compatible symbolic version, not actual positive-integer convergence. Six supporting Lean statements; kernel status pending separate CI. Finite evidence and eight Python regression tests are reproducible with Python 3.12+ standard library.

Run:
```sh
python3 matching_barrier.py > /tmp/s7lm.json
cmp evidence.json /tmp/s7lm.json
python3 -m unittest -v test_matching_barrier.py
lean GFG10PR7S7LM.lean
```
See the manuscript for hypotheses, limitations, proofs, and catalogue provenance. The source PDF is generated with reportlab and DejaVu fonts via render_paper.py. AI-assisted working research, not peer reviewed.
