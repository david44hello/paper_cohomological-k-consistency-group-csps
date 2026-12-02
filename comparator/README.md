# Comparing the Lean statements and proofs

The files in `Challenge/` hold the 150 statements of the files in `lean/CosetCSP/Paper/`, each with its
proof left open. `comparator.json` lists these statements and the three permitted Lean axioms. The comparison checks
that each proof in `lean/` proves exactly the stated type and uses no other axiom. It does not check that a
statement says what the paper says.

Use Linux with Git, elan and bubblewrap (`bwrap`) installed and working. From the root of a clean Git checkout,
prepare a temporary copy. The project pins the Lean toolchain and the Mathlib version.

```bash
set -eu
comparison_dir=$(mktemp -d)
git archive HEAD:lean | tar -x -C "$comparison_dir"
cp -R comparator/Challenge comparator/Challenge.lean comparator/comparator.json comparator/lakefile.toml "$comparison_dir/"
cd "$comparison_dir"
lake exe cache get
```

Run the comparison:

```sh
lake --no-cache comparator --config=comparator.json
```

On acceptance Lake prints `Your solution is okay!`. To include Lean's additional proof checkers, append
`--paranoid` to the same command.

To select a specific `nanoda` binary (such as `nanoda 0.4.32`), add an `external_kernels` entry
`"nanoda": ["/path/to/nanoda_bin"]` to the configuration JSON with `enable_nanoda` omitted or `false`,
and run with `--paranoid`.

Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0; see [LICENSE](../LICENSE).
