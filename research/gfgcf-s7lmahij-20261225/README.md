# H-I-J: prime-adic height separation, tilted future records and six-expansion exclusion

AI-assisted working preprint, 25 December 2026. The conjecture is not solved.
All 61 clocks pass five- and six-expansion cycle exclusion by derived minimum thresholds. The 42,864,986 strong-induction checks count multiplicity. Code requires Python 3 and a C compiler supporting unsigned __int128 (GCC or Clang).

```sh
sha256sum -c SHA256SUMS
cc -O3 -std=c11 -Wall -Wextra descent.c -o /tmp/gfgij-descent
GFG_DESCENT=/tmp/gfgij-descent python3 -m unittest -v test_pressure_height
python3 pressure_height.py /tmp/gfgij-descent > /tmp/gfgij-replay.json
cmp evidence.json /tmp/gfgij-replay.json
lake env lean GFG10PR7S7LMAHIJ.lean
```

The actual Lean CI report is separate. The analytic infinite statements are ordinary mathematical proofs, not asserted to be fully formalized. PDF generated from the Markdown using ReportLab and Matplotlib math rendering.
