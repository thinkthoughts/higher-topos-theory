# RLT-HTT-001A — axiom identity checkpoint

Date 2026-12-26 (client date). A05 structural subcheck; not final acceptance. Frozen Book candidate remains `280e3573f495e30c0a20d8ab776b432878d447ef`.

## Inputs and method

Read the uploaded immutable archives documented in [VPS-CHECKPOINT.md](VPS-CHECKPOINT.md). Materialized the full NDJSON from the independent archive; SHA-256 `9b6df98886865236732931949dc7f35c150bf2300397a3606a65e36636719fc3` matches the recorded input. A whole-file scan for top-level axiom records in the actual exporter serialization found exactly three, at lines 13188, 23717 and 24904 (byte positions 729887, 1306195 and 1377298). Extracted lines 1–24904 without reserialization; prefix SHA-256 `b6069be6024bef28409c02205551c128db67691cb7401069dbba165543af4233`. The strict reader accepted the prefix, containing 782 constants, 20,856 expressions and 3,380 names (including anonymous); the identity rule found all three axioms and all constants needed by their identity closure. This avoids loading the entire 841 MiB corpus into the Python reader. The scan is an inventory of top-level axiom records in this particular exported serialization, not a separately complete strict parse of the full suffix.

The code was fetched and compared to the frozen RV-DEV-017 source `1b4ef3c50cbfa02b5714814b8f5ebe0acb38b18a`, and the actual local Git object digests checked:
- `src/rlt_rv/backends/axiom_identity.py`: `39d3ceb76a0c65994412049b2f170933f1803ff7`.
- `src/rlt_rv/correspondence/lean4export.py`: `b6dffebaa264fdc859e33577e444f80e9f27b3ad`.

Executed the real `identities` and `judge` functions, using rule `rlt-rv/axiom-identity/1` with the kernel-profile structural comparison of type, header and transitive constants underlying the axiom statements. The comparison reference is the candidate's registered canonical digests; RV-DEV-017 is not independently accepted by this work. Repeated on the complete 2,003,385-byte isolated Mathlib export `c7637e7f0c5716d54196ebfa5504b57482df7446ce79c8dea96c06382e169db6`.

## Results

| Axiom | Canonical digest (same in both inputs) | HTT prefix | Mathlib-root |
|---|---|---|---|
| Classical.choice | `83e0b7e1cba06418379ae9bdec30be95852f88c370aa118d0c2c8d6370b4aa0a` | CANONICAL | CANONICAL |
| Quot.sound | `a0286daa04d062ccbfd40424064f83fc117d6fd76da4240ca4f2864d901d8d44` | CANONICAL | CANONICAL |
| propext | `df74af1d82586071649238c1e89a88112956f96bf04f758ba5b83070bc389419` | CANONICAL | CANONICAL |

## Structural negative control (disposable altered prefix)

Located the existing expression for the constant False and the declared axiom propext using the strict reader. Changed only that axiom record's type index to the False expression, preserving its name and all other records. The control is deliberately not an authentic Lean output and is not a new theorem.

Mutated NDJSON SHA-256 `2796c1da1daadf57ec63a2eff17faa4d7ffc2a3dfa785fa748fcc511ee1c7a4e`. Rule classified propext COUNTERFEIT; changed identity `bf135ca5525a69d2f95b9618f92bdce5da626fe0671421ad56d907cc17b468db`, both other axioms remained CANONICAL. All assertions passed. This tests structural identity discrimination, not kernel acceptance/rejection of that mutated input.

Reproduction from the exact corpus prefix: use the pinned modules in a clean Python environment, run `identities(prefix)` and `judge(sorted(found), found, {}, {})`. Construct the control selecting the one axiom whose resolved name is ('propext',), the existing const expression with resolved name ('False',) and empty universe list, replacing only that declaration's type index. No original evidence modified.

## Limitations and next step

All three observed axiom identities match the registered canonical table on both actual exports. The trusted-reference export freshly obtained from the exact native Lean 4.36.0 toolchain has not yet been run in this step. Complete per-target dependency-closure validation (including implicit literal dependencies; known RV-DEV-018 gap), genuine backend same-name/type-mismatch controls, and the independent replay disagreement remain open. The structural helper was executed here, not a Lean or OxiLean kernel. No proof acceptance, axiom truth or complete transitive closure is inferred from digest equality. A05 overall still PARTIAL; A06 structural subcontrol PASS only. No upstream feedback or frozen candidate changes.

## Fresh same-toolchain reference addendum

User-operated VPS generated a new reference from the installed Lean 4.36.0 toolchain, outside the Book checkout, invoking `env -u LEAN_PATH "$EXP" Init -- propext Classical.choice Quot.sound`. Exporter SHA-256 `8298d4412a1f8986b5dbfd1d9925211778d8d320fc47b72040c8fdfdd5b603d5` matched the recorded original exporter. Reference `canonical-axioms.ndjson`, SHA-256 `c8c338ce27feb33493d5875c81db166175eaa4689a27cca4e94912a05a62f004`, was transferred to the external archive and uploaded. The received bytes match the digest; its header is Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), format and exporter v3.1.0.

Executed the same frozen RV-DEV-017 structural reader and identity rule against the fresh reference, HTT prefix, and Mathlib root. All three name sets and computed (identity, missing-constant list) dictionaries were exactly equal; all three reference rows classified CANONICAL with the table above. All assertions passed. This completes the fresh same-version reference comparison. The rule is structural, not a kernel check; the user-operated reference generation is not a separate independent acceptance of RV-DEV-017. A05 remains PARTIAL for full dependency closure validation and independent kernel discrepancy; independent negative controls remain separate.
