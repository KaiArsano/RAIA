# RAIA Phases 04–06 — Mathematical Completion Report

**Execution date:** 14 December 2026  
**Plan source:** docs/Plan/Math-Plan.md  
**Paper:** Paper B  
**Disposition:** the three phase-level required mathematical results are completed under the explicit assumptions in this report. The programme's deliberately broad conjectures are not asserted in unrestricted form, and no novelty claim is made.

## Executive result

The Phase 04–06 plan required (04) confidence-controlled causal attribution and a formal account of observational non-identifiability; (05) mathematical skill acquisition, validation, composition and conditional transfer; and (06) bounded-memory continual improvement with stability and regret accounting.

The resulting package supplies:
- causal identification and partial-identification definitions, a concrete observational non-identifiability construction, arbitrary-measurable-space finite-test confidence regions, calibrated misspecification margins, and anytime-valid randomized intervals for two distinct estimands;
- a concrete finite-dictionary skill extraction/validation rule, per-decision off-policy evaluation, task-transfer/negative-transfer certificates, composition conditions, and a primitive-to-option coupling theorem for shared bounded-duration options;
- a two-budget bounded-memory admission rule, protected-behaviour sensitivity through a dependency DAG, fixed-share tracking regret depending on C,T,S, an explicit loss penalty for skills outside the active registry, an omitted-skill lower bound, a bandit-feedback fixed-comparator alternative, and cumulative stability–plasticity accounting.

The results are in the mathematical paper and phase foundations. Lean verifies specified algebraic/set contracts; Python and SageMath verify exact finite fixtures. General concentration, coupling and online-learning proofs remain paper proofs, and this distinction is recorded explicitly.

---

## Phase 04 — Causal attribution and experience validation

**Roadmap-required result:** a formal theory of causal attribution and evidence-based experience acceptance, with a confidence-controlled probability bound on accepting an incorrect causal lesson and an account of when observational attribution is impossible.

### Delivered mathematical objects

1. **Causal model:** finite-variable acyclic SCM semantics, variable value spaces, endogenous and exogenous parents, structural equations, exogenous joint law, intervention semantics and distinct observational/interventional distributions.
2. **Potential outcomes:** unit-level potential outcomes, observed consistency relation, SATE and superpopulation ATE as different estimands.
3. **Identification:** adjustment identity under consistency, conditional exchangeability and positivity; explicit separation of \(P(Y\mid A)\) from \(P(Y\mid\operatorname{do}(A))\).
4. **Non-identifiability:** two SCMs with the same observed law but distinct intervention effects. This gives a direct counterexample to identifying unrestricted causal effects from observational experience alone.
5. **Partial identification:** identified set over a declared SCM class and sharp lower/upper endpoints relative to that class; monotonicity under nested sensitivity classes.
6. **Finite-alphabet confidence:** method-of-types confidence model set and outer confidence interval for the identified effect set.
7. **Continuous observation spaces:** for arbitrary measurable records and an arbitrary declared SCM class, a confidence region based on a finite pre-registered measurable family \(\phi_j:\mathcal Z\to[0,1]\), with
   \[
   r_n=\sqrt{\frac{\log(2m/\alpha_n)}{2n}}.
   \]
   Hoeffding plus a union bound covers the true model with probability at least \(1-\alpha_n\). Observationally equivalent models share all test moments, so the outer estimand interval covers the full identified set.
8. **Robustness margins:** a contamination/model-approximation corollary adds separately calibrated observed-law, model-moment, and estimand discrepancies to the confidence region/endpoints.
9. **Anytime-valid randomized validation:** separate confidence sequences for the running finite-population SATE and the fixed superpopulation ATE under their respective predictable-randomization assumptions; summable error spending supports repeated looks and pre-indexed multiple lessons.
10. **Decision state:** a pre-specified threshold gives accept, reject or abstain based on the relevant interval endpoint; causal evidence remains keyed to population, intervention, estimand, horizon, outcome scale and model version.

### Theorems and proof status

| Result | Mathematical status | Machine/check status |
|---|---|---|
| Adjustment identification under exchangeability and positivity | Paper proof | Finite exact examples |
| Observational non-identifiability pair | Explicit finite counterexample | Lean finite model checked |
| Finite-alphabet method-of-types region | Paper proof | Finite fixtures; not a Lean probability proof |
| Bounded-moment region on arbitrary measurable spaces | Paper proof by Hoeffding + finite union bound | Lean checks equality-of-moments set closure; not statistical coverage |
| Outer identified-set interval | Paper proof | Lean checks interval inclusion conditional on model coverage |
| Contamination/model-approximation interval | Paper corollary; margins are external premises | Exact triangle-inequality fixtures |
| Running-SATE anytime interval | Paper martingale/Hoeffding–Azuma proof | Exhaustive predictable finite-design fixtures |
| Superpopulation-ATE anytime interval | Corrected paper conditional-mgf proof: decompose \(W_i-\tau_{\rm pop}=(W_i-\tau_i)+(\tau_i-\tau_{\rm pop})\); combine conditional Hoeffding-lemma bounds to obtain \(s_\eta=\sqrt{c_\eta^2+4}\) | Python and SageMath exact-rational heterogeneous-effects counterexample: \(\eta=1/4\), score support \(\{-4,0,4\}\), width \(8>c_\eta=16/3\); regression fixtures are not universal proofs |
| Threshold decision soundness | Set-theoretic contract | Lean checked |

### Corrected superpopulation proof obligation — 17 December 2026

The first version of the superpopulation proof used the range width \(c_\eta=1/[\eta(1-\eta)]\) for \(W_i-\tau_{\rm pop}\) after conditioning only on the past. That direct range claim is not valid when treatment propensity depends on the current pre-treatment context and treatment effects vary across units. The revised proof separates the score into a conditionally centered randomization residual of width at most \(c_\eta\) and a fresh IID unit-effect fluctuation of width at most \(2\). Conditional Hoeffding-lemma bounds combine through the tower property, without assuming those terms are independent, and yield \(s_\eta=\sqrt{c_\eta^2+4}\). The exact heterogeneous-effects fixture makes the old bound failure explicit but is not itself a proof of the general theorem. The corrected general argument remains a paper proof; the isolated Lean target does not formalize this concentration theorem.

### Exact assumptions retained

The arbitrary-space moment result requires IID records, a true SCM in the declared class, and a finite measurable test family fixed before inspecting validation outcomes. It is not uniform over all measurable tests. Robust margins must be externally calibrated. The SATE confidence sequence requires predictable known propensities bounded away from zero and one, bounded potential outcomes, conditional randomization, consistency and no interference. The superpopulation ATE sequence additionally requires fresh IID units independent of the past, a pre-treatment context, a known propensity measurable from past history and current context before assignment, conditional randomization independent of potential outcomes, bounded potential outcomes, consistency and no interference. Its corrected radius is \(r_n=\sqrt{c_\eta^2+4}\sqrt{\log(2/\alpha_n)/(2n)}\), not the former \(c_\eta\)-only radius.

**Acceptance:** the Phase 04 required result is complete as a conditional, confidence-controlled mathematical theory. Unrestricted causal identification from observational data alone is impossible in the presence of observationally equivalent SCMs with different effects; the package explicitly shows this instead of hiding it behind a confidence interval.

---

## Phase 05 — Skill formation and cross-task generalization

**Roadmap-required result:** a mathematical theory of skill acquisition, validation, composition and transfer, with conditions under which transfer improves expected performance while bounding negative-transfer risk under task uncertainty.

### Delivered mathematical objects

1. **Task and skill:** finite discounted MDP, stationary policy \(\pi(a\mid s)\), task identity and applicability domain \(\Omega_k\); a skill record contains policy/option, task scope, provenance, evidence, validation state, version and storage cost.
2. **Extraction:** a fixed finite nonempty policy dictionary \(\Pi_0=\{\pi_1,\ldots,\pi_K\}\), an explicit empirical best-candidate rule on \(D_{\rm ext}\), deterministic tie-breaking and a separate \(D_{\rm val}\).
3. **Trajectory evaluation:** per-decision importance-sampling score
   \[
   Z_{\rm PD}^{\pi}=\sum_{t=0}^{H-1}\gamma^t
   \left(\prod_{u=0}^{t}
   \frac{\pi_u(A_u\mid h_u)}{b_u(A_u\mid h_u)}\right)R_t,
   \]
   with range \(B_{\rm PD}=R\sum_{t=0}^{H-1}\gamma^t\beta^{-(t+1)}\). The likelihood-ratio identity gives unbiasedness, and Hoeffding plus a finite-class union bound gives uniform validation.
4. **Independent acceptance:** select from extraction data, then accept only when the independent validation lower confidence endpoint for skill advantage over baseline is strictly positive. Joint extraction/validation failure is bounded by the sum of allocated error levels.
5. **Transfer and negative transfer:** fixed-policy MDP simulation, trajectory task-class discrepancy, a target-advantage interval for candidate and baseline, and positive/negative/abstain decisions. A finite target-task applicability domain contains only tasks with a positive certified lower endpoint.
6. **Composition:** guarded policy partition yields a well-defined composite selector. The composite policy itself must be globally evaluated: component-wise improvements do not imply a global improvement if routing alters state visitation.
7. **Contradictory experience:** evidence keys include task distribution, initial law, horizon, reward scale, policy/option version, baseline and estimand. Disjoint intervals for the same scalar target make a skill contested and freeze automatic replacement; overlapping intervals are not assumed independent.
8. **Option model:** option triple (initiation, intra-option policy, termination), duration and terminal-state semi-MDP kernel.
9. **Primitive-to-option derivation:** if primitive kernels have uniform TV discrepancy \(\varepsilon_P\), option semantics and controller randomization are shared on matching histories, and duration is at most \(L\), maximal coupling plus a union bound gives
   \[
   d_{\rm TV}(Q_M^\omega,Q_N^\omega)\leq
   \varepsilon_Q=\min\{1,L\varepsilon_P\}.
   \]
   A separate within-option reward discrepancy is derived, followed by the semi-MDP value-transfer inequality
   \[
   |J_M^\mu-J_N^\mu|
   \leq\frac{\varepsilon_R^\omega}{1-\gamma}
   +\frac{\gamma R\varepsilon_Q}{(1-\gamma)^2}.
   \]
   A changed initial decision-state law contributes its own TV term.

### Theorems and proof status

| Result | Mathematical status | Machine/check status |
|---|---|---|
| Fixed-policy MDP simulation / advantage shift | Paper proof | Lean residual/interval consequences |
| Per-decision importance-sampling identity | Paper change-of-measure proof | Exact two-step Python/Sage enumeration |
| Uniform finite-class PDIS/OPE | Paper Hoeffding/union-bound proof | Finite fixtures; not full concentration formalization |
| Finite-dictionary extraction guarantee | Paper proof | Finite extraction/evaluation fixtures |
| Positive-gain independent validation | Paper proof | Exact interval checks |
| Policy-class task discrepancy and negative-transfer interval | Paper proof | Finite fixtures |
| Guarded composition | Definition/proposition | Lean routing contracts |
| Primitive-to-option terminal-kernel coupling | Paper maximal-coupling proof | Exact finite transition fixture; Lean checks min/union-bound consequence |
| Within-option reward and semi-MDP transfer | Paper coupling/Bellman proof | Lean checks discounted residual consequence |
| Contradictory-evidence interval logic | Paper set argument | Lean disjoint-interval result |

### Exact assumptions retained

The skill guarantee is within a fixed declared dictionary; it does not infer a unique or optimal skill outside that set. OPE requires finite horizon, bounded rewards, IID held-out episodes, a common within-task initial-history law and environment kernels, known logging propensities covering target support, and independent extraction/validation. Clipping requires a separate bias bound. Option coupling requires common option initiation, action, termination and randomization semantics, aligned observed histories, no task-specific hidden controller inputs, uniform primitive-step discrepancy on relevant state/action pairs, and a deterministic duration cap \(L\). Unbounded options require a new tail/coupling argument.

**Acceptance:** the Phase 05 required result is complete for finite-dictionary skill acquisition and the stated support-controlled transfer model. The previously open primitive-to-option discrepancy is now derived under explicit bounded-duration/shared-semantics assumptions. Arbitrary discovery and universal transfer are not claimed.

---

## Phase 06 — Continual learning and knowledge stability

**Roadmap-required result:** a mathematical model of continual experience-driven improvement under bounded memory, acquiring validated capabilities while limiting degradation of retained capabilities, with a bound relating memory capacity, improvement and accumulated regret.

### Delivered mathematical objects

1. **Learning state:** \(\mathfrak R_t=(\theta_t,M_t,\mathcal K_t,G_t)\), separating shared parameters, external memory, active skill records and provenance/dependency records.
2. **Two memory budgets:** active skill capacity \(C\) and provenance/tombstone capacity \(B_G\), with protected subset \(\mathcal P_t\). A candidate must pass Phase 04 and Phase 05 validation. A replacement is committed only when both capacities remain feasible; otherwise reject/defer.
3. **Admission theorem:** the protected set, active cardinality and archive capacity remain invariant under every accepted update.
4. **Behavioural stability:** local Lipschitz inequalities over a complete finite execution-dependency DAG produce a path-product bound for each protected head; policy-TV perturbation gives a discounted return-drift charge. A cumulative drift budget is distinct from record retention.
5. **Full-information tracking:** fixed-share on a validated active pool \(K\leq C\), with regret
   \[
   \operatorname{Regret}_T(u)\leq
   \frac{\log K+(T-1-S)\log\frac1{1-q}
   +S\log\frac{K-1}{q}}{\eta}+\frac{\eta T}{8}.
   \]
   Choosing \(q=S/(T-1)\) and the balanced learning rate yields
   \[
   \operatorname{Regret}_T(u)\leq
   \sqrt{\frac{T\,A(K,T,S)}2},
   \]
   with explicit boundary definitions for \(S=0\), \(S=T-1\), and \(T=1\).
6. **Changing skill pools:** reset fixed-share only between epochs and sum epoch bounds. A global comparator not represented in a registry is projected into that registry and pays an explicit cumulative loss-approximation term \(\Delta^\varphi\).
7. **Capacity lower bound:** if more than \(C\) distinct one-slot skills exist and no mid-epoch reload is allowed, an omitted skill can be made uniquely optimal and induce regret \(T\).
8. **Bandit feedback:** fixed-comparator Exp3 expected regret \(O(\sqrt{KT\log K})\) provides a separate alternative when only the selected loss is observed. It is not a switching-aware bandit theorem.
9. **Stability–plasticity accounting:** certified gain, online selection regret, registry approximation cost, and protected behaviour drift are separate terms. A common aggregate utility has a cumulative gain-minus-drift lower bound.

### Theorems and proof status

| Result | Mathematical status | Machine/check status |
|---|---|---|
| Two-budget protected admission | Paper induction | Lean protected/capacity invariants |
| Finite-DAG path-sum sensitivity | Paper induction | Exact finite path-sum fixtures; not full DAG Lean formalization |
| Protected policy-head return bound | Paper MDP simulation corollary | Lean scalar sensitivity composition only |
| Fixed-share tracking regret | Paper potential/path-prior proof | Python finite one-switch and Sage path-prior checks; not full potential theorem in Lean |
| Registry projection penalty | Paper direct algebra | Lean tracking-gap composition |
| Omitted-skill capacity lower bound | Paper adversarial construction | Lean finite-cardinality witness |
| Exp3 fixed-comparator bound | Paper potential/importance-estimator proof | Python exhaustive finite feedback-tree check; not Lean formalization |
| Cumulative stability–plasticity | Paper telescoping proof | Lean finite-sum and potential-to-regret algebra contracts |

### Exact assumptions retained

Fixed-share requires full-information loss vectors and a fixed active pool within each epoch. Exp3 covers a fixed comparator under bandit feedback, not a changing comparator. The projection penalty is required for skills outside the active set. The omitted-skill lower bound assumes a slot-count memory model and no mid-epoch reload. The behavioural-drift theorem requires complete execution dependencies, correct local metrics/constants and certified parameter movements. Record retention alone does not imply behavioural retention.

**Acceptance:** the Phase 06 required result is complete for the stated finite registry and online-learning models. The relation among \(C,T,S\), unrepresented-skill cost and protected drift is explicit; optimal memory allocation, bit-level compression/retrieval, switching-aware bandit tracking and architecture-specific certification remain outside this model.

---

## Cross-phase composition

Let \(\alpha_{04}\) be the total allocated Phase 04 failure budget and \(\alpha_{05}\) the simultaneous Phase 05 evaluation budget. Suppose every causal lesson accepted by Phase 04 is covered on its event, every finite-dictionary skill accepted by Phase 05 is validated on its independent held-out event, and each Phase 06 admission obeys both capacity checks. Then the joint statistical event has probability at least
\[
1-\alpha_{04}-\alpha_{05}
\]
by the union bound. Conditional on this event and on valid architecture-specific drift premises:
- no accepted causal lesson violates its declared threshold;
- every accepted transfer has a strictly positive target-advantage lower bound;
- the protected-set, active-capacity and provenance-capacity invariants hold deterministically;
- online regret is bounded by the sum of the fixed-share epoch bounds plus any registry-projection penalty;
- cumulative protected performance degradation is bounded by the sum of its certified per-update drift charges;
- for a declared aggregate utility, the net capability change is bounded below by accepted gain less protected drift and any separately charged interaction terms.

This is a theorem schema composed from the proved component results. It is a paper-level composition, not one Lean theorem. Each component's sampling and calibration assumptions must hold under the actual selection protocol; reusing evaluation data to adapt the test/policy class requires a separate valid adaptive inference result.

## Verification and acceptance record

The machine-checkable declarations are limited to their exact types. General Hoeffding/method-of-types/martingale confidence arguments, per-decision change of measure and uniform OPE, maximal coupling, option reward accumulation, fixed-share and Exp3 potential arguments, and DAG path recursion remain paper proofs supported by finite exact fixtures.

- Phase-specific status, theorem register, and Lean scope: in the phase 04, phase 05, and phase 06 directories.
- Detailed derivations: each phase's EXTENDED-RESULTS.md.
- Integrated paper: Paper-B.tex, including the two Phase 04–06 theorem inputs.
- Literature and novelty decisions: math/PHASE-04-06-LITERATURE-AND-NOVELTY-AUDIT.md.

No result claims a deployed RAIA model, machine unlearning, later-phase revocation, external peer review, or theorem novelty.


---

## 15 December 2026 — Final extension and source-audit addendum

The completion package was extended after the initial phase report to close additional subproblems from the Phase 04–06 plan.

### Phase 04 additions

The arbitrary-measurable-space confidence region now has a **countable-test theorem**. For a fixed countable class of measurable tests \(\phi_j:\mathcal Z\to[0,1]\), with positive pre-registered weights \(\omega_j\) summing to one, use
\[
r_{j,n}=\sqrt{\frac{\log(2/(\alpha_n\omega_j))}{2n}}.
\]
Hoeffding's inequality for each test and a countable union bound give simultaneous coverage at level \(1-\alpha_n\). Repeated looks and pre-indexed lessons receive a summable overall error budget. This is still not a VC/pseudodimension or unrestricted uncountable-class theorem; data-adaptive test creation needs a new uniform inference argument or independent holdout.

### Phase 05 additions

The paper adds a sequential per-decision doubly robust evaluator. Its nuisance functions are fitted independently of the held-out validation episodes. For each policy, unbiasedness requires either a correct behaviour propensity model on target support or a correct target-policy Bellman Q model. A finite-class Hoeffding interval follows from an explicit bounded score range. If both nuisance models are wrong, a separate bias bound is necessary.

Effective sample size is specified only as a weight-concentration diagnostic. Clipped importance weights reduce the score range but introduce a nonnegative bias bounded by the clipped weight tail; a confidence interval must include an independently or separately valid upper bound for that term. Demonstrations may propose executable policies, but the skill record is the policy/controller with provenance and validation, not a uniquely identified latent reward.

### Phase 06 additions

The paper now includes:
- **Availability-segmented selection:** fixed-share is reset at each maximal interval where the known nonempty available-skill set is constant; a safe fallback remains available. The comparator must be available at every round. This conservative reduction can be linear if availability changes every round and is not the general sleeping-experts guarantee.
- **Weighted active storage:** a skill has storage cost \(m_k\) plus per-skill selector/registry metadata \(b_{\rm sel}\), with separate provenance budget \(B_G\). If each skill has minimum storage cost \(m_{\min}>0\), then
  \[
  K_{\max}=\left\lfloor\frac{C_{\rm mem}}{m_{\min}+b_{\rm sel}}\right\rfloor
  \]
  bounds the active pool size. Substituting \(K_{\max}\) into fixed-share gives a storage-capacity-dependent regret bound; the no-reload omitted-skill lower bound also extends to equal-minimum-cost skills. This is not a compressed-memory fidelity or optimal-allocation theorem.

### Integrated assurance interpretation

The Phase 04 countable-test event can be included in the simultaneous causal coverage allocation. Phase 05 validation may use either the PDIS or DR score, but the latter adds independent nuisance fitting and a per-policy correct-nuisance premise. The Phase 06 active cardinality \(K\) can be bounded by \(K_{\max}\), and the availability-segmented fixed-share bound is summed across availability-constant segments. The registry-projection penalty and protected-behaviour drift remain distinct additional terms. None of these refinements establishes that a deployed RAIA architecture satisfies its causal, support, dependency or calibration assumptions.

### Bibliography and prior-art check

A 37-position reference audit was completed on 15 December 2026. The saved check processed all 37 positions: 33 were resolved by its source index, and 4 returned “could not be checked”; there were no positions classified by that audit as retracted, not found, metadata mismatch, expression of concern, correction-issued or journal-flagged. “Could not be checked” is not a finding that a reference is incorrect. The audit's notice coverage is narrower than its metadata coverage: DOI-less records and several preprint-deposit records did not receive a retraction/correction notice check.

For four conference proceedings where the reference index did not resolve the exact proceedings release, the official publisher pages independently confirm the cited proceedings records: Cook et al. (PMLR 236, 2024), Bhattacharjee and Mahajan (PMLR 167, 2022), Harvey et al. (PMLR 306, 2026), and Thomas and Brunskill (PMLR 48, 2016). The official pages are recorded in the literature audit. The same publisher check confirms Jiang and Li's proceedings paper as 2016; an index result reporting the earlier preprint year does not change the PMLR publication year. The official author-hosted book page confirms the recommended 2020 citation for Hernán and Robins, despite an unrelated chapter match returned by a broad citation index.

The reference audit checks existence/metadata and notices to the extent its sources allow. It does not judge whether each paper actually supports the exact claim attached to its citation. The literature/novelty audit records the closest prior-art categories and continues to make no novelty or priority claim.

### CI and build status — explicitly not represented as passing

The head commit previously inspected, b747369472978bdd1b4288b82b7c55a26fc0da43, had GitHub Actions workflow records with conclusion action_required and zero executable jobs. This means the workflows were gated before job execution; it is neither a pass nor a mathematical failure. The local Desktop Commander device was offline during this execution, and the container had no checkout of the repository, so no local Lean/Python/Sage/LaTeX execution was possible. The existing repository PDF therefore cannot be asserted to be rebuilt from the latest Paper B source.

A fresh head check is required after these updates. If GitHub continues to gate the workflows, the repository owner must approve the pending Actions run from GitHub before the Phase 04, Phase 05–06 and Paper B jobs can execute. Until then:
- general statistical, coupling and online-learning proofs remain paper proofs;
- Lean declarations are only the contracts encoded in their types;
- Python/Sage fixtures are not execution-verified for the latest head;
- Paper-B.pdf is not confirmed to match the latest TeX source.

The draft PR remains open and unmerged. These limitations are part of the acceptance record, not silent passes.


### Current PR-head CI state — 15 December 2026

After the final document updates, the current PR head was re-read as
0f1d077fafda4d050904a0a320a635fd26b79e5a. On that exact SHA, GitHub returned these workflow records:

| Workflow | Run | Conclusion | Executed jobs |
|---|---:|---|---:|
| Paper B PDF build | 49520943909 | action_required | 0 |
| Phase 05–06 isolated verification | 49520944053 | action_required | 0 |
| Phase 04 causal verification | 49520943904 | action_required | 0 |
| Legacy Phase 03 verification | 49520943977 | action_required | 0 |
| Legacy RAIA mathematical verification | 49520943929 | action_required | 0 |

The commit check-runs endpoint reports zero check runs, and the combined commit status is pending with zero status contexts. The three required new jobs have therefore not run. The two legacy workflows are deliberately not approved or started, preserving the instruction not to execute Phase 00–03 Lean verification.

This is the current, exact verification state. The Phase 04–06 mathematical statements and sources are written; the latest-head Lean/Python/Sage execution and Paper B PDF rebuild remain blocked until the repository owner approves the three required new workflow runs in GitHub Actions. No successful job result, fresh PDF, or machine-verified final sign-off is claimed.


---

## Final execution record — successful CI snapshot, 15 December 2026

**This section supersedes the earlier historical CI/build paragraphs above.** The Phase 04–06 code and paper sources completed a full successful verification cycle on source snapshot
435c83d6f66e9ccbc7bbf63de1858fecec1d667b.

### Required workflow results

| Scope | Workflow | Result | Successful jobs |
|---|---:|---|---|
| Phase 04 Lean/Python/SageMath | [49525336708](https://github.com/KaiArsano/RAIA/actions/runs/49525336708) | **Success** | Lean 152475302926; Python 152475302780; SageMath 152475302487 |
| Phase 05–06 Lean/Python/SageMath | [49525336602](https://github.com/KaiArsano/RAIA/actions/runs/49525336602) | **Success** | Phase 05 Lean 152475302651; Phase 06 Lean 152475302245; Python 152475302971; SageMath 152475302708 |
| Aggregate mathematical checks | [49525336767](https://github.com/KaiArsano/RAIA/actions/runs/49525336767) | **Success** | Python 152475302220; SageMath 152475302613 |
| Paper B PDF build | [49525336615](https://github.com/KaiArsano/RAIA/actions/runs/49525336615) | **Success** | Compile and verify/commit PDF 152475302210 |
| Phase 03 finite Python/Sage regression | [49525336593](https://github.com/KaiArsano/RAIA/actions/runs/49525336593) | **Success** | Python 152475302563; SageMath 152475301884 |

The Phase 04 target explicitly ran lake build for RAIA.Phase04; the Phase 05 and Phase 06 isolated projects explicitly ran lake build RAIA.Phase05 and lake build RAIA.Phase06. All three Lean build jobs completed with success. The Paper B workflow compiled the TeX source, verified the resulting PDF and committed the generated artifact.

The legacy Phase 00–03 Lean regression was skipped in the aggregate and Phase 03 workflows because it is a manual opt-in. It was not run and is not reported as a pass, preserving the explicit project instruction not to run the legacy Phase 00–03 Lean formalizations.

### Corrections discovered by CI and resolved

The successful run followed repair of:
- unsupported Phase 05 finite-sum binder syntax in the doubly robust residual telescoping declarations;
- Phase 06 multiplication-order and Finset-summation proof terms;
- a Phase 06 Python fixture expectation that counted individual rounds rather than maximal constant-availability segments;
- missing log/sqrt imports in the Phase 06 SageMath fixture.

The corrected source and fixtures are the versions that passed in the workflow table above. The phase execution logs and Lean verification notes record the corresponding run/job IDs and their exact scope.

### Source equivalence of the current branch head

After the successful run, the generated Paper B PDF was committed and the status, execution-log and Lean-scope documentation were reconciled. A source comparison from the tested snapshot to the current branch head shows only:
- the generated math/Papers/Paper-B.pdf;
- Phase 04/05/06 status and verification documentation;
- execution-log and Lean verification-scope documentation.

The following tested sources have not changed since the successful snapshot: Paper-B.tex, both Phase 04–06 extension TeX inputs, all three Phase 04–06 Lean modules, and all Python/SageMath fixture files. Thus the successful run is current for the mathematical source and executable verification inputs; later commits only record the results and include the PDF produced by the successful build.

At the time of this record, the PR is open, remains a draft, and is unmerged. No Phase 00–03 Lean regression was run. The final disposition remains **conditional mathematical package complete for the explicitly stated assumptions**, not a blanket claim that all statistical/coupling/online-learning results are Lean-formalized or that a deployed RAIA architecture has been certified.


---

## Phase 04 Lean concentration addendum — 17 December 2026

This addendum supersedes the older statement above that all Phase 04 martingale concentration and alpha spending remained paper-only. The separate Lean module `RAIA.Phase04Superpopulation` now formalizes the compositional probability layer under explicit assumptions: bounded and conditional-kernel Hoeffding MGF lemmas, the centered HT residual and width-two unit-effect proxies, their conditional-MGF composition without an independence premise, the corrected proxy identity, finite-look filtration tail bounds, mean-radius inversion, countable union coverage, and the exact telescoping alpha allocation.

The Lean theorem inputs retain strong adaptedness, initial/conditional MGF bounds, and the stated measurability/filtration conditions. The supplement does not yet derive every such premise in one end-to-end theorem from the full fresh-IID, pre-treatment-context, adaptive Bernoulli design plus all causal assumptions. Method-of-types coverage, general adjustment identification, contamination calibration, and unrestricted causal identification remain outside the formalization.

Dedicated Phase 04 run [50086638733](https://github.com/KaiArsano/RAIA/actions/runs/50086638733) passed Python job `154421400854`, SageMath job `154421401539`, and Lean job `154421401728`, including explicit builds of `RAIA.Phase04` and `RAIA.Phase04Superpopulation`, on code commit `bd42a498a0d34f795538ef4c0b9d054039c707db`. Paper B compilation/PDF verification/commit passed in [50086638940](https://github.com/KaiArsano/RAIA/actions/runs/50086638940). The PR remains open and unmerged; no legacy Phase 00–03 Lean regression was run or counted as passing.
