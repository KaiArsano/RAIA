# Phase 01–02 — Open-Problem Resolution Dossier

**Scope:** Every open question in the Phase 01 and Phase 02 foundations and result registers.  
**Disposition:** All listed questions now have a mathematical or specification-level resolution. Items that depend on an as-yet-unbuilt RAIA architecture or capture service are closed by an explicit conditional contract, not by an unsupported claim of empirical completion.

## Status vocabulary

- **Proved:** A general mathematical statement is established by proof; Lean evidence is identified where available.
- **Resolved conditionally:** The question is answered by a precise definition, theorem, and assumptions. The assumptions still require validation against a concrete system.
- **Resolved by scope/novelty disposition:** A universal or novelty claim is withdrawn; the research boundary is made explicit rather than leaving a vague open question.

---

# Phase 01 — Modular Intelligence and Mathematical Separability

## O01-01 — What belongs in the complete mutable intervention state?

**Status: Resolved conditionally.**

A universal fixed list of state variables cannot be complete for every possible architecture. Completeness is defined relative to a declared system boundary, protected output, and time horizon.

Let \(G_H=(V_H,E_H)\) be the combined dependency graph for training transitions and inference over horizon \(H\), and let \(Y_H\subseteq V_H\) be protected output nodes. Define the modeled mutable state as
\[
S_H=\operatorname{Ancestors}_{G_H}(Y_H)\cap V_H^{\mathrm{mutable}}.
\]
A mutable component belongs to the intervention state exactly when a permitted change to it can reach a protected output through a modeled transition or computation path within the declared horizon.

The typed inventory must consider, where present: shared and module parameters; external memory; retrieval embeddings and indexes; routing/gating state; aggregation state; normalization statistics; optimizer and scheduler state; pseudo-random generator state; checkpoints; caches; queued updates; model replicas; deployment configurations; and remote-service state.

Inference-only guarantees use the inference dependency slice. Guarantees about future learning and later outputs use the unrolled training-plus-inference slice. An unmodeled or inaccessible component invalidates a completeness claim and must be marked as an opaque boundary.

This definition closes the ambiguity without asserting that RAIA already has a concrete complete state inventory.

## O01-02 — How are overlapping task domains handled?

**Status: Resolved.**

Task domains need not form a partition. The unit of a behavioral guarantee is a task context
\[
c=(j,x,\pi),
\]
where \(j\) is the task label, \(x\) is the input, and \(\pi\) contains the task intent/policy/context needed to interpret the output. The same raw input may occur in several contexts.

Let \(R(c)\) be the declared set of components required by the task context. A component can be treated as behaviorally unrelated only on contexts for which its dependency is excluded by the model. If the same component is required by two tasks, changing it is not an isolation-preserving intervention for the other task; the shared-core or multi-module bound must apply instead.

Thus overlap is handled by context-indexed guarantees, not arbitrary exclusive assignment of examples to modules.

## O01-03 — Which metric represents retained capability?

**Status: Resolved by a declared metric contract.**

For each task \(j\), declare an evaluation distribution \(D_j\), a measurable loss \(\ell_j\), and a capability measure
\[
\mathcal L_j(\theta)=
\mathbb E_{(x,y)\sim D_j}
[\ell_j(f_\theta(x),y)].
\]
A one-sided retention requirement is
\[
\mathcal L_j(\theta')-\mathcal L_j(\theta)\le\varepsilon_j.
\]
A two-sided stability requirement uses the absolute difference. The metric, distribution, evaluation protocol, and acceptable \(\varepsilon_j\) must be stated per task; raw output distance alone is not a universal capability measure.

For randomized outputs, if \(0\le u\le1\), then
\[
|\mathbb E_Pu-\mathbb E_Qu|\le\operatorname{TV}(P,Q).
\]
For \(u\in[a,b]\), the right-hand side is multiplied by \(b-a\). This translates a total-variation guarantee into a bound on every declared bounded task utility, but it does not replace the choice of task-specific evaluation.

## O01-04 — Can sensitivity bounds be certified on unbounded input domains?

**Status: Corrected and resolved conditionally; targeted finite regression test added.**

For a feed-forward network
\[
h_\ell=\sigma_\ell(W_\ell h_{\ell-1}+b_\ell),
\]
assume each activation is \(s_\ell\)-Lipschitz and only \(W_i\) changes to \(W_i'\). Layers before \(i\), all biases, and every later layer parameter are unchanged. Let \(h_\ell'\) denote the intervened activations.

Because the preceding layers are unchanged, \(h_{i-1}'=h_{i-1}\). At the changed layer,
\[
\begin{aligned}
\|h_i-h_i'\|
&=\|\sigma_i(W_i h_{i-1}+b_i)-\sigma_i(W_i'h_{i-1}+b_i)\|\\
&\le s_i\|(W_i-W_i')h_{i-1}\|\\
&\le s_i\|W_i-W_i'\|_2\|h_{i-1}\|.
\end{aligned}
\]
For every unchanged layer \(\ell>i\), the same argument gives
\[
\begin{aligned}
\|h_\ell-h_\ell'\|
&\le s_\ell\|W_\ell(h_{\ell-1}-h_{\ell-1}')\|\\
&\le s_\ell\|W_\ell\|_2\|h_{\ell-1}-h_{\ell-1}'\|.
\end{aligned}
\]
Substituting this inequality successively from layer \(i+1\) through layer \(L\) yields the corrected bound
\[
\boxed{
\|f_W(x)-f_{W'}(x)\|
\le s_i\left(\prod_{\ell=i+1}^{L}s_\ell\|W_\ell\|_2\right)
\|W_i-W_i'\|_2\|h_{i-1}(x)\|.
}
\]
The factor \(s_i\) is required because the changed affine map is followed by activation \(\sigma_i\). When \(i=L\), the downstream product is empty and equals \(1\), so the final-layer case is
\[
\|f_W(x)-f_{W'}(x)\|
\le s_L\|W_L-W_L'\|_2\|h_{L-1}(x)\|.
\]

For a task domain \(X_j\), if
\[
B_{i,j}:=\sup_{x\in X_j}\|h_{i-1}(x)\|<\infty,
\]
then the corrected uniform certificate is
\[
L_{i,j}\le s_i B_{i,j}
\prod_{\ell=i+1}^{L}s_\ell\|W_\ell\|_2.
\]
If the relevant feature norm is unbounded, this argument gives no finite uniform bound. A bounded feature/domain, clipping condition, or another explicit growth assumption is required.

**Regression counterexample.** Let \(L=i=1\), \(\sigma_1(z)=2z\), \(W_1=1\), \(W_1'=0\), and \(h_0=1\), with zero bias. The actual output difference is \(2\), while the old expression without \(s_1\) gives \(1\). The corrected expression gives \(2\). The Python and SageMath verification suites now include this final-layer case and a non-final-layer case with activation Lipschitz constant greater than one.

This correction does not invalidate the separate abstract coordinate-wise Lipschitz theorem. It corrects the proposed feed-forward method for constructing its constants.
  
## O01-05 — How are stochastic systems and stochastic routing handled?

**Status: Resolved conditionally; recurrence bound formally checked.**

Represent a stateful randomized system by Markov kernels. Let \(K_t\) be the reference transition and \(K'_t\) the intervened transition. Define
\[
\kappa_t=
\sup_{s,s'}\operatorname{TV}(K_t(s,\cdot),K_t(s',\cdot)),
\qquad
\delta_t=
\sup_s\operatorname{TV}(K_t(s,\cdot),K'_t(s,\cdot)).
\]
For state distributions \(\mu_t,\nu_t\),
\[
\operatorname{TV}(\mu_tK_t,\nu_tK'_t)
\le
\kappa_t\operatorname{TV}(\mu_t,\nu_t)+\delta_t.
\]
This follows by adding and subtracting \(\nu_tK_t\), applying the Dobrushin contraction inequality to the first term, and convexity of total variation to the kernel perturbation term.

Writing \(e_t=\operatorname{TV}(\mu_t,\nu_t)\), the finite-horizon envelope is
\[
e_{t+1}\le\kappa_te_t+\delta_t,
\]
and therefore
\[
e_T\le e_0\prod_{r=0}^{T-1}\kappa_r
+\sum_{s=0}^{T-1}\delta_s
\prod_{r=s+1}^{T-1}\kappa_r.
\]
If all \(\kappa_t\le1\), this is at most \(e_0+\sum_t\delta_t\). If a uniform contraction bound \(\kappa<1\) holds, the perturbation contribution has a geometric bound.

Stochastic routing is included in the transition/output kernel; it is not exempt from the state boundary. This bound is finite-horizon and conditional on the stated kernel estimates. It does not claim a bound for an unmodeled or non-Markov hidden state.

## O01-06 — When is exact non-interference impossible?

**Status: Proved as an exact characterization.**

For a fixed task context \(c\), exact non-interference with respect to coordinate \(i\) means that the output is constant on every fibre obtained by fixing all other coordinates and varying \(\theta_i\):
\[
f_{(\theta_{-i},z)}(c)=f_{(\theta_{-i},z')}(c)
\quad\text{for all admissible }\theta_{-i},z,z'.
\]
The stochastic version requires equality of the output kernels on every such fibre.

Therefore, a single witness \((c,\theta_{-i},z,z')\) with unequal outputs (or unequal output distributions) disproves exact non-interference. Lean formalizes the equivalence between exact invariance and absence of a counterexample witness. A structural dependency path is sufficient to warn that dependence may exist, but is not itself proof of semantic dependence; the function may be constant along that path.

## O01-07 — Can concrete RAIA Lipschitz constants be certified now?

**Status: Resolved by scope.**

The certification procedure and hypotheses are now explicit in O01-04. Numerical constants for a specific RAIA design cannot be computed until its actual layers, routing operations, state inventory, and task domains are fixed. This is an architecture-instantiation obligation for the later specification/design phase, not a missing general mathematical definition.

## O01-08 — Is the Phase 01 candidate theorem novel?

**Status: Resolved by novelty disposition; no novelty claim.**

The elementary coordinate-update facts, dependency-exclusion non-interference, Lipschitz composition bounds, and gradient-conflict diagnostics overlap established modular deep learning, information-flow, stability, and multi-task optimization research. The literature comparison now includes the modular deep learning survey, structural information-flow non-interference, and training-data influence analysis.

C01-1 is therefore withdrawn as a claimed novel theorem in its current broad form. It remains a possible integration/design objective, but a future novelty claim must specify a narrower statement and compare it against the relevant literature. This review does not assert that no new theorem could ever be found.

---

# Phase 02 — Data Provenance and Dependency Mathematics

## O02-01 — What evidence justifies a derivation edge?

**Status: Resolved by typed edge semantics.**

The provenance record distinguishes:
- **USE:** an activity consumed an artifact;
- **GENERATED:** an activity created an artifact;
- **DERIVED:** the output is asserted to have been influenced by the input;
- **MAY-DEPEND:** a sound conservative static/dependency analysis says influence is possible;
- **COPY / DEPLOY:** an artifact was replicated or made available as a deployed instance;
- **ASSOCIATED / ATTRIBUTED:** responsibility or relationship metadata without automatic information-flow propagation.

A USE plus GENERATED record for the same activity is not sufficient to assert DERIVED. A DERIVED/MAY-DEPEND edge must carry evidence kind, scope, activity identifier, input/output versions, and evidence reference. Evidence may be structural dataflow/taint analysis, a semantics-level counterfactual witness/proof, or a conservative static may-depend result. A runtime “was read” trace alone proves use, not semantic influence.

For deterministic activity semantics, an input is semantically dependent on an output if some admissible replacement of that input, holding the other declared inputs and control state fixed, changes the output. For stochastic activities, compare the output kernels. A conservative MAY-DEPEND analysis may include false positives but must not omit any dependency within its claimed scope.

## O02-02 — How are batch training and shared parameter aggregation represented?

**Status: Resolved by a step-level hyperedge contract.**

Represent each training transition as
\[
(\theta_{t+1},o_{t+1},r_{t+1})
=
U_t(\theta_t,o_t,r_t,B_t,c_t,\xi_t),
\]
where \(B_t\) is the actual consumed batch, \(o_t\) is optimizer/scheduler state, \(c_t\) contains code/configuration/environment references, and \(\xi_t\) is the randomness state or realized random input.

The transition hyperedge has the consumed batch records, previous parameter state, previous optimizer/scheduler state, configuration, code/environment, and randomness input as its input set; the next parameter state, next optimizer/scheduler state, and resulting checkpoint are outputs. Every batch member is included when the update can depend on it.

This represents shared aggregation without pretending that each record's exact contribution can be recovered from a single final parameter tensor. Per-record causal attribution requires a separate counterfactual/retraining or justified estimator and its own assumptions. The training-data influence literature notes that exact influence can be computationally hard in the worst case and that efficient estimators rely on assumptions.

## O02-03 — How are stochastic training, random seeds, optimizer state, and checkpoints captured?

**Status: Resolved by explicit state lineage.**

A randomness artifact records the PRNG algorithm/version, seed or prior generator state, stream/counter position, and device/worker stream identity. For nondeterministic sources that cannot be reconstructed from a seed, the realized entropy/random input must be recorded or the activity marked opaque.

Optimizer state includes all update-relevant moments and counters; scheduler state and mixed-precision/scaler state are included when they affect updates. A checkpoint is a versioned composite snapshot of parameters, optimizer, scheduler, random-stream state, step/epoch, code, configuration, and environment references. Omitting any state that changes later updates invalidates deterministic replay and must be reflected in the declared capture boundary.

## O02-04 — Which identifiers distinguish source records, derived artifacts, copies, and deployments?

**Status: Resolved by the artifact/activity schema.**

Every artifact record requires an immutable artifact ID, logical entity ID, type, version, creation activity, time/sequence, content reference or digest, storage/provider namespace, and parent/supersedes references where applicable. Replica identifiers are separate from logical artifact identity.

Every activity record requires an immutable event ID, activity type, start/end or sequence information, code/build digest, configuration digest, environment digest, input IDs, output IDs, randomness reference, actor/provider, and completion status. Relation records carry source ID, target ID, relation type, activity ID, evidence kind/reference, time, and coverage status.

A copy is not silently treated as a new semantic derivation; a deployment is not confused with a training output. Content digests must not be used as public identifiers where they would reveal sensitive low-entropy content; opaque IDs or keyed commitments may be needed.

## O02-05 — How are incomplete traces detected or bounded?

**Status: Resolved conditionally by lower/upper provenance graphs.**

Let \(E^{-}\) contain confirmed in-scope dependency edges and \(E^{+}\) contain every dependency edge that may be actual under the declared capture/evidence contract. If
\[
E^{-}\subseteq E_{\mathrm{actual}}\subseteq E^{+},
\]
then relation monotonicity gives
\[
\operatorname{Cl}_{E^{-}}(F)
\subseteq
\operatorname{Cl}_{E_{\mathrm{actual}}}(F)
\subseteq
\operatorname{Cl}_{E^{+}}(F).
\]
The lower closure is confirmed impact; the upper closure is the conservative review boundary.

Capture gaps are detected relative to a declared instrumentation contract using event sequence/counter continuity, activity start/end records, input/output manifests, artifact inventories, and recorder-health attestations. These controls detect violations of the contract; they cannot prove coverage of uninstrumented external behavior. If no finite upper edge envelope can be supported, the upper impact set is unknown and a completeness claim is prohibited. The Lean relation-monotonicity theorem and the Python/Sage finite envelope checks cover this rule.

## O02-06 — When is conservative over-approximation acceptable, and what does it cost?

**Status: Proved under nonnegative additive review costs.**

For node review costs \(c_v\ge0\), define \(C(S)=\sum_{v\in S}c_v\). The upper closure \(\operatorname{Cl}_{E^{+}}(F)\) is the least set containing \(F\) that is forward-closed under every possible dependency in \(E^{+}\). Any review set guaranteeing coverage for all actual relations \(E_{\mathrm{actual}}\subseteq E^{+}\) must be forward-closed under \(E^{+}\), so it contains this closure. Consequently, the upper closure minimizes every nonnegative additive review cost among guaranteed review sets.

The over-approximation cost is \(C(\operatorname{Cl}_{E^{+}}(F)\setminus\operatorname{Cl}_{E_{\mathrm{actual}}}(F))\) when the actual graph is known for retrospective measurement. Uncalibrated edge confidence scores do not justify dropping edges from \(E^{+}\); they may prioritize human review but cannot reduce a no-false-negative guarantee.

## O02-07 — How are cycles and non-derivational relations handled?

**Status: Resolved by typed relations and versioned activities.**

Derivation edges connect versioned artifacts through an activity. A valid sequential transition records the consumed version before the generated version, giving a strict event/time order. A cycle in a coarse unversioned graph usually means that multiple state versions or iterative steps were collapsed; split them into versioned events where possible.

Genuine feedback loops remain valid finite graph structures: monotone reachability closure still terminates on a finite artifact universe. Strongly connected components may be reviewed as a single mutually dependent component when no finer event decomposition is available.

Relations are typed and have explicit traversal policies. DERIVED/MAY-DEPEND edges propagate influence review. COPY and DEPLOY edges propagate replica/location review. USE, ASSOCIATED, ATTRIBUTED, ALTERNATE, and collection-membership relations are recorded but do not automatically propagate influence unless a separate policy proves that they carry the relevant dependency.

## O02-08 — How are external services, caches, and model copies included?

**Status: Resolved conditionally by explicit boundary nodes.**

Every remote service, external memory provider, cache, index, model registry, deployment, and replica that may affect protected outputs is represented as an artifact/service boundary with provider identity, contract/version, request/response references, and available trace identifiers.

If a provider exports a sound trace, its edges can enter \(E^{-}\). If a provider is known to be capable of influencing an output but does not expose lineage, represent the opaque call as a possible dependency in \(E^{+}\) and set capture completeness to unknown. If no defensible finite \(E^{+}\) can be established, the system-level completeness claim is false/unknown; it is not silently assumed.

## O02-09 — Does the current theory establish complete cross-layer capture, and is C02-1 novel?

**Status: Conditional theorem established; implementation and novelty claims withdrawn.**

The existing Lean theorem establishes that registered closure equals actual closure when direct-edge soundness and coverage completeness both hold. The lower/upper envelope theorem handles bounded uncertainty. Neither proves that a future RAIA instrumentation system meets those hypotheses.

C02-1, as a broad combination of cross-layer artifact categories and reachability, is withdrawn as a novelty claim. Its value is an architecture specification/capture contract. A future novelty claim must identify a new measurable completeness guarantee, capture algorithm, or formally verified cross-layer result beyond existing provenance systems.

## O02-10 — How does graph closure connect to behavioral guarantees and unlearning?

**Status: DAG theorem established; cyclic fixed-point extension clarified conditionally.**

Let a finite dependency DAG compute artifact values \(y_v\) by functions \(g_v\) of parent artifacts. Let \(y'_v\) be the post-revocation/rebuild value, and let \(\rho_v\) be its local reprocessing residual relative to the exact \(g_v\) applied to the post-revocation parents:
\[
d_v(y'_v,g_v((y'_u)_{u\in\operatorname{Pred}(v)}))\le\rho_v.
\]
If \(g_v\) is coordinate-wise Lipschitz with constants \(L_{uv}\), define
\[
B_v=\rho_v+\sum_{u\in\operatorname{Pred}(v)}L_{uv}B_u,
\]
with source nodes assigned their known intervention-error bounds. By induction in topological order,
\[
d_v(y'_v,y_v)\le B_v.
\]
Thus graph closure identifies the descendants to inspect/recompute, and sensitivity constants plus local residual bounds translate that inspection into output-level error bounds.

For a cyclic strongly connected component, a finite-horizon unrolling gives a finite recurrence bound, but a fixed-point estimate needs additional assumptions. Let \((X,d)\) be a complete metric space and let \(F:X\to X\) be a self-map satisfying
\[
d(F(x),F(y))\le qd(x,y)\qquad(0\le q<1)
\]
for all \(x,y\in X\). By the Banach fixed-point theorem, there is a unique \(x^*\in X\) with \(F(x^*)=x^*\). If an approximate point \(x\) has residual
\[
d(x,F(x))\le\rho,
\]
then
\[
\begin{aligned}
d(x,x^*)
&\le d(x,F(x))+d(F(x),F(x^*))\\
&\le \rho+q,d(x,x^*).
\end{aligned}
\]
Rearranging gives \((1-q)d(x,x^*)\le\rho\), and therefore
\[
d(x,x^*)\le\frac{\rho}{1-q}.
\]
The residual statement is distinct from a comparison between fixed points of two different maps. For that comparison, a uniform operator perturbation bound such as \(\sup_z d(F(z),G(z))\le\eta\) must be stated; if \(F\) is a contraction with factor \(q\) and both maps have fixed points, then the fixed-point distance is at most \(\eta/(1-q)\). Neither fixed-point estimate follows from graph closure alone.

This connects provenance to behavior under explicit assumptions; it does not prove that a real machine-learning model has forgotten a source. A complete unlearning theorem must additionally state the source-free counterfactual, final model-output metric, capability-retention obligations, and the accuracy of the reprocessing procedure.

---

## Final disposition

All 18 registered questions in these two phases now have a defined mathematical/specification-level disposition. The following are deliberately retained as later validation obligations rather than unresolved mathematical definitions:

1. Instantiating the sensitivity certificate on the actual RAIA architecture.
2. Validating that a future provenance recorder satisfies edge soundness and coverage completeness.
3. Obtaining lineage from external providers or acknowledging their opaque boundary.
4. Measuring actual reprocessing residuals and retained capabilities after a real unlearning operation.
5. Making no novelty claim until a narrower result has passed a systematic literature comparison and independent review.

No RAIA component was implemented or trained as part of these resolutions.