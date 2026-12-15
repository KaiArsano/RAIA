# RAIA Phases 04–06 — Integrated Mathematical Contract

**Status:** conditional composition theorem and typed hand-off completed on 14 December 2026. The integrated theorem is a paper-level composition of the phase results; it is not a single Lean theorem for a deployed architecture.

## 1. Typed hand-off

\[
\mathsf{CausalLesson}_{04}
\longrightarrow
\mathsf{SkillCandidate}_{05}
\longrightarrow
\mathsf{ValidatedSkill}_{05}
\longrightarrow
\mathsf{LearningUpdate}_{06}.
\]

Each hand-off carries the exact task/population key, intervention or policy version, horizon, outcome/reward scale, baseline, confidence level, provenance roots and applicability domain.

- **Phase 04 output:** causal estimand, declared SCM class, pre-registered test family, identified/confidence set, sensitivity/contamination calibration, provenance and supported/rejected/abstain state.
- **Phase 05 output:** policy/option candidate, source-task evaluation, independent validation interval, target-task transfer interval, overlap/support conditions, applicability domain and versioned evidence.
- **Phase 06 input:** only a candidate whose Phase 04 and Phase 05 gates are satisfied. Admission checks both active skill capacity and provenance archive capacity. Every mutable dependency capable of affecting protected behaviour must appear in the execution DAG.

A nonidentified/abstaining causal lesson is never promoted as a supported causal claim. An unsupported target action never receives a positive OPE certificate. A skill not positively validated on a target task is not labelled transferable to that task. An infeasible memory update is rejected or deferred rather than silently deleting protected skills or lineage.

## 2. Phase 04 statistical contract

For each pre-indexed lesson \(j\) and look \(n\), the bounded-moment result uses a finite test family \(\{\phi_{j,r}\}_{r=1}^{m_j}\) fixed before evaluation. A countable valid allocation is
\[
\alpha^{04}_{j,n}=
\frac{\alpha_{04}}{j(j+1)n(n+1)}.
\]
The double sum is \(\alpha_{04}\). Each confidence region is valid only under its own IID true-model-in-class or stated randomized-design assumptions. Calibrated contamination/model-approximation margins remain explicit external premises.

The Phase 04 event \(\mathcal E_{04}\) is the simultaneous coverage event for all lessons and looks:
\[
\Pr(\mathcal E_{04})\geq1-\alpha_{04}.
\]
On this event, a robust lower endpoint above the causal threshold soundly accepts the lesson; a robust upper endpoint below the threshold soundly rejects it; otherwise the state is abstain. The event does not make an invalid SCM or an uncalibrated sensitivity model correct.

## 3. Phase 05 extraction and transfer contract

A finite, nonempty policy dictionary \(\Pi_0\) is fixed before the held-out validation data are examined. Extraction uses \(D_{\rm ext}\); validation uses disjoint IID \(D_{\rm val}\). Within each task, behaviour and target evaluation share the same initial-history law and environment kernels. All target-supported actions have known behaviour propensity at least \(\beta>0\), the horizon is finite, and rewards are bounded.

The Phase 05 event \(\mathcal E_{05}\) contains simultaneous coverage for the source/target evaluation class and all declared transfer comparisons. Its allocated error is \(\alpha_{05}\):
\[
\Pr(\mathcal E_{05})\geq1-\alpha_{05}.
\]
The candidate is accepted on a target task only if its candidate-minus-baseline advantage interval has a strictly positive lower endpoint. An option transfer may use the derived primitive-to-option theorem only when primitive discrepancy is uniform and option initiation, intra-option action selection, termination and randomization semantics are shared, with deterministic option duration at most \(L\).

Composition must be validated as a whole policy. The sum or conjunction of component skill certificates is not by itself a global performance guarantee if routing changes visitation distributions.

## 4. Phase 06 deterministic contract

The active registry and provenance archive satisfy
\[
\mathcal P_t\subseteq\mathcal K_t,\qquad
|\mathcal K_t|\leq C,\qquad
g_t\leq B_G.
\]
An update is committed only when both budgets remain feasible and every evicted skill is optional. The archive is not assumed to be free.

Within each epoch \(e\), the active validated-skill pool is fixed with \(K_e\leq C\). For a full-information comparator path with \(S_e\) switches and epoch horizon \(T_e\), fixed-share gives
\[
\mathcal R_e\leq\sqrt{\frac{T_e A(K_e,T_e,S_e)}2}.
\]
If the global comparator is not represented, the separate projection gap \(\Delta_e^\varphi\) is added. Under the one-slot/no-mid-epoch-reload memory model, an omitted skill can force loss/regret \(T_e\).

For each protected skill \(k\), a complete execution DAG and valid local movement/Lipschitz contracts give a one-update return drift \(\epsilon_{k,t}\). Its cumulative performance drift is at most
\[
E_k(T)=\sum_{t=0}^{T-1}\epsilon_{k,t}.
\]
Record preservation alone does not imply this behavioural bound.

## 5. Cross-phase composition theorem

**Theorem — Conditional RAIA Phase 04–06 assurance.** Assume:

1. Every Phase 04 confidence region satisfies the sampling and model assumptions recorded in Phase 04, and the allocated simultaneous failure budget is \(\alpha_{04}\).
2. Every Phase 05 policy/option evaluation uses the fixed candidate class, disjoint IID held-out data, target-support and common-initial-law assumptions, and the declared finite task family; its simultaneous failure budget is \(\alpha_{05}\).
3. Every Phase 06 accepted admission preserves the active/provenance capacities and protected subset.
4. Every protected skill has a justified, complete execution-dependency DAG and a valid one-update drift certificate.
5. Each fixed-share epoch uses full-information feedback on a fixed active pool; any global comparator projection gap is explicitly charged.

Then the joint statistical event \(\mathcal E_{04}\cap\mathcal E_{05}\) has probability at least
\[
\Pr(\mathcal E_{04}\cap\mathcal E_{05})
\geq1-\alpha_{04}-\alpha_{05}
\]
by the union bound, without an independence requirement between these two events. On that joint event, every positively accepted causal lesson and target-task transfer satisfies its declared threshold; Phase 06 registry invariants hold deterministically; the online selector obeys
\[
\mathcal R_T
\leq
\sum_e\sqrt{\frac{T_e A(K_e,T_e,S_e^\varphi)}2}
+\sum_e\Delta_e^\varphi;
\]
and the protected behaviour loss is at most its cumulative drift charge.

If a common declared aggregate utility \(U\) satisfies the per-update contract
\[
U_{t+1}-U_t
\geq g_t-\sum_{k\in\mathcal P_t}q_k\epsilon_{k,t},
\qquad q_k\geq0,\quad\sum_kq_k=1,
\]
then telescoping gives
\[
U_T-U_0\geq
\sum_{t=0}^{T-1}g_t-
\sum_{t=0}^{T-1}\sum_{k\in\mathcal P_t}q_k\epsilon_{k,t}.
\]
Every non-additive task interaction must be included in \(U\) or separately bounded.

**Proof.** The statistical event follows from the two simultaneous coverage guarantees and the union bound. The Phase 04 and Phase 05 threshold decisions are sound on their respective coverage events by construction of their intervals. The Phase 06 registry invariants follow by induction over accepted admission updates. The epoch regret and protected-drift terms follow from the fixed-share theorem and the dependency sensitivity theorem, respectively. The utility inequality follows by summing the per-update lower bound; its increments telescope. The theorem is conditional on all five premises, and it does not infer that an empirical system satisfies them. \(\square\)

## 6. What the integrated result does not claim

- No observational data-only identification of unrestricted hidden causal effects.
- No uniform confidence over an unrestricted adaptive family of measurable tests.
- No skill discovery or optimal-policy guarantee beyond the fixed candidate dictionary.
- No off-policy evaluation without target support or a separate valid estimator.
- No option coupling for changed/hidden semantics or unbounded duration without a tail condition.
- No optimal memory allocation, bit-level compression, or guaranteed retrieval fidelity.
- No dynamic-comparator bandit tracking theorem.
- No architecture-level behavioural guarantee until all execution dependencies and constants are validated.
- No single end-to-end Lean theorem, deployed model, selective unlearning or revocation guarantee; those belong to later mathematical and implementation phases.

The phase result registers, extended foundations and completion report identify these as explicit assumptions or scope boundaries. They are not silently counted as proved.

## 7. Proof and evidence map

| Mathematical component | Paper proof | Lean scope | Independent finite fixtures |
|---|---|---|---|
| Phase 04 identification, partial identification and confidence coverage | Yes | Non-identifiability, moment-set/interval logic and decision contracts only | Python/Sage rational cases and exhaustive design enumerations |
| Phase 05 extraction, PDIS, OPE and option coupling | Yes | Bellman, residual and coupling-bound algebraic consequences only | Python/Sage PDIS, option-kernel, reward and transfer fixtures |
| Phase 06 admission, DAG sensitivity, fixed share and Exp3 | Yes | Registry, scalar potential/sensitivity, projection-gap and finite omission contracts only | Python/Sage path-prior, finite regret and capacity fixtures |
| Cross-phase theorem above | Yes; union-bound and deterministic composition | Not one unified Lean declaration | Constituent fixtures only |

See:
- docs/Plan/Phase-04-06-Completion-Report.md
- math/PHASE-04-06-LITERATURE-AND-NOVELTY-AUDIT.md
- math/phase-04/RESULT-REGISTER.md
- math/phase-05/RESULT-REGISTER.md
- math/phase-06/RESULT-REGISTER.md


## 8. 15 December extension of the integrated contract

The preceding conditional theorem admits the following additional phase results without changing its assumptions hierarchy.

### Phase 04 — countable pre-registered tests

For countably many tests indexed by \(j\), take weights \(\omega_j>0\) with \(\sum_j\omega_j=1\) and radii
\[
r_{j,n}=\sqrt{\frac{\log(2/(\alpha_n\omega_j))}{2n}}.
\]
The countable union bound gives the same per-look coverage probability \(1-\alpha_n\). For countably many pre-indexed lessons and tests, the weights are placed over lesson/test pairs and the look-level error budget is summable. No uncountable VC/pseudodimension result is implied.

### Phase 05 — two OPE certificates and their distinct premises

A held-out policy class may be evaluated by:
- per-decision importance sampling with known/correct behaviour propensities and target support; or
- a sequential doubly robust score with independently fitted nuisance models, where each policy must satisfy either the correct logging-propensity premise or the correct target Bellman-Q premise.

The DR score's finite-class Hoeffding interval uses the explicit range \(B_H+2D_{\rm DR}\). ESS is only a weight diagnostic. Clipping creates a tail-bias term that must be bounded and added to the interval. Neither ESS nor clipping removes support assumptions.

### Phase 06 — availability and weighted-storage accounting

If only a nonempty known subset \(A_t\) of validated skills is available at round \(t\), with an always-available safe fallback, partition the horizon into maximal constant-\(A_t\) segments and reset fixed-share. The comparator must belong to \(A_t\) on every round. The sum of segment bounds is valid but can be linear when there are \(T\) segments; it is not a specialist/sleeping-experts guarantee.

With per-skill storage costs \(m_k\), selector metadata \(b_{\rm sel}\), active storage budget \(C_{\rm mem}\), and separate archive budget \(B_G\), a minimum active cost \(m_{\min}+b_{\rm sel}\) yields \(K\leq K_{\max}=\lfloor C_{\rm mem}/(m_{\min}+b_{\rm sel})\rfloor\). Fixed-share can therefore use \(K_{\max}\) in its capacity term. Weighted capacity and the comparator-projection loss remain separate; this is not a compression-fidelity theorem.

### Updated cross-phase terms

For availability-constant epochs \(e\), let \(K_e\leq K_{\max}\), horizon \(T_e\), and within-epoch comparator switch count \(S_e\). The total full-information selector bound is
\[
\mathcal R_T\leq
\sum_e\sqrt{\frac{T_eA(K_e,T_e,S_e)}2}
+\sum_e\Delta_e^\varphi.
\]
For each protected policy \(k\), the behavioural-drift charge remains \(E_k(T)=\sum_{t<T}\epsilon_{k,t}\). A common utility contract must subtract the weighted protected drift and any non-additive interaction costs separately. The DR validation event is included in \(\mathcal E_{05}\) only when the independent nuisance-training and correct-nuisance premises hold for each evaluated policy.

These additions strengthen the mathematical interface, but do not provide a single end-to-end Lean theorem or a certification of the actual neural execution graph.
