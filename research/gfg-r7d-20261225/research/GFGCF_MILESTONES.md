# GFGCF milestone tracker (2026-12-24 CT)

Parent: FractalDynamicsAtlas M3, issue #39. Stacked on corrected catalogue PR #25.

- [x] GFG-01/02/03/04: general mathematical SCC, reverse reachability, rank and residue abstraction.
- [x] GFG-05/06: conditional contraction / exact path-lifting implementation.
- [x] GFG-07/07B: arithmetic rigidity and separation proofs plus 60 exact premise certificates.
- [x] GFG-08/09: first-level obstruction and bounded cycle census.
- [x] GFG-10D: density decay for all 60 via finite exact fractional moment upper bounds.
- [x] GFG-10Q: finite-window survivor count at logarithmically growing horizons (ordinary proof; not kernel-verified).
- [x] GFG-10H: no globally uniform finite descent horizon (all 60).
- [x] GFG-10B: direct bounded descent/entry audit of 1..100000 per map (max 9842).
- [x] GFG-10 reproducibility: 20 Python tests passed.
- [x] GFG-11A: Lean CI initial kernel check passed (run 51734098349, commit 5640291); 5 named core theorems and 60 generated premise declarations, only standard Lean axioms.
- [x] GFG-11B: extended finite-cutoff equivalence, direct factor cancellation and explicit graph-rank soundness; CI run 51734475782 at commit 76a86ef passed; 69 printed declarations (9 core, 60 finite premise checks), only standard Lean axioms.
- [ ] GFG-11 extension: formalize CRT path lifting, finite-state conditional distributions and moment density theorem.
- [ ] GFG-10P: exclude every individual never-descending non-target positive integer; universal least-survivor divergence OPEN.
- [ ] GFG-12: independent review; universal target entry OPEN.

Status: ordinary proofs, exact finite certificate verification, finite observations, and conditional reductions. Do not merge as a solved conjecture.

## GFG-10P follow-up

- [x] GFG-10P-A: direct 1,000,000-seed cutoff per map; zero unresolved, max first discharge 9,842.
- [x] GFG-10P-B: all 60 mixed-cycle and infinite-expansion certificates; 23 also require infinite contraction in any nonrepeating survivor.
- [x] GFG-10P-C: exact finite period bounds (histograms, distinct-state rank packing); ordinary Collatz >=7,667 ordinary steps; deleted cells d=9,10 >50,000 steps.
- [x] GFG-10P-D: pointwise logarithmic pressure bound and exact residue-packed necessary inequality for distinct-state survivors (ordinary proof).
- [x] GFG-10P-L: nine Lean kernel-checked exact product and cycle minimum lemmas; CI run 51736911306 passed on code commit 77b5531. Only standard Lean axioms. Reproducibility replay and 28 regression tests also passed.
- [ ] GFG-10P-R: eliminate remaining competing mixed cycles and near-critical/positive-pressure realized aperiodic survivors; OPEN.

## GFG-10P-R follow-up (2026-12-25 CT)

- [x] R1: exact high-pressure finite-window counts, improved fractional-moment certificates for 60 maps.
- [x] R2/R3: sliding-window pressure budget and superlinear magnitude/quantile obstruction; uniform exponent 1000/997; Collatz shortcut 1000/951 (ordinary mathematical proofs).
- [x] R4/R5: exclude regular polynomial pressure below the map exponent, prove mandatory polynomial draw-up; six independent regression tests.
- [x] R-Lean: seven generic additive telescoping / budget / count bridge lemmas passed proof job 51738938590; real analysis not kernel-formalized.
- [x] R6: first-N orbit sparsity, summable reciprocals and convergent affine correction for every injective orbit (ordinary proof; exact rational exponents).
- [ ] R7: exclude all realizable supercritical survivors satisfying P_k -> infinity and superlinear maxima; unrestricted mixed-cycle exclusion separately OPEN.

## GFG-10P-R7 follow-up (2026-12-25 CT)
- [x] R7-A exact square-admissibility and denominator/pressure theorem.
- [x] R7-B finite repeated displacement and linear/square-root/logarithmic fixed-template defect lower bounds.
- [x] R7-C improved recurrent orbit compression, all 60 exact exponents and quantitative normalized correction tail.
- [x] Exact 154,019-motif audit, 149,987 rational rate checks, 120,484 additional repetition-modulus checks (longer motifs sampled).
- [ ] R7-D/E general irregular supercritical arithmetic survivor exclusion; unrestricted cycles OPEN.
- [ ] R7-F full analytical/CRT Lean formalization, independent reconstruction and research review.

The R7 results are partial; see GFG10PR7.md and CI receipts.

## GFG-10P-R7-S — symbolic separation supplement (2026-12-25 CT)
- [x] S1/S2: exact prime-block denominator and max-product graph certificates; separation/growth ratio > 6/5 for all 60 reconstructed rules and Collatz shortcut.
- [x] S3/S4: repetition and complexity restrictions, including Sturmian and letterwise-coded Thue-Morse exclusion for the designated nine rules.
- [x] S5/S6: polynomial-complexity orbit growth and entropy/finite-pressure restrictions, plus explicit high-pressure parity-word incompatibility (ordinary proofs).
- [x] Eight new independent Python tests, exact reproducible 61 finite certificates and 2,196 CRT/affine checks. The prior local baseline plus these tests total 42 tests.
- [x] CI run 51745567531 passed both jobs on commit 11276daae5f70f0fbf2f26079a78a94ee4e99123: five generic arithmetic lemmas (only propext/Quot.sound), 61 axiom-free finite inequalities, 48 combined regression tests and byte-for-byte evidence replay.
- [ ] S7: exclude remaining high-complexity arithmetically realizable supercritical aperiodic survivors; unrestricted mixed-cycle exclusion separately OPEN.
See GFG10PR7S.md. This supplements, not replaces, the existing R7 revision.

## GFG-10P-R7-D multiscale overlap (2026-12-25 CT)
- [x] D1 exact centered CRT spacing and packing theorem (ordinary proof).
- [x] D2 tilted modulus/pressure transfer certificates for all 60 maps (exact Python).
- [x] D3 finite adaptive stopping and weighted prefix-antichain overlap count (ordinary proof).
- [x] D4 variable-horizon orbit compression and improved sparsity exponent in 13 maps, six regression tests.
- [ ] D5 universal forced overlap existence — OPEN; no universal exclusion.
- [ ] R7-F full analytical Lean formalization; five new finite arithmetic/tree lemmas submitted for CI.
- [ ] R7-E irregular supercritical pressure exclusion and GFG-10P cycles — OPEN.

## GFG-10P-R7-S7 (2026-12-25 CT)
- [x] S7-A complexity ceiling iff eventual periodicity under strict R7-S separation (all 60).
- [x] S7-B nested-cylinder stabilization and exact unit-digit recurrence.
- [x] S7-C information-to-least-positive-seed growth and full-complexity supercritical finite-prefix controls (ordinary proofs; 46 unit maps and shortcut).
- [x] S7-D computable full-complexity shortcut countermodel to finite-prefix reasoning; eight tests and 3,666 exact lift replays.
- [x] S7-L five generic Lean arithmetic/stabilization lemmas; CI 51790134459 passed both jobs (code e193fa5b5b43d9c6d3ff34b1ae968b2d2fdc76a5, 62 tests, evidence replay).
- [ ] S7-E every fixed-seed high-complexity supercritical itinerary excluded without genericity — OPEN. Nonunit symbolic measures and unrestricted competing cycles remain open.


## GFG-10P-R7-D5 (2026-12-25 CT)
- [x] D5A depth-normalized adaptive frontier (conditional ordinary proof).
- [x] D5B translated pressure packing and strict certified slack improvement for all 60 reconstructed maps; shortcut separately.
- [x] D5C finite local relative-band residence bound without R6 global correction.
- [x] D5D conditional global compression strengthening; 540 translated intervals, 5,040 terminal words; four local regression tests passed.
- [ ] D5E universal forced-overlap/packing violation remains OPEN; no lower count bound on every hypothetical orbit.
- [ ] Four new finite Lean helpers submitted; await kernel CI; full R7-F and competing cycles open.

## GFG-10P-R7-D5E cycle-compatible compression (2026-12-25 CT)
- [x] D5E-U uniform tail and cycle compression from certified adaptive frontier, no seed-dependent R6 premise (conditional ordinary proof).
- [x] D5E-C uniform reciprocal bound and total near-neutral cycle pressure; exact rational parameter audit for 60 maps plus shortcut.
- [x] D5E-F rank-exit verified prefixes 10M per map (600M seed-map pairs, 2,244,677,342 updates), zero failures.
- [x] D5E-P independent shortcut scan through 300M, exact CM9 excludes primitive competing periods through 30,000.
- [x] Four new regressions; CI run 51824887212 passed both jobs at cc4b2b1f6ef97a72a7820754c9bb7c90e4f19284 (70 combined tests, exact C++/Python replay, three Lean kernel-checked supporting lemmas; standard axioms only).
- [ ] D5E universal arithmetic lower packing bound; OPEN.
- [ ] Unrestricted competing-cycle exclusion and analytical Lean formalization; OPEN.

D5E preprint: https://sci-layer.vercel.app/articles/gfgcf-uniform-cycle-pressure ; https://doi.org/10.5281/zenodo.25637508 (CC BY 4.0, Zenodo).

## GFG-10P-R7-D5E-R near-neutrality and record packing (2026-12-25 CT)
- [x] R-A two-sided input/endpoint correction, finite and uniform-tail estimates.
- [x] R-B Diophantine nonzero pressure separation, arithmetic window ordering, conditional neutral-cycle elimination (all 60); effective cycle-minimum/period relation.
- [x] R-C pointwise logarithmic and gap-dependent lower packing, forced large bracketing record gaps; restricted gap-family exclusion.
- [x] R-D exact 447-step coefficient-to-rank-exit transfer above 27,114; ten-billion seed coefficient scan replay, verified target entry through 10B combining previous 300M direct scan.
- [x] R-E exact rational pressure sieve: 999,989 shortcut periods excluded out of 1M (continuous through 301,993); 2,992,588 map/period pairs excluded across 30 two-slope maps; deleted cells d=9,10 all periods through 100K.
- [x] 23,424 exact window checks, seven local regressions. Five discrete Lean supporting declarations kernel-verified (only propext and Quot.sound); 77 combined tests and exact 10-billion-seed replay passed, all three jobs: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51828036652 .
- [ ] D5E-R unrestricted near-neutral competing-cycle exclusion; OPEN.
- [ ] D5E universal arithmetic lower packing violation, remaining large record gaps, full analytic formalization; OPEN.

- [x] Published preprint: https://sci-layer.vercel.app/articles/gfgcf-arithmetic-near-neutrality-record-packing ; https://doi.org/10.5281/zenodo.25637969 (CC BY 4.0, Zenodo); https://ccchallenge.org/#Manoharan2026-12-25e (bibliographic listing, partial formalization only).
- [ ] Next: exact fixed-point congruences for surviving near-neutral periods and arithmetic record-gap upper bound at infinitely many scales.

## GFG-10P-R7-D5E-R-F/G record excursions and cycle lattice strips (2026-12-25 CT)
- [x] R-F1 aggregate conditional bridge charging, joint gap/height exclusion.
- [x] R-F2 exact displacement translation and shortcut return constraints.
- [x] R-G1/R-G2 exact lattice strips, finite cycle exclusions; independent 10B and external published 2^71 floor clearly distinguished.
- [x] Eight Python regressions, 31,232 word/translation checks, 4,096 rational budget cases.
- [x] Eight discrete Lean declarations verified, standard axioms only; 85 combined tests and previous 10B replay passed. CI: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51832738399 . Full analytical and floor-sum formalization OPEN.
- [ ] Universal R-F gap upper bound and unrestricted R-G cycles OPEN.
- [x] Standing research sync rule included. Canonical source: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/40 .

- [x] Published Zenodo, SciLayer, and CCChallenge entries; see RFG_VERIFICATION_RECEIPT.md.

## R-F-H / R-G-C run height and cyclic fixed points (2026-12-25 CT)
- [x] R-F-H1: exact constant-residue run linearization and finite denominator / height / duration bound for 90,996 branches across 60 systems + shortcut clock.
- [x] R-F-H2: logarithmic lower bound on run complexity of close positive-pressure record bridges, conditional on prior certified premises.
- [x] R-G-C1: effective cycle period cap for prescribed odd-run count; cited Barina cutoff and exact lattice strip exclude all periods for <=35 runs via this method (weaker than published Hercher 91).
- [x] R-G-C2/C3: exact constructive cylinder return criterion including neutral/infeasible words, shortcut integrality and redundancy of rotated integrality. 39,040 translated cylinder checks, 35,314 run checks, 1,048,574 binary words, five local regression tests passed.
- [x] Nine new discrete Lean declarations and all three canonical CI jobs verified (90 tests, 10B replay): https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51851911503 .
- [ ] Full analytical Lean formalization OPEN.
- [ ] R-F-H3 unrestricted record excursion height/gap exclusion OPEN; R-G-C4 unrestricted competing-cycle fixed point exclusion OPEN. No complete Collatz or catalogue convergence proof.

Canonical code: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/commit/ec341ac301d2c66b93cd98423c545cc4542f7534

- [x] R-F-H/R-G-C verification/publication receipt: RFHGC_VERIFICATION_RECEIPT.md — https://doi.org/10.5281/zenodo.25641762 ; https://ccchallenge.org/#Manoharan2026-12-25k ; https://sci-layer.vercel.app/articles/gfgcf-residue-run-height-cyclic-fixed-points ; alphaXiv blocked by unavailable AI-track MCP connection.

## AR: Arithmetic Run–Excursion Compatibility (2026-12-25 CT)
- [x] AR-A exact two-ended residue-run divisibility and layer packing.
- [x] AR-B arbitrary injective-bridge gap/height/run pressure inequality with separate neutral case and asymptotic regime exclusion.
- [x] AR-C sharper shortcut odd/even layer caps and exact asymmetric pressure strip.
- [x] AR-D five exact odd-scale zero-count lattice certificates through 10^30+1; five local tests and 120,222 run checks.
- [ ] AR-E universal forced violation, unrestricted competing cycles and complete analytical Lean formalization OPEN. No complete convergence proof.
- [x] Five discrete Lean declarations verified, all canonical CI jobs passed; Zenodo and CCChallenge receipts verified. SciLayer main updated; live deployment unconfirmed. See AR_VERIFICATION_RECEIPT.md.

Canonical source: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/commit/3c18a36dee5dbfe94be1cbf7bfa43852e62a591a

## AR-E: Adjacent record cylinders and the finite balanced-chain obstruction (2026-12-25 CT)
- [x] AR-E1 exact bidirectional CRT central cylinder, product modulus for shortcut Collatz; joint gap increments.
- [x] AR-E2 complete finite word-pair decision by arithmetic interval clipping and collision-root exclusions.
- [x] AR-E3 constructive arbitrarily long finite balanced chains with arbitrarily small relative gaps and uniform relative height bound.
- [x] AR-E4 fixed-seed repeated-word obstruction, without claiming irregular-word exclusion.
- [x] AR-E5 exact finite census, 7,808 catalogue cases, 6 local regression tests passed.
- [ ] AR-E6 fixed-seed multiscale irregular-chain exclusion, unrestricted competing cycles, full analytical Lean formalization OPEN. No complete Collatz proof.
- [ ] Lean CI and publication receipts pending.

Canonical pinned source: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/commit/393e65943f0c15704fd5207303a147e1fac183d8
