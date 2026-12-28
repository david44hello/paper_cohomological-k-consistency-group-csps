# Cohomological k-Consistency Decides Coset CSPs over All Finite Solvable Groups

**Author:** Dave Goel (ORCID: [0009-0008-7568-1943](https://orcid.org/0009-0008-7568-1943))  
**Version:** v6  
**Permanent record:** https://mathpreprints.org/FPAKI.GLFVW  
**Preprint (Zenodo, v6):** https://doi.org/10.5281/zenodo.25702069  
**Hexagon Math:** https://hexagonmath.org/2612.00186  
**Focused Paper (Zenodo, all versions):** https://doi.org/10.5281/zenodo.24738345  
**Expanded Edition (`v5`, 63 pages):** https://mathpreprints.org/MZHBT.JWKZG · https://hexagonmath.org/2611.01494 · Zenodo (all versions): https://doi.org/10.5281/zenodo.24690356 · Zenodo (v5): https://doi.org/10.5281/zenodo.25585439  
**Cryptographic Timestamps:** https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/tree/main/timestamps

## Lean 4 Verification

Lean 4 source: https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/tree/v2.01/lean (checked with `lake comparator` using `nanoda` 0.4.32; registered on Palomar at https://palomar-registry.org/entry?id=PALOMAR-2026-12-03-000068&version=1 ). All 23 checked statements (Theorems 1.1, 2.3, 2.4, and 3.6, Proposition 2.8 with existence of a normalizing shift in part (2), Proposition 3.2, Lemmas 3.1 and 3.3–3.5, and Remark 2.7(i) for Z-affine k-consistency and Coh_k, among 59 unconditional focused-paper declarations in Statements.lean) are proved unconditionally using only Lean's three standard axioms. The secondary abstract consequence giving separation from non-singleton saturated affine consistency on non-nilpotent solvable groups (which invokes prior lower bounds), the bypassed proof ingredients Claim 2.5 and Lemma 2.6, the BA^k and non-nilpotent parts of Remark 2.7, polynomial runtime and termination existence in Definition 2.2, and the full expanded-version extensions to non-solvable groups (only partially covered separately in the repository) are not formalized in Lean.

## Contents

- `paper/coset_csp_solvable_focused_v6.pdf` — frozen PDF of the focused paper (`v6`, 24 pages).
- `paper/Goel_expanded_version_cohomological_k_consistency_decides_coset_csps_over_all_finite_solvable_groups_v5.pdf` — frozen PDF of the expanded edition (`v5`, 63 pages).
- `tex_focused/` — public LaTeX source of the focused paper (`v6`).
- `tex_expanded/` — public LaTeX source of the expanded edition (`v5`).
- [lean/](lean/) (public annotated tag [`v2.01`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/tree/v2.01/lean), registered on Palomar as [`PALOMAR-2026-12-03-000068`](https://palomar-registry.org/entry?id=PALOMAR-2026-12-03-000068&version=1)) — Lean 4 formalization (library `CosetCSP`, built on Mathlib): proves Theorems 1.1, 2.3, 2.4, and 3.6, Proposition 2.8 (with existence of a normalizing shift in part (2)), Proposition 3.2, Lemmas 3.1, 3.3, 3.4, and 3.5, Remark 2.7(i) for `ℤ`-affine `k`-consistency and `Coh_k`, and the Definition 2.1–2.2 claims on Maltsev preservation, greatest-family existence, coordinatewise-union closure, soundness, and correctness of every terminating pruning run of the focused paper from Lean's three standard axioms alone, together with a partial formalization of the expanded edition (Theorem 1.2, Section 4, parts of Sections 5 and 8, and partial coverage of Sections 6 and 7). Start with [lean/README.md](lean/README.md).
- [comparator/](comparator/) — the 150 Lean statement specifications with proofs left open (`Challenge/`), plus `comparator.json` and instructions to compare them against `lean/` using `lake comparator`.

## Licensing

- `paper/`, `tex_focused/`, and `tex_expanded/`: Copyright (C) Dave Goel 2026–now. All rights reserved.
- `lean/` and `comparator/`: Copyright (C) Dave Goel 2026–now. Licensed under the Apache License 2.0; see [LICENSE](LICENSE).

<!-- TIMESTAMP_PROOFS_START -->
## Cryptographic Timestamp Proofs

Independent RFC 3161 and OpenTimestamps (Bitcoin blockchain) cryptographic timestamp proofs for each public release:

- **`v3`** — [`timestamps/v3/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/v3/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v3/SHA256SUMS.txt`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/v3/SHA256SUMS.txt) (150 files: PDF, source archive, lean/, comparator/) | RFC 3161 (DigiCert): `2026-12-20 15:48:41 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #980949** (`2026-12-20 16:01:03 UTC`)
- **`v4`** — [`timestamps/v4/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/v4/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v4/SHA256SUMS.txt`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/v4/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-23 22:16:08 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981359** (`2026-12-23 23:27:11 UTC`)
- **`v5`** — [`timestamps/v5/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/v5/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v5/SHA256SUMS.txt`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/v5/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-24 21:50:13 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981479** (`2026-12-24 22:15:23 UTC`)
- **`v6`** — [`timestamps/v6/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/v6/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v6/SHA256SUMS.txt`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/v6/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-28 02:10:25 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981927** (`2026-12-28 02:48:31 UTC`)
- **`expanded-v5`** — [`timestamps/expanded-v5/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/expanded-v5/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/expanded-v5/SHA256SUMS.txt`](https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/blob/main/timestamps/expanded-v5/SHA256SUMS.txt) (2 files: PDF, source archive) | RFC 3161 (DigiCert): `2026-12-24 01:28:15 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981373** (`2026-12-24 01:36:02 UTC`)

Each proof certifies its own signed `timestamps/<version>/SHA256SUMS.txt` manifest (distinct from any repository root `SHA256SUMS` file), listing the exact files covered by that release timestamp.

*Verify independently:* drag any `.ots` file together with its certified file onto [opentimestamps.org](https://opentimestamps.org), or verify any `.tsr` file with `openssl ts -verify`.
<!-- TIMESTAMP_PROOFS_END -->
