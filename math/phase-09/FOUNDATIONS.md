# Phase 09 — Mathematical Foundations

## 1. State boundary and five obligations

Let S be the declared system-state space. A state may contain model parameters, external memories, skills, provenance records, optimizer state, checkpoints, indexes, caches, replicas, and other persistent artifacts. The declared audit boundary must identify which of these are included.

Let S be the initial state, S' the state after a revocation request, and Q the verification specification. The specification is a tuple of five predicates on state transitions:

- Q_store(S,S'): requested records are absent from all controlled storage locations inside the declared boundary.
- Q_lineage(S,S'): every registered affected descendant is removed, rebuilt, or covered by a valid treatment certificate.
- Q_forget(S,S'): the post-request state satisfies the declared exact or approximate unlearning relation relative to the retained-data reference.
- Q_retain(S,S'): each protected capability satisfies its declared lower bound or non-interference condition.
- Q_audit(S,S'): the evidence-generation and verification procedure satisfies the declared reliability requirements.

These obligations are logically distinct. A tombstone is not proof of semantic forgetting; a behavioral score is not proof of complete provenance; and retained capability does not imply that requested information was erased.

## 2. The verifier V(S,S',Q)

The formal verifier is state-transition indexed. Its input is the original state S, revised state S', and the exact specification Q. It uses five evidence predicates E_store, E_lineage, E_forget, E_retain, and E_audit, each also indexed by the same state transition.

Define:

V(S,S',Q) = E_store(S,S') AND E_lineage(S,S') AND E_forget(S,S') AND E_retain(S,S') AND E_audit(S,S').

The Lean definition is indexed by Q at the type level: evidence built for one specification cannot silently be passed to a verifier for a different specification. Acceptance means precisely that all five evidence predicates return true.

For soundness, each passing evidence predicate must imply its corresponding obligation. For example:

E_store(S,S') = true implies Q_store(S,S').

The four other evidence-to-fact implications are required analogously. Under all five soundness implications, V(S,S',Q) implies the conjunction of all five requirements.

For completeness relative to the declared evidence schema, each true obligation must imply that its corresponding evidence predicate passes. Under these five completeness implications, all requirements imply V(S,S',Q).

The implications are explicit premises. A cryptographic digest, log entry, test pass, or signature does not automatically prove the semantic proposition encoded by its evidence bit. Deployment requires a trust model, authenticated inputs, operational semantics, and full coverage of the declared state boundary.

## 3. Statistical audit model

To model randomness, sampling, or variable observations, let (Omega, F, P) be the audit probability space. For each outcome omega and each obligation i in {1,...,5}, define:

- T_i(omega): the semantic obligation is true;
- D_i(omega): its evidence decision passes.

The final audit accepts exactly when all five D_i are true. The system is valid exactly when all five T_i are true.

A component error event is E_i = {omega : D_i(omega) differs from T_i(omega)}.

Taking audit acceptance as the positive decision, the false-positive event is:
FP = {omega : at least one T_i(omega) is false and all D_i(omega) are true}.

The false-negative event is:
FN = {omega : all T_i(omega) are true and at least one D_i(omega) is false}.

Both error events are subsets of the union E_1 union ... union E_5. Therefore, for any probability measure and any justified component bounds P(E_i) <= epsilon_i, the union bound yields both:

P(FP) <= sum_i epsilon_i,
P(FN) <= sum_i epsilon_i.

No independence assumption is needed. The Lean theorem proves these two inequalities from the inclusion relations, finite-union subadditivity, and the five supplied component-error bounds.

This is the missing logical bridge between the actual acceptance decision and false-positive/false-negative risk. It does not derive epsilon_i. Those bounds must come from a justified test model, sampling design, confidence procedure, distributional assumption, or external certificate.

An audit report should identify the validity hypothesis, test and rejection rule, sampling frame, confidence construction, per-component bound, multiplicity rule, and any adaptivity assumptions. An empirical rate measured on a benchmark is not automatically a distribution-free guarantee.

## 4. Finite behavioral observations cannot identify every internal property

Let O_q(S) be the transcript produced by a fixed finite query protocol, and let F_int(S) be an internal forgetting predicate.

Suppose there are states S0 and S1 with:

O_q(S0) = O_q(S1),
F_int(S0) = true,
F_int(S1) = false.

A deterministic decision rule that depends only on the transcript returns the same decision for S0 and S1. It therefore cannot accept S0 and reject S1. Hence no deterministic transcript-only decision rule is both sound and complete over a state class containing this observation collision.

This is an identifiability limit, not a claim that behavioral tests are useless. They can reject some candidates, supply necessary evidence, or estimate a specified behavioral discrepancy. They cannot prove an arbitrary hidden-state property when distinct internal states induce the same observed transcript. Stronger claims need additional trusted evidence, such as authenticated state measurements, justified algorithm-level certificates, complete lineage evidence, or a narrower claim.

## 5. Connection to Phases 07 and 08

Phase 07 compares the post-unlearning law against a retained-data retraining reference over a declared persistent-state boundary. Phase 08 provides an artifact-membership algebra for revocation and replacement. Phase 09 does not upgrade either phase's premises automatically. Provenance completeness, valid component certificates, state-boundary coverage, and retained-capability assumptions remain obligations supplied by the earlier mathematical interfaces.

The end-to-end statement is conditional: complete in-scope lineage, valid component unlearning certificates, valid retained-capability certificates, sound evidence authentication, and a controlled error budget together imply the declared audit guarantee. This is a theorem schema over justified premises, not an assertion that a real implementation already satisfies them.

## 6. Scope limits

The formalization does not establish:

- that a real RAIA component exposes complete or authentic evidence;
- that a deployed evidence predicate semantically implies its claimed requirement;
- that a black-box test has a universal false-positive or false-negative rate;
- that the supplied epsilon_i bounds are calibrated by a valid sampling procedure;
- that a finite benchmark represents all future requests;
- that a cryptographic commitment proves the committed statement is true;
- that observed behavioral parity entails equality of hidden persistent state;
- that adaptive query transcripts inherit a one-shot error bound without an additional adaptive-analysis argument.

The proved results are the state-linked conjunction verifier, conditional soundness and completeness, FP/FN event inclusion in the union of component errors, the resulting conditional FP/FN budget bounds, and the observation-collision impossibility theorem.
