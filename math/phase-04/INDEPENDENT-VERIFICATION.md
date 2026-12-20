# Phase 04 — Independent verification record

**Review basis:** the independent technical audit dated 18 December 2026 and the exact Phase 04 source in this pull request.

## Scope

This record distinguishes mathematical proof review, Lean-checked statements, finite fixtures, CI evidence, and open obligations. It does not claim independent external peer-review approval or publication acceptance.

## Mathematical checks

The Phase 04 foundations state the assumptions needed by each result:
- the g-formula requires consistency, conditional exchangeability, positivity on target support, and integrability;
- observationally equivalent SCMs can have different intervention effects;
- Horvitz–Thompson identities require known assignment probabilities and the declared randomized design;
- the corrected superpopulation score decomposes into an assignment residual and a fresh unit-effect fluctuation, whose conditional MGF proxies add through the tower property;
- the one-step Lean kernel composition must preserve the exact unit sampled by the unit kernel when evaluating the assignment residual; the corrected bridge retains that value with an identity kernel and proves the first output coordinate equals the assignment input almost surely;
- finite/countable test-family coverage requires pre-registration and explicit alpha allocation;
- robust interval margins must correspond to the exact discrepancy links in the triangle inequality;
- population-average effects do not identify the counterfactual effect of an individual episode.

## Formal-verification boundary

The core Phase04 module proves the finite SCM non-identifiability construction, HT algebra, posterior-odds invariance, decision contracts, and moment-region/outer-interval logic.

The superpopulation module proves Hoeffding MGF helpers, fixed-context HT-residual bounds, unit-effect proxy bounds, conditional-MGF composition, the corrected proxy identity, generic finite-look filtration concentration, radius inversion, countable error spending, and an anytime mean-confidence-sequence theorem under explicit filtration/MGF hypotheses.

The assurance module adds family-wise false-acceptance logic, calibrated estimand interval expansion, unique source-root counting, and a formal counterexample separating population and episode-level effects.

The kernel bridge derives a one-step joint MGF from a unit-sampling kernel and an assignment-only kernel evaluated at the same sampled unit. A product with the identity kernel retains the original unit as an output coordinate, and a separate almost-sure theorem records that identity. Its integrability, measurability, centering, bounded-support, and width requirements are explicit premises. The assurance root-set theorem proves deduplication by a declared root only; distinct root identifiers do not establish statistical independence. The bridge is not yet a full sequential process-to-filtration construction.

## Evidence-unit and calibration review

The evidence protocol specifies source-unit and cluster identities, forbids counting derived artifacts as new observations, requires independent or correctly modelled validation samples, separates all approximation margins, and prescribes abstention when identifying, dependence, or calibration assumptions are not justified.

No arbitrary cluster-robust inference, graph-correctness guarantee, hidden-confounding discovery, or individual counterfactual explanation is claimed.

## CI evidence

Earlier CI attempts caught Lean proof obligations in the new identity-kernel helper; those attempts are not treated as passes. The current exact-head Phase 04 verification and standalone paper build are pending, and results will be recorded only after they complete on the same final head. The legacy Phase 00–03 Lean regression is deliberately excluded and is not counted as passed.
