# LemmaPilot research workflow v1.0
Shared workflow rules and conservative reference tooling; independent of existing package code. [Rulebook](RULEBOOK.md) | [Specification](SPECIFICATION.md) | [Flowchart](FLOWCHART.md).

## Offline smoke test
Python 3.10+ on Linux/macOS (POSIX file lock). From this directory:
    python3 -m unittest discover -s tests -v
    STATE="$(mktemp -d)"
    chmod 700 "$STATE"
    python3 researchctl.py --state-dir "$STATE" intake examples/toy_prompt.txt
    # Copy theory_id from output; examples/toy_plan.json is a synthetic fixture, not research evidence:
    python3 researchctl.py --state-dir "$STATE" draft T-ID --fixture examples/toy_plan.json
    python3 researchctl.py --state-dir "$STATE" materialize T-ID
    python3 researchctl.py --state-dir "$STATE" catalog
    python3 researchctl.py --state-dir "$STATE" pr-plan T-ID
    python3 researchctl.py --state-dir "$STATE" next --select
Optional draft PDFs: install reviewed ReportLab on the private isolated worker, then run render_drafts.py "$STATE/artifacts/T-ID". Math is deliberately plain text for candidate draft; actual publication-grade PDF requires scientific review and proper typesetting. Renderer executes no model-supplied TeX or HTML and fetches no remote resources.

## API enablement (not enabled by default)
Use private secret manager injection, NOT an env file committed to Git. Required secret OPENAI_API_KEY, operator-selected LP_OPENAI_MODEL, LP_API_INPUT_USD_PER_MILLION and LP_API_OUTPUT_USD_PER_MILLION (current verified prices/ceilings), LP_API_DAILY_USD, LP_API_MONTHLY_USD, LP_API_DAILY_CALLS, LP_STATE_DIR. Configure a dedicated provider project and budget controls. Then use draft T-ID --api --max-output-tokens 8192. No calls without configured limits. This is a conservative local reservation estimate; provider's actual credits/bill is authoritative. Never paste a key into a prompt; no auto top-up. No local shell secrets are accessible to the verifier.
API: official Responses API structured output (https://developers.openai.com/api/docs/guides/structured-outputs?api-mode=responses). GitHub secret storage (https://docs.github.com/en/actions/concepts/security/secrets). Current model/prices/credentials intentionally omitted.

## Verification and submission
verify_isolated.py --image TRUSTED_IMAGE@sha256:DIGEST --source /private/candidate.lean --declaration Namespace.theorem --log /private/check.log uses preprovisioned read-only no-network container with resource limits. Requires Docker and a trusted pinned Lean image; no pull or secrets. Its output is provisional until authorized worker checks statement equivalence and target-specific checker observation. Never run untrusted generated code on a credential-bearing/self-hosted public PR runner. 
researchctl.py record receipt.json --trusted-observer is for **observed** authoritative receipt only (not generated text). See specification and tests for required fields. It checks exact atom source/statement hashes, declared axioms, current source, evidence, eligibility, and duplicate targets. No automatic upstream write from JSON; the existing official submission worker must read live state, submit exact eligible target and record actual receipt. Local fixture tests cannot prove a physical conjecture.
PR plan identifies one companion per atom plus one parent integration branch; reviews in a stack, parent batch to main. The plan is not a created PR. PR-Police consumes an observed review/CI snapshot with URL/head/check_state/review_state/paper_url/unanswered_review and optional review_thread_id/check_run_id. It deduplicates alerts; cloud PR Watch handles real repair and submission. 
State is private and outside Git. Don't expose state/catalog directly to public archives: export reviewed publication-safe release only. Existing hourly task is single delivery writer. Repo copies of CLI are consumers, not separate autonomous workers. No paid CI triggers on private copies.
