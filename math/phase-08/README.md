# Phase 08 — Revocation, Replacement, and Compositionality

## Objective
Give a precise algebra for selective deletion and replacement. Establish when operations are idempotent, commute, and are confluent, and identify which semantics invalidate those properties.

## Main result
For a state \(S=(A,B)\) of active and permanently blocked immutable artifact identifiers, define
\[
T_{F,N}(A,B)=((A\setminus F)\cup(N\setminus(B\cup F)),B\cup F).
\]
Revocation is \(R_F=T_{F,\varnothing}\); replacement is \(P_{F\to N}=T_{F,N}\).

The exact composition identity
\[
T_{F_2,N_2}\circ T_{F_1,N_1}
=T_{F_1\cup F_2,N_1\cup N_2}
\]
gives replay idempotence, commutativity, and a canonical normal form for finite operation batches. It also preserves the invariant that active identifiers and blocked identifiers are disjoint.

The guarantees concern immutable artifact membership. They do not establish confluence of competing writes to one logical skill slot, complete provenance capture, semantic independence of replacements, or bounded implementation cost.

## Deliverables
- [Mathematical foundations](FOUNDATIONS.md)
- [Result register](RESULT-REGISTER.md)
- [Targeted literature review](LITERATURE-REVIEW.md)
- [Novelty and scope assessment](NOVELTY-ASSESSMENT.md)
- [Lean 4 verification scope](LEAN-FORMAL-VERIFICATION.md)
- [Execution log](EXECUTION-LOG.md)
- [Phase status](PHASE-08-STATUS.md)
- [Standalone Lean project](verification/lean/)
- [Python exhaustive finite checks](verification/python/phase08_operator_algebra.py)
- [SageMath finite cross-check](verification/sage/phase08_operator_algebra.sage)
- [Combined Paper C source](../Papers/Paper-C.tex)
