# Phase 10 — Result Register

| ID | Result | Status | Scope |
|---|---|---|---|
| R10-D1 | Additive cost decomposition into discovery, unlearning, and verification. | Defined | Declared unit-cost model. |
| R10-D2 | Variables n, m, e, q, w, r, and g account for system size, affected closure, traversed edges, checkpoints, retained-state volume, concurrent requests, and assurance strength. | Defined | All are workload/model variables. |
| R10-T1 | If e<=d*m, q<=k*m, w<=s*m, r<=t*m, and g<=G, then C_selective<=K*m for the explicit coefficient K. | Proved in Lean | Conditional on the locality and workload bounds. |
| R10-T2 | If m<=rho*n and K*rho<c_full, then C_selective<C_full. | Proved in Lean | Strict locality-efficiency condition. |
| R10-L1 | C_selective>=u*m. | Proved in Lean | Every affected component incurs its declared unlearning/update work. |
| R10-L2 | If m=n and u>=c_full, then C_selective>=C_full. | Proved in Lean | Dense-closure no-advantage regime. |
| R10-L3 | If discovery performs a global scan with rate a_scan, then discovery cost is at least a_scan*n. | Proved in Lean | Global-scan accounting lower bound. |
| R10-L4 | If a_scan>=c_full, the global scan alone costs at least the full-retraining reference. | Proved in Lean | No local-discovery advantage without a suitable index. |
| R10-D3 | Index storage and amortized index construction/refresh costs. | Defined | Explicitly outside the selective-operation bound unless included in the cost comparison. |
| R10-D4 | Constrained configuration optimization under memory, audit-risk, and coverage constraints. | Specified | Deployment-specific feasible-set problem; no universal optimizer claimed. |
| R10-N1 | Novel general complexity separation or unlearning algorithm. | Not claimed | Significant prior upper/lower bound, sharding, and graph-unlearning literature exists. |

The theorems establish cost bounds only inside the stated model. They do not establish that a deployed RAIA system satisfies the locality, rate, memory, coverage, or assurance assumptions.
