# Phase 03 — Mathematical Representation of Experience

**Programme:** RAIA · **Phase:** 03 of 11 · **Status:** Foundation deliverable complete at the declared scope; theorem-level novelty unestablished.

## 1. Purpose and boundary

This phase defines experience as more than a text record. It models episodes as time-ordered interaction traces, separates knowledge types that may be derived from them, and specifies when a smaller representation preserves information needed by a declared family of future decision problems.

This is mathematical research only. No RAIA runtime, model training, practical AI experiment, causal discovery from real data, or empirical memory-saving claim is made. Lean 4, Python, and SageMath are verification instruments.

The governing rule is **task-relative sufficiency**: a representation is never called sufficient without specifying which future questions or decisions it must preserve.

## 2. Typed experience objects

Let the environment state, action, observation, and outcome spaces be S,A,O,Y. A finite episode of length T is

\[
\tau_T=(s_0,a_0,o_1,y_1,s_1,\ldots,a_{T-1},o_T,y_T,s_T).
\]

The state may be latent. The observable history is

\[
h_T=(b_0,a_0,o_1,y_1,\ldots,a_{T-1},o_T,y_T),
\]

where b_0 is the declared initial information state. Action a_t is followed by observation o_{t+1} and outcome y_{t+1}. This indexing convention is fixed throughout Phase 03.

An episode is not itself a causal explanation, reusable policy, or confidence estimate.

### 2.1 MDP and POMDP

A finite MDP is M=(S,A,P,r,gamma), with transition kernel P(s'|s,a), reward r(s,a,s'), and gamma in [0,1) for discounted infinite-horizon statements. Finite-horizon results may instead use a fixed horizon.

A finite POMDP adds a joint observation/outcome kernel
\[
W(o,y\mid s,s',a)
\]
and initial belief \(b_0\in\Delta(S)\). The kernel is normalized jointly over \((o,y)\) for each \((s,s',a)\). This matches the observable-history convention above, which records both \(o_{t+1}\) and \(y_{t+1}\) as separate fields. An alternative model may combine both into a single observation variable, but then the observation alphabet and likelihood must include the outcome information.

If the recorded outcome \(y\) is the reward signal used by the expected-return criterion, specify a reward map \(\rho:Y\to\mathbb R\) and require
\[
r(s,a,s')=\sum_{o,y}W(o,y\mid s,s',a)\rho(y).
\]
If \(r\) is instead supplied as a deterministic transition reward and \(y\) is an additional outcome, keep those meanings distinct. Any reward or outcome signal actually observed by the agent that carries information about the state must be included in the joint observation/outcome likelihood.

Its observable history is generally not Markov. Under the standard known finite-model assumptions, the posterior belief
\[
b_t(s)=\Pr(s_t=s\mid h_t)
\]
is a sufficient information state for the usual expected-return control problem. Whenever the observed pair has positive predictive probability, the Bayesian filtering update is
\[
b_{t+1}(s')=
\frac{
\sum_s b_t(s)P(s'\mid s,a_t)
W(o_{t+1},y_{t+1}\mid s,s',a_t)}
{
\sum_{\bar s}\sum_s b_t(s)P(\bar s\mid s,a_t)
W(o_{t+1},y_{t+1}\mid s,\bar s,a_t)
}.
\]
The denominator is the predictive probability of the observed pair \((o_{t+1},y_{t+1})\). A posterior is defined by this formula only when that probability is positive. In particular, an outcome that contains information about the next state must update the belief; it cannot be omitted while the history still records it separately.

Belief sufficiency is conditional on the declared model and decision criterion. It does not automatically cover unknown model parameters, omitted reward signals, or arbitrary future tasks. If model uncertainty matters, the information state may need a posterior over model parameters.

**Formal verification:** The finite-alphabet Bayesian filter with this joint likelihood is defined and proved in [RAIA.Phase03Formal](../phase-00/verification/lean/RAIA/Phase03_Formal.lean). The Lean theorem proves that the normalized posterior is a probability distribution and that its state mass is exactly the joint-likelihood numerator divided by the predictive probability of the observed pair.

## 3. Four distinct experience-derived objects

| Object | Mathematical type | Meaning | Does not establish |
|---|---|---|---|
| Episodic record | Trajectory tau or history h | What was observed, in temporal order | Cause, correctness, or reusability |
| Causal claim | Claim plus causal model/evidence | A proposed structural or interventional relation | Identification from correlation alone |
| Procedural claim | Policy pi(a given i), domain and evidence | A rule for selecting actions from an information state | Transfer outside its validated domain |
| Metacognitive record | Reliability/uncertainty object | Evidence about reliability of a prediction, policy, or update | Truth merely because confidence is high |

A typed experience package is E=(tau,C,Pi,U,L), where C is a set of causal hypotheses, Pi a set of candidate policies, U uncertainty/reliability metadata, and L provenance. Empty components are allowed. The tuple does not assert every episode yields all four knowledge types.

### 3.1 Explicit types for derived knowledge

- **Causal knowledge:** a structural causal model may be represented by C=(V,U,F,P_U): endogenous variables, exogenous variables, structural assignments, and an exogenous distribution. A causal query such as P(Y given do(X=x)) must retain its model, identification assumptions, and evidence record. A trajectory alone does not identify this quantity.
- **Procedural knowledge:** a candidate skill is a policy pi:I to Delta(A) on a declared information-state domain I, paired with applicability domain Omega_pi, evaluation criterion, and evidence set. Extending it outside Omega_pi requires a transfer argument (Phase 05).
- **Metacognitive knowledge:** a reliability record is U=(g,B,n,p_hat,E), where g identifies the prediction/policy, B is a declared partition of confidence values or contexts, n records sample counts, p_hat observed frequencies or uncertainty summaries, and E evaluation evidence. Calibration is a property to test against an evaluation distribution, not an intrinsic truth attached to a score.

**Non-inference rule:** observing action a before outcome y establishes a temporal record only. It does not establish P(Y given do(A=a)), a causal edge, or that the action should be repeated. Causal attribution belongs to Phase 04.

## 4. Query-relative exact sufficiency

Let H be possible histories and Q a declared family of admissible future queries. Each q in Q specifies a continuation policy/experiment and a future decision-relevant outcome Y_q, with conditional law

\[
K_q(\cdot\mid h)=\mathcal L(Y_q\mid H_t=h).
\]

A deterministic representation phi:H to Z is **exactly predictively sufficient for Q** when

\[
\phi(h)=\phi(h')\implies
K_q(\cdot\mid h)=K_q(\cdot\mid h')
\quad\text{for every }q\in Q. \tag{3.1}
\]

This is a conditional-law criterion, not merely equality of mean reward. If all bounded measurable utilities of Y_q matter, equality of the conditional laws is the appropriate exact criterion. A narrower utility family must be declared explicitly.

Define predictive equivalence by

\[
h\sim_Q h'
\iff
\forall q\in Q,\ K_q(\cdot\mid h)=K_q(\cdot\mid h'). \tag{3.2}
\]

The quotient H/~_Q is the coarsest exact predictive representation. It need not be finite or computationally constructible.

### Theorem 3.1 — Exact and coarsest predictive quotient

The quotient map q_Q:H to H/~_Q is exactly sufficient for Q. Moreover, for any exactly sufficient deterministic representation phi:H to Z,

\[
\phi(h)=\phi(h')\implies h\sim_Q h'.
\]

**Proof.** Equality of quotient classes is, by definition, predictive equivalence, which gives equality of every query law. Conversely, if phi(h)=phi(h'), exact sufficiency (3.1) gives equality of every query law, so h~_Q h'. Thus every fiber of an exact representation is contained in one predictive-equivalence class. QED.

This is a formal characterization, not a novelty claim. It is closely related to classical statistical sufficiency, predictive-state representations, and state abstraction.

## 5. Approximate sufficiency and decision-value error

For probability measures P,Q on a common measurable outcome space, use

\[
\operatorname{TV}(P,Q)=\sup_B|P(B)-Q(B)|.
\]

A representation is epsilon-predictively sufficient when merged histories satisfy TV(K_q(.|h),K_q(.|h')) <= epsilon for every declared query.

### Theorem 3.2 — Bounded-utility transfer bound

If measurable u:Y_q to [m,M], then merged histories satisfy

\[
\left|\mathbb E[u(Y_q)\mid h]-\mathbb E[u(Y_q)\mid h']\right|
\leq(M-m)\varepsilon. \tag{3.3}
\]

**Proof.** For M>m, normalize v=(u-m)/(M-m), so 0<=v<=1. The layer-cake identity gives E_P[v]=integral from 0 to 1 of P(v>t) dt. The expectation difference is therefore at most sup_B|P(B)-Q(B)|=TV(P,Q). Rescale by M-m. If M=m, the difference is zero. QED.

This is for a fixed query and bounded utility. It does not imply policy optimality for unbounded rewards, omitted queries, or an uncertified estimated TV error.

**Lean 4 formalization:** The arbitrary-measurable-space theorem bounded_utility_tvDist proves the integral inequality using Mathlib's full variation distance (maximum 2 on probability measures). The event-supremum normalization is represented by eventTotalVariation = tvDist/2, and bounded_utility_eventTotalVariation proves exactly (3.3). See [Phase03_Formal.lean](../phase-00/verification/lean/RAIA/Phase03_Formal.lean).

## 6. Provenance-preserving compression

Let L:H to finite subsets of source identifiers assign each history its registered sources. Define

\[
\Phi(h)=\big(q_Q(h),L(h)\big). \tag{3.4}
\]

### Proposition 3.3 — Predictive sufficiency with exact lineage sidecar

Equality Phi(h)=Phi(h') implies both predictive equivalence and equality of registered lineage.

**Proof.** Equality of pairs gives equality of predictive quotient coordinates and lineage coordinates. Theorem 3.1 gives equality of query laws; the second coordinate gives identical registered source sets. QED.

The lineage sidecar may dominate storage. This does not claim total compression of metadata or prove that L(h) is sound and complete. If lineage is stored only as a lossy sketch, exact recovery needs a separate decoding/collision guarantee.

## 7. Finite predictive signatures

For finite H,Q,Y_q, define

\[
\sigma(h)=\left(K_q(y\mid h)\right)_{q\in Q,\ y\in Y_q}.
\]

Equal signatures are exactly predictive equivalence. Assigning one identifier to each distinct signature constructs the quotient. Its state count is N_pred=|{sigma(h):h in H}|; the ratio N_pred/|H| is descriptive for this finite fixture, not a complexity guarantee.

Equal immediate expected reward is weaker than equal future outcome laws. Two histories can have equal immediate reward but different next-outcome distributions, distinguishable by a later query. Both finite verification scripts include this counterexample.

## 8. Persistence and transformations

The mathematical object being persisted is not just a serialized trajectory. It is a versioned experience record whose predictive content, registered lineage, evidential status, and interpretation context remain distinguishable.

### 8.1 Versioned persistent record

Define a persistent experience record by

\[
R=(\mathrm{id}_e,\mathrm{id}_r,E, v_{\mathrm{env}},v_{\mathrm{model}},
v_Q,v_\phi,v_L,\eta,\xi,\mathrm{id}_{\mathrm{parent}}),
\tag{3.5}
\]

where \(E=(\tau,C,\Pi,U,L)\) is the typed experience package; \(\mathrm{id}_e\) is stable across revisions of one episode; \(\mathrm{id}_r\) uniquely identifies this persisted record/snapshot; the \(v\)-coordinates identify the environment, model, future-query class, predictive representation, and provenance schema versions; \(\eta\) is the evidence/validation status; \(\xi\) identifies the transformation that produced this record; and the optional parent identifier records the prior snapshot when one exists. Distinct record identifiers are required even when two snapshots belong to the same episode.

The query-class version is semantically necessary. A representation certified for \(Q_v\) need not remain sufficient for a later query class \(Q_{v'}\). Reuse under a changed model, environment, reward convention, or query class therefore requires an explicit compatibility argument or a new validation. A version label records which semantics were used; it does not itself prove compatibility.

### 8.2 Exact persistence contract

Let \(\mathcal B\) be an abstract storage space, \(\mathrm{enc}:\mathcal R\to\mathcal B\) an encoding, and \(\mathrm{dec}:\mathcal B\to\mathcal R\) a decoder. Persistence is lossless for the declared record type exactly when

\[
\forall R\in\mathcal R,\qquad \mathrm{dec}(\mathrm{enc}(R))=R.
\tag{3.6}
\]

This round-trip property preserves all declared fields, including registered lineage and version metadata. A weaker storage format may preserve only selected semantics, but it must state those semantics separately; successful serialization alone is not a mathematical guarantee of predictive sufficiency or provenance preservation.

### 8.3 Transformation contracts

A transformation is a typed map \(T:\mathcal R\to\mathcal R'\) together with a contract specifying the fields it may modify and the invariants it must retain. Write \(K_q^R\) for the conditional law of the future outcome under query \(q\) represented by \(R\), and \(L(R)\) for its registered lineage.

An **exact predictive-and-lineage-preserving transformation** satisfies

\[
K_q^{T(R)}=K_q^R\quad(\forall q\in Q),
\qquad L(T(R))=L(R).
\tag{3.7}
\]

An **\(\varepsilon\)-approximate predictive-and-lineage-preserving transformation** satisfies, for all \(q\) in the same versioned query class \(Q\),

\[
\operatorname{TV}(K_q^{T(R)},K_q^R)\leq\varepsilon,
\qquad L(T(R))=L(R).
\tag{3.8}
\]

The exact lineage condition concerns registered identifiers only. It does not assert that the registered set contains every real-world source. A transformation may update evidence status or representation versions, but it must record that change rather than silently treating the new record as the old one.

### Proposition 3.4 — Composition of approximate transformations

Suppose \(R_0\to R_1\to R_2\) are two transformations evaluated against the same query class and common measurable outcome spaces. If their per-query total-variation errors are bounded by \(\varepsilon_1\) and \(\varepsilon_2\), respectively, and each preserves registered lineage exactly, then

\[
\sup_{q\in Q}\operatorname{TV}(K_q^{R_2},K_q^{R_0})
\leq\min\{1,\varepsilon_1+\varepsilon_2\},
\qquad L(R_2)=L(R_0).
\tag{3.9}
\]

**Proof.** For each \(q\), apply the triangle inequality for total variation:
\[
\operatorname{TV}(K_q^{R_2},K_q^{R_0})
\leq\operatorname{TV}(K_q^{R_2},K_q^{R_1})
+\operatorname{TV}(K_q^{R_1},K_q^{R_0})
\leq\varepsilon_2+\varepsilon_1.
\]
Total variation between probability measures is at most 1, giving the minimum. Exact lineage preservation is transitive:
\(L(R_2)=L(R_1)=L(R_0)\). Taking the supremum over \(q\) preserves the bound. QED.

For a chain of \(n\) transformations, the same argument gives an error bound \(\min\{1,\sum_i\varepsilon_i\}\), provided every stage uses the same query semantics and common outcome spaces. If query semantics change between stages, this composition statement does not apply until a compatibility map is supplied.

**Lean 4 formalization:** approximate_transformation_composition_all_queries proves the capped bound for every query in a fixed query family, for any finite prefix of a sequence of transformations, and proves exact lineage preservation over the same sequence. The formal theorem assumes probability measures on a common measurable space and a per-stage bound for each query. See [Phase03_Formal.lean](../phase-00/verification/lean/RAIA/Phase03_Formal.lean).

The propositions above define mathematical preservation contracts. They do not prescribe a storage engine, prove that an implementation satisfies the contracts, or solve deletion/replacement of downstream dependencies; those topics belong to later phases.

## 9. Assumptions and limitations

1. Conditional laws K_q(.|h) exist for declared histories and queries.
2. The query family is explicit; changing it may split existing equivalence classes.
3. TV bounds require probability measures on a common measurable outcome space.
4. The utility theorem requires measurable utility with finite declared range.
5. The finite signature construction assumes finite histories, queries, and outcomes.
6. Provenance equality means equality of registered identifiers, not real-world completeness.
7. Causal, procedural, and metacognitive records need separate evidence and semantics.
8. No universal compact representation exists for every possible future task. If future queries distinguish every pair of histories, exact compression is impossible beyond singleton classes.

## 10. Candidate contribution and novelty disposition

**Candidate C03-1:** A provenance-carrying, query-relative predictive quotient for experience records, with an explicit bounded-utility degradation guarantee under approximate predictive equivalence.

**Novelty decision:** C03-1, as currently stated, is **withdrawn as a novelty claim**. Its mathematics remains valid as a synthesis/specification. The predictive statistic and minimality principle have direct antecedents in predictive-state representations, causal states, and exact predictive sufficiency. The total-variation utility bound is standard. Adding registered lineage as a separate coordinate is a direct product construction: equality of the pair preserves equality of each coordinate. The transformation-composition bound follows from the standard total-variation triangle inequality.

The current candidate does not prove a coupled rate lower bound, a nontrivial trade-off between lineage retention and predictive distortion, or a recursive optimality property beyond the direct product construction. The absence of an identical paper title or notation is not evidence of theorem-level novelty.

See [NOVELTY-ASSESSMENT.md](NOVELTY-ASSESSMENT.md) and [LITERATURE-REVIEW.md](LITERATURE-REVIEW.md) for the targeted comparison.

### Separate future research question RQ03-1

Investigate a lineage-constrained sequential predictive rate-distortion problem with a time-varying future-query family and a recursively updated compressed memory. The desired output would be a coupled converse/lower bound or necessary-and-sufficient recursive-closure theorem for minimum memory/rate subject to exact recovery of registered lineage and a predictive-distortion bound across evolving queries.

This is **only an open research question**. No novelty is claimed. It must be compared with existing predictive rate-distortion, causal rate-distortion, sequential source coding, recursive predictive-state, and side-information results before any contribution is asserted.

## 11. Acceptance boundary

Mathematical-foundation acceptance requires unambiguous episode and knowledge types, proved exact and approximate sufficiency under explicit assumptions, separation of provenance from predictive sufficiency, counterexamples, Lean structural verification, and independent exact finite implementations. It does not imply production compression, causal discovery, measured memory savings, or novelty.
