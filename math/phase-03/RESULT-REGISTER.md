# Phase 03 — Result Register

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D03-01 | Finite-horizon episode and observable-history types | Defined | Explicit action/observation/outcome indexing |
| D03-02 | Finite MDP/POMDP and belief-state notation | Defined | Sufficiency conditional on model and criterion |
| D03-03 | Episodic, causal, procedural, metacognitive type separation | Defined | No causal/skill inference from co-occurrence |
| D03-04 | Query-relative conditional-law sufficiency | Defined | Depends on declared future-query family |
| D03-05 | Predictive-equivalence quotient | Defined | May be as large as the history space |
| D03-06 | Provenance sidecar representation | Defined | Retains registered lineage only |
| P03-01 | Predictive quotient is exactly sufficient and coarsest among exact deterministic representations | Proved on paper; structural Lean companion | Standard result; not novel |
| P03-02 | TV error epsilon implies bounded-utility error at most (M-m)epsilon | Proved on paper; exact finite Python/Sage checks | Common outcome space and bounded utility required |
| P03-03 | Predictive signature plus exact lineage sidecar preserves query laws and registered source set | Proved on paper | Does not certify provenance completeness |
| C03-1 | Provenance-carrying, query-relative predictive quotient with approximate decision guarantee | Candidate; novelty unestablished | Requires deeper comparison and possibly a new lower-bound/complexity result |

## Counterexamples and limits

- Equal immediate expected reward does not imply equal future decision laws; the finite fixture separates histories a reward-only statistic would merge.
- A query class can distinguish every pair of histories; no nontrivial exact compression then exists.
- A provenance sidecar can be larger than the predictive representation; predictive compression is not automatically total storage compression.
- Registered lineage is not proof of complete or correct real-world provenance.
- A POMDP belief is not sufficient for arbitrary omitted model uncertainty or unmodeled future queries.

## Acceptance disposition

Mathematical-foundation scope is ready for review once CI passes. Novelty remains open. Production implementation and empirical compression are explicitly out of scope.
