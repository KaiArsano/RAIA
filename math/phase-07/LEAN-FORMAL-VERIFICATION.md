# Phase 07 — Lean 4 Verification Scope

The standalone Lean project formalises a finite probability-law core only.

Included: a finite probability-mass-function predicate; finite half-L1 total variation; exact unlearning as equality of valid laws; the exact-to-zero-approximate implication; and non-negativity of the finite TV expression.

Not formalised: general measurable-space TV, Markov kernels and the hybrid composition theorem, soundness/completeness of production provenance capture, or a concrete neural unlearning algorithm. Those are paper-level proofs or open formalisation targets. A green Lean build certifies only declarations in this project.

Run from this directory:
\`\`\`sh
lake update
lake build RAIA.Phase07
\`\`\`
