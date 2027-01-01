# Phase 09 — Status and Acceptance Record

**Status: conventional false-positive/false-negative labels corrected; rerun of the affected Lean, Python, SageMath, and Paper D checks is pending. Independent mathematical review and sequential programme acceptance remain outstanding.**

- [x] Five separate state-transition obligations are defined in the specification.
- [x] V(S,S',Q) is explicitly defined over the initial state, post-request state, and exact requirement specification.
- [x] Conditional soundness and completeness are linked to state-indexed evidence predicates.
- [x] The statistical model defines the five truth predicates, five evidence decisions, and the final conjunction-based accept rule.
- [x] False-positive and false-negative events are each proved to be subsets of the union of component-error events.
- [x] Both global FP and FN probability bounds are proved from the five supplied component-error bounds and finite-union subadditivity.
- [x] The black-box observation-collision impossibility theorem is retained.
- [x] Python and SageMath finite fixtures cover the event-inclusion truth table as well as rational union bounds.
- [x] The SageMath workflow invokes Sage in Python mode to avoid source-tree preparse writes on a read-only mount.
- [x] Literature metadata and Paper D's verifier/error-model description have been corrected.
- [x] Revised Python exact-rational and SageMath QQ fixtures passed in run 53144756954.
- [ ] Revised Lean 4 build is running in run 53144756954.
- [x] Corrected Paper D compiled and its PDF artifact passed validation in run 53144819974.
- [ ] Independent mathematical review.
- [ ] Phase 07/08 merged and accepted; Phase 04–06 upstream programme dependencies resolved.

The component-error probabilities are assumptions, not outputs of these theorems. Their values still require a justified test model, sampling design, confidence procedure, or external certificate. The results do not validate deployed evidence authenticity, complete state-boundary coverage, or production correctness.
