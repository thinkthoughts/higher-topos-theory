# RLT-HTT-001A — independent re-review registration

Date: 2026-12-26. Status: REGISTERED / NOT RUN. Priority P1.
Scope: a single upstream review, not a certification of HTT or a project-wide coverage audit.

## Selection and identity

- Hub work unit: https://github.com/higher-category-formalization/synthetic-and-analytic-higher-categories/issues/4142
- Book PR: https://github.com/higher-category-formalization/higher-topos-theory/pull/1986
- Candidate: `280e3573f495e30c0a20d8ab776b432878d447ef` (open, non-draft, mergeable at intake), author Dharmavati213.
- Book base: `6a9de5772cae0e0707afff758f9b370d7a184f06`.
- Superseded reviewed head: `a1a3e89ff46aed4f3aea42cfe427d92e0518ff51`; do not transfer its verdict to the revised head.
- Fork snapshots (main) observed: Hub `040e86e707b9888375ab8b9a0884ac4f87e02105`; Book `6a9de5772cae0e0707afff758f9b370d7a184f06`; Shared `a81de9b22e13487d11ba6822b979d00b3c5510d3`. These are fork snapshots, not claims that all are mounted or current upstream heads.
- Actual candidate Lake requirements: Lean `leanprover/lean4:v4.36.0`; Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Shared `add9228c0df77a23adcc9653d123929c556bdde1`. Verify all transitive pins from the candidate manifest; do not substitute fork main.
- RLT-RV intake snapshot: `8f463cfb180599a73777a16921a3428f5dd250fd`; compatibility not established.
- Source: Jacob Lurie, Higher Topos Theory, IAS April 9 2017 edition, printed p. 470 / PDF p. 488, Proposition 5.5.3.13 and Corollary 5.5.3.14. https://www.math.ias.edu/~lurie/papers/HTT.pdf#page=488

The author reports resolving the prior reviewers' blocker by reusing unconditional accessibility/pullback results and removing PullbackAccessibleHypothesis; additionally claims canonical coCartesian sections identity, public API coverage and promotion of both ledger rows. These reports are inputs, not independently established results. At intake the Hub queue was adversarial-pending and the author requested fresh review of this exact head. Recheck live issue and PR discussions before execution; if an equivalent review already exists, avoid duplication and report back before changing scope.

## Procedure

Read upstream Hub AGENTS.md, current goals, okf/automation/workflows/adversarial-review.md and verification gates, and Book AGENTS.md / README. Respect ownership, pauses, isolated worktrees and maintainer-only integration. Review only: no claim of authoring the work and no modification of upstream sources, ledger, labels, or merge status.

A01 Identity: independently fetch PR head/base and dependency pins, record git commit/tree identities, pristine diff, toolchain, manifest hashes, compiler executable identity, host and command logs. Abort on identity mismatch; register a revision before testing any changed target. Check mergeability separately against current main and record its SHA.

A02 Source applicability: reconstruct both printed statements from the official edition; compare binders, universe/smallness bounds, models and canonical definitions. Trace mounted 5.5.3.5, 5.5.3.12, 5.4.6.6, corrected 5.4.7.11 and 4.4.2.6 into the actual declarations. Check both claimed ledger promotions, including any transitive assumptions or hidden witnesses. Distinguish source correspondence from derivability.

A03 Re-review: specifically adjudicate prior merge conflict, discharge of PullbackAccessibleHypothesis, removal of duplicate product/pullback proofs, equality with canonical coCartesian sections/evaluation, stale documentation, and Chapter 4 PublicAPI export. Inventory every exported name and check the five upstream attack vectors (nontriviality, hypothesis inflation, weakened conclusion/transitive definitions, axiom/proof hygiene, prior art/licensing). Examine import-all dependencies, API exposure, and the corrected non-replete subcategory issue where relevant.

A04 Native replay: use exact pinned Lean, isolated checkout, verified base cache only as a warm start; follow Book cache instructions and remove changed module/test compiled artifacts before source replay. Generate Book root locally (never commit it). Run warning-fatal affected modules, examples, import and root PublicAPI tests, default `lake --wfail build` and `lake env lean tests/AxiomAudit.lean`; record exact exits and logs. Run root/ledger/source-index checks and relevant Python tests. Record unavailable checks as BLOCKED, never assumed PASS. No unbounded rebuild; if disk/cache requirements exceed host, stop and prepare VPS handoff.

A05 Axiom identity and independent verification: inventory transitive axioms for all exported declarations and explicit premises separately. Allowed standard names are propext, Classical.choice, Quot.sound, but confirm their types/identity rather than names alone. Evaluate RLT-RV exporter and checker support for Lean 4.36.0, universes and actual dependency closure; use authentic pinned checker(s) when supported and record their identity/status. Do not substitute mock outputs or upgrade a backend failure to theorem failure. If incompatible, report separate BLOCKED and retain bounded native evidence.

A06 Negative controls: on disposable fixtures only, test real acceptance of a valid declaration and refusal of an invalid proof, unauthorized axiom and same-name/type-mismatched axiom where supported; also test statement mutations relevant to scope (e.g. changed universe/weakening or missing premises) against the intended statement mapping. Re-run actual project nontrivial examples and existing exclusion controls. Separate checker rejection from semantic mismatch. Do not require mathematically true alternate formulations to fail.

A07 Report: classify local correctness PASS/FAIL/UNVERIFIED separately from source applicability PASS/PARTIAL/FAIL/UNVERIFIED. Record per-gate outcomes PASS/FAIL/BLOCKED/NOT_RUN, precise open premises, SHA-bound evidence, hashes, reviewer setup and limitations. Evidence is independent of author build, but not independent acceptance of RLT-RV. Seal logs and report on a research branch; recheck latest upstream head before preparing a concise Hub/PR review in their required format. Stop for user review before posting externally. No full-project coverage claims or automatic promotion/merge.

## Intake result
All three thinkthoughts forks have push access; candidate SHA resolved through GitHub. Earlier reviews covered the old head and a fresh review is useful. No Lean, RLT-RV, source-fidelity review or negative-control executions have occurred in this stage. No verdict or upstream comment has been submitted. Registration is not proof evidence.
