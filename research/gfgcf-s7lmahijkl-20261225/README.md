# GFG-10P-R7-S7-L-M-A-H-I-J-K-L

AI-assisted working research by Ilakkuvaselvi Manoharan. Not a solution of Collatz, K-L4, or universal convergence.

- All 61 reconstructed clocks: exact productive-cell transition graphs, with lengths 1 through 3 depending on the branch modulus.
- Arbitrary-modulus finite-cylinder escape theorem assumes the previous certified fractional-moment bound.
- Two exact forbidden three-cell chains; pairwise compatibility is insufficient.
- All 122 period-independent nine/ten-expansion threshold cases and exact compressed progression covers.
- New sufficient target: sublogarithmic cardinality of the infinite survivor set.
- Lean: core and Mathlib real-log transfer are separate from the unformalized arithmetic assembly of the bounded-gap condition.

Replay:
```sh
sha256sum -c SHA256SUMS
cc -O3 -Wall -Wextra -std=c11 cylinder_descent.c -o /tmp/kl-cylinder
python3 -m unittest -v test_kl
python3 gfg10_density.py > /tmp/kl-density.json
cmp gfg10_density_evidence.json /tmp/kl-density.json
python3 record_graph.py > /tmp/kl-graph.json
cmp record_graph.json /tmp/kl-graph.json
python3 cycles_9_10.py > /tmp/kl-thresholds.json
cmp thresholds.json /tmp/kl-thresholds.json
python3 run_cycle_cover.py /tmp/kl-cylinder > /tmp/kl-cover.json
cmp cycle_cover.json /tmp/kl-cover.json
lake update
lake exe cache get
lake build GFG10PR7S7LMAHIJK
lake env lean GFG10PR7S7LMAHIJKL.lean
lake env lean RealDensityHeight.lean
```
The CI workflow runs both independent jobs. No new mathematical axiom is intended. See Lean_Verification.md for verification status. The 597,261,246 seed obligations are counted with multiplicity, not independent distinct seeds or individually simulated trajectories.
