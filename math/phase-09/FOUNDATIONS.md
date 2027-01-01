# Phase 09 — Mathematical Foundations

## 1. System, specification, and audit obligations

Let \(\mathcal S\) be the declared system-state space. A state may contain model parameters, external memories, skills, provenance records, optimizer state, checkpoints, indexes, caches, and replicas. The boundary must be declared before an audit claim is made.

For an original state \(S\), a post-request state \(S'\), and a verification specification \(Q\), the roadmap's verifier is written
\[
V(S,S',Q).
\]
We decompose the specification into five obligations:
\[
Q = (Q_{\rm store},Q_{\rm lineage},Q_{\rm forget},
     Q_{\rm retain},Q_{\rm audit}).
\]
They mean, respectively:

1. **Controlled-storage removal:** requested records are removed from every storage location included in the declared boundary.
2. **Dependency treatment:** every registered affected descendant is removed, rebuilt, or covered by a valid treatment certificate.
3. **Unlearning fidelity:** the post-request state satisfies the stated exact or approximate unlearning relation relative to a declared retained-data reference experiment.
4. **Retained capability:** each declared protected capability satisfies its specified lower bound or non-interference condition.
5. **Verifier reliability:** the procedure and its evidence meet declared soundness and probabilistic error requirements.

These are logically distinct. A tombstone is not proof of semantic forgetting; a behavioral score is not proof of complete provenance; and retained capability does not imply that the requested information was erased.

## 2. Evidence contract and conditional soundness/completeness

Let \(e=(e_s,e_l,e_u,e_r,e_v)\in\{0,1\}^5\) be the five evidence checks. Define acceptance by conjunction:
\[
\operatorname{Accept}(e)
\iff e_s=e_l=e_u=e_r=e_v=1.
\]
Let \(P_s,P_l,P_u,P_r,P_v\) be the corresponding underlying requirements.

**Soundness premises.** For each component \(i\), require
\[
e_i=1\;\Longrightarrow\;P_i.
\]
Then
\[
\operatorname{Accept}(e)\;\Longrightarrow\;
P_s\land P_l\land P_u\land P_r\land P_v.
\]
This is a compositional proof obligation: the theorem is valid only when each evidence-to-fact implication has itself been justified. A cryptographic digest, a log entry, or a successful test is not automatically such a justification.

**Completeness premises.** For each component \(i\), require
\[
P_i\;\Longrightarrow\;e_i=1.
\]
Then
\[
P_s\land P_l\land P_u\land P_r\land P_v
\;\Longrightarrow\;\operatorname{Accept}(e).
\]
Completeness is relative to the declared evidence schema. A sound but incomplete verifier may reject a valid system or abstain; this is distinct from a false acceptance.

In deployed audit systems, both directions require operational semantics, authenticated inputs, a clear trust model, and checks that cover the entire claimed state boundary. The Lean result formalizes the logical contract, not those deployment premises.

## 3. Probabilistic error and composition

Let \((\Omega,\mathcal F,\mathbb P)\) be a probability space for audit randomness and sampled observations. For a single binary audit test, let \(H_0\) denote the valid-system hypothesis and let \(R\) be the event that the test rejects.

The false-positive event is
\[
E_{\rm FP}=H_0\cap R,
\]
and the false-negative event is
\[
E_{\rm FN}=H_0^c\cap R^c.
\]
The corresponding error rates are \(\alpha=\mathbb P(E_{\rm FP})\) and
\(\beta=\mathbb P(E_{\rm FN})\), relative to the chosen hypotheses, sampling protocol, and test.

For a finite family of audit checks with error events \(E_1,\ldots,E_k\), the probability that at least one check errs satisfies
\[
\mathbb P\!\left(\bigcup_{i=1}^k E_i\right)
\leq \sum_{i=1}^k\mathbb P(E_i)
\leq \sum_{i=1}^k\varepsilon_i,
\]
provided each component has a justified bound
\(\mathbb P(E_i)\leq\varepsilon_i\). No independence assumption is needed. The bound may be loose; it is a family-wise upper bound, not a claim that the tests are independent or optimally combined.

An audit should report the hypothesis, test, sampling frame, confidence procedure, per-test bound, multiplicity rule, and any dependence assumptions. An empirical rate measured on a benchmark is not automatically a distribution-free guarantee.

## 4. Finite behavioral observations cannot identify every internal property

Let \(\mathcal Y_q\) be the transcript space of a fixed finite query protocol containing \(q\) queries, and let
\[
O_q:\mathcal S\to\mathcal Y_q
\]
map an internal system state to the transcript observed by the auditor. Let
\(F_{\rm int}(S)\) be the internal forgetting predicate of interest.

Suppose there exist \(S_0,S_1\in\mathcal S\) such that
\[
O_q(S_0)=O_q(S_1),\qquad
F_{\rm int}(S_0)=\mathrm{true},\qquad
F_{\rm int}(S_1)=\mathrm{false}.
\]
Any deterministic transcript-only decision rule \(d:\mathcal Y_q\to\{0,1\}\) gives the same decision on \(S_0\) and \(S_1\), because their transcripts are equal. It therefore cannot be both:
- sound on \(S_1\) (never accept a state that has not forgotten), and
- complete on \(S_0\) (accept every state that has forgotten).

This is an identifiability limit, not a claim that behavioral tests are useless. They can reject some candidates, give necessary evidence, or estimate a specified behavioral discrepancy. They cannot, by themselves, prove an arbitrary hidden-state predicate when distinct internal states induce the same observed transcript. Stronger claims need additional trusted evidence, such as authenticated state measurements, a justified algorithm-level certificate, complete lineage evidence, or an explicitly narrower claim.

## 5. Connection to Phases 07 and 08

Phase 07 compares the post-unlearning law against a retained-data retraining reference over a declared persistent-state boundary. Phase 08 provides an artifact-membership algebra for revocation and replacement. Phase 09 does not upgrade either phase's premises automatically: provenance completeness, valid component certificates, state-boundary coverage, and retained-capability assumptions remain obligations supplied by the earlier mathematical interfaces.

The end-to-end statement is therefore conditional:
\[
\begin{aligned}
&\text{complete in-scope lineage}
\land \text{valid component unlearning certificates}
\land \text{valid retained-capability certificates}\\
&\qquad\land \text{sound evidence authentication}
\land \text{controlled error budget}
\;\Longrightarrow\;\text{the declared audit guarantee}.
\end{aligned}
\]
This implication is a theorem schema over justified premises, not an assertion that a real implementation already satisfies them.

## 6. Scope limits

The current formalization does not establish:
- that any real RAIA component exposes complete or authentic evidence;
- that a black-box test has a universal false-positive or false-negative rate;
- that a finite benchmark is representative of all future requests;
- that a cryptographic commitment proves the committed statement is true;
- that observed behavioral parity entails equality of hidden persistent state;
- that adaptive query transcripts inherit a one-shot error bound without an additional adaptive-analysis argument.

The formal result is limited to the five-part evidence contract, finite error-event aggregation under subadditivity, and the observation-collision impossibility theorem.
