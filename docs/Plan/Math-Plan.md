# **RAIA — Mathematical Research Roadmap**

Revocable AI Architecture · Mathematical Foundations Programme · Draft 0.1

**Research objective:** Develop a mathematically rigorous framework for AI systems that can acquire knowledge, learn from experience, improve their capabilities, transfer skills, identify mistakes, selectively forget information, replace knowledge and verify the correctness of those operations.

Our first research phase will be entirely mathematical.

There will be:

- No RAIA software or architecture implementation.
- No model training.
- No practical AI-system experiments.
- No claims of successful implementation.

**Narrow mathematical-verification exception:** Limited code is permitted solely as a research verification instrument: Lean 4 proof-assistant formalizations, small Python/SageMath scripts for exact arithmetic or finite mathematical checks, and CI configuration that runs those artifacts. Such code must verify mathematical objects or claims only; it must not implement RAIA components, train models, process real-user data, or evaluate a practical AI system.

The research itself remains mathematical: definitions, axioms, lemmas, propositions, theorems, proofs, counterexamples, complexity bounds and impossibility results.

## **A. First, establish our standard of mathematical novelty**

I want to establish an important research rule.

A mathematical result is not novel merely because we give an existing concept a new name.

We already know that:

- Certified machine unlearning has been studied, including an ICML 2025 method with formal guarantees.&#x20;

  [image](https://www.google.com/s2/favicons?domain=https://proceedings.mlr.press\&sz=32)

  Proceedings of Machine Learning Research

- Data provenance graphs for machine-learning pipelines exist.&#x20;

  [image](https://www.google.com/s2/favicons?domain=https://doi.org\&sz=32)

  DOI

- Agent experience extraction, memory consolidation and skill evolution are active research areas.&#x20;

- Formal verification of machine unlearning has its own developing research literature.&#x20;

  [image](https://www.google.com/s2/favicons?domain=https://doi.org\&sz=32)

  DOI



Therefore, our goal is not to rediscover each of these independently.

**Our research target is to establish new mathematical relationships between them, prove properties that existing approaches do not establish together, and identify the limits of those relationships.**

For every phase, we will have a candidate novel result. It becomes an actual contribution only after a literature comparison, a correct proof and independent scrutiny.

# **B. The complete mathematical research phases**

# **Research sequence**

12 mathematical phases · Each phase has a formal completion gate.

### **00**

**Mathematical universe and formal preliminaries**

Start

### **01**

**Modular intelligence and mathematical separability**

### **02**

**Data provenance and dependency mathematics**

### **03**

**Mathematical representation of experience**

### **04**

**Causal attribution and experience validation**

### **05**

**Skill formation and cross-task generalization**

### **06**

**Continual learning and knowledge stability**

### **07**

**Selective forgetting and mathematical unlearning**

### **08**

**Revocation, replacement and compositionality**

### **09**

**Formal verification and mathematical audit**

### **10**

**Computational complexity and optimization**

### **11**

**Unified RAIA theory and consistency proofs**

Final

The phases are sequential in terms of acceptance: a later phase may be explored mathematically, but it cannot be declared complete while its dependencies remain unresolved.

## **Phase 00 — Mathematical universe and formal preliminaries**

First phase

**Objective:** Establish the mathematical language in which every subsequent RAIA property can be expressed.

We cannot develop rigorous theorems if the fundamental objects have inconsistent definitions.

### **Mathematical topics**

1. Set theory and relations.
2. Functions, mappings and operators.
3. Probability spaces and stochastic processes.
4. Measurable spaces and probability distributions.
5. Graphs, directed graphs and hypergraphs.
6. Linear algebra and tensor spaces.
7. Optimization and mathematical convergence.
8. Information theory and statistical distance.
9. Dynamical systems and state transitions.
10. Mathematical logic and proof systems.

### **What this phase must establish**

Define a unified mathematical representation of an AI system.

Our provisional system state is:

\\[ \mathfrak R_t = (\theta_t,M_t,K_t,G_t) \\]

Where:

- \\(\theta_t\\): model parameters.
- \\(M_t\\): external memory.
- \\(K_t\\): acquired skills.
- \\(G_t\\): information provenance and dependency structure.

The system evolves through a sequence of mathematical transformations:

\\[ \mathfrak R\_{t+1} = \mathcal T(\mathfrak R_t,\xi_t) \\]

Here, \\(\xi_t\\) represents an event, such as new information, a task experience, a validation result or a revocation request.

These are initial definitions, not yet an approved final mathematical model.

### **Required result**

A complete mathematical foundation defining all symbols, spaces, operations and assumptions used throughout RAIA.

**Candidate novel result:** A unified state-space and transition formalism in which learning, experience consolidation, skill modification, data replacement and unlearning are distinct but composable mathematical operations.

**Completion condition:** No undefined mathematical objects, ambiguous notation or conflicting definitions between modules.

## **Phase 01 — Modular intelligence and mathematical separability**

**Objective:** Establish whether intelligence, learned knowledge and specialized capabilities can be represented as mathematically distinguishable components.

### **Mathematical topics**

- Product spaces and function decomposition.
- Conditional independence.
- Representation learning.
- Parameter sensitivity.
- Information theory.
- Functional analysis.
- Non-interference and stability.

### **What this phase must establish**

We begin with a model decomposition:

\\[ \theta = (\theta_c,\theta_1,\theta_2,\ldots,\theta_n) \\]

Where:

- \\(\theta_c\\) represents shared core parameters.
- \\(\theta_i\\) represents specialized parameter modules.

External memory is represented independently as \\(M\\).

We need to define three properties:

**1. Functional separability**

Can a knowledge module be modified without requiring modification of the core model?

**2. Behavioral isolation**

Can a modification to one module leave unrelated task behavior unchanged, or at least bounded?

**3. Interference measurement**

How much can modifying one component affect the behavior of another?

We must investigate both perfect separation and approximate separation. Perfect separation should not be assumed to be achievable in arbitrary neural architectures.

### **Required result**

A mathematical definition of modular intelligence, including conditions for exact and approximate independence.

**Candidate research target (novelty unestablished):** A separability–interference theorem establishing sufficient conditions under which changing one knowledge module produces bounded behavioral changes outside that module's intended application domain.

We should also seek counterexamples showing when such separation is mathematically impossible.

## **Phase 02 — Data provenance and dependency mathematics**

**Objective:** Establish how information propagates through an AI system and how its downstream effects can be identified.

### **Mathematical topics**

- Directed acyclic graphs.
- Directed hypergraphs.
- Transitive closure.
- Reachability.
- Dependency relations.
- Graph decomposition.
- Information-flow mathematics.

### **What this phase must establish**

Let:

\\[ G=(V,E) \\]

Where \\(V\\) represents data and model artifacts and \\(E\\) represents derivation relationships.

We need to formalize:

- Original information.
- Transformed information.
- Derived knowledge.
- Embeddings.
- Training dependencies.
- Skill dependencies.
- Downstream model dependencies.

A crucial distinction is that an artifact can depend on multiple inputs simultaneously. That is why ordinary directed graphs may not be sufficient; we must investigate provenance hypergraphs.

For a set of revoked sources \\(F\\), define a dependency closure:

\\[ \operatorname{Cl}\_G(F) \\]

This represents the artifacts that must be examined because they depend on the revoked sources.

### **Required result**

A mathematical theory of provenance completeness, dependency propagation and affected-artifact identification.

**Candidate research target (novelty unestablished):** A minimality theorem for selective revocation closure: under explicitly defined complete-provenance assumptions, characterize the smallest set of downstream artifacts that must be examined to guarantee that no registered dependency on the revoked source remains untreated.

We must also investigate what happens when provenance is incomplete or indirect dependencies cannot be identified.

## **Phase 03 — Mathematical representation of experience**

**Objective:** Define what an AI experience actually is in mathematical terms.

This phase is essential because experience must not be reduced to ordinary stored text.

### **Mathematical topics**

- Markov decision processes.
- Partially observable Markov decision processes.
- Stochastic trajectories.
- State spaces.
- Action spaces.
- Reward and outcome functions.
- Temporal sequences.
- Sufficient statistics.
- Information compression.

### **What this phase must establish**

Represent a finite episode of horizon \(T\) as:

\\[
\\tau_T=(s_0,a_0,o_1,y_1,s_1,\\ldots,a_{T-1},o_T,y_T,s_T).
\\]

Where:

- \\(s_t\\) represents the system or environment state (which may be latent).
- \\(a_t\\) represents the action selected at time \\(t\\).
- \\(o_{t+1}\\) represents the observation received after action \\(a_t\\).
- \\(y_{t+1}\\) represents the separately recorded outcome or reward signal associated with that step.
- \\(T\\) represents the episode horizon.
 
The observation and outcome are distinct fields in this convention. When both are recorded separately, both must be included in the joint likelihood used for Bayesian belief updates. A model may instead combine them into one observation variable, but it must not omit information carried by a separately recorded outcome.

We must distinguish the following mathematically:

| Object                  | Mathematical meaning                                                              |
| ----------------------- | --------------------------------------------------------------------------------- |
| Episodic experience     | Observed task trajectory                                                          |
| Causal knowledge        | Relationships explaining outcomes                                                 |
| Procedural knowledge    | Reusable action policy                                                            |
| Metacognitive knowledge | Information concerning the reliability of the system's own learning and decisions |

We also need to establish how experiences can be compressed without destroying the information needed for future decisions.

### **Required result**

A formal mathematical model of experience, its representation, persistence and transformation.

**Candidate novel result:** A sufficient-experience representation theorem establishing conditions under which an experience can be compressed while preserving all information required for a specified class of future decision problems, together with its provenance.

This would be particularly valuable if we could prove that a substantially smaller representation retains the relevant decision information.

## **Phase 04 — Causal attribution and experience validation**

**Objective:** Enable the mathematical distinction between something that happened alongside a decision and something that actually happened because of that decision.

This is how RAIA avoids learning the wrong lessons.

### **Mathematical topics**

- Probability theory.
- Causal inference.
- Structural causal models.
- Potential outcomes.
- Counterfactual reasoning.
- Bayesian inference.
- Statistical hypothesis testing.
- Uncertainty estimation.
- Confounding and identifiability.

### **What this phase must establish**

Let:

- \\(A\\) represent an action.
- \\(Y\\) represent its observed outcome.
- \\(X\\) represent contextual variables.

We need to distinguish:

\\[ P(Y\mid A) \\]

from:

\\[ P(Y\mid \operatorname{do}(A)) \\]

The first describes an observed association. The second describes an intervention-based causal quantity under a suitable causal model.

For example, an AI attempts a task and fails.

We must investigate whether the failure was caused by:

- Its selected action.
- An incorrect assumption.
- An environmental condition.
- Incomplete information.
- An unrelated event.

The system must be able to abstain from making a causal conclusion when the available evidence is insufficient.

### **Required result**

A formal theory of causal attribution and evidence-based experience acceptance.

**Candidate novel result:** A confidence-controlled lesson validation theorem that bounds the probability of accepting an incorrect causal lesson under explicitly stated assumptions about observations, confounding, noise and available interventions.

An important target is to establish when causal attribution is impossible from observational experience alone.

## **Phase 05 — Skill formation and cross-task generalization**

**Objective:** Establish how individual experiences can become reusable capabilities.

This phase moves from remembering an event to learning how to perform a task.

### **Mathematical topics**

- Reinforcement learning.
- Hierarchical reinforcement learning.
- Policy optimization.
- Transfer learning.
- Meta-learning.
- Generalization theory.
- Distribution shift.
- Decision theory.

### **What this phase must establish**

Represent an acquired skill as a policy:

\\[ \pi(a\mid s) \\]

A skill should also have an applicability domain:

\\[ \Omega_k \\]

This identifies the conditions in which skill \\(k\\) is expected to be useful.

We must define:

1. How skills are extracted from experiences.
2. How skills are evaluated.
3. How skills are combined.
4. How skills are transferred between tasks.
5. How negative transfer is identified.
6. How contradictory experiences modify existing skills.

A successful procedure in one environment must not automatically be assumed successful in another.

### **Required result**

A mathematical theory of skill acquisition, validation, composition and transfer.

**Candidate novel result:** A conditional skill-transfer theorem establishing conditions under which transferring a previously validated skill to a different task distribution improves expected performance while bounding the risk of negative transfer.

This should account for uncertainty about whether two tasks are sufficiently similar.

## **Phase 06 — Continual learning and knowledge stability**

**Objective:** Establish how an AI can improve over time without continuously destroying previously acquired capabilities.

### **Mathematical topics**

- Dynamical systems.
- Online learning.
- Continual learning.
- Regret analysis.
- Stability and convergence.
- Memory capacity.
- Optimization under constraints.
- Catastrophic forgetting.
- Multi-objective optimization.

### **What this phase must establish**

Let the system have memory state:

\\[ M_0,M_1,\ldots,M_t \\]

Each learning event changes that state through an update operator:

\\[ M\_{t+1}=\mathcal L(M_t,\tau_t) \\]

We need mathematical guarantees concerning:

- Improvements in future task performance.
- Preservation of existing skills.
- Conflicting information.
- Memory growth.
- Skill obsolescence.
- Adaptation to changing environments.
- The stability of repeated updates.

We must distinguish between acquiring a new skill and improving an existing skill.

### **Required result**

A formal mathematical model of continual experience-driven improvement.

**Candidate novel result:** A stability–plasticity theorem establishing conditions under which a bounded-memory learning system can acquire new validated capabilities while limiting degradation of previously retained capabilities.

Ideally, we will derive a bound relating learning improvement, memory capacity and accumulated regret.

## **Phase 07 — Selective forgetting and mathematical unlearning**

**Objective:** Establish how an AI can selectively remove the influence of information from its learned state.

This is one of the central mathematical challenges of RAIA.

### **Mathematical topics**

- Statistical learning theory.
- Probability distributions.
- Total variation distance.
- Differential privacy.
- Optimization.
- Influence functions.
- Certified machine unlearning.
- Exact and approximate equivalence.
- Stochastic algorithms.

### **What this phase must establish**

Let:

- \\(D\\) be the original training dataset.
- \\(F\subseteq D\\) be the data to forget.
- \\(D_r=D\setminus F\\).
- \\(A\\) be the original learning algorithm.
- \\(U\\) be the unlearning operator.

Our objective is to investigate:

\\[ U(A(D),F) \\]

against:

\\[ A(D_r) \\]

For exact unlearning, the relevant distributions should be equal:

\\[ \mathcal L(U(A(D),F)) = \mathcal L(A(D_r)) \\]

For approximate unlearning, we must establish an explicitly defined statistical distance or indistinguishability guarantee.

However, RAIA requires more than removing original training records.

It must also address:

- Learned external memories.
- Derived experience records.
- Skills extracted from affected experiences.
- Specialized model components.
- Shared parameters influenced by revoked information.

### **Required result**

A unified mathematical definition of selective unlearning across heterogeneous AI knowledge components.

**Candidate novel result:** A dependency-aware unlearning theorem that establishes a formal relationship between source deletion, downstream knowledge revocation, retained capability preservation and the statistical behavior of the resulting system.

The objective is to go beyond a guarantee for an isolated neural network and investigate an interconnected learning system.

## **Phase 08 — Revocation, replacement and compositionality**

**Objective:** Establish the mathematics of deleting and replacing information without rebuilding the whole system.

### **Mathematical topics**

- Algebraic operators.
- Operator composition.
- Idempotence.
- Commutativity.
- Confluence.
- State-transition systems.
- Concurrent mathematical transformations.
- Set operations.
- Fixed-point theory.

### **What this phase must establish**

Define a deletion operation:

\\[ \mathcal R_F \\]

And a replacement operation:

\\[ \mathcal P\_{F\rightarrow N} \\]

Where \\(F\\) is revoked information and \\(N\\) is replacement information.

We need to investigate several important mathematical properties:

**Idempotence**

Does repeating the same deletion operation produce the same result?

\\[ \mathcal R_F(\mathcal R_F(S)) = \mathcal R_F(S) \\]

**Commutativity**

Under what conditions can two independent deletion operations be executed in either order?

\\[ \mathcal R\_{F_1}\circ\mathcal R\_{F_2} = \mathcal R\_{F_2}\circ\mathcal R\_{F_1} \\]

**Confluence**

When different valid operation sequences are applied, do they reach an equivalent final state?

**Replacement consistency**

Can new information be incorporated without accidentally restoring revoked information through an old dependency?

### **Required result**

A mathematical theory of selective deletion, replacement and operation composition.

**Candidate novel result:** A revocation–replacement confluence theorem establishing sufficient conditions under which multiple independent deletion and replacement operations produce an equivalent final state regardless of their execution order.

We should also characterize when this property fails.

## **Phase 09 — Formal verification and mathematical audit**

**Objective:** Establish how we can mathematically verify whether RAIA has satisfied its deletion, learning and retention requirements.

### **Mathematical topics**

- Formal verification.
- Statistical testing.
- Hypothesis testing.
- Probability bounds.
- Statistical distinguishability.
- Information leakage.
- False-positive and false-negative analysis.
- Distributional equivalence.

### **What this phase must establish**

We need to define a verification function:

\\[ V(S,S',Q) \\]

Where:

- \\(S\\) is the original system.
- \\(S'\\) is the modified system.
- \\(Q\\) is the relevant verification specification.

The verification system must distinguish:

1. Whether the requested data has been removed from controlled storage.
2. Whether registered dependencies have been addressed.
3. Whether the unlearning guarantee is satisfied.
4. Whether unrelated capabilities have been preserved.
5. Whether the verification process itself has sufficient reliability.

A critical mathematical question is whether black-box behavioral testing can establish internal forgetting.

We must investigate its limits. Identical observable behavior does not necessarily imply identical internal representations.

### **Required result**

A formal theory of verification with explicit soundness, completeness and probabilistic error conditions.

**Candidate novel result:** An end-to-end verification theorem that combines provenance coverage, statistical unlearning guarantees and retained-capability constraints into a single formally specified assurance statement.

We must also seek impossibility results establishing what cannot be proved using finite behavioral observations alone.

## **Phase 10 — Computational complexity and mathematical optimization**

**Objective:** Establish whether RAIA can theoretically achieve selective knowledge maintenance with less computation than rebuilding the entire model.

### **Mathematical topics**

- Computational complexity.
- Asymptotic analysis.
- Amortized analysis.
- Optimization theory.
- Graph algorithms.
- Resource bounds.
- Memory–computation trade-offs.
- Lower-bound proofs.

### **What this phase must establish**

Let:

- \\(C\_{\text{full}}\\) be the cost of full retraining.
- \\(C\_{\text{selective}}\\) be the cost of selective maintenance.
- \\(G_F\\) represent the affected provenance subgraph.
- \\(n\\) represent total system size.

Our research objective is to characterize:

\\[ C\_{\text{selective}} = C\_{\text{discovery}} + C\_{\text{unlearning}} + C\_{\text{verification}} \\]

We need to investigate how these costs scale with:

- The size of the affected dependency closure.
- The number of affected modules.
- The number of checkpoints.
- The amount of retained information.
- The number of simultaneous requests.
- The strength of the required guarantees.

We must not assume that a small deletion always produces a small computational cost. One record may influence almost every component of a model.

### **Required result**

Formal upper and lower complexity bounds for selective maintenance.

**Candidate novel result:** A locality-efficiency theorem establishing the conditions under which the cost of selective unlearning and replacement scales with the affected dependency region rather than the entire training system.

We should also prove when this computational advantage is impossible.

## **Phase 11 — Unified RAIA mathematical theory**

Final mathematical phase

**Objective:** Combine the mathematical contributions from all previous phases into one coherent theory.

This is where we determine whether RAIA actually works as a unified mathematical framework.

### **Mathematical topics**

- Composition of mathematical systems.
- Invariant preservation.
- Dynamical systems.
- Operator theory.
- Probability and statistical guarantees.
- Optimization.
- Formal logic.
- Consistency and impossibility proofs.

### **What this phase must establish**

We will define the complete system state:

\\[ \mathfrak R_t= (\theta_t,M_t,K_t,G_t) \\]

And its permitted transformations:

\\[ \mathcal T= \\{ \mathcal L, \mathcal C, \mathcal V, \mathcal R, \mathcal P \\} \\]

Where the operators represent learning, consolidation, validation, revocation and replacement.

Then we must establish a system of mathematical invariants.

| Invariant               | Required property                                               |
| ----------------------- | --------------------------------------------------------------- |
| Provenance integrity    | Relevant dependencies are accounted for                         |
| Experience validity     | Unvalidated experiences cannot silently become verified skills  |
| Revocation completeness | Registered affected dependencies are addressed                  |
| Capability preservation | Unrelated capabilities remain within specified bounds           |
| Update consistency      | Valid operation sequences preserve defined system invariants    |
| Auditability            | Every claimed guarantee has an associated verification argument |
| Efficiency              | Selective maintenance has established resource bounds           |

### **Required result**

A unified RAIA mathematical specification, including a complete set of assumptions, definitions, lemmas, theorems, proofs and limitations.

**Candidate novel result — The Revocable Experience Coherence Theorem:**

We should seek a theorem establishing conditions under which an AI system can simultaneously:

1. Accumulate validated experience.
2. Convert experience into reusable capabilities.
3. Preserve specified existing capabilities while learning.
4. Remove the influence of revoked information from all registered dependent components.
5. Incorporate replacement information.
6. Maintain formal assurance guarantees.
7. Bound the computational cost of these operations relative to the system's affected dependency structure.

This is our main integration target.

We must not assume this theorem is true in full generality. Its assumptions, achievable guarantees and impossibility boundaries are themselves part of the research.

# **C. The proof and research requirements**

These requirements apply to every phase.

We will maintain a mathematical result register with the following classifications:

| Status                 | Meaning                                  |
| ---------------------- | ---------------------------------------- |
| Defined                | Formal definition established            |
| Conjectured            | A statement proposed but not proved      |
| Proved                 | Complete proof established               |
| Refuted                | A counterexample disproves the statement |
| Restricted             | True only under additional assumptions   |
| Novelty checked        | Compared with existing literature        |
| Independently reviewed | Proof and assumptions checked separately |

A phase cannot be marked complete merely because its central idea appears mathematically reasonable.

### **Required proof standard**

Every theorem must contain:

1. A precise statement.
2. All required assumptions.
3. Definitions of every mathematical object.
4. A complete proof.
5. Examination of boundary cases.
6. Counterexample analysis.
7. A statement of its applicability and limitations.
8. Comparison with established results.

We should also maintain a separate list of open mathematical problems. An unresolved theorem must never be presented as an established result.

# **D. Our central research contribution**

I want us to keep one main objective throughout all these phases.

# **The RAIA Research Conjecture**

An appropriately modular learning system with complete dependency accounting, validated experience acquisition and suitable selective-update operators can achieve a controlled combination of:

**Continual capability improvement**

**Traceable knowledge propagation**

**Selective knowledge revocation**

**Consistent knowledge replacement**

**Verifiable system guarantees**

**Bounded maintenance cost**

Unproven research conjecture

The research programme must establish the conditions under which these properties can coexist, along with their unavoidable trade-offs.


---

## Phase 07 execution record — 28 December 2026

**Status:** Conditional mathematical package prepared on branch research/phase-07-selective-unlearning; acceptance remains pending.

The package defines exact and approximate full-state unlearning against retraining on retained indexed data, adopts event-supremum total variation, proves data-processing and bounded-utility consequences, and gives a conditional hybrid-kernel composition theorem for heterogeneous components. The dependency-aware theorem is conditional on complete in-scope provenance, full treatment coverage, and joint component certificates. Hidden-state, marginal-only, incomplete-provenance, and adaptive-release limitations are recorded.

**Verification:** Exact Python finite checks passed locally. Lean 4 and SageMath must pass the dedicated CI jobs before those checks are described as verified. Independent review and upstream Phase 04–06 acceptance dependencies remain open; this record does not declare programme-level acceptance.


---

## Phase 08 execution record — 28 December 2026

**Status:** Conditional operator-algebra package prepared on branch research/phase-08-revocation-composition, stacked on Phase 07 PR #13; acceptance remains pending.

The package defines revocation and replacement as a transition on active immutable artifact identifiers and an append-only blocked set. It proves the two-operation union normal form, idempotence, commutativity, consistency preservation, and a finite-sequence canonical form. The result concerns artifact membership only. Same-slot replacement writes are order-dependent without a conflict-resolution rule. Semantic no-resurrection additionally requires complete provenance closure, versioned identities, closure registration before activation, and complete persistent-state accounting.

**Verification:** GitHub Actions run 52277284569 passed the Python exhaustive checks and SageMath finite cross-check. The Python fixture covers 262,144 pair-composition cases, 4,096 replay-idempotence cases, and 1,728 consistent-state preservation cases. The corrected Lean build remains pending. Independent review and Phase 07 PR #13 / Phase 04–06 programme-level conditions remain sequential dependencies.


---

## Phase 09 execution record — Formal verification and mathematical audit

**Status:** Conditional mathematical package prepared on branch `research/phase-09-formal-audit`; Lean 4, Python, SageMath, and Paper D build checks passed. Independent review and upstream acceptance remain pending.

The package specifies a five-obligation audit contract covering controlled-storage removal, in-scope provenance treatment, unlearning fidelity, retained-capability constraints, and verifier reliability. Soundness and completeness are conditional on separately justified evidence implications; a Boolean pass is not itself proof of the underlying fact.

The Lean target formalizes the conjunction contract, finite union-bound composition for declared event-risk estimates, and an observation-collision impossibility result: when two internal states share the same finite behavioral transcript but disagree on an internal forgetting predicate, no deterministic transcript-only decision rule can be both sound and complete on both states.

Python and SageMath fixtures cross-check the finite evidence truth table, exact-rational union bounds, and observation-collision construction. The literature review records prior work on algorithm-level proof of unlearning, behavioral/parametric audit taxonomies, executable release certificates, statistical audits, and black-box verification limits.

**Verification:** GitHub Actions run 53137634192 passed the Phase 09 Lean 4, Python, and SageMath jobs on source files whose blob hashes match the current branch. Paper D workflow run 53137355865 built and validated `Paper-D.pdf`; its LaTeX source is unchanged. No novelty or production-audit claim is made. Independent review and Phase 07/08 plus Phase 04–06 sequential dependencies remain open.


---

## Phase 10 execution record — Computational complexity and mathematical optimization

**Status:** Conditional cost-theory package prepared on branch `research/phase-10-locality-complexity`; Lean 4, Python, SageMath, and Paper E build checks passed. Independent review and upstream acceptance remain pending.

The Phase 10 cost model explicitly separates affected-component discovery, provenance-edge traversal, unlearning/update work, checkpoint processing, retained-state handling, simultaneous request batches, assurance-strength overhead, and verification. Full retraining is represented by a reference cost proportional to total system workload.

The Lean target establishes: (1) an explicit linear-in-affected-region upper bound when affected edges, checkpoints, retained-state volume, and concurrent requests are bounded proportionally to the affected closure and assurance strength is bounded; (2) a strict efficiency condition when the affected region is sufficiently small relative to the full system and the resulting coefficient is lower than the full-retraining rate; (3) a lower bound that removes the advantage for dense affected closures when per-component update work is sufficiently costly; and (4) a global-scan lower bound that removes the advantage when discovery itself scans the entire system.

Python and SageMath exact-integer fixtures cross-check the finite arithmetic. The paper and literature review record prior art on SISA/sharding, convex deletion algorithms, adaptive unlearning, graph unlearning, and minimax upper/lower complexity bounds. No novelty, new algorithm, measured speedup, or production-index claim is made.

Index storage, index construction/refresh, and amortized overhead are explicitly separated from the selective-operation bound. The configuration problem is stated as a deployment-specific constrained optimization under memory, audit-risk, and lineage-coverage requirements.

**Verification:** GitHub Actions run 53137748370 passed the Phase 10 Lean 4, Python, and SageMath jobs on source files whose blob hashes match the current branch. Paper E workflow run 53137388904 built and validated `Paper-E.pdf`; its LaTeX source is unchanged. No measured speedup or production-index claim is made. Independent review and Phase 07–09 plus Phase 04–06 sequential dependencies remain unresolved.
