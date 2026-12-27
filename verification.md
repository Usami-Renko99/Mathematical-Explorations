# Verification record

[Script](verification/check.py) · [Expected output](verification/results.txt)

Run from the project directory with Python 3.9 or later.

```sh
python3 verification/check.py
```

## What was checked

The script compares Theorem 6 with an enumeration of cyclic characters and a minimum-cost search over intersections of kernels. It covers every dimension from 4 through 12, all odd prime powers from 3 through 31, every determinant subgroup order and every admissible scalar subgroup order. All 2,146 tuples agreed. The five printed examples use the order (dimension, field size, determinant subgroup order, scalar quotient subgroup order).

Put $M=q-1$, $d=|D|$ and $z=\gcd(M,nd)$. For compatible generators of the two cyclic factors of $T\times D$, the character indexed by $(i,j)$ takes the central generator to the root of unity with exponent $(i+nj)/z$. Its central kernel has order $\gcd(z,i+nj)$. Its image has order

$$
\operatorname{lcm}(M/\gcd(i,M),d/\gcd(j,d)).
$$

This is the fibre size of a geometric orbit. When $i=0$ a determinant orbit is also available. The search retains the cheapest option for each kernel and orbit type. Combining two cyclic kernels takes the gcd of their orders. A Boolean flag records whether any geometric orbit has been used.

## Scope

The enumeration tests a restricted family of stabilisers with cyclic quotient. It does not enumerate all subgroups of the linear groups. In particular it does not independently prove optimality against other subgroups.

| Item | Status |
|---|---|
| Manuscript build | Compiled with pdfLaTeX |
| Character search and five examples | Passed |
| Proposition 2 and Theorem 6 | Awaiting independent proof review |
| Literature and priority | Open for review |
| Formal proof | None supplied |
