# Mathematical Explorations

Independent mathematical research with AI assistance. Each project pairs a manuscript with a record of the choices that led to it, including conjectures that failed.

## 001 · Finite group theory

**[Minimal Faithful Permutation Degrees of Finite Linear Groups and Their Central Quotients](001-Minimal-Permutation-Degrees/paper.pdf)**

How small can a finite set be if a given group must act faithfully on it? For the general linear group in dimension six over the field of seven elements, the obvious action uses 117,648 points. Two smaller actions together use only 98,040. The draft studies when this saving occurs.

[Project overview](001-Minimal-Permutation-Degrees/README.md) · [LaTeX](001-Minimal-Permutation-Degrees/paper.tex) · [Discovery notes](001-Minimal-Permutation-Degrees/exploration.md) · [Checks](001-Minimal-Permutation-Degrees/verification.md)

**Status · Research draft.** The arithmetic check agrees in 2,146 cases. The structural proof and priority of the results await independent review. ChatGPT contributed substantially to the proofs, writing and checks.

## Reproduce the checks

From the repository root, with Python 3.9 or later, run

```sh
python3 001-Minimal-Permutation-Degrees/verification/check.py
```

No external Python packages are required. Corrections are welcome via Issues. Please include the proposition, the step in question and any relevant reference or counterexample.
