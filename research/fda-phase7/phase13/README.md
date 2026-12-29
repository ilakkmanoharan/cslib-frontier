# Phase XIII — FDA-C2-R-LP-B-S1

[Research note and proof](paper.md). The universal conjecture is open. All finite counts below are exact external arithmetic, not Lean kernel proofs.

## Reproduce

Python 3.10+, C++17 compiler, GMP development headers/libraries and pthreads. Run from this directory. The 4 MiB rank tables are regenerated, not committed. Full depth-10 traversal and depth-11 partial exhaustion are expensive.

```sh
python rank_menu.py --H 22 --K 11 12 --out h22
python audit_rank.py
python verify.py
g++ -std=c++17 -O3 frontier11.cpp -lgmpxx -lgmp -pthread -o frontier11
./frontier11 9 4096 8 22 > frontier10-replay.json
./frontier11 10 4096 8 22 > frontier11-replay.json
g++ -std=c++17 -O3 tie_frontier.cpp -lgmpxx -lgmp -pthread -o tie_frontier
./tie_frontier 22 4096 > tie-frontier.txt
python verify_ties.py
g++ -std=c++17 -O3 high_prefix_exhaust.cpp -lgmpxx -lgmp -pthread -o high_prefix_exhaust
./high_prefix_exhaust 4 8 > high-prefix-4-replay.json
g++ -std=c++17 -O3 high_prefix_fast.cpp -lgmpxx -lgmp -pthread -o high_prefix_fast
./high_prefix_fast 5 8 > high-prefix-5-replay.json
```

Check replay JSON against the recorded receipts; compare identical rows in the direct and fast high-tail runs. The zero-unresolved certification proves the corresponding restricted statement, not a uniform bound on all eleven-lift seeds. The frontier count alone is not failure exhaustion. See the paper for exact disjoint categories and overlaps.

Lean file: [LexRankSplice.lean](LexRankSplice.lean). [Successful kernel-check workflow](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51739187049) for the 15 new declarations (commit 6d78d2beff1c20dd9a5eaea3035672bf99d88a11). No universal rank decrement theorem claimed.

## Task status

- Done: lex rank induction and conditional transfer.
- Done: analytic finite-horizon cofinal criterion and sparse-tail obstruction.
- Done: infinite exact equal-weight splice family, H=22 rank sieve (K=11,12).
- Done: external depth-11 frontier count, rank-tie extraction, zero-tail check.
- Done: external partial eleven-lift exhaustion (d<=5; independent direct check through d=4).
- Review: analytical full classification and enumeration implementation; complete Lean formalization not yet available.
- Open: S1-A actual admissible-edge rank coverage; S1-B remaining d=6..8; S1-C universal unbounded-horizon rank decrement; FDA-C3 cycle exclusion.

Full runnable packet: https://github.com/ilakkmanoharan/ilak-conjectures/pull/10 (research/record-growth-sliding/phase13).
