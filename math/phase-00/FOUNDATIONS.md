# Phase 00 — Mathematical Universe and Formal Preliminaries

**Programme:** Revocable AI Architecture (RAIA)  
**Phase:** 00 of 11  
**Document status:** Foundational specification, version 0.1  
**Scope:** Mathematical definitions and conventions only

## 1. Purpose and boundary

Phase 00 establishes a consistent mathematical language for later RAIA research. It defines the kinds of objects that may occur in the theory, their spaces, the relationships between them, the meanings of state transitions, and the assumptions under which probability, information, optimization and convergence statements are meaningful.

This phase does not establish that the proposed architecture is implementable, efficient, safe, or capable of exact unlearning. It does not prove the RAIA Research Conjecture. It does not introduce a trained model, software architecture, training procedure, experiment, or empirical claim.

The guiding rule is to define general objects without prematurely assuming properties that later phases must investigate. In particular:

- A model parameter space is not automatically a vector space.
- A memory store is not automatically a finite set or a probability distribution.
- A skill is not automatically independent of other skills.
- A provenance graph is not automatically complete or acyclic.
- A system update is not automatically deterministic, Markovian, measurable, stable, or convergent.
- An optimization problem is not guaranteed to have a minimizer.
- A numerical result is not a proof of a universal statement.

## 2. Mathematical universe and notation

### 2.1 Underlying mathematical setting

The informal mathematical development uses standard classical mathematics: sets, functions, relations, real numbers, probability measures and measurable spaces. Unless a result states otherwise, all sets and functions are assumed to be well-formed mathematical objects and all quantified objects range over their explicitly declared domains.

Machine-checked Lean 4 artifacts use Lean's dependent type theory and its kernel. The Lean formalization is a typed formal companion to this specification, not an assertion that set theory and Lean's foundations are definitionally identical. Each formal theorem must be read with its exact Lean types and assumptions.

### 2.2 Notation

| Symbol | Meaning |
|---|---|
| \(A,B,X,Y\) | Sets or spaces, identified by context |
| \(x\in A\) | Element membership |
| \(A\subseteq B\) | Set inclusion |
| \(A\times B\) | Cartesian product |
| \(\mathcal P(A)\) | Power set of \(A\) |
| \(\mathcal P_f(A)\) | Finite subsets of \(A\) |
| \(f:A\to B\) | Function from \(A\) to \(B\) |
| \(f^{-1}(C)\) | Preimage of \(C\) under \(f\), not necessarily an inverse function |
| \(g\circ f\) | Function composition |
| \(\mathbf 1_A\) | Indicator of a set or event |
| \(\mathbb N,\mathbb Z,\mathbb Q,\mathbb R\) | Natural, integer, rational and real numbers |
| \(\mathbb R^d\) | \(d\)-dimensional real vector space |
| \(\operatorname{Law}(X)\) | Law or probability distribution of random object \(X\), where defined |
| \(\mathbb E[X]\) | Expectation, when it exists |
| \(\Pr(E)\) | Probability of event \(E\) |
| \(\Sigma\) | Sigma-algebra |
| \(\mu\) | Measure |
| \(\delta_x\) | Point mass at \(x\) |
| \(\operatorname{TV}(P,Q)\) | Total-variation distance between probability measures |
| \(D_{\mathrm{KL}}(P\|Q)\) | Kullback–Leibler divergence, when defined |
| \(\inf\) and \(\arg\min\) | Infimum and set of minimizers; these are not interchangeable |
| \(\bot\) | Undefined, absent or failure value only where explicitly introduced |

Subscripts identify time or component. A superscript identifies a version or variant when stated. The same letter must not silently denote objects from different spaces.

### 2.3 Equality, equivalence and approximation

Equality \(x=y\) means identity in the relevant mathematical space. An equivalence relation \(\sim\) must be defined by its reflexivity, symmetry and transitivity properties. Approximate equality must name a metric, divergence, norm or observational criterion and its tolerance. Statements such as “the systems are equivalent” are incomplete until the equivalence relation and observations are specified.

## 3. Sets, relations, functions and operators

### 3.1 Sets and typed objects

Each object belongs to a declared carrier set or type. For example, a parameter object belongs to \(\Theta\), not to an untyped universal collection. A collection of parameter objects may itself belong to a distinct space.

The product \(A\times B\) contains ordered pairs \((a,b)\) with \(a\in A\) and \(b\in B\). A finite product is defined componentwise. Product types retain the identity of each coordinate; this is important when parameter state, memory, skills and provenance have different mathematical structures.

A disjoint union \(A\sqcup B\) contains tagged values. A value tagged as an element of \(A\) remains distinguishable from a value tagged as an element of \(B\), even if their underlying representations happen to coincide.

### 3.2 Relations

A binary relation from \(A\) to \(B\) is a subset \(R\subseteq A\times B\). A relation on \(A\) is a subset of \(A\times A\).

Properties that may be required later include:

- Reflexive: \(xRx\).
- Symmetric: \(xRy\Rightarrow yRx\).
- Transitive: \(xRy\land yRz\Rightarrow xRz\).
- Antisymmetric: \(xRy\land yRx\Rightarrow x=y\).
- Total: for all \(x,y\), \(xRy\) or \(yRx\).

These properties are not interchangeable. A dependency relation, for instance, is not automatically an equivalence relation or a total order.

### 3.3 Functions and mappings

A function \(f:A\to B\) assigns exactly one output in \(B\) to every input in \(A\). A partial function may be represented as a function on a restricted domain or as a total function into an explicitly extended codomain such as \(B\sqcup\{\bot\}\).

For \(f:A\to B\) and \(g:B\to C\), composition is \(g\circ f:A\to C\), defined by \((g\circ f)(a)=g(f(a))\). Function composition is associative where the types match. It is not generally commutative.

An operator is a function between spaces of mathematical objects. The term “operator” alone does not imply linearity, continuity, boundedness, invertibility or measurability. Each such property must be separately declared.

### 3.4 Deterministic maps versus stochastic kernels

A deterministic transition is a function:
\[
T:\mathcal R\times\Xi\to\mathcal R.
\]

For every state and event pair it produces exactly one next state.

A stochastic transition is a probability kernel:
\[
Q:\mathcal R\times\Xi\times\Sigma_{\mathcal R}\to[0,1],
\]
written \(\mathsf Q(A\mid r,\xi)\). For each fixed \((r,\xi)\), the map \(A\mapsto \mathsf Q(A\mid r,\xi)\) must be a probability measure on \((\mathcal R,\Sigma_{\mathcal R})\). For each fixed measurable \(A\), the map \((r,\xi)\mapsto \mathsf Q(A\mid r,\xi)\) must be measurable with respect to the declared input sigma-algebra.

The deterministic case can be represented by a Dirac transition \(\mathsf Q(A\mid r,\xi)=\mathbf 1_A(T(r,\xi))\), when the measurable structure supports it. A deterministic function and a stochastic kernel are different mathematical objects; they must not be conflated.

## 4. RAIA's typed system state

### 4.1 Component spaces

We establish four separate component spaces:

| Component | Carrier space | Interpretation |
|---|---|---|
| Parameters | \(\Theta\) | Model parameters or other parameterized internal state |
| Memory | \(\mathcal M\) | External or auxiliary memory state |
| Skills | \(\mathcal K\) | Acquired capability state |
| Provenance | \(\mathcal G\) | Information-origin and dependency state |

At time \(t\):
\[
\theta_t\in\Theta,\quad
M_t\in\mathcal M,\quad
K_t\in\mathcal K,\quad
G_t\in\mathcal G.
\]

The complete state space is:
\[
\mathcal R=\Theta\times\mathcal M\times\mathcal K\times\mathcal G,
\]
and an individual system state is:
\[
\mathfrak R_t=(\theta_t,M_t,K_t,G_t)\in\mathcal R.
\]

This is a typed product representation. It does not assert independence between components, nor does it imply that changing one coordinate leaves the others behaviorally unaffected. Those are Phase 01 questions.

### 4.2 Interpretation limits

- \(\theta_t\) may be a vector, tensor, structured parameter object, or another mathematically suitable object. Euclidean structure is introduced only where needed.
- \(M_t\) is a memory state, not necessarily a list of text records. Its internal structure is intentionally left open at Phase 00.
- \(K_t\) is a skill-store state. Detailed policy, evidence and transfer semantics belong to later phases.
- \(G_t\) records registered provenance and dependency relationships. It must not be assumed complete merely because it exists.

The state tuple provides a common interface for the theory while leaving component-specific mathematics explicit.

## 5. Events and state transformations

### 5.1 Tagged event space

Different causes of state change must remain distinguishable. Let:
\[
\Xi_D,\Xi_E,\Xi_V,\Xi_R,\Xi_P
\]
denote event spaces for new data, experience, validation, revocation and replacement respectively.

The event space is the tagged disjoint union:
\[
\Xi=\Xi_D\sqcup\Xi_E\sqcup\Xi_V\sqcup\Xi_R\sqcup\Xi_P.
\]

The tags are mathematically meaningful: a replacement request is not silently treated as an ordinary new-data event, and a validation result is not itself a proof that the validation procedure is sound.

### 5.2 General transition

The deterministic notation in the roadmap is retained as one permitted special case:
\[
\mathfrak R_{t+1}=T(\mathfrak R_t,\xi_t).
\]

For stochastic evolution, the corresponding statement is a conditional distribution:
\[
\Pr(\mathfrak R_{t+1}\in A\mid\mathfrak R_t=r,\xi_t=\xi)
=\mathsf Q(A\mid r,\xi),
\]
for measurable \(A\subseteq\mathcal R\).

A discrete-time dynamical system is specified by a state space (X) and an update map (F:X\to X). Its orbit from an initial state (x_0) is the sequence (x_{t+1}=F(x_t)). A time-dependent (non-autonomous) deterministic system instead uses maps (F_t:X\to X). An event-driven deterministic system uses (x_{t+1}=T_t(x_t,\xi_t)). A transition relation may be used instead of a total function when multiple next states are permitted without assigning them probabilities; that relation must be declared explicitly and must not be confused with a probability kernel.

A complete stochastic-process model may require dependence on additional history. The one-step kernel representation is justified only when the selected state is sufficient for the conditional law in question.

### 5.3 Typed future operation signatures

The following signatures provide a vocabulary for later work; they do not yet define the behavior or prove the properties of these operations:

| Operation | Abstract signature | Detailed theory |
|---|---|---|
| Learning | \(\mathcal L:\mathcal R\times\Xi_E\to\mathcal R\) | Phases 03–06 |
| Consolidation | \(\mathcal C:\mathcal R\times\Xi_E\to\mathcal R\) | Phases 03 and 05–06 |
| Validation | \(\mathcal V:\mathcal R\times\Xi_V\to\mathcal R\) | Phase 04 |
| Revocation | \(\mathcal R_F:\mathcal R\times\mathcal P_f(\mathcal S)\to\mathcal R\) | Phases 02 and 07–09 |
| Replacement | \(\mathcal P_{\mathrm{rep}}:\mathcal R\times\mathcal P_f(\mathcal S)\times\mathcal N\to\mathcal R\) | Phases 07–09 |

Here \(\mathcal S\) is the set of source identifiers and \(\mathcal N\) is the set of replacement-information objects. At Phase 00 these are declared as abstract carrier sets: no cardinality, metric, probability, algebraic or computational structure is assumed. The finite power set \(\mathcal P_f(\mathcal S)\) consists of finite sets of source identifiers. Later phases may refine these carriers, but must preserve the declarations or explicitly revise the theory. The symbol \(\mathcal R\) is reserved for the system-state space in the main text; the revocation operator is distinguished as \(\mathcal R_F\). The replacement operator is denoted \(\mathcal P_{\mathrm{rep}}\), distinct from the power-set notation \(\mathcal P\). The stochastic transition kernel is denoted \(\mathsf Q\), distinct from probability distributions such as \(Q\) in the total-variation example.

The signatures do not assert that an operation changes only one state component, is reversible, is idempotent, commutes with another operation, terminates, or preserves behavior.

## 6. Probability spaces and stochastic processes

### 6.1 Probability space

A probability space is a triple:
\[
(\Omega,\mathcal F,\mathbb P),
\]
where \(\Omega\) is the sample space, \(\mathcal F\) is a sigma-algebra on \(\Omega\), and \(\mathbb P:\mathcal F\to[0,1]\) is a probability measure with \(\mathbb P(\Omega)=1\).

A sigma-algebra contains the whole space and is closed under complements and countable unions. A random variable is a measurable function from a probability space to a measurable target space.

### 6.2 Measurable spaces and distributions

A measurable space is a pair \((X,\Sigma_X)\) of a set and a sigma-algebra. A probability distribution on it is a probability measure on \(\Sigma_X\).

For the state transition model, the state carrier must be equipped with a sigma-algebra \(\Sigma_{\mathcal R}\), and the event carrier with a declared measurable structure when events are random. The update kernel must satisfy the measurability conditions stated in Section 3.4.

No distribution is assumed to have a density. Densities exist only relative to a suitable dominating measure. Discrete, continuous and mixed distributions must be handled under their appropriate assumptions.

### 6.3 Stochastic process and Markov condition

A stochastic process is a family of random variables \((R_t)_{t\in I}\) on a common probability space, where each \(R_t\) takes values in the declared state space.

A process is Markov with respect to its declared history and conditioning information when:
\[
\Pr(R_{t+1}\in A\mid R_0,\ldots,R_t,\Xi_0,\ldots,\Xi_t)
=
\Pr(R_{t+1}\in A\mid R_t,\Xi_t)
\]
for every relevant measurable \(A\), with the equality understood as equality of conditional probabilities almost surely.

This is a condition to be justified, not a default assumption about RAIA. If hidden history affects future transitions, the state must be expanded or the non-Markov dependence retained explicitly.

### 6.4 Conditional probability and expectation

Conditional probabilities and conditional expectations are defined relative to a sigma-algebra or random variable and are unique only up to almost-sure equality. Expectations are used only when the relevant integrability conditions hold.

## 7. Provenance graphs and hypergraphs

### 7.1 Directed graph

A directed graph is \(G=(V,E)\), where \(V\) is a vertex set and \(E\subseteq V\times V\) is a directed edge relation. An edge \((u,v)\) records a directed relationship from \(u\) to \(v\).

A directed path is a finite sequence of vertices whose consecutive pairs are edges. Reachability is the existence of such a path. A directed cycle is a nonempty directed path that starts and ends at the same vertex. A directed acyclic graph (DAG) has no directed cycle.

### 7.2 Directed hypergraph for joint derivations

One output may depend jointly on several inputs. A directed hyperedge is therefore represented as:
\[
e=(I_e,o_e),\qquad I_e\in\mathcal P_f(V),\quad o_e\in V.
\]

The input set \(I_e\) may contain more than one artifact. The directed hypergraph is:
\[
G=(V,E),\qquad E\subseteq\mathcal P_f(V)\times V.
\]

A hyperedge records a registered derivation relationship from the entire input set to its output. It does not by itself say how much each source influenced the output.

### 7.3 Time-ranked derivation subgraphs

For a derivation history, let \(\tau:V\to\mathbb N\) assign a strictly increasing generation rank. A hyperedge is temporally valid when:
\[
\forall v\in I_e,\quad \tau(v)<\tau(o_e).
\]

If every edge in a selected derivation subgraph satisfies this condition, every directed dependency path strictly increases the rank at each step. Such a path cannot return to its starting artifact. Thus the selected subgraph is acyclic.

This is a sufficient condition for acyclicity, not an assertion that every conceivable relationship in a live system must form a DAG. References, feedback and non-derivational associations may require separate relation types.

### 7.4 Provenance limitations

A stored graph may be incomplete, stale, ambiguous or incorrect. Phase 00 defines the representation, not provenance completeness. Phase 02 must define source identity, derivation coverage, closure, missing edges and the consequences of incomplete records.

## 8. Linear algebra and tensor spaces

### 8.1 Vector spaces

A vector space over a field \(\mathbb F\) is a set with vector addition and scalar multiplication satisfying the vector-space axioms. Common examples are \(\mathbb R^d\) and finite-dimensional subspaces of \(\mathbb R^d\).

Only components explicitly given vector-space structure may be added or scaled. A general memory store, provenance graph or skill collection is not automatically a vector.

### 8.2 Norms and inner products

A norm \(\|\cdot\|\) assigns a nonnegative magnitude and satisfies definiteness, absolute homogeneity and the triangle inequality. An inner product induces a norm by \(\|x\|=\sqrt{\langle x,x\rangle}\).

Any parameter-distance or stability claim must name its norm or metric. Different norms may produce different bounds.

### 8.3 Tensors

For dimensions \(n_1,\ldots,n_k\), a real tensor space may be represented as:
\[
\mathbb R^{n_1\times\cdots\times n_k}.
\]

Tensor shape, index set, scalar field and any inner product or norm must be specified. A tensor is not automatically a linear map with an arbitrary interpretation; the intended contractions and index conventions must be declared.

## 9. Optimization and convergence

### 9.1 Optimization problem

An optimization problem consists of a feasible set \(C\), an objective function \(f:C\to\overline{\mathbb R}\), and a direction (minimization or maximization). Its infimum is:
\[
\inf_{x\in C} f(x).
\]

The set of minimizers is:
\[
\arg\min_{x\in C}f(x)
=\{x\in C:f(x)=\inf_{z\in C}f(z)\}.
\]

An infimum need not be attained. A minimizer's existence requires additional assumptions, such as suitable compactness and lower-semicontinuity in a standard setting. Differentiability, convexity and uniqueness are also additional properties, not defaults.

### 9.2 Convergence

A sequence may converge in different senses:

- Pointwise or norm convergence, relative to a specified space and metric.
- Almost-sure convergence, relative to a probability space.
- Convergence in probability.
- \(L^p\) convergence, when the relevant moments exist.
- Convergence in distribution.
- Total-variation convergence of probability measures.

These modes are not generally equivalent. A proof must state which mode it establishes and which hypotheses it uses. Convergence of parameters does not by itself imply convergence of system behavior.

### 9.3 Iterative updates

For an iterative update \(x_{t+1}=F(x_t)\), convergence requires analysis of the map, initial conditions, and the chosen topology or metric. A fixed point \(x^\star=F(x^\star)\) need not exist or be unique. No global convergence claim is made in Phase 00.

## 10. Information theory and statistical distance

### 10.1 Entropy

For a finite random variable \(X\) with probabilities \(p(x)\), Shannon entropy is:
\[
H(X)=-\sum_x p(x)\log p(x),
\]
with the convention \(0\log 0=0\). The logarithm base determines the units (base 2 gives bits; base \(e\) gives nats).

For general distributions, entropy requires additional definitions and may be infinite or undefined. The finite formula must not be used without its finite/discrete assumptions.

### 10.2 Kullback–Leibler divergence

For probability measures \(P,Q\), if \(P\) is absolutely continuous with respect to \(Q\), the KL divergence is:
\[
D_{\mathrm{KL}}(P\|Q)
=\int \log\!\left(\frac{dP}{dQ}\right)\,dP,
\]
when the integral is well-defined, with the standard extended-value convention. If absolute continuity fails, the divergence is \(+\infty\).

KL divergence is not a metric: it is generally asymmetric and does not satisfy the triangle inequality.

### 10.3 Total variation

For probability measures on a common measurable space:
\[
\operatorname{TV}(P,Q)=\sup_{A\in\Sigma}|P(A)-Q(A)|.
\]

For distributions on a finite or countable common support:
\[
\operatorname{TV}(P,Q)=\frac12\sum_x|P(x)-Q(x)|.
\]

Total variation is a metric on probability measures. The finite formula is used in the Phase 00 arithmetic example. The example is a sanity check, not a proof of a general data-processing theorem.

### 10.4 Other distances

Wasserstein distances require a metric cost on the underlying space and suitable finite moments. Other statistical divergences must state their domains and finiteness conditions. Later unlearning claims must select a distance appropriate to the intended guarantee rather than use “similar distribution” without a measure.

## 11. Mathematical logic and proof systems

### 11.1 Statements and proofs

A proposition is a mathematical statement with a truth value under a fixed interpretation. A proof is a valid derivation from stated assumptions under an identified proof system. A definition introduces notation or an object; it is not itself an empirical discovery or a theorem about the world.

A formal theorem has:
1. A precise proposition.
2. Explicit types and assumptions.
3. A derivation accepted by the selected proof system.
4. A clear correspondence between the formal statement and the informal statement.

### 11.2 Lean 4 role

Lean 4 is used here as a proof assistant. The initial formalization checks typed state representation, elementary function properties, and strict temporal ordering for provenance dependencies. It is not a model of neural-network behavior, a full formalization of probability theory, or a proof of the complete RAIA architecture.

A theorem is only as strong as its formal statement. The code must not introduce unreviewed axioms, placeholders, or assumptions that make the conclusion vacuous. The Phase 00 Lean project intentionally avoids external theorem-library dependencies so that its initial checks remain small and inspectable.

### 11.3 Result statuses

The repository uses the following classifications:

| Status | Meaning |
|---|---|
| Defined | A precise object or notation has been introduced |
| Proved | A complete proof has been established under stated assumptions |
| Computationally checked | A finite or numerical instance was checked by a program |
| Conjectured | A proposed statement without a complete proof |
| Refuted | A counterexample disproves the statement as stated |
| Restricted | A statement holds only under additional assumptions |
| Novelty checked | Compared against relevant existing literature |
| Independently reviewed | Proof and assumptions have been separately scrutinized |
| Open | A question remains unresolved |

A computational check is not upgraded to Proved. A formal proof of an elementary lemma is not upgraded to Novelty checked.

## 12. Foundational assumptions and non-assumptions

The following are the explicit working conventions for this phase:

**F-01 — Typed carriers.** Every mathematical object has a declared carrier space or type.

**F-02 — Product state.** The four RAIA state components are represented by a product space. This is a representational choice, not an independence claim.

**F-03 — Measurable stochastic claims.** Every probability kernel, random variable and stochastic process is accompanied by the measurable structures needed to define it.

**F-04 — Typed event tags.** Different event classes are represented by a disjoint union so that their meanings remain distinguishable.

**F-05 — Provenance derivations.** A derivation hyperedge maps a finite input set to one output. Completeness and correctness of recorded edges are not assumed.

**F-06 — Explicit geometry.** Vector, tensor, metric and norm structure is supplied only for components that need it.

**F-07 — Explicit optimization hypotheses.** Existence, uniqueness and convergence of optimizers are never assumed without sufficient hypotheses.

**F-08 — Explicit probability-distance domains.** Statistical distances are evaluated only where their distributions share the required measurable domain and satisfy the relevant finiteness conditions.

**F-09 — Formal proof honesty.** The theorem's stated assumptions are exactly the assumptions on which the proof depends. No hidden axioms or unproved placeholders may be presented as proof.

**F-10 — No novelty presumption.** Mathematical coherence and formal correctness do not establish research novelty.

The following are deliberately *not* assumed:

- Statistical independence of \(\theta_t,M_t,K_t,G_t\).
- Complete provenance.
- Acyclicity of all relationships.
- Markovianity of the process.
- Exact or approximate unlearning.
- Non-interference between modules.
- Existence of a minimizer or a fixed point.
- Convergence of learning updates.
- Preservation of unrelated capabilities.
- Commutativity, idempotence or confluence of operations.
- A computational advantage over full retraining.

## 13. Phase 00 foundational conclusions

The phase establishes a common typed product-state representation, a tagged event space, distinct deterministic and stochastic transition objects, measurable conditions for probabilistic evolution, a directed-hypergraph representation for joint derivations, and explicit conventions for vector/tensor structure, optimization, convergence, information measures and formal proof status.

The elementary formal and computational checks are listed separately in the [result register](RESULT-REGISTER.md). The [execution log](EXECUTION-LOG.md) records what was actually run and what remains unverified.

The candidate contribution from the roadmap—a composable state-space formalism for learning, experience consolidation, skill modification, replacement and unlearning—remains a research target. This phase defines its interface vocabulary only. It does not prove that the operations compose consistently or that the candidate is novel.

## 14. Phase 00 completion boundary

Phase 00's deliverable is a consistent mathematical vocabulary and explicit assumptions for later phases. It is complete at the foundational-definition level when all objects used by later phases can be assigned to a declared space, transition claims have a deterministic or stochastic interpretation, and probability/optimization/information statements state the conditions they require.

This completion does not complete Phase I as a whole. It does not authorize implementation, settle the conjectures in later phases, or assert that every future theorem has been proved.
