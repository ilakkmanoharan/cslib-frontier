# FDA Phase XII — Dominant Splice Completeness

- `paper.md`: binary lift-rank splice theorem, ternary inverse-run obstruction, finite ten-lift exhaustion; universal completeness remains open.
- `LiftWeightSplice.lean`: supporting interval, alignment, exact prefix-shift, inverse-gain, and binary-power-representation lemmas; the all-depth conjecture and huge finite certificate are not kernel-formalized.
- `lowword-depth10.json` and `lowword-depth10-b10.json`: byte-identical full exact enumeration receipts (two block widths). Both use the same disjoint lift-tree traversal, not two wholly independent mathematical proofs. The separate `depth10-frontier.json` count matches the total depth-ten children. Small-horizon direct checks and previous independent depth-eight/nine algorithms cross-check the approach.
- `h22/weight-sieve.json`, `h22-k11/weight-sieve.json`: exact weight-reduction sieve receipts; generated binary tables (4 MiB each) are omitted and reproducible.
- `independent-audit.json`: direct full residue enumeration at horizon 14 for both budgets, and 20,480 exact big-integer block/threshold checks.

## Replay

Python 3.10+, GNU C++17, 64-bit GMP development libraries, approximately multiple minutes for each large scan on the tested machine:

```sh
python3 lift_weight_sieve.py --H 22 --K 10 --out h22
python3 lift_weight_sieve.py --H 22 --K 11 --out h22-k11
c++ -O3 -std=c++17 -pthread depth10_frontier.cpp -lgmpxx -lgmp -o /tmp/fda-depth10-frontier
/tmp/fda-depth10-frontier 22 4096 8 h22/weight-table.bin > depth10-frontier.json
c++ -O3 -std=c++17 -pthread -DBLOCK_WIDTH=12 lift_depth_lowword.cpp -lgmpxx -lgmp -o /tmp/fda-lowword12
c++ -O3 -std=c++17 -pthread -DBLOCK_WIDTH=10 lift_depth_lowword.cpp -lgmpxx -lgmp -o /tmp/fda-lowword10
/tmp/fda-lowword12 8 4096 8 > lowword-depth8.json
/tmp/fda-lowword12 10 4096 8 > lowword-depth10.json
/tmp/fda-lowword10 10 4096 8 > lowword-depth10-b10.json
cmp lowword-depth10.json lowword-depth10-b10.json
python3 independent_audit.py
python3 verify.py
```

Full scan: 5,181,128,067 depth-ten nodes, 5,428,307,021 total nodes, maximum first coefficient failure 1010, no unresolved at guard 4096. Therefore every seed with at most ten set bits of n-1 fails at a finite coefficient horizon <=1010. This says nothing by itself about actual convergence to 1. The eleven-lift result is restricted to certified splice classes; arbitrary lift counts and unrestricted cycles remain open.

Lean audit: [successful Atlas CI 51734492765](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51734492765) at commit `60c3ba098bfad9676083f49980d2f8172acd0833` compiled 19 supporting declarations (101 accumulated across the research phases). The reported axiom dependencies contained no `sorryAx`; the concrete orbit example was axiom-free. The computational enumeration and binary popcount normalization are external/analytical.

Full executable research packet and weight sieve: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/38 . Owner-fork research draft, not an upstream submission.
