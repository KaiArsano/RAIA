# Phase 10 — Mathematical Foundations

## 1. System-size and affected-region variables

Let n >= 1 be a workload-size proxy for rebuilding the complete system. Let m be the number of affected persistent components in the dependency closure, with 0 <= m <= n. Let e count affected dependency edges that must be traversed, q the affected checkpoints, w the retained-state volume that must be examined or carried, r the number of requests in the maintenance operation, and g a normalized assurance-strength parameter.

The model is deliberately multi-dimensional. A small forget set does not imply small m: one datum may influence a large fraction of a model or its descendants. Nor does small m imply small e, q, w, r, or g without additional assumptions.

## 2. Additive selective-maintenance cost

Let all rates be nonnegative cost units:

- a_v: indexed component-discovery cost per affected component;
- a_e: edge-traversal cost per affected provenance edge;
- u: unlearning/update cost per affected component;
- c_q: cost per affected checkpoint;
- c_w: cost per retained-state unit;
- c_r: processing cost per request;
- c_g: assurance-strength overhead per affected component and assurance unit;
- v: verification cost per affected component;
- c_root: initial lookup cost per request to locate the root of the affected provenance closure.

Before the root lookup term, define:

C_discovery = a_v*m + a_e*e,
C_unlearning = u*m + c_q*q + c_w*w + c_r*r + c_g*g*m,
C_verification = v*m.

Then:

C_selective = (a_v+u+v)*m + a_e*e + c_q*q + c_w*w + c_r*r + c_g*g*m.

The complete one-operation selective cost is:

C_operation = C_selective + c_root*r.

The full-retraining reference is C_full = c_full*n. Both must use the same accounting boundary and cost units.

## 3. Locality-conditioned affine upper bound

Assume an indexed provenance service returns the affected closure and, for the workload under consideration, there are constants d, k, s, t, and G such that:

e <= d*m,
q <= k*m,
w <= s*m,
r <= t*m + r0,
g <= G.

Here r0 is an explicit allowance for requests that do not create an affected component or that otherwise incur request work outside the proportional closure term. This matters when m=0: the model no longer silently forces r=0.

Define:

K = a_v + a_e*d + u + c_q*k + c_w*s + c_r*t + c_g*G + v.

The locality theorem gives the affine bound:

C_selective <= K*m + c_r*r0.

Adding one initial closure-root lookup per request gives:

C_operation <= (K + c_root*t)*m + (c_r+c_root)*r0.

Write K' = K + c_root*t and H = (c_r+c_root)*r0. Then:

C_operation <= K'*m + H.

These are workload assumptions, not identities. In particular, the edge bound is a bounded-affected-degree condition; the retained-state bound excludes unbounded shared-state reads; the request bound constrains the non-local request allowance; and the assurance bound constrains verification strength.

## 4. Lifecycle-amortized efficiency theorem

An indexed service incurs persistent index memory and lifecycle work. Let:

- M_index = s_v*n + s_e*|E| + s_q*Q be a storage model, where |E| is the indexed dependency-edge count and Q is total checkpoint-index volume;
- I_build be the index construction work charged over the amortization horizon;
- I_refresh be the cumulative index refresh/maintenance work charged over the same horizon;
- B >= 1 be the number of comparable maintenance operations in that horizon.

The total selective lifecycle work over B operations is:

C_selective,B = B*C_operation + I_build + I_refresh.

The like-for-like full-retraining reference is:

C_full,B = B*c_full*n.

If m <= rho*n and the affine operation bound holds, then:

C_selective,B
<= B*(K'*rho*n + H) + I_build + I_refresh.

Therefore a sufficient, explicit lifecycle-efficiency condition is:

B*(K'*rho*n + H) + I_build + I_refresh < B*c_full*n.

Equivalently, when stated as an average per operation:

K'*rho*n + H + (I_build+I_refresh)/B < c_full*n.

The Lean theorem proves the generic batch inequality from a per-operation affine bound, the locality bound, and this lifecycle condition. The preceding locality and root-lookup lemmas derive that per-operation affine bound from the component assumptions. Unlike the earlier per-operation comparison, this theorem charges index construction and refresh and compares the same B maintenance operations on each side.

The theorem does not assert that any deployed RAIA index exists, that its coverage is complete, or that the assumed rates are realistic. Those are implementation and measurement obligations.

## 5. Lower bounds and regimes without an advantage

### 5.1 Dense affected closure

The declared additive cost function contains unlearning work u*m as one nonnegative summand, so C_selective >= u*m by construction. If m=n and u >= c_full, the model gives C_selective >= C_full.

This is an accounting lower bound inside the declared cost model. It is not an inherent lower bound for every possible selective-unlearning algorithm or a statement about all implementations.

### 5.2 Discovery without a suitable index

If provenance discovery scans every component, let a_scan be its cost per scanned component. Then C_discovery >= a_scan*n. If a_scan >= c_full, the scan component alone reaches or exceeds the reference full-retraining cost. This is likewise a lower bound within the stated additive accounting model. A different discovery algorithm or cost model is not covered.

### 5.3 Shared state, checkpoints, and assurance strength

A shared retained-memory object or checkpoint can make w or q scale with n even when m is small. Stronger assurance requirements can increase g or the per-check rate. A large request batch can increase r, including the fixed r0 component. The affine locality theorem loses force when these variables do not satisfy their declared bounds.

## 6. Optimization formulation

For a finite set X of permissible index/checkpoint/verification configurations, let x in X determine lifecycle work C_B(x), index memory M(x), and a justified upper bound delta(x) on audit error. A deployment-specific design problem is:

minimize C_B(x)
subject to M(x) <= M_max,
delta(x) <= delta_max,
and complete in-scope provenance coverage.

This is a constrained optimization specification, not a universal solution. Feasibility depends on index semantics, memory budget, statistical certificate, amortization horizon, and requested assurance level. If the feasible set is empty, no optimizer can satisfy all constraints.

## 7. Scope and limitations

- The bounds are cost-model results, not benchmark measurements.
- The index is assumed to return the affected closure at the declared traversal cost; a global scan invalidates the sublinear discovery premise.
- Root lookup is charged per request, including no-op requests.
- Index construction and cumulative refresh costs are charged explicitly over B operations in the lifecycle comparison.
- Index memory is a separate resource constraint and is not converted into time without a stated price/cost model.
- The dense-closure and global-scan lower bounds are consequences of the declared additive model, not algorithm-independent results.
- Shared state and cross-component influence can make m, e, q, or w proportional to n.
- The analysis does not claim that the current RAIA architecture has implemented any such index or selective-update algorithm.
