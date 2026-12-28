# CIRAC-08F v0.1 — Dyadic First Crossings and Finite Excursion Cylinders for Collatz

Author attribution: Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. 2026-12-28. AI-assisted research, not peer reviewed. Venue-specific author review/attestations not yet recorded. This is not a proof of Collatz.

- [Paper PDF](Research_Paper.pdf) and [editable manuscript](manuscript.md)
- [Lean certificate](lean/CIRAC08F.lean), [audit](LEAN_AUDIT.md), [exact regression](tests/regression.py)
- [Conjectures](CONJECTURES.md), [reductions](REDUCTIONS.md), [open problems](OPEN_PROBLEMS.md)
- [Verification and publication register](PUBLICATION_RECEIPTS.md), [release](RELEASE.md)

The finite count, threshold predicate, natural arithmetic envelope and dyadic crossing bound are checked. The Garcia–Tal consequence, crossing-time reformulation and conditional sparse tail minima are analytic. Universal drift ceiling and Collatz remain open.

Replay with Lean 4.19.0: `bash tests/replay.sh`, `python3 tests/regression.py`, `sha256sum -c SHA256SUMS`.
