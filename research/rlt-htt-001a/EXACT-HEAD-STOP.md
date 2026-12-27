# RLT-HTT-001A — exact-head review status and stop record

Date: 2026-12-26 (client date). Scope: historical corroborating evidence, not an additional upstream adversarial verdict or certification.

## Live recheck

Book [PR #1986](https://github.com/higher-category-formalization/higher-topos-theory/pull/1986) is open, not merged, and returned mergeable at the recheck. Its head remains `280e3573f495e30c0a20d8ab776b432878d447ef`, base `6a9de5772cae0e0707afff758f9b370d7a184f06`. Hub [#4142](https://github.com/higher-category-formalization/synthetic-and-analytic-higher-categories/issues/4142) remains open with status:in-review and review:adversarial-pending. These are observed states, not a staging or acceptance decision.

A new [independent exact-head review](https://github.com/higher-category-formalization/higher-topos-theory/pull/1986#pullrequestreview-6517557256) by ochachacha, posted 2026-12-26T22:41:19Z, reports local correctness PASS and source applicability PASS in the fixed universe convention. It reports the warning-fatal tests, standard axiom names and a clean merge preview against main 36c6b0a9. It also identifies the corrected 5.4.7.11 reference and overlapping section-space result as nonblocking findings. This is another reviewer's evidence, not ours; their 30-name audit and our 28-name export should not be conflated.

Under the original registration's no-duplication rule, stop additional A03/A06 executions and do not submit a duplicate formal review. Record this decision before any prospective change of scope. Our source checkpoint independently supports the headline mappings and provider trace; the existing reviewer has already addressed the two overlapping findings.

## Our bounded results

| Gate | Disposition | Basis / limitation |
|---|---|---|
| A01 | PASS | Exact frozen candidate and base, dependency pins, local merge preview against recorded main; live PR remains mergeable at this recheck. |
| A02 | PARTIAL | Both headline mappings and named provider interfaces checked in the fixed universe convention; no newly identified additional headline premise. Deeper semantic audit not completed. |
| A03 | NOT COMPLETED | Earlier static and public-API evidence recorded; no full per-export adversarial/provenance verdict. Equivalent exact-head review now exists upstream. |
| A04 | PASS | Native warning-fatal targeted 19,735 and full 27,361 jobs; cache warm start; audits and registered mechanical checks passed. |
| A05 | PARTIAL | 23 of 28 named targets verified by the independent checker, 5 dependency-rejected; all three observed axiom identities match the fresh same-toolchain reference. Full literal dependency closure and complete RV pipeline not established. |
| A06 | FAIL (identity criterion); incomplete | Valid, invalid-retry and unauthorized controls behave as expected; raw name-allowlist comparator accepts counterfeit propext in a disposable fixture; structural identity helper rejects the counterfeit. Statement mutations not run. |
| A07 | STOP / checkpoint | No overall VERIFIED_PASS, acceptance, upstream post, label or merge request. |

Local correctness: PASS on the recorded native replay. Source applicability: PARTIAL in our bounded assessment (headline mapping PASS, deeper audit not completed); no claim to override the separate reviewer's PASS. Independent replay remains PARTIAL, not evidence of an HTT proof error. See [VPS checkpoint](VPS-CHECKPOINT.md), [source correspondence](SOURCE-CORRESPONDENCE.md), [axiom identity](AXIOM-IDENTITY-CHECKPOINT.md), [A06 controls](A06-CONTROLS.md). The 84 checker rejections share one inherited Mathlib root; the pinned checker and actual exporter toolchains differ. Do not turn either checker finding into a blocker on this PR without establishing causality.

## Optional short corroboration (draft; not posted)

Thanks for revising #1986. Our separate replay at the same exact head `280e3573f495e30c0a20d8ab776b432878d447ef` also passed the native targeted and full warning-fatal builds (19,735 and 27,361 jobs) and native audits with Lean 4.36.0 and the locked dependencies. We independently checked the headline statement mappings for 5.5.3.13 and 5.5.3.14 in the Book's fixed universe convention. A separate cross-version external-checker discrepancy was localized to an inherited Mathlib declaration; we have not established an error in HTT. This corroborates the native evidence rather than duplicating the current exact-head review. No change to ledger or acceptance status requested.

Recommendation: retain this as a fork record; only share a short evidence note if the maintainers want it. The separate [proposed RLT-OXI-HTT-001 registration](https://github.com/thinkthoughts/rlt-rv/blob/a65559b767a5949a0351cf28e235eeee6b131092/docs/RLT-OXI-HTT-001-REGISTRATION.md) remains unapproved and not run.
