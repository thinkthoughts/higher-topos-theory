# RLT-HTT-001A — A06 independent checker controls

Date 2026-12-26 (client date); VPS execution 2026-12-27 UTC. Scope: disposable fixtures, not HTT sources. Original registration and candidate `280e3573f495e30c0a20d8ab776b432878d447ef` remain unchanged.

Inspected uploaded `RLT-HTT-001A-A06-controls.tar.gz` SHA-256 `aab4185c9c067fbba54e4411f58d9c80be13f1437143ba23c40e13ca7302cd64`; all 19 inner manifest entries and four report/input digests match. Raw evidence is retained by researcher, not published on this branch. Genuine VPS OxiLean 0.1.7 (reported binary SHA-256 in VPS checkpoint `47b474c3382e9366913acceb156f98a445f1d21a8a84948ebb689001b4757575`) consumed genuine Lean 4.36.0 exports or explicitly marked controlled mutations. The A06 archive itself does not contain a fresh checker executable hash; the tool path is the prior pinned executable path. This is cross-version replay without strict pinned-header enforcement.

## Procedure and results

Native source `A06.lean` in separate disposable valid/unauthorized directories exports target `RLTHTTControl.goal : True` and sentinel `False` as a definition. Valid target proved by True.intro. Unauthorized target proved using `RLTHTTControl.extra : True`. Each run invokes OxiLean `--quiet --no-color --json-full --json REPORT --compare valid.ndjson --theorems RLTHTTControl.goal INPUT`, with default allowed axiom names.

| Case | Exit | Verified / rejected / unsupported | Comparator | Control verdict |
|---|---:|---|---|---|
| Valid | 0 | 4 / 0 / 0 | ESTABLISHED | PASS |
| Invalid initial | 2 | malformed input | not run | HARNESS ERROR, retained |
| Invalid retry | 1 | 3 / 1 / 0 | NOT ESTABLISHED | PASS |
| Unauthorized axiom | 3 | 5 / 0 / 0 | NOT ESTABLISHED | PASS |
| Counterfeit propext | 0 | 5 / 0 / 0 | ESTABLISHED | FAIL (identity policy) |

The first invalid mutation used a forward expression-index reference; exit 2 is a malformed file, not proof rejection. Corrected mutation changes exactly one parsed record (line 27), theorem proof value index 5 to its already-defined type index 1. The theorem statement stays identical, but proof checking rejects it; compare reports one unverified target.

The counterfeit mutation changes exactly one parsed name record (line 26), from prefix 8/name extra to prefix 0/name propext, keeping the name index 9, axiom type True, and target proof references unchanged. The same unauthorized proof that is refused under its original name is then accepted under the allowed name propext. The challenge is clean and does not itself contain the canonical propext declaration. Compare returns ESTABLISHED; all four challenge declarations identical, target closure three records, no unverified or undeclared records, allowed name propext used; no forbidden axiom names reported.

This demonstrates the name-only policy boundary when the challenge lacks the reference axiom, not acceptance of a false theorem: the target True is mathematically true and has an ordinary proof. No claim about OxiLean proving False or a vulnerability outside this exact invocation. Whether this is a documented limitation or a bug requiring change is for upstream adjudication; no upstream post made.

## Identity-rule discrimination

Executed the exact RV-DEV-017 `identities` and `judge` modules pinned in [AXIOM-IDENTITY-CHECKPOINT.md](AXIOM-IDENTITY-CHECKPOINT.md) on these same received input bytes. The structural digest of the goal's type is identical across all four well-formed inputs: `24cc108a206898cc377da127d811e1731f760f3babb3be0045f64b574fe0dcbb`.

The counterfeit axiom is detected:
- basis COUNTERFEIT;
- actual identity `06082133fcaac4367257324518f651b91a8aa8af421e998e9a59720e233e8689`;
- registered/native reference identity `df74af1d82586071649238c1e89a88112956f96bf04f758ba5b83070bc389419`.

Valid and invalid-retry have no axiom records; the unauthorized axiom is NAME_ONLY when evaluated with no registered identity (and is forbidden by the independent compare name policy). The counterfeit result demonstrates the structural rule's value for this fixture; we did not invoke the entire RLT-RV reconcile pipeline or accept RV-DEV-017.

## Input hashes

- valid: `2d61921155139a8c88785cce60b8374c74b2c728a7f0cf8d913025bdcb1f8bff`
- invalid-retry: `280e66016ca5a88e514cd0d62a943c9880d6afb908c7ca1997c7ce09565e4fc6`
- unauthorized: `59cf198d9ba0b7b4726472e189d4c434ba2e81457649c6270dc2421d979a2580`
- counterfeit: `0ec4a0b9c579906be842975f4a6973878a00c1d6c3e20caa4c8dede9155c3315`

A06 independent controls observed 3 expected behaviors / 1 failed identity control; original malformed attempt is separate. Structural identity check itself discriminated the counterfeit. A06 remains PARTIAL/identity-control FAIL; semantic statement mutations and complete evaluation of literal dependencies remain open. Distinguish this comparator policy finding from the independent Mathlib TypeMismatch in the separate proposed RLT-OXI-HTT-001. No kernel was rerun in the archive inspection.
