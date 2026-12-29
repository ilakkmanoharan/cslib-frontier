# End-to-end research workflow
```mermaid
flowchart TD
  A[Private original prompt and SHA] --> B[AI structured theory draft]
  B --> C[Verify literature and novelty]
  C --> D[Research areas and questions]
  D --> E[Focal lemma]
  E --> F[Atomic reductions]
  F --> G[Numbered hypotheses and dependencies]
  G --> H[Candidate Lean source and companion paper]
  H --> I[Isolated kernel check and axiom audit]
  I --> J{Verified and exact statement?}
  J -->|No| K[Open or conditional: record blocker]
  K --> G
  J -->|Yes| L[Parent and atomic papers with evidence]
  L --> M[Stacked component PRs and lemma batch PR]
  M --> N{Public-safe and eligible official target?}
  N -->|Yes| O[Official submit now and verify receipt]
  N -->|No| P[Record exact blocker and continue]
  L --> Q[Eligible preprint publication and live URL]
  O --> R[Catalog and private backup]
  P --> R
  Q --> R
  R --> S[PR-Police review CI publication monitoring]
  S --> T{Action or independent ready work?}
  T -->|Action| H
  T -->|Independent| D
  S --> U[Owner alert and independent audit]
```
Each stage writes identity/version/evidence. A blocked atom or venue does not prevent independent work.
