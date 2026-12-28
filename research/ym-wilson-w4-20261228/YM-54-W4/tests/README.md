# Reproduce this paper independently
From this directory (Lean 4.33.1 installed through elan):
```sh
elan run leanprover/lean4:v4.33.1 lean lean/Certificates.lean
python3 -m unittest discover -s tests -v
sha256sum -c SHA256SUMS
```
The exact finite tests are illustrative arithmetic checks, not a Wilson simulation or proof.
