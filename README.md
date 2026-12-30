# Stability and sharp deficits for the Kleitman-West problem

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.0.0](https://github.com/Kohze/kleitman-west-stability/releases/tag/v1.0.0) · [Correspondence](mailto:robin@vaionex.com)

[Read the PDF](https://github.com/Kohze/kleitman-west-stability/releases/download/v1.0.0/Stability-and-Sharp-Deficits-for-the-Kleitman-West-Problem.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/Stability-and-Sharp-Deficits-for-the-Kleitman-West-Problem.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/Stability-and-Sharp-Deficits-for-the-Kleitman-West-Problem.bib) · [Download all files](https://github.com/Kohze/kleitman-west-stability/releases/download/v1.0.0/Stability-and-Sharp-Deficits-for-the-Kleitman-West-Problem-source.zip)

We prove stability of the Johnson graph binomial bound at exponential family sizes. The paper gives a sharp leading cost for small edits, a profile for deficits near full-star sizes and exact nesting in exponential windows around further families with prescribed coordinates.

Theorems 1–3 concern stability and the deficit. Theorem 7 gives exact nesting in a neighborhood of faces of sufficiently small deficit. The constants controlling this window are existential.

## Formal checks

The modules check selected steps in the drift, the stopped sum, the cost of edits and the reversal of a compression. The main theorems rely on the written proofs and on the earlier [sharp binomial inequality](https://github.com/Kohze/kleitman-west-binomial-bound/releases/tag/v1.0.0), including its rational interval calculation.

[Faces.lean](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/lean/Faces.lean) (6) · [Motion.lean](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/lean/Motion.lean) (5)

The 11 [axiom reports](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/evidence/lean.txt) concern selected declarations. The [kernel log](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/evidence/kernel.txt) records the replay of all 2 modules by Lean with Mathlib as an imported dependency. The principal theorems rely on the written proofs.

## Reproduce the checks

Extract the [source archive](https://github.com/Kohze/kleitman-west-stability/releases/download/v1.0.0/Stability-and-Sharp-Deficits-for-the-Kleitman-West-Problem-source.zip) and run the [manifest check](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/verify.py) in its top-level directory before rebuilding. This checks the distributed bytes and recorded reports.

```sh
python -B verify.py
```

Use a working copy for the remaining commands. They regenerate [evidence files](https://github.com/Kohze/kleitman-west-stability/tree/v1.0.0/evidence) or the PDF. Timestamps, line endings and floating-point results may vary. Use Python 3.11 with assertions enabled and the versions listed in [requirements.txt](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/requirements.txt).

```sh
python -m pip install -r requirements.txt
python -B checks/faces.py
```

For the [Lean replay](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/checks/lean.py) use Git, Lean 4.34.1 through elan and a built [Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) with dependencies under `.lake/packages`. Replace the last argument below with the checkout directory. The script checks the revision, treats warnings as errors, checks the axiom lists and runs leanchecker.

```sh
python -B checks/lean.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Build the paper

Use pdfLaTeX with the packages listed in the [preamble](https://github.com/Kohze/kleitman-west-stability/blob/v1.0.0/Stability-and-Sharp-Deficits-for-the-Kleitman-West-Problem.tex). Keep the evidence directory alongside the source and run the command three times for cross-references.

```sh
pdflatex -interaction=nonstopmode -halt-on-error Stability-and-Sharp-Deficits-for-the-Kleitman-West-Problem.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
