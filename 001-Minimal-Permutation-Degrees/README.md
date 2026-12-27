# Minimal Faithful Permutation Degrees of Finite Linear Groups and Their Central Quotients

[Read the paper](paper.pdf) · [Source](paper.tex) · [Bibliography](references.bib) · [Research notes](exploration.md) · [Verification](verification.md)

**Working paper · v0.1.0 · Unrefereed**

Let $q$ be an odd prime power and $n\ge 4$. Put $G_D=\det^{-1}(D)$ for a subgroup $D$ of the multiplicative group of the field. These groups range from $\mathrm{SL}_n(q)$ to $\mathrm{GL}_n(q)$.

Write $q-1=ab$ with $a$ the largest divisor supported on primes dividing $n$. Put $L(m)=\sum_{p\mid m}p^{v_p(m)}$ over prime divisors, with $L(1)=0$. Theorem 1 gives the proposed formula

$$
\mu(G_D)=\frac{q^n-1}{q-1}\max\{1,L(a)\}+L(\gcd(|D|,b)).
$$

Theorem 6 treats arbitrary central quotients. Its proof separates the primes detected by geometric orbits from those visible to the determinant. Section 5 compares this degree with the minimum size of a permutation set whose module contains the natural representation as a composition factor.

## Reading and review

Start with Proposition 2 and the trace pairing in Lemma 5. The key question is whether a subgroup of index below $q^n$ must preserve a line or a hyperplane. Section 3 uses this reduction to compute orbit sizes.

Compare [Borade and Takloo-Bighash, Conjectures 2.5 and 3.6](https://arxiv.org/pdf/2103.06346v3) and [Kantor, Theorem 1](https://darkwing.uoregon.edu/~kantor/PAPERS/smalldegreereps.pdf). The precise overlap with earlier subgroup results remains under review.

## Build

Run twice in this directory with pdfLaTeX and the Latin Modern fonts installed.

```sh
pdflatex -halt-on-error paper.tex
pdflatex -halt-on-error paper.tex
```

The bibliography is embedded in the source. The BibTeX file is supplied for reuse.

## Contributions

The human contributor posed the original question, selected the groups and directed the exploration. ChatGPT developed substantial parts of the arguments and generalisations, drafted the manuscript and prepared the computational checks. Independent mathematical review is welcome.
