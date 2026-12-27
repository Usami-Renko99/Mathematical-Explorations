# From Cayley’s theorem to scalar quotients

A retrospective account of the investigation. Numbering refers to the [draft](paper.pdf).

## A lower bound that sometimes works

Cayley gives an action on the group itself. For a linear group, nonzero vectors already give a much smaller set. Multiplication in the extension field embeds a cyclic subgroup of order $q^n-1$. Its minimal permutation degree is the sum of the exact prime powers in this order. For $n=2,q=3$ the cyclic bound is eight and settles the problem. For $q=5$ it gives only eleven against twenty-four points in the vector action.

## The failed single-orbit guess

Taking lines loses all scalars. The determinant recovers the part of their order coprime to $n$. With the notation of [Theorem 1](README.md), the first guess for the general linear group was $Na+L(b)$, where $N$ counts the lines.

For $n=6,q=7$, the determinant kills every scalar. Yet vectors modulo the order-three scalars give an orbit of size $2N$, and vectors modulo the order-two scalars give one of size $3N$. The kernels intersect trivially. Since $N=19608$, this saves 19608 points. The example disproves the guess before any lower bound is proved.

## Where the missing prime powers went

In the special linear group the centre has order $\gcd(n,q-1)$. For dimension four over the field of seventeen elements it has order four. But the character of a line stabiliser still takes all sixteen nonzero values. Its kernel can be enlarged only by a subgroup of that cyclic group. Even its smallest nontrivial subgroup contains the involution.

This shifted the problem to small-index subgroups. Section 2 studies transvections with a fixed centre. Passing to the trace annihilator allows counting independent pairs over the full field even when the original subgroup is only additive. The final incidence argument uses pairwise intersecting projective lines.

## A second meaning of small

The Singer cycle returns in Section 5. A faithful permutation action can use several orbits to detect different prime powers. A faithful one-dimensional character of a cyclic group must occur on a single free orbit. This explains the gap between faithfulness and the appearance of the natural module.

## Questions for further work

- Which choices of line and hyperplane stabilisers give inequivalent minimal actions after a central quotient?
- What is the minimum degree for a permutation module containing a given exterior power of the natural module?
- How much of Proposition 2 follows directly from earlier small-index bounds, including exceptional parameters?
