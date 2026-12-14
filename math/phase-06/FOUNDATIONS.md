# Phase 06 — Mathematical Foundations for Continual Learning and Knowledge Stability

**Programme:** RAIA · **Phase:** 06 of 11 · **Research status:** conditional mathematical foundation with an isolated Lean verification target.

## 1. Purpose and mathematical boundary

Phase 05 defines a validated capability as a policy with a reference task, applicability conditions, evidence lineage, and a source-to-target transfer certificate. Phase 06 studies repeated updates to a finite collection of these capabilities.

The central tension is between **stability** (retaining previously validated capabilities) and **plasticity** (admitting validated new capabilities or changing existing ones in response to new evidence). A meaningful guarantee must name the object whose stability is measured: an identifier, a stored policy, an executable behavior, or a task-performance value. These are not interchangeable.

This phase begins with a finite, explicit skill registry. It does not assume every capability has a finite representation, that memory can retain every possible skill, that an unchanged record implies unchanged model behavior, or that an update algorithm has low regret.

## 2. Bounded-memory skill registry

### Definition 2.1 — Finite skill universe and capacity

Let K be a finite set of distinct, individually addressable skills. A registry has a capacity C∈ℕ and a retained set M_t⊆K satisfying

\[
|M_t|\leq C.
\]

The cardinality counts distinct skill slots. It is not a bit-complexity measure and does not count shared code, model parameters, metadata size, or external storage.

### Definition 2.2 — Protected and optional skills

A protected set P⊆K is designated for guaranteed retention during a specified update interval. The registry invariant is

\[
P\subseteq M_t, \qquad |M_t|\leq C.
\]

Necessarily |P|≤C. Protection is a declared policy decision and is not inferred from a skill's age, popularity, or observed frequency.

### Definition 2.3 — One-for-one optional replacement

Given candidate skill k_new∉M_t and victim k_old∈M_t\P, define

\[
M_{t+1}=(M_t\setminus\{k_{old}\})\cup\{k_{new}\}.
\]

The replacement preserves cardinality, preserves every protected skill, and admits the candidate. It is one possible update operation, not a claim that it is always optimal. If no unprotected victim can be selected, the system must reject or defer admission, enlarge capacity, or explicitly revise the protection policy; it cannot silently violate the stated invariant.

### Theorem 2.4 — Protected-set and capacity preservation

If P⊆M_t, |M_t|≤C, k_old∈M_t\P, and k_new∉M_t, then the one-for-one replacement satisfies

\[
P\subseteq M_{t+1},\qquad |M_{t+1}|=|M_t|\leq C,\qquad k_{new}\in M_{t+1}.
\]

**Proof.** Since the victim is not protected, deleting it leaves P contained in the retained set. Inserting a candidate not already retained adds exactly one element after deleting exactly one element, so the cardinality is unchanged. The inserted candidate belongs to the new set by construction. □

## 3. A finite-capacity impossibility boundary

### Theorem 3.1 — Capacity lower bound for distinct single-slot skills

If |K|>C and each distinct skill requires its own retained slot, no registry M⊆K with |M|≤C can retain every element of K.

**Proof.** If M=K, then |K|=|M|≤C, contradicting |K|>C. □

This result is elementary but important for the research boundary: a bounded-memory theorem cannot promise exact retention of an unbounded or larger-than-capacity collection of distinct capabilities. Compression, abstraction, shared representations, recomputation, or external storage may change the counting model, but each requires a separate formal cost and fidelity account.

## 4. Record stability versus behavioral stability

### Definition 4.1 — Record-level preservation

A protected skill is record-preserved across an update sequence when its identifier, policy payload, declared reference task, applicability domain, validation metadata, and evidence-lineage fields remain unchanged.

### Definition 4.2 — Behavioral retention metric

For a protected skill k and a declared evaluation task distribution D, let J_D(k,t) be its expected performance at update time t under a fixed evaluation protocol. Behavioral drift between times 0 and T is

\[
\Delta_D(k;0,T)=|J_D(k,T)-J_D(k,0)|.
\]

Record-level preservation does not imply Δ_D=0 when a skill reads shared parameters, shared normalization state, mutable routing, or dependencies that are changed by another update. To infer behavioral preservation, the architecture must establish non-interference or a quantitative sensitivity bound for the complete execution path.

### Assumption 4.3 — Per-update protected-performance drift

For each protected skill k and each update t, suppose the same task, metric, and evaluation protocol are used and

\[
|J_D(k,t+1)-J_D(k,t)|\leq\varepsilon_t,\qquad \varepsilon_t\geq0.
\]

The bound may be zero under exact behavioral isolation, but this assumption is not established by keeping a record in a set.

### Theorem 4.4 — Cumulative stability budget

Under Assumption 4.3, for any T≥0,

\[
|J_D(k,T)-J_D(k,0)|\leq\sum_{t=0}^{T-1}\varepsilon_t.
\]

**Proof.** Expand the endpoint difference as the sum of successive differences and apply the triangle inequality. □

If Σ_{t<T} ε_t≤B, then the protected skill's cumulative performance degradation is at most B. This is a conditional telescoping bound; the substantive work in a concrete architecture is to establish each per-update ε_t.

## 5. Plasticity and the stability–plasticity accounting identity

Let g_t≥0 denote a validated performance gain credited to newly admitted or revised skills at update t, under a fixed and declared aggregate evaluation functional. Let ℓ_t be the signed performance change attributable to degradation of protected capabilities. Suppose a lower-bound certificate G_T≤Σ_{t<T}g_t and an upper-bound certificate Σ_{t<T}|ℓ_t|≤E_T are available.

### Proposition 5.1 — Net stability–plasticity lower bound

Then aggregate performance change is bounded below by

\[
\Delta U_T=\sum_{t<T}g_t-\sum_{t<T}\ell_t\geq G_T-E_T.
\]

The proposition is an accounting theorem conditional on compatible evaluation units and valid certificates. It does not assert that gains and losses are additive for arbitrary interacting skills. If skills interact, the interaction term must be represented in the aggregate functional or bounded separately.

## 6. Continual-learning regret

### Definition 6.1 — Cumulative regret

For a declared online decision problem, let ℓ_t(a_t) be the loss of the learner's decision at time t and ℓ_t(a*) the loss of a fixed comparator chosen from a predeclared comparator class. The cumulative regret is

\[
R_T=\sum_{t=1}^{T}(\ell_t(a_t)-\ell_t(a^*)).
\]

Regret may be negative on a particular sequence, depending on comparator and convention; nonnegativity is not presumed by the definition.

### Proposition 6.2 — Average regret from a cumulative bound

If T>0 and R_T≤B, then R_T/T≤B/T. In particular, a proved sublinear bound B_T/T→0 implies vanishing average regret. The proposition does not supply the sublinear bound; that depends on the learning algorithm, loss class, feedback model, adversary/environment assumptions, and memory budget.

## 7. Update classes and contradictory evidence

Updates are distinguished as:

1. **Admission:** a new validated skill occupies a free or replaceable optional slot.
2. **Refinement:** a skill payload changes under a new version while retaining an explicit parent/version link.
3. **Conflict:** two evidence records for the same estimand and evaluation protocol have disjoint validity intervals; the skill is marked conflicted or sent for revalidation.
4. **Obsolescence:** the target task or applicability assumptions have changed enough that a prior certificate no longer applies.
5. **Revocation:** the skill is removed or marked unavailable under a later phase's explicit revocation rules.

A refinement is not an in-place silent overwrite: the previous version and its evidence must remain distinguishable in the mathematical history. A conflict is not repaired by averaging disjoint intervals. These are record-governance rules; statistical procedures for deciding whether intervals are valid and comparable remain separate.

## 8. Limits and non-claims

- A fixed finite capacity cannot hold every distinct skill in a larger universe when each skill needs its own slot.
- Protected records do not imply behavioral non-interference when shared dependencies change.
- A per-update drift certificate must be justified for the actual evaluation distribution and task version.
- Additive gain/loss accounting is valid only for a declared aggregate utility or with interaction terms explicitly controlled.
- A regret identity does not prove a learning algorithm has sublinear regret.
- This phase does not resolve forgetting in neural parameters, memory compression, changing task distributions, or the later mathematical unlearning and revocation phases.

No novelty or production-system guarantee is claimed.


## 9. Fixed-share tracking, capacity approximation, and bandit feedback

The extension document EXTENDED-RESULTS.md adds a switching-aware online selector for a fixed validated-skill pool within an epoch. For \(K\le C\) active skills, full-information losses in \([0,1]\), horizon \(T\), and a comparator path with \(S\) switches, the fixed-share algorithm satisfies
\[
\operatorname{Regret}_T
\le \frac{\log K+(T-1-S)\log\frac1{1-q}
+S\log\frac{K-1}{q}}{\eta}+\frac{\eta T}{8}.
\]
Choosing \(q=S/(T-1)\) and the balancing learning rate gives
\[
\operatorname{Regret}_T\le\sqrt{\frac{T A(K,T,S)}{2}},
\]
where
\[
A(K,T,S)=\log K
+(T-1-S)\log\frac{T-1}{T-1-S}
+S\log\frac{(K-1)(T-1)}S
\]
with continuous-limit conventions at zero terms. Boundary cases \(S=0\) and \(S=T-1\) use ordinary Hedge and switch-every-round fixed share, respectively.

When the global comparator is not in the active registry, a declared projection gives an explicit cumulative loss-approximation charge. Thus capacity and tracking appear separately: \(K\le C\) controls the in-registry complexity, while omitted skills incur their projection loss. A lower-bound construction shows that with no mid-epoch loading and more than \(C\) distinct one-slot skills, an omitted skill can be made uniquely optimal, forcing regret \(T\).

For bandit feedback, a fixed-comparator Exp3 alternative gives expected regret \(O(\sqrt{KT\log K})\) with \(O(K)\) weights. It does not give a switching-aware bandit guarantee; the full-information fixed-share theorem must not be reused when only the selected skill's loss is observed.

## 10. Combined bounded-memory and stability accounting

The online selector's tracking regret, the comparator projection penalty, and protected-skill behavioural drift are distinct terms. If the full-information comparator switches \(S_e\) times in each epoch, the registry contains at most \(C\) skills, and protected skill \(k\) has justified per-update drift charges \(\epsilon_{k,t}\), then the tracking term is controlled by \(A(K_e,T_e,S_e)\), unrepresented skill cost is charged through the projection gap, and cumulative protected performance drift is at most \(\sum_t\epsilon_{k,t}\). A finite archive capacity and admission invariants preserve provenance records but do not themselves establish behavioural preservation.

The fixed-share and Exp3 algorithms are established online-learning methods. The RAIA-specific specification makes the active skill capacity, switch count, registry approximation cost, and protected drift budget explicit. No optimal memory-allocation theorem or architecture-specific stability certificate is claimed.


## 11. Availability-aware skill selection

When applicability or validation determines which skills are currently usable, let \(A_t\) be a known nonempty set of available skills, with a safe fallback always retained. Partition time into maximal consecutive segments on which \(A_t\) is constant and reset fixed-share on each segment. For a comparator path \(u_t\in A_t\) at every round, the sum of the per-segment fixed-share bounds is valid. This is a conservative reduction, not the strongest sleeping-experts result: if availability changes every round, the number of resets may be \(T\) and the bound may be linear. A general sleeping-experts benchmark that compares an expert only on its awake rounds uses a different algorithm and guarantee.

An unavailable skill is not selected merely to retain a comparator. A task outside every certified applicability domain causes abstention or use of the declared safe fallback.

## 12. Weighted storage capacity

Let active skill \(k\) cost \(m_k>0\) storage units and let selector metadata cost \(b_{\rm sel}\) per skill. With active budget \(C_{\rm mem}\), feasibility is
\[
\sum_{k\in\mathcal K_t}(m_k+b_{\rm sel})\leq C_{\rm mem},
\]
alongside the separate provenance archive budget \(B_G\). If \(m_k\geq m_{\min}>0\), the active pool size is bounded by
\[
K_t\leq\left\lfloor
\frac{C_{\rm mem}}{m_{\min}+b_{\rm sel}}\right\rfloor.
\]
Substituting this cardinality bound into fixed-share gives an explicit regret dependence on weighted storage capacity. Under a fixed no-reload epoch and more than this many equal-minimum-cost catalogue skills, an omitted skill can force regret \(T\).

This is a storage-cost model only. It does not prove compressed representations, retrieval fidelity, or optimal memory allocation. A query-cost budget for consulting experts is a different model from persistent registry storage.
