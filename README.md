# Logical Foundations

An archived collection of personal exercises and proofs from *Logical Foundations*, volume 1 of *Software Foundations*, by Benjamin C. Pierce and collaborators. [Read the textbook][book]

## Chapters

1. [Basics](chapters/Basics.v) — Functional programming
2. [Induction](chapters/Induction.v) — Proof by induction
3. [Lists](chapters/Lists.v) — Structured data
4. [Poly](chapters/Poly.v) — Polymorphism and higher-order functions
5. [Tactics](chapters/Tactics.v) — Proof tactics
6. [Logic](chapters/Logic.v) — Propositions and proofs
7. [IndProp](chapters/IndProp.v) — Inductively defined propositions
8. [ProofObjects](chapters/ProofObjects.v) — The Curry–Howard correspondence
9. [IndPrinciples](chapters/IndPrinciples.v) — Induction principles

The book’s grading scripts are in [`checks/`](checks/). Some exercises are unfinished, including binary normalization in `Induction`, exercises on lists and Church numerals in `Poly`, and several proofs in `Logic` and `IndProp`.

## Build

Use GNU Make with Rocq 9.0.0 and the Rocq Standard Library 9.0.0. Set up a dedicated opam switch and activate it in your shell. [opam installation guide](https://opam.ocaml.org/doc/Install.html)

```sh
opam update
opam switch create logical-foundations 4.14.2 --no-switch
opam install --switch=logical-foundations rocq-core.9.0.0 rocq-stdlib.9.0.0
eval "$(opam env --switch=logical-foundations --set-switch)"
```

Run these commands from the repository root.

| Command | Result |
| --- | --- |
| `make` | Compile all chapters and grading scripts in dependency order. |
| `make checks/BasicsTest.vo` | Compile the `Basics` check and its prerequisites. |
| `make clean` | Remove generated build files and compiler output. |

The grading scripts report types and proof assumptions during compilation. A successful build can include admitted exercises and ungraded answers. Rocq may also emit warnings about the book’s older syntax.

[`_CoqProject`](_CoqProject) defines the source list and load paths for the build and Rocq-aware editors.

[book]: https://softwarefoundations.cis.upenn.edu/lf-current/index.html
