# Phase 08 — Result Register

| ID | Statement | Status | Scope |
|---|---|---|---|
| R08-D1 | State is a pair of active immutable IDs and permanently blocked IDs. | Defined | Artifact-membership abstraction. |
| R08-D2 | Revocation and replacement are \(T_{F,\varnothing}\) and \(T_{F,N}\). | Defined | Candidate additions filtered against old and current tombstones. |
| R08-L1 | The blocked set is monotone. | Proved | By construction. |
| R08-L2 | Consistent states remain consistent. | Proved | \(A\cap B=\varnothing\) is preserved. |
| R08-L3 | Each fixed operation is idempotent. | Proved | Replaying the same request reaches a fixed point. |
| R08-T1 | Two-operation composition has an exact union normal form. | Proved | \(T_{F_2,N_2}\circ T_{F_1,N_1}=T_{F_1\cup F_2,N_1\cup N_2}\). |
| R08-C1 | Artifact-membership operations commute. | Proved | Under immutable ID/tombstone semantics. |
| R08-T2 | Finite sequences reduce to aggregate union requests. | Paper proof; Lean target included | Implies permutation invariance for batches with equal aggregate requests. |
| R08-T3 | System-level no-resurrection under provenance closure. | Conditional theorem/specification | Requires complete lineage, closure before activation, versioned IDs, complete state boundary, and correct replacement treatment. |
| R08-C2 | Competing writes to the same logical slot commute. | Refuted | Last-writer-wins assignment counterexample. |
| R08-C3 | Identifier tombstones alone block contaminated fresh descendants. | Refuted | Provenance-gap counterexample. |
| R08-N1 | Novel general revocation/replacement confluence theorem. | Not claimed | CRDT/tombstone-set and convergence results are established prior art. |

The proofs do not establish efficient update cost, production provenance completeness, semantic independence of replacements, or arbitrary registry confluence.
