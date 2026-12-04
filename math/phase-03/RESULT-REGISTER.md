# Phase 03 — Result Register

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D03-01 | Finite-horizon episode and observable-history types | Defined | Explicit action/observation/outcome indexing |
| D03-02 | Finite MDP/POMDP and belief-state notation | Defined | Sufficiency conditional on model and criterion |
| D03-03 | Episodic, causal, procedural, metacognitive type separation | Defined | No causal/skill inference from co-occurrence |
| D03-04 | Query-relative conditional-law sufficiency | Defined | Depends on declared future-query family |
| D03-05 | Predictive-equivalence quotient | Defined | May be as large as the history space |
| D03-06 | Provenance sidecar representation | Defined | Retains registered lineage only |
| D03-07 | Versioned persistent experience record and lossless codec contract | Defined | Round-trip property applies to declared record fields |
| D03-08 | Exact/approximate transformation preservation contracts | Defined | Query semantics must remain fixed or be explicitly translated |
| P03-01 | Predictive quotient is exactly sufficient and coarsest among exact deterministic representations | Proved on paper; constructed quotient and universal refinement result checked in Lean | Standard result; not novel |
| P03-02 | TV error epsilon implies bounded-utility error at most (M-m)epsilon | Proved on paper; exact finite Python/Sage checks | Common outcome space and bounded utility required |
| P03-03 | Predictive signature plus exact lineage sidecar preserves query laws and registered source set | Proved on paper and structurally formalized in Lean | Does not certify provenance completeness |
| P03-04 | Composing approximate transformations adds TV error bounds, capped at 1, while exact lineage preservation composes | Proved on paper; finite TV triangle checks in Python/Sage | Same query semantics and common outcome spaces required |
| P03-05 | Exact persistence codec restores every declared field | Defined as a round-trip contract; generic Lean theorem and finite Python/Sage fixture | Does not establish a concrete storage implementation |
| C03-1 | Provenance-carrying, query-relative predictive quotient with approximate decision guarantee | Candidate; novelty unestablished | Requires deeper comparison and possibly a new lower-bound/complexity result |

## Counterexamples and limits

- Equal immediate expected reward does not imply equal future decision laws; the finite fixture separates histories a reward-only statistic would merge.
- A query class can distinguish every pair of histories; no nontrivial exact compression then exists.
- A provenance sidecar can be larger than the predictive representation; predictive compression is not automatically total storage compression.
- Registered lineage is not proof of complete or correct real-world provenance.
- A POMDP belief is not sufficient for arbitrary omitted model uncertainty or unmodeled future queries.
- A change in model, environment, or query-class version can invalidate an earlier sufficiency certificate unless compatibility is separately established.
- Repeated approximate transformations can accumulate decision-law error; the stated additive bound is conditional on fixed query semantics.

## Acceptance disposition

The mathematical-foundation deliverable is complete for the roadmap's Phase 03 scope once the final Python, Lean 4, SageMath, and figure CI checks pass. Novelty remains open and is not a condition for claiming the already-proved standard results. Production implementation and empirical compression remain out of scope.
