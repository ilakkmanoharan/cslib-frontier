# Recursive Spacetime Curvature and Spectral Dimension — Phase 2

Research by Ilakkuvaselvi Manoharan; AI-assisted. Source snapshot from 11 scoped draft PRs, preserving each exact source file alongside the roadmap and CI evidence. Priority: RS-02, RS-03, RS-05, RS-06. All 9 applicable source CI runs passed; 9 restricted Lean declarations, 23 new numerical tests verified. Phase 2 source PRs remain open for review; continuous differential geometry, physical models and independent expert assessment remain open. This is an isolated research archive, not an upstream library contribution or proof of a new physical law.

[Roadmap and CI audit](research/recursive-spacetime/ROADMAP.md).

From this directory, with the pinned Lean toolchain installed: `bash scripts/check-lean.sh` and `python3 -m unittest discover -s experiments -v`.

## Source provenance

- RS-01 — Recursive graph refinement and coarse-distance invariants: [PR #20](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/20) · pinned head `be9d314d93754d0250dcfdada4a62ad305010825`
- RS-02 — Summable metric perturbations and a nondegenerate limit: [PR #19](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/19) · pinned head `d89557a36fe7d387309e1f34a39c28db1eb18bbf`
- RS-03 — Snowflake metric: same topology, different Hausdorff dimension: [PR #25](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/25) · pinned head `fd336e6e9a83780b411c8ad7cc8119002cd82db7`
- RS-04 — Separate Hausdorff, volume-growth and spectral dimension: [PR #22](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/22) · pinned head `d91cd1524f13428792fc211293c1865e1e880d88`
- RS-05 — Sierpinski gasket recursive diffusion experiment: [PR #24](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/24) · pinned head `778b519d4408a542d5304b8c61fa3605219b8799`
- RS-06 — Multiscale conformal curvature with controlled distances: [PR #17](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/17) · pinned head `c26a578ddf84551f5f6a6650effbdb3d376bc56b`
- RS-07 — Conformal causal invariance and directed reachability: [PR #18](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/18) · pinned head `f2514e2a924b8a3ec27cd0229bc594928582e3e4`
- RS-08 — Horizon changes require more than conformal wrinkles: [PR #26](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/26) · pinned head `e72056c8a4879ad04f7c23fd3fdef2ed90e566f0`
- RS-09 — Singular collapse of a compact product and its GH bound: [PR #21](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/21) · pinned head `12f42e1f0f27d5202d411cbc073536bb3432e3fd`
- RS-10 — Lensing: multiscale perturbations versus mass-sheet degeneracy: [PR #16](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/16) · pinned head `2badb4caceb15ae77b86523d2c8f46f47d60d623`
- RS-11 — Falsification protocol and research roadmap: [PR #23](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/23) · pinned head `52cadab8a4e415788eac147cbafa70f6eac1df77`

## File manifest

- `experiments/test_rs01_refinement.py` — source Git blob `87a3ed025682684f1fe96165bcfe15afdeb2fde4`
- `research/recursive-spacetime/RS-01.md` — source Git blob `f9e59db8587b8cfc9e55026c9a6bc91ee2eb9a67`
- `LeanProofs/RS02_TailBudget.lean` — source Git blob `71cbc6625745a9cc01947cda98f2f6656b7c2267`
- `research/recursive-spacetime/RS-02.md` — source Git blob `92b5f6b58c83b4cb4664a5ae92938c4486afd505`
- `experiments/test_rs03_snowflake.py` — source Git blob `0926834817dc2233dca2429c10eef04a9aeb3c0a`
- `research/recursive-spacetime/RS-03.md` — source Git blob `9ca6f7ef82bcc24f81d53d864bf161fe32684b26`
- `research/recursive-spacetime/RS-04.md` — source Git blob `eed12ed743d5ce33821e5abba3bf777d1f55236e`
- `experiments/test_rs05_gasket_diffusion.py` — source Git blob `4f6f56e3a0765a6e07ce2b3e5531575ad3b7260a`
- `research/recursive-spacetime/RS-05.md` — source Git blob `6e0d22ecc3b914df0386849821545a1b822d81c3`
- `experiments/test_rs06_conformal_curvature.py` — source Git blob `8896070e70a0b9fb07db84fd90c0cfdf87b5ca66`
- `research/recursive-spacetime/RS-06.md` — source Git blob `249700b53be8a26c4d37e0a2e62c41fa7beca470`
- `LeanProofs/RS07_RelationalInvariance.lean` — source Git blob `4064db453f6f3848fc06fd3be5829c07bb6cd85b`
- `research/recursive-spacetime/RS-07.md` — source Git blob `1b48fac1186435d6f4c7396f7c7a8a5c04c10a40`
- `experiments/test_rs08_causal_escape.py` — source Git blob `a3d304acc742c4107926c76a6a26bfbb2f9d86c3`
- `research/recursive-spacetime/RS-08.md` — source Git blob `8147db91e87ab86ea19e1d4ae39d896521024575`
- `LeanProofs/RS09_ProductDistortion.lean` — source Git blob `85a399ea6780aecfd32c8841773f2a51b537cf2b`
- `research/recursive-spacetime/RS-09.md` — source Git blob `a8325a0e72e3fa2972f67160761157594fdb454c`
- `experiments/test_rs10_lens_degeneracy.py` — source Git blob `01199acc0fe0139096855fe529f9aa9fc0882e06`
- `research/recursive-spacetime/RS-10.md` — source Git blob `d1c4f3a8fb3111de8418113a69c86a19e4344c12`
- `research/recursive-spacetime/RS-11.md` — source Git blob `97509104363e336a97ada54ebfb701aba8ac5d2a`
- `lean-toolchain` — source Git blob `7aca1d8a939cc24c413eddd793671cdce7070b74`
- `scripts/check-lean.sh` — source Git blob `ce9286a5efca434cfdd3f8f04397e3e9c468bae7`
- `research/recursive-spacetime/ROADMAP.md` — source Git blob `541cbde1ff3263b9054577ab9224cea25840fcba`
