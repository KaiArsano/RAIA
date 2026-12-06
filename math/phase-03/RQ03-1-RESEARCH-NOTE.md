# RQ03-1 — Lineage-Constrained Predictive Memory

**Assessment:** 2026-12-04  
**Disposition:** Restricted mathematical results proved; **no new theorem-level novelty claim established**.  
**Purpose:** Correct the initial RQ03-1 formulation, prove the strongest safe finite-alphabet results, and isolate the remaining research gap.

## 1. Executive conclusion

The follow-on question was whether exact lineage retention, a changing future-query family, and recursive predictive-memory updates yield a genuinely new coupled theorem.

The investigation produced four valid results:

1. The coarsest exact representation preserving a full future-query profile and an exact lineage record is the paired state \((S,L)\). This is a direct extension/product of predictive sufficiency and is not claimed as novel.
2. When lineage must be losslessly recovered and predictive state may be compressed, the one-shot information cost is
   \[
   R(D)=H(L)+\inf_{P(\widehat S\mid S,L):\,\mathbb E d(S,\widehat S)\leq D}
                         I(S;\widehat S\mid L).
   \]
   This is conditional rate-distortion with a lossless component, not a new rate-distortion principle.
3. In the causal sequential information objective, the exact lineage contribution at time \(t\) is the *unpredicted lineage innovation* \(H(L_t\mid\widehat S^{t-1},L^{t-1})\), plus a predictive-information term conditioned on the full lineage history. This is a chain-rule identity; it is not an operational achievability theorem.

4. The deterministic all-continuations quotient that preserves every declared future-query law and future lineage output is right-invariant under appending a common input, so it admits a well-defined deterministic update. This is a Myhill–Nerode-style behavioral minimization and is not claimed as novel.

A proposed additive formula \(R_{\rm lineage}+R_{\rm predictive}\), using independent marginal rates, is false in general. Predictive and lineage information can overlap substantially. The correct conditional expression accounts for that overlap.

**Novelty verdict:** these results are mathematically useful for RAIA's specification, but their proofs follow from established predictive-state, conditional rate-distortion, and mutual-information identities. No new theorem is claimed. The unresolved problem is a tight operational converse/achievability characterization for arbitrary recursively propagating encoders under time-varying query schedules and exact evolving hypergraph provenance.

## 2. Model and definitions

Work first with finite alphabets; this avoids measurable-selection issues and makes the statements directly testable.

Let:
- \(H\) be a finite history variable;
- \(\mathcal Q\) be a finite, declared set of admissible future query schedules (a schedule may switch queries at later steps);
- \(F_q\) be the future response trace for schedule \(q\), including the query identifiers, outcomes, and newly generated lineage increments;
- \(L=\lambda(H)\) be the exact registered lineage state at the current time.

The *full query-profile predictive state* is the tuple of conditional laws
\[
S=s(H):=\bigl(P(F_q\in\cdot\mid H)\bigr)_{q\in\mathcal Q}.
\tag{2.1}
\]
The query schedules include every future switch that the specification permits. A state defined only for the current query subset is not a state for future query switching.

A deterministic memory representation is \(Z=\phi(H)\). It preserves the specified predictive information exactly when
\[
P(F_q\in\cdot\mid H)=P(F_q\in\cdot\mid Z)
\quad\text{a.s. for every }q\in\mathcal Q,
\tag{2.2}
\]
and it preserves lineage exactly when \(L\) is a function of \(Z\), equivalently \(H(L\mid Z)=0\).

For approximate prediction, let \(\widehat S\) be a reconstructed query profile and let \(d(S,\widehat S)\) be a declared distortion. One useful choice is the maximum total-variation discrepancy across query schedules:
\[
d(S,\widehat S)=\max_{q\in\mathcal Q}
  \operatorname{TV}\bigl(S_q,\widehat S_q\bigr).
\tag{2.3}
\]
This controls every bounded utility of every declared query; it says nothing about queries outside \(\mathcal Q\).

## 3. Theorem 1 — minimal exact marked predictive state

**Theorem 1 (coarsest exact predictive-and-lineage representation).**  
Let \(H,F_q,L,S\) be as above. Define
\[
J(H):=(S(H),L(H)).
\tag{3.1}
\]
Then:

1. \(J\) exactly preserves every future-query law in \(\mathcal Q\) and the exact lineage \(L\).
2. Every deterministic representation \(Z=\phi(H)\) satisfying (2.2) and exact lineage recovery determines \(J\): there exists a function \(g\) on the range of \(Z\) such that \(J=g(Z)\) almost surely.
3. Therefore \(J\) is the coarsest exact deterministic representation for the declared pair of requirements, up to relabelling of its values.

**Proof.**

For each query \(q\) and future event \(A\), define
\[
S_q(A)=P(F_q\in A\mid H).
\]
Condition (2.2) states that this conditional probability is also measurable with respect to \(Z\). Since the alphabets are finite, each coordinate \(S_q(A)\) is a function of \(Z\); hence \(S\) is a function of \(Z\). Exact lineage recovery similarly makes \(L\) a function of \(Z\). Thus \(J=(S,L)\) is a function of \(Z\), proving item 2.

Conversely, because \(S\) is the conditional law of each \(F_q\) given \(H\), the tower property gives
\[
P(F_q\in A\mid S,L)
=\mathbb E[P(F_q\in A\mid H)\mid S,L]
=\mathbb E[S_q(A)\mid S,L]
=S_q(A).
\]
The final equality holds because \(S_q(A)\) is a coordinate of \(S\). Thus conditioning on \((S,L)\) preserves all specified future laws, and \(L\) is explicitly one of its coordinates. This proves item 1. Item 3 follows because every other exact representation must refine the partition induced by \(J\). \(\square\)

**Scope.** This theorem says what a sufficient representation must contain. It does not prove the state is finite, small, efficiently computable, or novel. In general \(S\) can be measure-valued or have infinitely many distinct values. The result is a direct product/sufficient-statistic consequence of predictive-state minimality.

## 4. Theorem 2 — exact lineage plus lossy predictive coding

A correct information-rate formula must condition the predictive code on lineage rather than add two independently optimized marginal rates.

**Theorem 2 (lossless-lineage conditional rate-distortion identity).**  
Let \(H,S,L\) be finite random variables with \(S=s(H)\) and \(L=\lambda(H)\). Fix a finite reconstruction alphabet \(\widehat{\mathcal S}\), a distortion function \(d:\mathcal S\times\widehat{\mathcal S}\to\mathbb R\), and a threshold \(D\). Let the message alphabet \(M\) range over all finite alphabets. Define
\[
R(D):=\inf I(H;M),
\]
where the infimum ranges over all finite-message stochastic encoders \(P(M\mid H)\) and deterministic decoders \(\delta_L,\delta_S\), with \(\delta_L:M\to\mathcal L\) and \(\delta_S:M\to\widehat{\mathcal S}\), satisfying
\[
\delta_L(M)=L\quad\text{almost surely},\qquad
\widehat S:=\delta_S(M),\qquad
\mathbb E[d(S,\widehat S)]\leq D.
\]
Assume this feasible encoder/decoder class is nonempty. Then
\[
\boxed{
R(D)=H(L)+
\inf_{\substack{P(\widehat S\mid S,L),\ \widehat S\in\widehat{\mathcal S}\\
                 \mathbb E d(S,\widehat S)\leq D}}
       I(S;\widehat S\mid L).
}
\tag{4.1}
\]

**Proof.**

*Converse.* For any feasible encoder/decoder, \(L\) and \(\widehat S\) are both functions of \(M\). Data processing gives
\[
I(H;M)\geq I(S,L;M)
\geq I(S,L;L,\widehat S).
\]
Since \(L\) is included in the decoder output,
\[
I(S,L;L,\widehat S)
=H(L)+I(S;\widehat S\mid L).
\]
The induced joint law of \((S,L,\widehat S)\) has a conditional channel \(P(\widehat S\mid S,L)\) satisfying the same distortion constraint. Taking the infimum yields the lower bound in (4.1).

*Achievability.* Choose any conditional channel \(P(\widehat S\mid S,L)\) satisfying the distortion constraint, and let the encoder message be \(M=(L,\widehat S)\). This recovers \(L\) exactly. Since \(M\) is generated from \(H\) only through \((S,L)\),
\[
I(H;M)=I(S,L;M)
=H(L)+I(S;\widehat S\mid L).
\]
Taking the infimum gives the reverse inequality. \(\square\)

For the zero-distortion corollary, additionally take \(\widehat{\mathcal S}=\mathcal S\) and assume \(d(s,\widehat s)\geq0\), with \(d(s,\widehat s)=0\) only when \(s=\widehat s\). Then \(D=0\) forces \(\widehat S=S\) almost surely, and
\[
R(0)=H(L)+H(S\mid L)
=H(S,L)
=H(S)+H(L\mid S).
\tag{4.2}
\]
The extra lineage information beyond the predictive state is \(H(L\mid S)\), not \(H(L)\) in general.

The gain over independently coding the two exact components is
\[
H(S)+H(L)-H(S,L)=I(S;L).
\tag{4.3}
\]
For nonzero distortion, the analogous saving relative to coding \(S\) without lineage side information is \(R_S(D)-R_{S\mid L}(D)\), which depends on the joint distribution and the chosen distortion.

**Novelty status:** (4.1) is the standard conditional rate-distortion reduction for a losslessly decoded component. It is a useful RAIA identity, not a new information-theoretic theorem.

## 5. Correction: conditional independence does not imply additive rates

A tempting assumption is
\[
L\perp F\mid S.
\tag{5.1}
\]
When \(S=P(F\mid H)\) and \(L\) is a function of \(H\), (5.1) already follows from predictive sufficiency: once the conditional future law \(S\) is fixed, the history (and hence its lineage function) gives no further information about \(F\).

But (5.1) says **nothing** about whether \(S\) and \(L\) are independent. It therefore cannot justify
\[
R(D)=R_L(0)+R_S(D)
\]
with separate marginal rate terms.

**Counterexample.** Let \(S=L=F\sim\mathrm{Bernoulli}(1/2)\). Then (5.1) holds, because \(S\) determines both \(L\) and \(F\). However,
\[
H(S,L)=1,\qquad H(S)+H(L)=2.
\]
The exact joint code needs one bit; coding the two marginal fields separately needs two. The naive additive formula is wrong by one bit.

By contrast, for independent uniform bits \(S\) and \(L\), \(H(S,L)=2=H(S)+H(L)\). For partial dependence, the difference is exactly the mutual information \(I(S;L)\).

The finite Python and SageMath fixtures reproduce all three cases using rational probabilities.

## 6. Sequential causal identity for cumulative lineage

The one-shot formula does not by itself solve recursive coding. There is, however, a useful exact decomposition of the usual nonanticipative information objective.

Let \(W_t=(S_t,L_t)\), and let \(\widehat W_t=(\widehat S_t,L_t)\), so lineage is decoded exactly at each stage. Suppose lineage is cumulative: \(L_t\) determines the entire prefix \(L^t=(L_1,\ldots,L_t)\). Put
\[
\widehat W^{t-1}=(\widehat S^{t-1},L^{t-1}).
\]
Then
\[
\boxed{
I(W^t;\widehat W_t\mid\widehat W^{t-1})
=
H(L_t\mid\widehat S^{t-1},L^{t-1})
+
I(S^t;\widehat S_t\mid\widehat S^{t-1},L^t).
}
\tag{6.1}
\]

**Proof.** Apply the mutual-information chain rule, first separating \(L^t\):
\[
\begin{aligned}
I(S^t,L^t;\widehat S_t,L_t\mid\widehat W^{t-1})
&=I(L^t;\widehat S_t,L_t\mid\widehat W^{t-1})\\
&\quad+I(S^t;\widehat S_t,L_t\mid\widehat W^{t-1},L^t).
\end{aligned}
\]
Because \(L_t\) is part of the decoder output and determines \(L^t\), the first term is \(H(L^t\mid\widehat W^{t-1})=H(L_t\mid\widehat W^{t-1})\). Given \(L^t\), the value \(L_t\) is already known, so the second term reduces to \(I(S^t;\widehat S_t\mid\widehat W^{t-1},L^t)\). This is exactly (6.1). \(\square\)

The first term is the **unpredicted lineage innovation**: provenance bits not already determined by the decoder's previous predictive reconstructions and lineage state. The second is the predictive coding cost after conditioning on all lineage information. The identity shows the correct coupling, but is only a chain-rule identity for the nonanticipative information functional. An operational causal coding theorem requires a separate achievability/converse argument and explicit source assumptions.

## 7. Query-switching obstruction

A representation sufficient only for the current query set need not survive a later query-family change.

Let two histories \(h_0,h_1\) have the same lineage and the same answer law for today's query \(q_0\), which always returns zero. Suppose a later permitted query \(q_1\) returns a hidden history bit: \(q_1(h_0)=0\), \(q_1(h_1)=1\). A memory that merges \(h_0,h_1\) is sufficient for \(q_0\) but cannot answer \(q_1\) after the query family switches. The finite fixtures verify this collision.

The fix is to define the predictive profile over the **entire declared continuation/query family**, not just today's subset. For a stochastic stream with future query identifiers and lineage increments included in the future trace, the full-future conditional law updates by conditioning on the next marked observation (regular conditional disintegration). This is the known full-future predictive-state construction; it can be infinite-dimensional and does not guarantee a compact state.

## 7.1 The update-closed marked continuation quotient

The one-shot pair (S,L) is not by itself enough to guarantee recursive updates if its predictive profile covers only the current query set. The exact deterministic solution is to compare histories by **all future continuations**, with both future query laws and future lineage outputs included.

Let the input alphabet X include every event that can affect the future: observations, actions, and any permitted query-switch command. Histories are finite words h in X*. For each completed history h, let K_q(h) be the response law for a declared query q, and let L(h) be the registered lineage state. Define

\[
h \equiv_{\mathrm{mark}}h'
\quad\Longleftrightarrow\quad
\forall u\in\mathcal X^*,\ \forall q\in\mathcal Q:
\begin{cases}
K_q(hu)=K_q(h'u),\\
L(hu)=L(h'u).
\end{cases}
\tag{7.1}
\]

Here u ranges over every permitted finite continuation, so a future query-family switch is represented by a continuation input rather than silently excluded.

**Theorem 3 (minimal recursively updateable marked state).** The relation ≡mark is an equivalence relation and a right congruence:

\[
h\equiv_{\mathrm{mark}}h'
\implies
hx\equiv_{\mathrm{mark}}h'x
\quad\text{for every }x\in\mathcal X.
\tag{7.2}
\]

Consequently, the quotient state space X*/≡mark admits a well-defined deterministic update

\[
\delta([h],x)=[hx].
\tag{7.3}
\]

The current response-law and lineage readouts are well-defined on this quotient. Moreover, every deterministic representation that preserves both response laws and lineage for every permitted future continuation must refine this quotient. Thus it is the coarsest exact recursively updateable marked representation for the specified input and query semantics.

**Proof.** Reflexivity, symmetry, and transitivity follow coordinatewise from equality of the response laws and lineage values for every pair (u,q).

For right congruence, suppose h ≡mark h'. Fix an input x, continuation u, and query q. By (7.1), applied to the continuation xu,
\[
K_q(h(xu))=K_q(h'(xu)),\qquad L(h(xu))=L(h'(xu)).
\]
Associativity of word concatenation gives h(xu)=(hx)u and h'(xu)=(h'x)u. These are precisely the conditions (hx) ≡mark (h'x), proving (7.2).

If [h]=[h'], then h ≡mark h', and (7.2) shows [hx]=[h'x]. Hence (7.3) is independent of the chosen representative and defines a valid quotient update. Taking the empty continuation in (7.1) proves that the current response laws and lineage are constant on each quotient class, so the readouts are well-defined.

Finally, let Z(h) be any deterministic encoding exact for all future response-law and lineage outputs. If Z(h)=Z(h'), exactness says that every permitted continuation u and query q yield equal response laws and lineage after the same continuation. Therefore h ≡mark h'. Each fibre of Z is contained in one ≡mark-class, so every exact representation refines the quotient. □

This theorem gives a rigorous recursive-state construction under a strong but explicit specification: the full set of permitted future input sequences and query switches must be declared. It does not guarantee that the quotient is finite, computable, or compact. The Lean module RAIA.RQ03_1 formalizes the equivalence, quotient, well-defined appending update, and minimal refinement property.

**Novelty status:** the deterministic continuation-quotient theorem is a Myhill–Nerode-style behavioral minimization result. It is not claimed as novel; see the direct prior-art comparison in Section 8.
## 8. Closest literature and what remains open

| Work | Established result relevant here | Boundary relative to RQ03-1 |
|---|---|---|
| Selvitella, 2026-12-03, [DOI:10.1007/s10791-026-10905-4](https://doi.org/10.1007/s10791-026-10905-4) | Models persistent LLM projects as contextual transducers; proves context/history behavioral equivalence under all future inputs gives a minimal sufficient context state, and identifies the result as a Myhill–Nerode analogue | Directly covers the deterministic recursive history-quotient core. It does not explicitly add an exact provenance coordinate or stochastic rate-distortion objective; lineage as a marked output is a direct extension, not on its own a novelty result |
| Wang & Dai, 2026, [arXiv:2609.01131](https://arxiv.org/abs/2609.01131) | Source-induced predictive state is minimal for exact prediction; fixed-horizon states may fail under horizon shift; full-future state is recursively closed | No exact lineage coding or joint lineage/prediction rate theorem |
| Alvarez, 2026, [arXiv:2610.13881](https://arxiv.org/abs/2610.13881) | Current readout can omit evidence needed by future updates; exact continuation-state dimensions are derived for ridge regression, polynomial losses, and attention | No dynamic provenance or query-family lineage constraint |
| Kim, 2026, [arXiv:2605.25085](https://arxiv.org/abs/2605.25085) | Sequential Wyner–Ziv/KV-cache bounds and a tight scaling result for suffix-only policies under additional assumptions | The paper explicitly leaves open whether general recurrent/propagating summaries can beat its suffix-only scaling |
| Xu, 2026, [arXiv:2606.16592](https://arxiv.org/abs/2606.16592) | Closure-preserving rate-distortion and a core/hypergraph-entropy characterization for reversible logging | Static finite fact-base closure semantics, not sequential predictive query laws |
| Armstrong, 2026, [arXiv:2604.26744](https://arxiv.org/abs/2604.26744) | Source-side sufficiency can reduce an information-bottleneck problem exactly, with a rate reduction from within-fibre variation | Static task-conditioned information bottleneck, not recursive lineage |

The cited works include arXiv preprints and the peer-reviewed Selvitella article in Discover Computing (published 2026-12-03). Selvitella's contextual-transducer result is especially close to Theorem 3: its article defines behavioral equivalence over all future input-output continuations and identifies the project context as a minimal quotient, explicitly relating it to Myhill–Nerode. These are prior-art sources, not external peer review of this RAIA note.

The strongest remaining question is:

> For a finite-alphabet or otherwise explicitly constrained source, characterize the operational minimum rate of a **recursively propagating** encoder whose decoder must recover a growing provenance hypergraph exactly and preserve a changing family of future query laws within a uniform distortion bound. Can one prove a tight converse/achievability result that is not merely the general nonanticipative rate-distortion functional with an infinite penalty for lineage errors?

The existing sequential rate-distortion literature covers broad causal source coding; the open part is not merely to write its distortion as a pair. A novelty claim would require a new structural condition, tight bound, or impossibility theorem for the recurrently updated lineage/query coupling. No such theorem has been established here.

## 9. Verification

- [Lean 4 marked-state theorem](verification/lean/RAIA/RQ03_1.lean): proves that the pair of predictive profile and lineage is exact and that every other exact deterministic marked encoding refines it.
- [Python finite checks](verification/python/rq03_1_lineage_predictive.py): exact rational probabilities, entropy decomposition examples, false-additivity counterexample, and query-switching collision.
- [SageMath finite checks](verification/sage/rq03_1_lineage_predictive.sage): independent rational-probability reconstruction of the same cases.

The finite tests validate examples and identities; they do not prove the general information-theoretic results. No measured storage savings, production RAIA implementation, causal attribution, or skill-transfer guarantee is claimed.

## 10. Final disposition

- **Proved:** exact minimal marked predictive/lineage statistic; one-shot conditional rate-distortion identity; sequential lineage-innovation chain-rule identity; and an update-closed marked continuation quotient.
- **Refuted:** a general additive rate formula based only on \(L\perp F\mid S\).
- **Not proved:** a new coupled operational rate-distortion theorem for arbitrary recurrent encoders with switching queries and exact evolving provenance.
- **Novelty:** **not established**. The continuation-quotient theorem is directly covered in its deterministic core by Selvitella's 2026 contextual-transducer/Myhill–Nerode result; adding exact lineage as a marked output is a direct output augmentation. The rate and chain-rule identities are standard conditional rate-distortion and information identities. The full stochastic operational theorem for arbitrary recurrent encoders with switching queries and exact evolving provenance remains open.
