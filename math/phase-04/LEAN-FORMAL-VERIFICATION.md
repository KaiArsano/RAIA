# Phase 04 — Lean 4 formal-verification scope

**Toolchain:** Lean 4 v4.36.0  
**Mathlib:** v4.36.0  
**Scope:** isolated Phase 04 modules only.

## Modules

- RAIA.Phase04
- RAIA.Phase04Superpopulation
- RAIA.Phase04.Assurance (Phase04Assurance.lean)
- RAIA.Phase04.KernelBridge (Phase04KernelBridge.lean)

## Machine-checked statements

The core module formalizes the finite two-SCM observational-equivalence construction, its different intervention effects, algebraic HT identity, posterior-odds invariance, covered-set decisions, moment-region invariance, and outer-interval inclusion conditional on confidence-set coverage.

The superpopulation supplement formalizes bounded and conditional-kernel Hoeffding MGF lemmas; fixed-context HT-residual centering and support-width bounds; the unit-effect proxy; conditional MGF composition without assuming independence of components; the corrected proxy identity; generic finite-look filtration concentration; mean-radius inversion; countable union coverage; and the telescoping alpha allocation. The sequential theorem takes the filtration, adaptedness, and initial/conditional MGF premises explicitly.

The assurance module proves interval decision soundness, family-wise false-acceptance control from pre-allocated marginal error bounds, robust interval expansion under a separately calibrated estimand discrepancy, unique-root accounting for derivative artifacts, and an individual-counterfactual non-identifiability example.

The kernel bridge derives a one-step joint MGF from a unit-sampling kernel and a context-dependent assignment kernel. It does not assume the combined increment is sub-Gaussian; it derives the result from conditional bounded-support, centering, measurability, integrability, and width assumptions.

## Explicit non-claims

The present Lean package does not prove:
- the general observational adjustment/g-formula theorem;
- finite-alphabet method-of-types coverage or arbitrary-space bounded-moment coverage;
- scientific validity of exchangeability, positivity, graph correctness, no-interference, calibration, or evidence-unit independence;
- a general cluster-robust causal estimator;
- the infinite sequential process-to-filtration construction from primitive fresh-IID/context-adaptive sampling assumptions;
- unrestricted causal discovery from observational experience;
- individual episode counterfactual identification.

These are paper-level arguments, explicit scientific assumptions, or open obligations, not Lean results.
