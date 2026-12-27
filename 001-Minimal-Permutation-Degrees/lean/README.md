# LinearGroups · partial Lean formalisation

Place this directory under 001-Minimal-Permutation-Degrees. Lean 4.19.0 with Std only.
From this directory use an elan installation with the pinned toolchain and run

    lake build
    lake env lean Audit.lean

The latter prints the axiom dependencies of each theorem. See audit.txt for the recorded run.

| Module | Checked statement | Remaining bridge to the manuscript |
|---|---|---|
| Geometry | A nonempty pairwise intersecting family is concurrent or coplanar under the stated span-plane incidence hypotheses. | Instantiate points, lines and planes by subspaces and derive the span-plane hypotheses. |
| Counting | The index and size inequalities exclude independent pair coverage. | Construct the trace annihilator and derive the bounds from the group action. |
| Counting | Sum versus product for factors at least two, and a geometric orbit cost estimate including the equality obstruction. | Establish divisibility, assignment of primes and the global bound. |
| Degree | Kernel reduction of five numerical expressions using decide. | Relate the algorithm to the group-theoretic minimum. |

Theorem 6 itself, the small-index subgroup proposition and the permutation-module results remain unformalised. The executable function assumes admissible parameters and uses trial division for small examples. Its output alone is not a proof of optimality.
