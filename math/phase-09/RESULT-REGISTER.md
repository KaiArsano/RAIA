# Phase 09 — Result Register

| ID | Result | Status | Scope |
|---|---|---|---|
| R09-D1 | Five-obligation specification for storage, lineage, unlearning, retention, and verifier reliability. | Defined | Declared state boundary and specification only. |
| R09-D2 | Boolean acceptance is the conjunction of all five evidence checks. | Defined | Logical aggregation contract. |
| R09-T1 | If every passing evidence check soundly implies its underlying requirement, acceptance implies all five requirements. | Proved in Lean | Conditional on the five evidence-to-fact implications. |
| R09-T2 | If every requirement generates a passing evidence check, all five requirements imply acceptance. | Proved in Lean | Conditional completeness relative to the evidence schema. |
| R09-T3 | For a finite list of audit error events under a subadditive risk functional, aggregate error is at most the sum of individual event risks. | Proved in Lean | No independence assumption; does not manufacture component error estimates. |
| R09-T4 | If two states share the complete finite behavioral transcript but differ on an internal forgetting predicate, no deterministic transcript-only decision rule is both sound and complete on both. | Proved in Lean | Identifiability impossibility; stronger evidence can change the observation model. |
| R09-C1 | Behavioral parity alone proves internal state erasure. | Refuted | Equal finite transcripts need not identify hidden state. |
| R09-C2 | A finite benchmark yields a distribution-free audit error guarantee without a sampling model. | Not established | Requires a justified sampling and confidence argument. |
| R09-N1 | A novel universal audit theorem. | Not claimed | Algorithm-level proof, behavioral/parametric verification, statistical testing, and release certificates have substantial prior art. |

The Lean project proves the abstract logical statements and finite risk aggregation under the stated interface. It does not validate any concrete evidence source or deployed verifier.
