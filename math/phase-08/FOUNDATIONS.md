# Phase 08 — Mathematical Foundations

## 1. Universe and state

Let \(\mathcal X\) be a universe of immutable, versioned artifact identifiers. A state is
\[
S=(A,B)\in\mathcal P(\mathcal X)\times\mathcal P(\mathcal X),
\]
where \(A\) is the active set and \(B\) is the permanently blocked (tombstoned) set. A well-formed state satisfies \(A\cap B=\varnothing\). Version-specific identity is required: a revoked identifier is never recycled for a different artifact.

This is an artifact-membership abstraction. It does not, by itself, model logical skill slots, artifact content, mutable aliases, replicas outside the declared state boundary, or every causal dependency.

## 2. Revocation and replacement

For revoked identifiers \(F\subseteq\mathcal X\) and candidate replacement identifiers \(N\subseteq\mathcal X\), define
\[
T_{F,N}(A,B)
=
\left(
(A\setminus F)\cup\bigl(N\setminus(B\cup F)\bigr),
B\cup F
\right).
\]
Define
\[
\mathcal R_F(S):=T_{F,\varnothing}(S),
\qquad
\mathcal P_{F\to N}(S):=T_{F,N}(S).
\]
Thus revocation is the special case of replacement with no additions. Candidate identifiers that are already blocked or are revoked by this operation are filtered out. In normal use, candidates are fresh, versioned identities disjoint from the currently active and blocked sets.

## 3. Invariants and fixed points

**Lemma 3.1 (Blocked-set monotonicity).**
\[
B\subseteq \pi_B(T_{F,N}(A,B))=B\cup F.
\]
A transition never removes a tombstone.

**Lemma 3.2 (Consistency preservation).** If \(A\cap B=\varnothing\), then
\[
\bigl((A\setminus F)\cup(N\setminus(B\cup F))\bigr)
\cap(B\cup F)=\varnothing.
\]
*Proof.* The old active part excludes \(F\) and was disjoint from \(B\). The candidate part explicitly excludes \(B\cup F\). Both parts are therefore disjoint from the new blocked set. \(\square\)

**Theorem 3.3 (Idempotence and fixed-point property).**
\[
T_{F,N}(T_{F,N}(S))=T_{F,N}(S).
\]
Every state in the image of the operator is a fixed point of that operator. In particular,
\[
\mathcal R_F(\mathcal R_F(S))=\mathcal R_F(S).
\]
*Proof.* After one application, the blocked component is \(B'=B\cup F\). Reapplying gives \(B'\cup F=B'\). Removing \(F\) again does not change the active set, and \(B'\cup F=B'\) leaves the candidate filter unchanged. Thus neither component changes. \(\square\)

## 4. Exact composition identity

**Theorem 4.1 (Two-operation composition).** For all \(F_1,F_2,N_1,N_2\subseteq\mathcal X\),
\[
T_{F_2,N_2}(T_{F_1,N_1}(A,B))
=
T_{F_1\cup F_2,N_1\cup N_2}(A,B).
\]

*Proof.* The blocked component is
\[
(B\cup F_1)\cup F_2=B\cup(F_1\cup F_2).
\]
The active component expands to
\[
\begin{aligned}
&((A\setminus F_1)\cup(N_1\setminus(B\cup F_1)))\setminus F_2\\
&\quad{}\cup(N_2\setminus(B\cup F_1\cup F_2))\\
&=(A\setminus(F_1\cup F_2))\\
&\quad{}\cup(N_1\setminus(B\cup F_1\cup F_2))\\
&\quad{}\cup(N_2\setminus(B\cup F_1\cup F_2))\\
&=(A\setminus(F_1\cup F_2))
 \cup((N_1\cup N_2)\setminus(B\cup F_1\cup F_2)).
\end{aligned}
\]
This is the active component of the right-hand side. \(\square\)

**Corollary 4.2 (Commutativity).**
\[
T_{F_2,N_2}\circ T_{F_1,N_1}
=
T_{F_1,N_1}\circ T_{F_2,N_2}.
\]
This equality belongs to the artifact-membership algebra; it is not an unrestricted claim about arbitrary domain-level replacements.

**Corollary 4.3 (Revocation composition).**
\[
\mathcal R_{F_2}\circ\mathcal R_{F_1}
=\mathcal R_{F_1\cup F_2}.
\]

## 5. Finite-sequence normal form and confluence

For a finite sequence \(\sigma=((F_1,N_1),\ldots,(F_k,N_k))\), define
\[
F_\sigma=\bigcup_{i=1}^k F_i,\qquad
N_\sigma=\bigcup_{i=1}^k N_i.
\]

**Theorem 5.1 (Canonical sequence normal form).**
\[
T_{F_k,N_k}\circ\cdots\circ T_{F_1,N_1}
=T_{F_\sigma,N_\sigma}.
\]
*Proof.* Induct on \(k\), using Theorem 4.1 for the induction step. \(\square\)

**Corollary 5.2 (Batch confluence).** Two finite operation sequences with the same aggregate revoked set and the same aggregate candidate-addition set reach exactly the same membership state from a common initial state. Every permutation of one fixed finite batch is therefore equivalent at the artifact-membership level.

This is a normal-form result for the stated transition system. It is not a confluence theorem for arbitrary RAIA software transformations or arbitrary replacement semantics.

## 6. Provenance and semantic no-resurrection

Identifier tombstones stop an old identifier from becoming active again. They do not, by themselves, stop a newly minted identifier from containing or depending on revoked information.

Let \(G=(V,E)\) be a directed provenance graph. Let \(\operatorname{Desc}_G(F)\) denote the transitive descendant closure of revoked roots \(F\), including the roots. For a system-level claim, use the closure-expanded affected set
\[
F^\star=\operatorname{Desc}_G(F)\cap\mathcal X_{\mathrm{persist}}.
\]
The system-level interpretation requires:

1. **Complete in-scope lineage:** every persistent descendant that can carry influence from a revoked artifact is represented with sound edge semantics.
2. **Closure before activation:** a new candidate is registered and checked before activation. If it is a descendant of a blocked source, it must itself be blocked or rebuilt to remove that dependency.
3. **Versioned identities:** a revoked identifier is never reused.
4. **State-boundary completeness:** replicas, indexes, caches, checkpoints, exports, and downstream copies covered by the claim are accounted for.
5. **Treatment correctness:** an allowed replacement is independently sourced or has a valid certificate that its content no longer depends on revoked influence.

Under these premises, applying the algebra to \(F^\star\), and registering future descendants before activation, prevents a revoked identifier or known in-scope derivative from returning to the active set. Computing graph reachability does not prove that the graph is complete.

## 7. When confluence fails: logical-slot semantics

A skill catalogue may be a partial map \(M:\mathcal K\rightharpoonup\mathcal X\), where \(M(k)\) is the selected version in logical slot \(k\). A write \(W_{k\mapsto n}\) assigns \(n\) to slot \(k\). If \(n_1\ne n_2\), then
\[
W_{k\mapsto n_2}(W_{k\mapsto n_1}(M))
\ne
W_{k\mapsto n_1}(W_{k\mapsto n_2}(M)).
\]
The last assignment wins. Thus unrestricted same-slot writes are not commutative and are not confluent.

Useful sufficient conditions for restoring a guarantee are disjoint write sets, identical same-slot writes, or a separately specified deterministic join/conflict-resolution operation with its own proved algebraic properties. A last-writer-wins policy is not a proof that the underlying writes commute.

A second counterexample is a provenance gap: a new identifier can be active even though it was derived from revoked information, if the relevant dependency edge is missing or registered only after activation. The identifier-level theorem may still hold while semantic no-resurrection fails.

## 8. Scope and limits

The transition gives an abstract selective update to an affected artifact set; it does not prove an implementation cost advantage. Complexity depends on indexing, closure computation, tombstone storage, and propagation. Those are later computational questions.

No general confluence claim is made for arbitrary transformations, same-slot writes, hidden side effects, mutable aliases, unversioned identities, incomplete lineage, or semantically contaminated replacements. These are mathematical specifications, not evidence that a deployed RAIA system already satisfies their premises.
