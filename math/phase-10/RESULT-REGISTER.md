# Phase 10 — Result Register

| ID | Result | Status | Scope |
|---|---|---|---|
| R10-D1 | Additive selective-operation cost decomposition into discovery, unlearning, and verification. | Defined | Declared nonnegative integer cost rates and accounting boundary. |
| R10-D2 | Variables n, m, e, q, w, r, and g describe system size, affected closure, traversed edges, checkpoints, retained-state volume, requests, and assurance strength. | Defined | Workload/model variables. |
| R10-D3 | A no-op/non-local request allowance r0 and one root-lookup charge per request are included. | Defined | Avoids assuming r=0 when m=0; root lookup is charged for every request. |
| R10-T1 | If e<=d*m, q<=k*m, w<=s*m, r<=t*m+r0, and g<=G, then C_selective<=K*m+c_r*r0. | Proved in Lean | Affine locality bound with an explicit fixed-request allowance. |
| R10-T2 | Adding root lookup c_root*r gives C_operation<=K'*m+H, where K'=K+c_root*t and H=(c_r+c_root)*r0. | Proved in Lean | Per-operation bound includes no-op requests and initial closure-root lookup. |
| R10-D4 | Batch selective lifecycle cost charges B operations plus index construction and cumulative refresh. | Defined | Index costs are explicit over the same amortization horizon B. |
| R10-T3 | If m<=rho*n and B*(K'*rho*n+H)+I_build+I_refresh < B*c_full*n, then total selective lifecycle work is below B full-retraining operations. | Proved in Lean | Like-for-like finite-horizon comparison; sufficient condition includes index lifecycle overhead. |
| R10-L1 | C_selective>=u*m. | Proved in Lean | Accounting lower bound within the declared additive cost function. |
| R10-L2 | If m=n and u>=c_full, the model's selective cost is no smaller than the full-retraining reference. | Proved in Lean | Dense-closure accounting regime; not algorithm-independent. |
| R10-L3 | A global scan contributes at least a_scan*n discovery work. | Proved in Lean | Declared full-scan accounting model. |
| R10-L4 | If a_scan>=c_full, the global-scan model is no cheaper than the full-retraining reference. | Proved in Lean | Accounting regime; other discovery algorithms are outside scope. |
| R10-D5 | Index memory is represented separately from execution work. | Defined | Resource constraint; no ungrounded conversion of memory into time. |
| R10-D6 | Constrained configuration optimization under memory, audit-risk, and coverage constraints. | Specified | Deployment-specific feasible-set problem; no universal optimizer claimed. |
| R10-N1 | Novel general complexity separation or unlearning algorithm. | Not claimed | Prior upper/lower complexity, sharding, and graph-unlearning literature exists. |

The results are conditional statements inside the declared cost model. They do not establish that deployed RAIA has an index with complete coverage, the stated locality, correct root lookup, realistic rates, or measured speedup.
