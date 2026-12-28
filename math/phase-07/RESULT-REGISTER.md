# Phase 07 — Result Register

| ID | Result | Status | Scope |
|---|---|---|---|
| U07-D1 | Exact unlearning is equality in law with retained-index retraining. | Defined | Fixed algorithm, randomization, order convention and full-state boundary. |
| U07-D2 | Approximate unlearning uses event-supremum TV bounded by epsilon. | Defined | Common measurable space. |
| U07-L1 | Exact implies approximate at epsilon zero. | Proved | Equality of laws. |
| U07-L2 | Measurable projection does not increase TV. | Proved | General measurable spaces. |
| U07-L3 | Bounded scores in [0,1] have expectation error at most TV. | Proved | Clean-reference utility is a separate premise. |
| U07-L4 | Uniform conditional component bounds compose additively in TV. | Proved | Finite sequential kernels; complete-history bounds; no independence required. |
| U07-T1 | Dependency-aware heterogeneous-state bound. | Conditional theorem | Requires sound/complete lineage, treatment coverage, valid component certificates and complete state boundary. |
| U07-C1 | Equal visible output implies equal persistent state. | Refuted | Hidden-state counterexample in FOUNDATIONS.md. |
| U07-C2 | Equal component marginals imply equal joint state. | Refuted | Dependence may differ. |
| U07-N1 | Novel theorem / priority over prior art. | Not claimed | Relevant prior art is substantial. |

The proofs do not establish that a deployed system satisfies provenance or component-certificate premises. Lean and SageMath checks are CI-gated; independent review remains pending.
