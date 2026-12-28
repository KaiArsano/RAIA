# Phase 07 — Selective Forgetting and Mathematical Unlearning

## State and reference experiment

Let the declared persistent state be
\[
S=(\theta,M,K,G,O,C,I)\in\mathcal S,
\]
representing model parameters, external memory, skills, provenance/dependencies, optimizer and scheduler state, checkpoints/caches, and indexes/replicas. This is a declared modelling boundary, not a claim that a production implementation has exposed every object.

Let \(D=(d_1,\ldots,d_n)\) be an indexed dataset and \(F\subseteq\{1,\ldots,n\}\) the revoked indices. The retained sequence \(D_{-F}\) removes exactly those indices while preserving the relative order of the remainder. Index identity matters where values repeat. A randomized learning algorithm \(A\) induces a law \(\mu_D\) on \(\mathcal S\); an unlearning procedure \(U\) induces a post-request law \(\nu_{D,F}\). The algorithm, randomness, ordering convention, and state boundary are part of the reference experiment.

## Definitions

For probability laws \(\mu,\nu\) on a common measurable space,
\[
d_{\mathrm{TV}}(\mu,\nu)=\sup_{B\in\mathcal F}|\mu(B)-\nu(B)|.
\]
On a finite space this is one half the \(L^1\) distance between probability mass functions.

**Exact unlearning:** \(U\) exactly unlearns \(F\) from \(D\), relative to \(A\) and \(\mathcal S\), iff
\[
\nu_{D,F}=\mu_{D_{-F}}.
\]

**Approximate unlearning:** for \(0\leq\varepsilon\leq1\), it \(\varepsilon\)-approximately unlearns iff
\[
d_{\mathrm{TV}}(\nu_{D,F},\mu_{D_{-F}})\leq\varepsilon.
\]
The comparison is distributional and algorithm-relative, not pointwise equality of two separately sampled states.

## Projection and utility

**Lemma (data processing).** For a measurable map \(\phi:\mathcal S\to\mathcal Y\),
\[
d_{\mathrm{TV}}(\phi_\#\nu,\phi_\#\mu)\leq d_{\mathrm{TV}}(\nu,\mu).
\]
Proof: any measurable target event has a measurable preimage, which is one of the events in the supremum defining TV.

**Lemma (bounded score).** If \(f:\mathcal S\to[0,1]\) is measurable, then
\[
|\mathbb E_\nu f-\mathbb E_\mu f|\leq d_{\mathrm{TV}}(\nu,\mu).
\]
Proof: use \(\mathbb E f=\int_0^1\Pr(f>t)\,dt\) and bound each event-probability difference by TV.

Thus an \(\varepsilon\)-certificate transfers to each declared bounded capability score. If clean retained-data retraining has expected score at least \(b\), the post-unlearning score is at least \(b-\varepsilon\). The clean-utility premise is separate.

The converse of projection is false. If the visible coordinate is always zero under both laws, but a hidden persistent coordinate is zero under one law and one under the other, visible marginals match while full-state TV is one.

## Heterogeneous component composition

Let \(K_i(h,\cdot)\) and \(L_i(h,\cdot)\) be clean and unlearning component kernels conditional on the complete prior history \(h\). Assume, for every reachable common history,
\[
d_{\mathrm{TV}}(K_i(h,\cdot),L_i(h,\cdot))\leq\varepsilon_i.
\]
This is stronger than comparing unconditional marginals; the history must include shared dependencies.

A Markov kernel contracts TV: for each output event \(B\), the function \(x\mapsto K(x,B)\) is measurable and valued in [0,1], so the bounded-score lemma applies.

**Theorem (hybrid composition).** For a finite sequence of component kernels with the uniform conditional bound, the clean and unlearning joint laws satisfy
\[
d_{\mathrm{TV}}(\nu_{1:m},\mu_{1:m})\leq\min(1,\sum_{i=1}^m\varepsilon_i).
\]
Proof: replace the kernels one at a time to form adjacent hybrid experiments. The discrepancy at component \(i\) is at most \(\varepsilon_i\); the identical suffix kernels contract TV. The triangle inequality sums the adjacent discrepancies. No independence assumption is needed.

## Dependency-aware theorem

Let \(G=(V,E)\) be a declared directed dependency graph and \(C_G(F)\) the transitive descendant closure of revoked roots, including the roots. Let \(V_{\mathrm{persist}}\) enumerate all persistent components in the declared state boundary.

Assume (1) every persistent component that may depend on a revoked root is represented in the graph and included in its closure; (2) edge semantics and capture completeness are sound and complete within scope; (3) every affected persistent component is rebuilt against retained data or covered by a valid conditional certificate; (4) unaffected components have identical clean and unlearning kernels; and (5) all side effects are inside the declared state boundary.

Then
\[
d_{\mathrm{TV}}(\nu_{D,F},\mu_{D_{-F}})
\leq\min(1,\sum_{i\in C_G(F)\cap V_{\mathrm{persist}}}\varepsilon_i).
\]
This follows by applying the hybrid theorem to all persistent components, assigning zero discrepancy to unaffected components. The bounded-score lemma gives the corresponding expected-capability bound.

This theorem is conditional mathematics. It does not prove that a real lineage graph captures every influence path or that empirical component certificates are valid.

## Limitations and open problems

- Hidden optimizer, cache, checkpoint, adapter, or memory state can invalidate an output-only claim.
- Equal component marginals do not imply equal joint laws; correlations may differ.
- An omitted descendant invalidates the treatment-coverage premise.
- Remote replicas, downstream models, and external indexes outside the declared boundary are not covered.
- A one-shot state-law guarantee is not automatically a guarantee for adaptive release transcripts.
- Closeness to retained-data retraining does not establish that the retained-data model is useful.

Open work: operationally validate lineage semantics, obtain useful conditional certificates under dependence, account for adaptive releases, and certify all persistent side effects.
