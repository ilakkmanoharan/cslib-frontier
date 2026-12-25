# Verification status

Local exact arithmetic: all six regression tests passed. Both cycle threshold and compressed cover runs completed for all 122 cases. Productive graph audit completed for all 61 clocks. The earlier density certificate independently replayed byte-for-byte.

Lean 4.19 source written with no `sorry` or `axiom` declaration. Lean is not installed in the local execution environment. The repository CI is the kernel-verification route (run https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51857443661); until the actual logs are observed, these new declarations are **not claimed kernel-verified**. In particular, RealDensityHeight.lean states a real logarithmic equivalence conditional on a quantitative bounded-gap tradeoff; the arithmetic derivation of the tradeoff is still ordinary mathematical reasoning, not a Lean theorem here.
