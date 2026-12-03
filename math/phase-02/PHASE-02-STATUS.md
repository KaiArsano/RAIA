# Phase 02 — Status and Acceptance Record

**Status:** Graph-level mathematical foundation complete at the stated conditional scope.  
**Scope:** Provenance semantics, dependency propagation, closure, and conditional identification of affected artifacts.

## Required mathematical result

The phase establishes a precise directed-hypergraph model for multi-input derivations, a registered direct-dependency relation, and a closure that identifies the least set of artifacts that must be inspected under the registered relation.

It also specifies exactly how the registered closure relates to the actual closure under edge-soundness and coverage-completeness assumptions.

## Delivered and verified

1. Typed artifact, activity, and finite nonempty-input derivation hyperedges.
2. Explicit separation of usage, generation, and justified derivation.
3. OR-based conservative propagation from any affected hyperedge input to its output for inspection.
4. Reflexive-transitive reachability and registered inspection closure.
5. Lean proofs of source inclusion, forward closure, and least-forward-closed-superset minimality.
6. Lean proofs of closure monotonicity and idempotence.
7. Lean proofs that edge soundness yields registered-closure containment in actual closure, coverage completeness yields the reverse containment, and equality of direct relations yields equality of closures.
8. A finite termination bound for finite artifact universes, with cycles allowed.
9. Counterexamples showing that missing edges cause false negatives and spurious edges cause false positives.
10. Literature review covering W3C PROV, provenance semirings, and ML pipeline provenance.
11. Independent Python and SageMath exhaustive checks over all 256 source subsets in the eight-artifact fixture.

## Explicit limits

- The formal results are conditional on the declared dependency relation and edge-capture assumptions.
- No real RAIA pipeline has been instrumented, so sound and coverage-complete capture of a production learning system is not established.
- A dependency edge records potential influence under its declared abstraction; it does not quantify causal contribution.
- Closure is an inspection boundary, not an automatic deletion set and not proof of successful machine unlearning.
- Cross-method verification is not external human peer review. No third-party human review is claimed.

## Acceptance decision

The Phase 02 roadmap requirement—a mathematical theory of provenance, dependency propagation, and affected-artifact identification—is satisfied at the graph-theoretic and conditional-guarantee level. Real-world provenance capture validation and the connection to successful unlearning remain downstream research and implementation obligations.