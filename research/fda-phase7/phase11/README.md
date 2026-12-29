# Phase XI — dominant prefix splice discharge

- `paper.md`: pointwise reduction, exact CRT classes, half-size odd-run compression, lift-budget decrement, divisible-by-three example, honest open obligations.
- `PrefixSplice.lean`: kernel-checked supporting arithmetic (17 declarations compiled in Atlas CI run 51731452322) and orbit-gain transfer; no universal arithmetic completeness theorem.
- `splice-naive-summary-8-20.json`, `splice-index-8-20.json`, `splice-index-12-22-fast.json`: exact integer coverage receipts.
- `splice-edge-audit-7.json`: actual canonical edges, finite arithmetic checks.
- `splice_sieve.py`, `splice_index.py`, `export_rules.py`, `splice_edge_audit.cpp`: reproducible algorithms. Full generated certificate and TSV files are intentionally omitted; regenerate them locally.

Run in this directory (Python 3.10+, C++17, GMP development libraries):

```sh
python3 splice_sieve.py --T 8 --S 20 --out splice-sieve-8-20.json
python3 splice_index.py --T 8 --S 20 --out /tmp/fda-index-8-20.json
python3 splice_index.py --T 12 --S 22 --out /tmp/fda-index-12-22.json
python3 export_rules.py
c++ -O3 -std=c++17 splice_edge_audit.cpp -lgmpxx -lgmp -o /tmp/fda-splice-audit
/tmp/fda-splice-audit 7 rules-8-20.tsv > /tmp/fda-splice-edges.json
python3 verify.py
```

The indexed and naive counts agree for 8/20, and the optimized index reproduces that receipt byte-for-byte. The wider computation is slower. Exact counts and certificate hypotheses are not formalized in Lean. This is research progress, not a complete proof of Collatz, and not external peer review.

Lean audit: [Atlas CI run 51731452322](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51731452322), commit `d8a18dd9f6d99a260762b648148f1cb677034d78`, completed successfully. Seventeen Phase XI declarations were compiled via the Atlas root Lean module; the overall count across these phases is 82 supporting declarations. The arithmetic completeness conjecture and full CRT enumerations are not Lean theorems.

Full executable packet and wide receipt: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/38. This is a user-fork research draft, not an upstream submission.
