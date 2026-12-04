# Phase 02 — Data Provenance and Dependency Mathematics

**Status:** Graph-level mathematical foundation and conditional closure guarantees complete; real-world provenance capture remains open.  
**Dependency:** Phase 00 mathematical universe and Phase 01 module/behavior distinctions.  
**Scope:** Provenance objects, directed hypergraphs, dependency closure, minimality, soundness/completeness boundaries, and finite verification. No RAIA implementation or model training.

## 1. Objective and boundary

Phase 02 formalizes how information and artifacts are derived from earlier artifacts, how a target source can be traced through registered dependencies, and which downstream artifacts must be examined after a revocation request.

The primary output is a **registered dependency closure**. It is a candidate set for inspection and later selective-revocation reasoning. It is not itself a deletion operation, a proof of causal influence, or a proof that a model has forgotten information.

The key distinctions are:

1. **Use is not automatically derivation.** An artifact's participation in an activity does not by itself prove that it influenced every output of that activity.
2. **A graph path is a registered dependency path.** Its interpretation depends on what the edges mean and how completely they were captured.
3. **An affected closure is an inspection boundary.** Membership does not mean the artifact must be deleted; it means the artifact must be examined under the stated dependency semantics.
4. **A complete provenance record is an assumption to justify.** It must not be silently inferred from the existence of a graph.

## 2. Artifact and activity spaces

Let \(V\) be the set of artifact identifiers within a declared system boundary. An artifact may be a raw datum, dataset version, transformed record, feature, embedding, model parameter state, checkpoint, optimizer state, memory item, skill representation, index, cache, or deployed model. This list is illustrative, not exhaustive.

Let \(A\) be a set of activity identifiers. An activity may consume artifacts and generate artifacts. Time, responsible agents, versions, transformation parameters, and evidence can be attached as metadata.

Phase 02 distinguishes the artifact graph from a full provenance record. A fuller record can contain:
- artifact entities \(V\);
- activities \(A\);
- usage relations linking an activity to consumed artifacts;
- generation relations linking an activity to produced artifacts;
- derivation claims between artifacts;
- agents and responsibility records;
- temporal and version information.

This is compatible with the conceptual separation made by the W3C PROV data model. PROV's core relations are binary, while its expanded forms allow additional activity, usage, and generation details. RAIA's directed hyperedge is a mathematical abstraction for a single activity that jointly consumes a finite input set and produces an output; it is not a claim that the W3C core itself defines all derivations as hyperedges.

## 3. Directed provenance hypergraph

A Phase 02 derivation hyperedge is:
\[
e=(I_e,a_e,o_e),
\qquad
I_e\in\mathcal P_f^+(V),\quad a_e\in A,\quad o_e\in V,
\]
where \(I_e\) is a finite set of input artifacts, \(a_e\) is the activity, and \(o_e\) is the output artifact.

A finite provenance hypergraph is:
\[
G=(V,A,E),
\qquad
E\subseteq\mathcal P_f^+(V)\times A\times V.
\]

Here \(\mathcal P_f^+(V)\) denotes the nonempty finite subsets of \(V\). A derivation hyperedge records at least one used/influencing input and one output. An artifact generated without an input dependency is represented as a source artifact with no incoming derivation edge, rather than as an empty-input derivation hyperedge. The finite-set semantics mean that input order and duplicate listing are not part of the mathematical identity of the input collection.

An artifact with no recorded incoming derivation can be treated as a source artifact in the current graph. A source artifact need not be globally original; it may simply be outside the declared observation boundary.

### 3.1 Derivation semantics must be justified

A recorded derivation edge is not merely a record that an input and output appeared in the same pipeline step. The edge semantics must assert that the input is a potential source of influence on the output under the declared abstraction.

This requirement follows an important distinction in W3C PROV: an activity's use of an entity and generation of another entity do not, by themselves, establish that the generated entity was derived from the used one. Some influence must be established. The method by which the influence is determined is application-specific and must be documented.

## 4. Direct dependency relation

For revocation closure, define a conservative one-step dependency relation:
\[
u\to_G v
\quad\Longleftrightarrow\quad
\exists e\in E:\;u\in I_e\ \land\ v=o_e.
\]

This projects each multi-input hyperedge to a relation from each declared input to the output. It preserves the fact that an output can have several jointly recorded inputs at the hyperedge level, while allowing standard reachability to be used for conservative impact propagation.

The relation has an **OR inspection rule**: if at least one input of a hyperedge is already in the candidate set, the output is added for inspection. This is intentionally conservative. Revoking one input may not require deleting the output, because the output may also contain information from other inputs; it does require examining the output's derivation and any replacement or recomputation options.

An **AND rule**, which adds an output only when all inputs are revoked, answers a different question. It is not the general inspection rule for a request to revoke one source, because one source may have contributed to a jointly derived artifact.

## 5. Reachability and revocation closure

Let \(F\subseteq V\) be a set of source identifiers requested for revocation. Let \(\to_G^\ast\) be the reflexive-transitive closure of the direct dependency relation. Define:
\[
\operatorname{Cl}_G(F)
=
\{v\in V:\exists f\in F,\ f\to_G^\ast v\}.
\]

The closure contains the requested sources and every artifact reachable by one or more registered dependency steps.

Equivalently, define the monotone operator:
\[
\Phi_F(S)
=
F\cup S\cup
\{o_e:\exists e\in E,\ I_e\cap S\ne\varnothing\}.
\]
Starting with \(C_0=F\), iterate \(C_{k+1}=\Phi_F(C_k)\). The least fixed point is the registered revocation closure.

For a finite artifact universe, this iteration stabilizes after at most \(|V|-|F|\) strict additions, because every non-stable iteration adds at least one previously absent artifact and no iteration removes an artifact. Cycles do not prevent termination: the sequence is monotone and bounded by the finite universe.

For an infinite artifact universe, the reachability definition remains meaningful. A finite termination bound is not claimed without a finiteness or other convergence assumption.

The closure is monotone in the source set:
\[
F\subseteq F'\Longrightarrow
\operatorname{Cl}_G(F)\subseteq\operatorname{Cl}_G(F').
\]
It is also idempotent:
\[
\operatorname{Cl}_G(\operatorname{Cl}_G(F))
=\operatorname{Cl}_G(F).
\]
These properties follow from reachability: enlarging the starting set cannot remove a path, and concatenating finite dependency paths yields another finite dependency path. Both are formally verified in Lean 4.

## 6. Least-closed-superset theorem

Call a set \(S\subseteq V\) **forward closed** when:
\[
u\in S\ \land\ u\to_G v
\quad\Longrightarrow\quad v\in S.
\]

**Theorem 02-A — Minimality of the registered dependency closure.**

For any provenance graph \(G\) and source set \(F\subseteq V\), \(\operatorname{Cl}_G(F)\) is the least forward-closed set containing \(F\), under set inclusion.

**Proof.**

First, reflexivity of \(\to_G^\ast\) gives \(F\subseteq\operatorname{Cl}_G(F)\).

Second, suppose \(u\in\operatorname{Cl}_G(F)\) and \(u\to_G v\). By the closure definition, there exists \(f\in F\) with \(f\to_G^\ast u\). Concatenating the final direct edge gives \(f\to_G^\ast v\), so \(v\in\operatorname{Cl}_G(F)\). Thus the closure is forward closed.

Third, let \(S\) be any forward-closed set with \(F\subseteq S\). Every vertex on a finite dependency path starting in \(F\) belongs to \(S\), by induction on path length. Hence \(\operatorname{Cl}_G(F)\subseteq S\).

The closure is therefore a forward-closed superset of \(F\) contained in every other forward-closed superset of \(F\). It is the least such set. \(\square\)

The theorem is a reachability/minimal-closure result. It is a useful formal property of the proposed RAIA representation, but it is not claimed as new graph theory.

### 6.1 Finite iteration bound

Suppose \(V\) is finite and \(F\subseteq V\). Every strict iteration of \(C_{k+1}=\Phi_F(C_k)\) adds at least one element of \(V\setminus C_k\). No element is added twice, and the initial set already contains \(F\). Therefore there can be at most \(|V|-|F|\) strict iterations. This argument does not require acyclicity; the finite test fixture deliberately includes a cycle.

## 7. Soundness, completeness, and interpretation

Let \(\rightsquigarrow\) denote the actual direct potential-influence relation within a declared system boundary.

**Edge soundness** means:
\[
u\to_G v\Longrightarrow u\rightsquigarrow v.
\]
A sound graph does not record false dependency edges under the selected influence semantics.

**Edge coverage completeness** means:
\[
u\rightsquigarrow v\Longrightarrow u\to_G v.
\]
A complete graph captures every in-scope direct potential dependency.

If both conditions hold for the declared system boundary, the graph's reachability closure equals the actual transitive potential-influence closure. If coverage completeness fails, the graph may omit affected descendants. If edges are deliberately interpreted as a conservative may-depend abstraction, false positives may be acceptable, but the result is then an over-approximation and must be labelled as such.

### 7.1 How edge errors affect closure

Let \(R\subseteq V\times V\) be the actual direct potential-influence relation under a fixed system boundary, and let \(\to_G\) be the registered relation.

- **Edge soundness:** \(\to_G\subseteq R\). Every registered edge is a valid potential-dependency edge. Then \(\operatorname{Cl}_G(F)\subseteq\operatorname{Cl}_R(F)\).
- **Coverage completeness:** \(R\subseteq\to_G\). Every actual in-scope direct dependency is registered. Then \(\operatorname{Cl}_R(F)\subseteq\operatorname{Cl}_G(F)\).
- **Exact edge relation:** If both inclusions hold, the direct relations and their closures are equal.

These implications are formalized in Lean 4. They are conditional theorems: Lean proves the implications from the soundness and coverage hypotheses; it does not prove that an external provenance-capture mechanism satisfies those hypotheses.

A missing-edge counterexample is immediate: if \(b\rightsquigarrow z\) is actual but the graph omits \((b,z)\), then \(z\notin\operatorname{Cl}_G(\{b\})\) although \(z\in\operatorname{Cl}_R(\{b\})\). A spurious-edge counterexample reverses the problem: if \((b,z)\in\to_G\) but \((b,z)\notin R\), the registered closure includes \(z\) when the actual closure does not.

Thus soundness prevents false-positive expansion, while coverage completeness prevents false-negative omissions. If capture intentionally records a conservative may-depend relation, it should prefer sound over-approximation and quantify its review cost.

The terms "complete provenance" and "sound provenance" must always be qualified by:
- the system boundary;
- the artifact types included;
- the time interval and versions covered;
- the activity types observed;
- the definition of potential influence;
- the collection and validation procedure.

No finite graph can certify the absence of dependencies outside its declared boundary merely because no path is present in the graph.

## 8. What closure does and does not establish

Membership in \(\operatorname{Cl}_G(F)\) establishes that an artifact is reachable from a requested source in the registered dependency relation. It means the artifact belongs in the impact-review set.

It does **not** establish:
- that every reachable artifact must be deleted;
- that the output changes under a counterfactual removal of the source;
- that the edge records causal contribution magnitude;
- that a checkpoint has forgotten the source;
- that a learned parameter can be attributed exactly to one datum;
- that unregistered, hidden, or external dependencies do not exist;
- that all copies or deployed versions are included.

Those questions require semantics and guarantees beyond reachability. Phase 01's output-level interference measures can later be used to describe behavior after a proposed update, but a graph path alone is not a behavioral proof.

## 9. Provenance records for learning systems

A useful RAIA provenance record may need to cover:
- source data and dataset versions;
- filtering, cleaning, normalization, augmentation, and feature construction;
- training runs, configurations, and software versions;
- parameter/checkpoint generations and optimizer state;
- embeddings, retrieval indexes, caches, and memory records;
- experience records and skills derived from them;
- model adapters, merged checkpoints, quantized versions, and deployments.

These are candidate artifact classes, not a claim that the current research has implemented or captured all of them.

A full record should preserve activity identity and version/time information. If multiple inputs jointly produced one artifact, the hyperedge should retain the input set instead of arbitrarily choosing a single source. Provenance may be refined to separate usage from influence, or to attach evidence and confidence to derivation claims.

## 10. Resolution of the Phase 02 open questions

All ten Phase 02 questions have a mathematical or specification-level disposition in the [open-problem resolution dossier](../phase-01-02/OPEN-PROBLEM-RESOLUTIONS.md).

1. **Derivation evidence:** typed USE, GENERATED, DERIVED, MAY-DEPEND, COPY, DEPLOY, and non-propagating metadata relations; usage alone is not derivation.
2. **Shared training aggregation:** each training step is a hyperedge from its consumed batch, prior model/optimizer state, code/configuration, environment, and randomness state to the next model/optimizer state and checkpoint.
3. **Stochastic lineage:** record PRNG algorithm/version and state/stream position; record realized entropy or mark the source opaque when replay cannot be reconstructed.
4. **Artifact identity:** versioned artifact/activity schemas distinguish source records, derived versions, replicas, and deployments.
5. **Incomplete traces:** confirmed and possible relation sets give lower and upper closure bounds when \(E^{-}\subseteq E_{\mathrm{actual}}\subseteq E^{+}\).
6. **Over-approximation cost:** upper closure is the least guaranteed review set and minimizes every nonnegative additive review cost.
7. **Cycles and relation types:** version derivation events; retain legitimate finite cycles; use edge-specific traversal policies for copies, deployments, usage, and attribution.
8. **External boundaries:** record providers as traced service nodes or opaque possible dependencies; unknown coverage forbids a completeness claim.
9. **Cross-layer completeness and novelty:** soundness and coverage completeness imply equality of registered and actual closure; broad C02-1 novelty claim withdrawn.
10. **Behavioral connection:** a DAG sensitivity recurrence translates local reprocessing residuals and edge Lipschitz constants into output-error bounds; fixed-point guarantees for cycles require contraction.

### Candidate C02-1 disposition

C02-1 is withdrawn as a novelty claim in its current broad form. Cross-layer provenance categories and reachability are established concepts. The resulting capture contract is retained as a future architecture/specification requirement, not as a claim that a real RAIA recorder already has complete lineage.

### 10.1 Precise cyclic fixed-point qualification

The DAG sensitivity theorem is proved by topological induction and does not require a fixed-point argument. A cyclic component requires a separate model. For the residual estimate, specify a complete metric space \((X,d)\), a self-map \(F:X\to X\), and a contraction factor \(q\in[0,1)\):
\[
d(F(x),F(y))\le qd(x,y)\quad\text{for all }x,y\in X.
\]
Banach's fixed-point theorem then supplies a unique \(x^*\) satisfying \(F(x^*)=x^*\). The residual must be measured at the approximate point:
\[
d(x,F(x))\le\rho.
\]
Using the triangle inequality and the contraction property,
\[
\begin{aligned}
d(x,x^*)
&\le d(x,F(x))+d(F(x),F(x^*))\\
&\le\rho+qd(x,x^*).
\end{aligned}
\]
Hence \((1-q)d(x,x^*)\le\rho\), and because \(1-q>0\),
\[
d(x,x^*)\le\frac{\rho}{1-q}.
\]

A different statement compares fixed points of two maps. If \(F\) has contraction factor \(q<1\), \(x_F=F(x_F)\), \(x_G=G(x_G)\), and \(\sup_z d(F(z),G(z))\le\eta\), then
\[
\begin{aligned}
d(x_F,x_G)
&=d(F(x_F),G(x_G))\\
&\le d(F(x_F),F(x_G))+d(F(x_G),G(x_G))\\
&\le qd(x_F,x_G)+\eta,
\end{aligned}
\]
so \(d(x_F,x_G)\le\eta/(1-q)\). Here \(\eta\) is a uniform operator perturbation, not an approximate fixed-point residual. These two hypotheses must not be conflated. No fixed-point guarantee follows from graph closure by itself.

## 11. Phase 02 acceptance boundary

The Phase 02 mathematical requirement is satisfied: the graph-level theory includes provenance evidence semantics, batch-transition lineage, versioned state/randomness lineage, artifact/activity schemas, uncertainty envelopes, cost-minimal conservative closure, cycle and relation-type policies, opaque external boundaries, and a conditional bridge from closure to behavioral error bounds.

Remaining obligations are production validation: checking edge soundness/coverage on an instrumented RAIA pipeline, instantiating provider/cache/replica/optimizer/deployment traces, and measuring reprocessing residuals after a real revocation. They are not claimed empirically complete. Graph closure alone is not a machine-unlearning guarantee.