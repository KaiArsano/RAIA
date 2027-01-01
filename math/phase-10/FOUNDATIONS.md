# Phase 10 — Mathematical Foundations

## 1. System-size and affected-region variables

Let n >= 1 be a workload-size proxy for rebuilding the complete system. Let m be the number of affected persistent components in the dependency closure, with 0 <= m <= n. Let e count affected dependency edges that must be traversed, q the affected checkpoints, w the retained-state volume that must be examined or carried, r the number of simultaneous revocation requests in the batch, and g a normalized assurance-strength parameter (for example, a discrete verification-precision tier).

The model is deliberately multi-dimensional. A small forget set does not imply small m: one datum may influence a large fraction of a model or its descendants. Nor does small m imply small e, q, w, r, or g without additional assumptions.

## 2. Additive selective-maintenance cost

Let all rates be nonnegative cost units:

- a_v: indexed component-discovery cost per affected component;
- a_e: edge-traversal cost per affected provenance edge;
- u: unlearning/update cost per affected component;
- c_q: cost per affected checkpoint;
- c_w: cost per retained-state unit;
- c_r: cost per simultaneous request;
- c_g: assurance-strength overhead per affected component and assurance unit;
- v: verification cost per affected component.

Define
C_discovery = a_v*m + a_e*e,
C_unlearning = u*m + c_q*q + c_w*w + c_r*r + c_g*g*m,
C_verification = v*m.

Then
C_selective = C_discovery + C_unlearning + C_verification
= (a_v+u+v)*m + a_e*e + c_q*q + c_w*w + c_r*r + c_g*g*m.

The full-retraining reference is C_full = c_full*n. Rates are model parameters, not measured constants; a valid comparison must include the same accounting boundary and hardware/work-unit convention on both sides.

## 3. Locality-conditioned upper bound

Assume an indexed provenance service returns the affected closure and, for the workload under consideration, there are constants d, k, s, t, and G such that
e <= d*m,
q <= k*m,
w <= s*m,
r <= t*m,
g <= G.

These are workload assumptions, not identities. In particular, the edge bound is a bounded-affected-degree condition; the retained-state bound excludes unbounded shared-state reads; and the request bound constrains batch concurrency.

Define
K = a_v + a_e*d + u + c_q*k + c_w*s + c_r*t + c_g*G + v.

Substituting each bound into the cost expression gives
C_selective <= K*m.

**Locality-efficiency theorem.** If additionally m <= rho*n and K*rho < c_full, then
C_selective <= K*m <= K*rho*n < c_full*n = C_full.
Thus selective maintenance is strictly cheaper within this cost model.

The result does not say that an implementation automatically has such an index or such constants. It identifies the premises that must be demonstrated.

## 4. Lower bounds and impossibility of an advantage

### 4.1 Dense affected closure
By definition of the update contract, every affected component must be processed at least once. The model therefore has the lower bound
C_selective >= u*m.

If m=n and u >= c_full, then
C_selective >= u*n >= c_full*n = C_full.
No strict cost advantage is possible in this regime. This is the precise version of the warning that one deletion can have system-wide influence.

### 4.2 Discovery without a suitable index
If provenance discovery scans every component, let a_scan be its cost per scanned component. Then
C_discovery >= a_scan*n.

If a_scan >= c_full, discovery alone costs at least as much as full retraining. A selective update cannot improve the total cost in that regime, even if the eventual affected closure is small. An implementation that claims a locality benefit must account for the index that avoids the global scan.

### 4.3 Shared state, checkpoints, and assurance strength
A shared retained-memory object or checkpoint can make w or q scale with n even when m is small. Similarly, stronger assurance requirements can increase g or the per-check rate; a large simultaneous request batch can make r large. The linear-locality theorem fails when these quantities do not admit the stated proportional bounds.

## 5. Memory and amortized index cost

An index has storage cost. A simple accounting model is
M_index = s_v*n + s_e*|E| + s_q*Q,
where |E| is the number of indexed dependency edges and Q is the total checkpoint-index volume. There can also be index construction/maintenance work I_build and I_update.

Across B maintenance operations, the amortized index overhead per operation is
C_index,amortized = I_build/B + I_update/B
under a convention that allocates both costs evenly across the batch. The economically relevant comparison is therefore
C_selective,amortized = C_selective + C_index,amortized
against the correspondingly amortized full-retraining baseline. A locality result that omits index storage or refresh work is incomplete.

## 6. Optimization formulation

For a finite set X of permissible index/checkpoint/verification configurations, let x in X determine the cost C(x), index memory M(x), and a justified upper bound delta(x) on audit error. A deployment-specific design problem is
minimize C(x)
subject to M(x) <= M_max,
delta(x) <= delta_max,
and complete in-scope provenance coverage.

This is a constrained optimization specification, not a universal solution. Feasibility depends on the system's index semantics, memory budget, statistical certificate, and requested assurance level. If the feasible set is empty, no optimization algorithm can satisfy all constraints; one of the constraints or guarantees must change.

## 7. Scope and limitations

- The bounds are cost-model results, not benchmark measurements.
- The index is assumed to return the affected closure at the declared traversal cost; a global scan invalidates the sublinear discovery premise.
- Shared state and cross-component influence can make m, e, q, or w proportional to n.
- An exact or stronger statistical guarantee may increase verification work; g and its rates must be justified rather than ignored.
- Index storage, index construction, refresh, and amortization are separate costs.
- The analysis does not claim that the current RAIA architecture has implemented any such index or selective-update algorithm.
