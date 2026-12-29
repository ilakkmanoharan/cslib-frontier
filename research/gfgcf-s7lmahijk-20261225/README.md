# GFG H-I-J-K: future-minimum density and height equivalence
AI-assisted working preprint, December 25, 2026. Universal convergence remains open.
The exact C audit excludes competing cycles with seven and eight strictly expanding branches across 61 clock definitions using derived minimum thresholds, with 448,507,350 checks counted with multiplicity. The record cell implementation verifies only finite local gap conditions; infinite terminal future-minimum membership is an independent hypothesis. The mod-six countermodel is outside the catalogue.

## Reproduce
Requires Python 3 and a GCC/Clang-compatible C compiler with unsigned __int128, and Lean 4.19 for the kernel check.
```sh
sha256sum -c SHA256SUMS
cc -O3 -std=c11 -Wall -Wextra descent.c -o /tmp/gfgjk-descent
python3 -m unittest -v test_records
python3 records.py > /tmp/gfgjk-records.json
cmp records.json /tmp/gfgjk-records.json
python3 complete_cycles.py /tmp/gfgjk-descent > /tmp/gfgjk-cycles.json
cmp complete_cycles.json /tmp/gfgjk-cycles.json
lake env lean GFG10PR7S7LMAHIJK.lean
```
The full cycle replay takes substantially longer than unit tests. A nonzero checker exit is an error; never count a cap failure as a success. See Lean_Verification.md for the successful dedicated CI. The ordinary real logarithmic equivalence is not fully Lean formalized. The Python/C output is exact computational evidence, not a Lean proof of the convergence conjecture. The manuscript is available as Markdown and PDF. The PDF renderer requires ReportLab, Matplotlib, PIL and DejaVu fonts.
