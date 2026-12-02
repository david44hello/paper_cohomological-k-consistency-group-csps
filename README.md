# Cohomological k-Consistency Decides Coset CSPs over All Finite Solvable Groups

Author: Dave Goel

## Papers (Zenodo & Hexagon)

- **Focused Paper (v1.01, 22 pages):** *Cohomological k-Consistency Decides Coset CSPs over All Finite Solvable Groups*
  - Zenodo (all versions): https://doi.org/10.5281/zenodo.24738345 (v1.01: https://doi.org/10.5281/zenodo.24738346)
  - Hexagon: https://hexagonmath.org/2612.00186 (submitted, pending moderation)
- **Expanded Edition (v1.24, 62 pages):** *Expanded Version of "Cohomological k-Consistency Decides Coset CSPs over All Finite Solvable Groups"*
  - Zenodo (all versions): https://doi.org/10.5281/zenodo.24690356 (v1.24: https://doi.org/10.5281/zenodo.24738470)
  - Hexagon: https://hexagonmath.org/2611.01494

## Contents

- `paper/coset_csp_solvable_focused_v1.01.pdf` — frozen PDF of the focused paper (v1.01).
- `paper/coset_csp_expanded_v1.24.pdf` — frozen PDF of the expanded edition (v1.24).
- `tex_focused/` — public LaTeX source of the focused paper (v1.01).
- `tex_expanded/` — public LaTeX source of the expanded edition (v1.24).
- [lean/](lean/) — Lean 4 formalization (library `CosetCSP`, built on Mathlib): proves Theorems 1.1, 2.3, 2.4, and 3.6, Proposition 2.8 (with existence of a normalizing shift in part (2)), Proposition 3.2, Lemmas 3.1, 3.3, 3.4, and 3.5, Remark 2.7(i) for `ℤ`-affine `k`-consistency and `Coh_k`, and the Definition 2.1–2.2 claims on Maltsev preservation, greatest-family existence, coordinatewise-union closure, soundness, and correctness of every terminating pruning run of the focused paper from Lean's three standard axioms alone, together with a partial formalization of the expanded edition (Theorem 1.2, Section 4, parts of Sections 5 and 8, and partial coverage of Sections 6 and 7). Start with [lean/README.md](lean/README.md).
- [comparator/](comparator/) — the 150 Lean statement specifications with proofs left open (`Challenge/`), plus `comparator.json` and instructions to compare them against `lean/` using `lake comparator`.

## Licensing

- `paper/`, `tex/`, `tex_focused/`, and `tex_expanded/`: Copyright (C) Dave Goel 2026--now. All rights reserved.
- `lean/` and `comparator/`: Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0; see [LICENSE](LICENSE).
