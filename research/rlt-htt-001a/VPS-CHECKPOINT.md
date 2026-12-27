# RLT-HTT-001A — VPS evidence checkpoint (not acceptance)

VPS runs 2026-12-26–27 UTC. Evidence inspected from the user-uploaded sealed archives; this inspection did not rerun a kernel. Registered scope and candidate remain unchanged.

## Outcome by gate

- A01 identity: PASS for recorded candidate/base, transitive manifest pins and local merge test on recorded main. Candidate `280e3573f495e30c0a20d8ab776b432878d447ef`, tree `aed941fdf03b797ee70cdddb2b9b8b0ad843b8f2`, base `6a9de5772cae0e0707afff758f9b370d7a184f06`, base tree `027d05d55da0d767327d3607b6e66eb2e54134f7`; local merge test main `7cca594182f6c832ce56de57bde27935e129aca2`. Current upstream mergeability is a separate live check. The generated root and Python cache entries are expected workspace changes; unexpected-changes record empty.
- A02 source correspondence: UNVERIFIED; full transitive source applicability remains open.
- A03 re-review: PARTIAL, static checkpoint plus native API evidence; remaining adversarial/source questions open.
- A04 native replay: PASS (Lean 4.36.0, verified base warm start and changed outputs removed; not a cache-free build). Targeted build 19,735 jobs, full native build 27,361 jobs, native root/audit/ledger/source-index/Python gates exit 0. All ten dependency pins match their manifest.
- A05: PARTIAL, not independently accepted. Native name-level axiom inventory: 27 of 28 declarations report only propext, Classical.choice, Quot.sound; LiftedNatOp reports none. The exported corpus likewise reports only those three axiom names. Name-level inventory is not type/identity attestation. Authentic OxiLean 0.1.7 raw cross-version run exit 1: 69,114 verified, 84 rejected, 0 unsupported, 69,198 total; all 28 intended target declarations present, 23 verified and 5 rejected. Independent RLT-RV acceptance, full axiom identities, and counterfeit/complete closure controls remain open. No VERIFIED_PASS claim.
- A06 negative controls: PARTIAL. Native valid control exit 0; invalid proof and unauthorized axiom controls exit 1 with intended diagnostics; independent same-name/type mismatch and semantic mutations remain open.
- A07 checkpoint only; no final verdict, publication approval, upstream comment, ledger/label change or merge.

## OxiLean discrepancy

The sole reported direct rejection is `CategoryTheory.Limits.coprod.functor._proof_8` with TypeMismatch; 83 other rejections propagate from it. Every rejected target's recorded chain reaches the same root.

Rejected targets (checker reports dependency rejection, not direct proof failure):
- `HigherToposTheory.PrLLimits.isLimitDiagram_largeCatInfinityTowerCone`
- `HigherToposTheory.PrLLimits.prLLimitClosedCatSubcategory`
- `HigherToposTheory.PrLLimits.isPresentableQuasicategory_cocartesianSections`
- `HigherToposTheory.PrLLimits.isIndAccessible_and_admitsSmallColimits_cocartesianSections`
- `HigherToposTheory.PrLLimits.isPresentableQuasicategory_sectionSpace`

The Mathlib-only replay produced 554 verified, 1 rejected, 0 unsupported, exit 1. The direct diagnostic SHA-256 is identical to the full report's (`9cb88af25396d80896c26739024b1bda55863a295cbaf2030fa2cdb62690a0cc`). Fresh native compilation of the unchanged pinned Mathlib source exited 0. After an initial failed search-path overlay (empty export preserved), the fresh native object's export matches the isolated original's digest `c7637e7f0c5716d54196ebfa5504b57482df7446ce79c8dea96c06382e169db6`. This is a reproducible disagreement on an inherited dependency, not a demonstrated HTT proof error or established OxiLean defect. The checker pins Lean 4.37.0-rc1, while the genuine input uses Lean 4.36.0; strict pinned-header mode was intentionally omitted.

Prospective follow-up proposed in [RLT-OXI-HTT-001](https://github.com/thinkthoughts/rlt-rv/blob/a65559b767a5949a0351cf28e235eeee6b131092/docs/RLT-OXI-HTT-001-REGISTRATION.md). Keep that investigation separate from the Book candidate.

## Evidence identities

| Archive | SHA-256 |
|---|---|
| RLT-HTT-001A-native-evidence.tar.gz | `6a2e80b0f9bc64925d1cbf77d2248622782047470e4a9b870a0c7add33619341` |
| RLT-HTT-001A-independent-evidence.tar.gz | `04932657acf1c17f692dbb6d62acf328b03b8ea06d0e7b2a39c1279262f7aa64` |
| RLT-HTT-001A-mathlib-reproducer.tar.gz | `045f7a150ec7bf2a9b47818f307b3ad5a552f0494cb085d8d6d57a7ae9221c0e` |

All outer hashes and the full native and independent inner SHA256SUMS entries matched the received bytes. Full HTT NDJSON digest `9b6df98886865236732931949dc7f35c150bf2300397a3606a65e36636719fc3`. Checker binary SHA-256 `47b474c3382e9366913acceb156f98a445f1d21a8a84948ebb689001b4757575`. Artifacts preserved by the researcher on VPS, external SSD and uploaded copies; no raw archive published here.

Native local correctness evidence PASS, bounded by the registered scope and warm-cache replay. Independent target verification PARTIAL. Source applicability UNVERIFIED. Remaining A02/A03/A05/A06 obligations must be adjudicated independently before A07.
