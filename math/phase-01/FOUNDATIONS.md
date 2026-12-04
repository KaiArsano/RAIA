# Phase 01 — Modular Intelligence and Mathematical Separability

**Status:** Mathematical foundation and conditional guarantees complete; broader architecture theorem remains open.  
**Dependency:** Phase 00 mathematical universe and notation.  
**Scope:** Definitions, conditional propositions, counterexamples, and open problems. No RAIA implementation or model training.

## 1. Objective and boundary

Phase 01 asks whether the heterogeneous components of an intelligent system can be distinguished mathematically, updated locally, and shown to have bounded effects on behavior outside their intended task domains.

The central distinction is:

> A partition of parameters is a representation property. It is not, by itself, a behavioral-independence theorem.

The phase therefore separates four increasingly strong notions: coordinate modularity, update locality, computational dependency separation, and behavioral non-interference. The first two can be specified by construction. The latter two require assumptions about the complete computation, including shared representations, routing, aggregation, and any persistent state used by the output.

No statistical independence between parameter blocks is assumed. No assertion is made that a neural network can always be decomposed into perfectly isolated modules.

## 2. Task and output spaces

Let \(\mathcal J\) be a finite or countable set of task labels. For each \(j\in\mathcal J\), let \(X_j\subseteq X\) be the declared input domain of task \(j\). Domains may overlap. A task label is not assumed to determine a unique module.

Let \((Y,\Sigma_Y)\) be a measurable output space. A deterministic system is represented by a measurable map
\[
f_\theta:X\to Y.
\]
A randomized system is represented by an output kernel
\[
Q_\theta(\,\cdot\mid x)\in\mathcal P(Y,\Sigma_Y).
\]
A deterministic map is the special case \(Q_\theta(\cdot\mid x)=\delta_{f_\theta(x)}\).

The choice of output space and comparison measure must be fixed before a behavioral claim is made. For deterministic outputs with a metric \(d_Y\), compare output values using \(d_Y\). For randomized outputs on a common measurable space, total variation is one possible comparison:
\[
\operatorname{TV}(P,Q)=\sup_{A\in\Sigma_Y}|P(A)-Q(A)|.
\]
Other distances may be more suitable when output geometry or task-specific loss is important. No single metric is prescribed for all RAIA behaviors.

## 3. Parameter factorization and modular state

Let \(I=\{1,\ldots,n\}\) be the module index set. A parameter space is represented as a product:
\[
\Theta=\Theta_c\times\prod_{i\in I}\Theta_i,
\qquad
\theta=(\theta_c,\theta_1,\ldots,\theta_n).
\]

Here \(\theta_c\) is shared state and \(\theta_i\) is the parameter block assigned to module \(i\). The factorization is a typed representation. It does not assert probabilistic independence, functional independence, or that a module can be changed without affecting shared computations.

Routing and aggregation must be included in the complete system semantics. They may be represented inside the shared component \(\theta_c\), as separately typed components, or as explicit functions:
\[
r_\rho:X\to\mathcal A,\qquad
a_\omega:\mathcal H\to Y.
\]
Here \(\mathcal A\) is a routing or activation description and \(\mathcal H\) is an aggregation input space. If a router uses a module's output or metadata, changing that module can alter which other modules are activated. A claim that ignores routing or aggregation is not an end-to-end non-interference claim.

For a fixed module index \(i\) and replacement value \(z\in\Theta_i\), write
\[
\theta^{\,i\leftarrow z}
=(\theta_c,\theta_1,\ldots,\theta_{i-1},z,\theta_{i+1},\ldots,\theta_n).
\]

## 4. Four levels of separability

### 4.1 Coordinate modularity

The parameter space has coordinate modularity when it admits the declared product decomposition \(\Theta_c\times\prod_i\Theta_i\). This makes the components addressable as separate coordinates.

Coordinate modularity alone makes no claim about which coordinates a forward computation reads.

### 4.2 Update locality

An update \(U_i\) is local to module \(i\) when it changes only the \(i\)-th coordinate:
\[
U_i(\theta)^{(c)}=\theta_c,\qquad
U_i(\theta)_k=\theta_k\quad(k\ne i).
\]
The new value in coordinate \(i\) may depend on data, gradients, events, or a verification procedure. Such dependence must be declared separately.

Update locality proves only that the stored parameter coordinates outside \(i\) are unchanged. It does not show that the behavior of tasks outside \(i\)'s intended domain is unchanged.

### 4.3 Computational dependency separation

A computation graph records which values are read by which operations. For a fixed input \(x\), let \(D_x\) be a directed acyclic computation graph whose leaves include parameter coordinates and whose designated output node is \(o_x\).

A module \(i\) is structurally absent from the computation for \(x\) when there is no directed path from any leaf carrying \(\theta_i\) to \(o_x\). This condition must include routing, shared representations, residual paths, normalization statistics, caches, and aggregation wherever they affect the output.

For deterministic node operations, absence of every such path is a sufficient condition for the output to be invariant under arbitrary changes to \(\theta_i\). It is not necessary: a path may exist while the corresponding function is constant in that coordinate.

### 4.4 Behavioral non-interference

For task \(j\), module \(i\), state \(\theta\), and alternate value \(z\), define deterministic interference:
\[
I^{d}_{i\to j}(\theta,z)
=\sup_{x\in X_j}
d_Y\!\left(f_\theta(x),f_{\theta^{\,i\leftarrow z}}(x)\right).
\]

For randomized outputs, define:
\[
I^{\operatorname{TV}}_{i\to j}(\theta,z)
=\sup_{x\in X_j}
\operatorname{TV}\!\left(
Q_\theta(\cdot\mid x),
Q_{\theta^{\,i\leftarrow z}}(\cdot\mid x)
\right).
\]

The supremum may be an extended nonnegative value. If it is not finite, no finite uniform bound is established.

**Exact non-interference** of module \(i\) with task \(j\) means that the chosen interference measure is zero for every admissible state and every admissible replacement of coordinate \(i\).

**\(\varepsilon\)-non-interference** means that the measure is at most a declared \(\varepsilon\ge0\), uniformly over the stated state and replacement sets.

The domain qualification matters. If \(X_i\cap X_j\ne\varnothing\), an input may legitimately require both modules. The theory must specify whether the intended guarantee applies to all of \(X_j\), to a restricted subset, or to a distribution over task inputs.

Behavioral non-interference is not the same as statistical independence of random variables. It is an invariance statement about a declared family of outputs under a declared intervention on system state.

### 4.5 Structural non-interference theorem

For a pure deterministic expression language, let an expression be built from literal outputs, explicit shared-state reads, explicit module-state reads, and pure operation nodes that combine already evaluated child outputs. Its dependency set \(\operatorname{Dep}(e)\subseteq I\) is defined recursively: literal and shared-state reads have no module dependency; a read of module \(i\) has dependency set \(\{i\}\); and a pure operation has the union of its children's dependency sets.

**Proposition 01-B — Dependency-exclusion non-interference.** If \(i\notin\operatorname{Dep}(e)\), then for every state \(\theta\) and replacement value \(z\in\Theta_i\),
\[
\operatorname{Eval}(e,\theta)=\operatorname{Eval}(e,\theta^{i\leftarrow z}).
\]
For a program \(e_x\) and task domain \(X_j\), if \(i\notin\operatorname{Dep}(e_x)\) for every \(x\in X_j\), then the program is exactly non-interfering with respect to module \(i\) on \(X_j\).

**Proof.** Structural induction on \(e\). Literal and shared-state leaves are unchanged by a module-only intervention. A module-state read cannot be a read of \(i\) under the non-dependence premise, so its coordinate is unchanged. At a pure operation node, the induction hypotheses preserve every child output; applying the same pure operation to the same child outputs preserves the result. The task-domain claim follows pointwise. \(\square\)

This proposition is formalized in Lean 4 for the expression language in the verification file. Operation functions are fixed pure functions of child outputs; all mutable state reads must use explicit shared/module constructors. Hidden router state, side effects, external state, and omitted caches are outside the theorem unless modeled explicitly. This is a sufficient structural condition, not a claim that a real RAIA architecture already satisfies it.

## 5. A conditional multi-module interference bound

The following proposition is a useful sufficient bound. Its assumptions are explicit and are not consequences of a product parameter space alone.

**Proposition 01-A — Telescoping Lipschitz bound.**

Fix task \(j\), shared state \(\theta_c\), and a finite set of changed modules \(S\subseteq I\). Suppose the deterministic output map is uniformly coordinate-Lipschitz on the relevant parameter region: for every \(i\in S\), every \(x\in X_j\), and every admissible choice of the other coordinates,
\[
d_Y\!\left(
f_x(\theta_{-i},z_i),
f_x(\theta_{-i},z_i')
\right)
\le L_{i,j}\,\|z_i-z_i'\|_i.
\]
Here \(f_x(\theta)\) abbreviates \(f_\theta(x)\), each \(\|\cdot\|_i\) is a declared parameter metric or norm, and \(L_{i,j}\) is a uniform nonnegative bound.

If \(\theta\) and \(\theta'\) have the same shared component and differ only on \(S\), then
\[
\sup_{x\in X_j}d_Y(f_\theta(x),f_{\theta'}(x))
\le
\sum_{i\in S}L_{i,j}\|\theta_i-\theta_i'\|_i.
\]

**Proof.** Enumerate the finite set \(S=\{i_1,\ldots,i_m\}\). Construct intermediate states by replacing one coordinate at a time, beginning at \(\theta\) and ending at \(\theta'\). Apply the triangle inequality to the sequence of \(m+1\) outputs. Apply the assumed coordinate-Lipschitz inequality to each adjacent pair. The bound is independent of \(x\in X_j\), so take the supremum. \(\square\)

The same argument applies to randomized systems if the output distributions are compared with a metric on probability measures, such as total variation, and the corresponding coordinate-Lipschitz assumptions hold.

**Corollary 01-A.** If every module \(i\) outside the intended task-specific set has \(L_{i,j}=0\), then changes confined to those coordinates have zero effect on task \(j\) under the selected output metric.

This is a conditional result. Establishing useful constants \(L_{i,j}\), including the effect of learned routers and shared state, is a separate problem. The bound is not a proof that a particular neural architecture is modular.

### 5.1 Including changes to the shared core

Proposition 01-A fixes the shared coordinate. To bound a simultaneous shared-core change, assume the output is also uniformly Lipschitz in that coordinate:
\[
d_Y(f_x(c,\theta_1,\ldots,\theta_n),f_x(c',\theta_1,\ldots,\theta_n))
\le L_{c,j}\|c-c'\|_c
\]
for every \(x\in X_j\) and admissible module coordinates. Together with the module-coordinate assumptions of Proposition 01-A, changing the shared coordinate and then each changed module gives
\[
\sup_{x\in X_j}d_Y(f_\theta(x),f_{\theta'}(x))
\le L_{c,j}\|\theta_c-\theta_c'\|_c+
\sum_{i\in S}L_{i,j}\|\theta_i-\theta_i'\|_i.
\]
This follows by the same finite telescoping argument, with the shared-coordinate change as the first step.

The shared component must include every mutable inference-time state component that can affect outputs, including learned routing and aggregation state where applicable. Optimizer state belongs in the learning-transition state when proving update-sequence properties, even if it is not read during inference. If an output-affecting component is omitted from the modeled state, the bound does not cover its changes.

### 5.2 Single-layer feed-forward weight sensitivity

This is the explicit operator-norm certificate used to instantiate a coordinate-wise constant when a module corresponds to a layer. Let
\[
h_\ell=\sigma_\ell(W_\ell h_{\ell-1}+b_\ell),
\qquad \ell=1,\ldots,L,
\]
and assume \(\sigma_\ell\) is \(s_\ell\)-Lipschitz. Change only \(W_i\) to \(W_i'\), leaving all biases and all other layers unchanged. Write \(h_\ell'\) for the activations in the modified network.

Since the input and preceding layers are unchanged, \(h_{i-1}'=h_{i-1}\). At the changed layer,
\[
\begin{aligned}
h_i-h_i'
&=\sigma_i(W_i h_{i-1}+b_i)-\sigma_i(W_i'h_{i-1}+b_i),\\
\|h_i-h_i'\|
&\le s_i\|(W_i-W_i')h_{i-1}\|\\
&\le s_i\|W_i-W_i'\|_2\|h_{i-1}\|.
\end{aligned}
\]
For any later layer \(\ell>i\), its weights and bias are unchanged, so
\[
\begin{aligned}
\|h_\ell-h_\ell'\|
&\le s_\ell\|W_\ell(h_{\ell-1}-h_{\ell-1}')\|\\
&\le s_\ell\|W_\ell\|_2\|h_{\ell-1}-h_{\ell-1}'\|.
\end{aligned}
\]
Applying this recurrence one layer at a time from \(i+1\) to \(L\) gives
\[
\boxed{
\|f_W(x)-f_{W'}(x)\|
\le s_i\left(\prod_{\ell=i+1}^{L}s_\ell\|W_\ell\|_2\right)
\|W_i-W_i'\|_2\|h_{i-1}(x)\|.
}
\]
The factor \(s_i\) is mandatory because the changed affine map is followed by activation \(\sigma_i\). If \(i=L\), the product over later layers is empty and equals one; the result becomes
\[
\|f_W(x)-f_{W'}(x)\|
\le s_L\|W_L-W_L'\|_2\|h_{L-1}(x)\|.
\]
If \(B_{i,j}=\sup_{x\in X_j}\|h_{i-1}(x)\|<\infty\), the corresponding task-uniform constant is
\[
L_{i,j}\le s_i B_{i,j}
\prod_{\ell=i+1}^{L}s_\ell\|W_\ell\|_2.
\]
If this feature supremum is infinite, the displayed argument gives no finite uniform certificate without another explicit bound or growth assumption.

The necessity of \(s_i\) is witnessed by the one-layer example \(\sigma_1(z)=2z\), \(W_1=1\), \(W_1'=0\), and \(h_0=1\): the actual output change is 2, while omitting \(s_1\) gives the invalid upper bound 1. A targeted finite regression test is included in both the Python and SageMath verification suites.

## 6. Gradient interference is a different notion

For differentiable task losses \(L_i(\theta)\), write \(g_i=\nabla L_i(\theta)\). A gradient update for task \(i\) is \(\theta'=\theta-\eta g_i\).

If \(\eta>0\), \(\beta\ge0\), and \(L_j\) has \(\beta\)-Lipschitz gradient on the relevant segment, the Taylor remainder satisfies:
\[
\left|
L_j(\theta-\eta g_i)-L_j(\theta)
+\eta\langle g_j,g_i\rangle
\right|
\le \frac{\beta\eta^2}{2}\|g_i\|^2.
\]

Thus \(\langle g_j,g_i\rangle<0\) indicates an adverse first-order effect on task \(j\) from task \(i\)'s gradient step. A sufficient condition for a strictly positive actual loss change under the displayed remainder bound is
\[
-\langle g_j,g_i\rangle>
\frac{\beta\eta}{2}\|g_i\|^2.
\]

This is **optimization interference**. It is not identical to behavioral non-interference: a loss-gradient diagnostic does not characterize every possible output change, and a task loss may fail to measure behavior that matters for another task.

## 7. Counterexamples that constrain the claims

### 7.1 Disjoint parameter coordinates do not imply behavioral isolation

Let the system output be
\[
f(x;\theta_1,\theta_2)=\theta_1+\theta_2
\]
for every task input. The parameter coordinates are disjoint and an update can change only \(\theta_1\). Nevertheless, the output changes on every task whenever \(\theta_1\) changes. Coordinate partitioning and local storage updates have not produced behavioral separation.

### 7.2 A router can reintroduce cross-module dependence

Suppose module \(i\)'s output influences a routing score that decides whether module \(j\) is executed. Even if module \(j\)'s own weights are untouched, an update to \(i\) can change the selected computation path for task \(j\). A proof that examines only module-body parameters misses this dependency.

### 7.3 Shared representations can produce broad interference

A module-specific adapter may be placed on top of a shared encoder. If a later update changes the encoder or shared normalization state, all task-specific adapters can experience changed outputs. Treating adapters as the entire system would understate the intervention scope.

These examples refute the unconditional implication:
\[
\text{disjoint parameter blocks}\Longrightarrow
\text{behavioral non-interference}.
\]

## 8. Resolution of the Phase 01 open questions

All eight Phase 01 questions have a mathematical or specification-level disposition in the [resolution dossier](../phase-01-02/OPEN-PROBLEM-RESOLUTIONS.md).

1. **Mutable intervention state:** defined by the finite-horizon backward causal slice of protected outputs across training transitions and inference; opaque state invalidates completeness.
2. **Overlapping domains:** handled through task/input/policy contexts, not an artificial partition of raw inputs.
3. **Capability retention:** declared task-specific evaluation distributions, losses, and tolerances; total variation controls bounded utilities.
4. **Sensitivity certification:** operator-norm and activation-Lipschitz composition, conditional on bounded intermediate features. Unbounded features do not yield a finite uniform bound by this method.
5. **Stochastic routing:** Markov-kernel representation and finite-horizon Dobrushin perturbation recurrence.
6. **Exact non-interference:** constancy on every module-coordinate fibre; one unequal-output witness refutes it.
7. **Concrete constants:** certification procedure defined; numerical values require the actual architecture and task domains.
8. **Novelty:** broad C01-1 novelty claim withdrawn; a future claim must be narrower.

### Candidate C01-1 disposition

C01-1 remains an architecture-integration objective, not a proved or novel theorem. The foundational Phase 01 results are the definitions, conditional bounds, fibre-invariance criterion, stochastic perturbation bound, and counterexamples.

## 9. Phase 01 acceptance boundary

The Phase 01 mathematical-foundation requirement is satisfied. Remaining concrete-system obligations are to instantiate the state slice, calculate and independently check sensitivity constants, validate stochastic-kernel assumptions, and measure task-specific capability retention. These are later system-validation tasks, not undefined mathematical questions.