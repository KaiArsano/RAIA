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
| P03-01 | Predictive quotient is exactly sufficient and coarsest among exact deterministic representations | Proved on paper; constructed quotient and universal refinement result checked in Lean | Established predictive-state/causal-state structure; not novel |
| P03-02 | TV error epsilon implies bounded-utility error at most (M-m)epsilon | Proved on paper; exact finite Python/Sage checks | Standard total-variation expectation bound |
| P03-03 | Predictive profile plus exact lineage sidecar preserves query laws and registered source set | Proved on paper and structurally formalized in Lean | Direct product-coordinate property; does not certify provenance completeness |
| P03-04 | Composing approximate transformations adds TV error bounds, capped at 1, while exact lineage preservation composes | Proved on paper; finite TV triangle checks in Python/Sage | Standard triangle inequality and equality transitivity |
| P03-05 | Exact persistence codec restores every declared field | Defined as a round-trip contract; generic Lean theorem and finite Python/Sage fixture | Does not establish a concrete storage implementation |
| P03-06 | Finite POMDP Bayesian filter using the joint observation/outcome likelihood | Formally proved in Lean 4; outcome-sensitive exact two-state regression in Python and SageMath | Finite state/action/observation/outcome types; normalized kernels; positive evidence probability; posterior is normalized and has the Bayes ratio form |
| P03-07 | Measure-theoretic bounded-utility total-variation inequality | Formally proved in Lean 4 | Arbitrary measurable space; probability measures; measurable utility bounded in [m,M]; Mathlib full variation and half-normalized probability TV conventions are explicit |
| P03-08 | Approximate-transformation composition with exact lineage preservation | Formally proved in Lean 4 | Full-variation errors add; for probability measures, normalized TV is capped at 1; registered lineage is unchanged at each step |
| P03-09 | Conditional rate-distortion identity with lossless lineage | Formally proved in Lean 4 for finite test channels | Source is the reduced summary pair (S,L); decoder output carries L exactly; nonempty and bounded-below feasible rate set; not an operational prefix-code theorem |
| P03-10 | Sequential information chain-rule identity for cumulative lineage | Formally proved in Lean 4 for finite random variables | Current lineage variable is the full cumulative lineage state; exact information identity only, not causal coding achievability |
| C03-1 | Provenance-carrying, query-relative predictive quotient with approximate decision guarantee | Withdrawn as a novelty claim in its current form | Valid synthesis/specification; stated properties combine known predictive minimality, standard TV control, and a direct lineage product |
| RQ03-1-A | Minimal exact state preserving the full future-query profile and exact current lineage | Proved in research note and formalized in Lean | Direct extension/product of predictive sufficiency; no novelty claimed |
| RQ03-1-B | One-shot rate identity with lossless lineage and lossy predictive profile | Proved in research note; finite examples checked in Python/SageMath | Conditional rate-distortion identity; standard reduction, not novel |
| RQ03-1-C | Causal lineage-innovation chain-rule identity for cumulative lineage | Proved in research note | Chain-rule decomposition of a nonanticipative information functional; not an operational achievability theorem |
| RQ03-1-D | Update-closed marked continuation quotient preserving every future query law and future lineage output; quotient has a well-defined next-input update | Proved and formalized in Lean | Myhill–Nerode-style behavioral minimization; directly covered in its deterministic core by Selvitella (2026-12-03); not claimed novel |
| RQ03-1 | Full operational characterization for arbitrary recurrent encoders, switching queries, and exact evolving provenance | Open | No coupled converse/achievability theorem or novelty claim established |

| RQ03-2 | Second focused audit of the operational coupling and Phase 03 acceptance criteria | Completed; no novelty established | Refutes a query-cardinality-only switching surcharge; leaves the constrained operational converse/achievability problem open; see RQ03-2-NOVELTY-AUDIT.md |

## Counterexamples and limits

- Equal immediate expected reward does not imply equal future decision laws; the finite fixture separates histories a reward-only statistic would merge.
- A query class can distinguish every pair of histories; no nontrivial exact compression then exists.
- A provenance sidecar can be larger than the predictive representation; predictive compression is not automatically total storage compression.
- Registered lineage is not proof of complete or correct real-world provenance.
- A POMDP belief is not sufficient for arbitrary omitted model uncertainty or unmodeled future queries.
- A change in model, environment, or query-class version can invalidate an earlier sufficiency certificate unless compatibility is separately established.
- Repeated approximate transformations can accumulate decision-law error; the additive bound is conditional on fixed query semantics.
- Conditional independence of lineage and future outcomes given the predictive state does not imply independence between lineage and predictive state. Therefore it does not justify adding two marginal coding rates.
- A state sufficient only for the current query subset may fail after a permitted future query-family switch.

## Novelty disposition

C03-1 is retained as a valid Phase 03 mathematical specification but is not claimed as novel. The RQ03-1 follow-up note proves restricted representation and rate identities, but these are specializations of predictive sufficiency, conditional rate-distortion, and information chain rules. The general recursive operational problem remains open.

See [RQ03-1 research note](RQ03-1-RESEARCH-NOTE.md) and the [Consensus literature synthesis](CONSENSUS-RQ03-1-RESEARCH.md).

## Acceptance disposition

The Phase 03 mathematical-foundation deliverable is complete at its declared scope. The RQ03-1 exploration is a separate research addendum; it does not upgrade the novelty status of C03-1 or complete the broader operational research problem. Later implementation and real-system validation remain separate downstream work.
