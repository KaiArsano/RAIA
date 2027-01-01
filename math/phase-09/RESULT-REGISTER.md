# Phase 09 — Result Register

| ID | Result | Status | Scope |
|---|---|---|---|
| R09-D1 | Five state-transition obligations for storage, lineage, unlearning, retention, and verifier reliability. | Defined | Declared initial/post-state pair and state boundary. |
| R09-D2 | V(S,S',Q) accepts iff all five state-indexed evidence checks pass for the supplied specification Q. | Proved in Lean | Verifier definition; evidence semantics remain explicit. |
| R09-T1 | Acceptance implies all five semantic requirements under the five evidence-to-fact implications. | Proved in Lean | Conditional soundness. |
| R09-T2 | All five semantic requirements imply acceptance under the five fact-to-evidence implications. | Proved in Lean | Conditional completeness relative to the declared evidence schema. |
| R09-D3 | Statistical audit outcome carries five semantic truth values and five component evidence decisions. | Defined | Sample-/randomness-dependent model over an outcome space. |
| R09-T3 | False-positive acceptance of an invalid system implies at least one component decision error. | Proved in Lean | Set inclusion for the conjunction accept rule, with audit acceptance as the positive decision. |
| R09-T4 | False-negative rejection of a valid system implies at least one component decision error. | Proved in Lean | Set inclusion for the conjunction accept rule, with audit acceptance as the positive decision. |
| R09-T5 | Both FP and FN probabilities are bounded by the sum of the five justified component-error bounds. | Proved in Lean | Assumes event monotonicity, finite-union subadditivity, and supplied component bounds; no independence assumption. |
| R09-T6 | If two states share the complete finite behavioral transcript but disagree on an internal forgetting predicate, no deterministic transcript-only decision rule is both sound and complete on both. | Proved in Lean | Identifiability impossibility; additional trusted evidence changes the observation model. |
| R09-C1 | Behavioral parity alone proves internal state erasure. | Refuted | Equal finite transcripts need not identify hidden state. |
| R09-C2 | A finite benchmark yields distribution-free FP/FN guarantees without a sampling model. | Not established | Component error bounds require a justified test and confidence procedure. |
| R09-N1 | A novel universal audit theorem. | Not claimed | Algorithm-level proof, verification taxonomies, statistical testing, and release certificates have substantial prior art. |

The Lean project proves the abstract verifier logic and the conditional FP/FN composition theorem. It does not authenticate deployed evidence, derive per-component error bounds, or validate a deployed verifier.
