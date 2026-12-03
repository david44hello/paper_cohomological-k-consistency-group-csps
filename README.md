# Cohomological k-Consistency Decides Coset CSPs over All Finite Solvable Groups (Lean 4 Formalization)

Author: Dave Goel

This branch (`palomar/v2.01`) is the pure Apache-2.0 Lean 4 formalization and comparator snapshot for Palomar Registry submission (the full repository including the paper PDFs and LaTeX sources lives on `main` and at the Zenodo/Hexagon links below).

## Papers (Zenodo & Hexagon)

- **Focused Paper (v2.00, 23 pages):** *Cohomological k-Consistency Decides Coset CSPs over All Finite Solvable Groups*
  - Zenodo (all versions): https://doi.org/10.5281/zenodo.24738345 (v2.00: https://doi.org/10.5281/zenodo.24761289)
  - Hexagon: https://hexagonmath.org/2612.00186
- **Expanded Edition (v2.00, 62 pages):** *Expanded Version of "Cohomological k-Consistency Decides Coset CSPs over All Finite Solvable Groups"*
  - Zenodo (all versions): https://doi.org/10.5281/zenodo.24690356 (v2.00: https://doi.org/10.5281/zenodo.24761279)
  - Hexagon: https://hexagonmath.org/2611.01494

## Contents

- [lean/](lean/) — Lean 4.35.0 formalization (library `CosetCSP`, built on Mathlib): proves Theorems 1.1, 2.3, 2.4, and 3.6, Proposition 2.8 (with existence of a normalizing shift in part (2)), Proposition 3.2, Lemmas 3.1, 3.3, 3.4, and 3.5, Remark 2.7(i) for `ℤ`-affine `k`-consistency and `Coh_k`, and the Definition 2.1–2.2 claims of the focused paper from Lean's three standard axioms alone, together with a partial formalization of the expanded edition, plus the Palomar Registry metadata (`formalization.yaml`), challenge (`RegistryChallenge.lean`), solution (`RegistrySolution.lean`), and comparator config (`comparator.json`). Start with [lean/README.md](lean/README.md).
- [comparator/](comparator/) — the 150 Lean statement specifications with proofs left open (`Challenge/`), plus `comparator.json` and instructions to compare them against `lean/` using `lake comparator`.

## License

Copyright (C) Dave Goel 2026--now. All files in this snapshot are licensed under the Apache License, Version 2.0; see [LICENSE](LICENSE) and [NOTICE](NOTICE).
