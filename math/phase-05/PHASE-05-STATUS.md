# Phase 05 — Status and Acceptance

**Status: CONDITIONAL MATHEMATICAL PACKAGE COMPLETE.** The roadmap's skill acquisition, validation, composition, and cross-task transfer requirements are specified and proved within a finite policy-dictionary, finite-horizon, support-controlled task model. Unrestricted skill discovery and universal transfer are not claimed.

## Required result

The package defines a skill as a policy with an applicability domain, provenance, evidence, validation state, and version. It specifies:
- A fixed finite policy dictionary and an empirical extraction rule selecting its best candidate on an extraction dataset.
- A disjoint, IID validation dataset and uniform per-decision importance-sampling evaluation.
- A within-dictionary extraction guarantee and a positive-gain confidence rule against a declared baseline.
- Applicability domains containing only target tasks whose simultaneous transfer interval has a positive lower endpoint.
- Fixed-policy MDP simulation and policy-class trajectory discrepancy certificates, including explicit negative-transfer rejection and abstention.
- Guard-partitioned composition, with the composite itself evaluated as a global candidate because component gains need not add under changed state visitation.
- Version-keyed evidence reconciliation: non-comparable keys are not pooled; disjoint intervals for the same scalar target mark a skill contested and trigger a freeze/revalidation state.
- Semi-MDP option semantics and a primitive-to-option theorem deriving the terminal-state/duration TV discrepancy from a uniform primitive transition discrepancy when shared option semantics and a deterministic duration cap hold.

## Principal transfer theorems

For finite-horizon IID behaviour-policy episodes, bounded rewards, common within-task initial-history law and environment kernels, known target-support propensities bounded below, and a fixed finite policy class, the per-decision importance-sampling score is unbiased and Hoeffding gives simultaneous coverage. Selection is performed on separate extraction data and validation is held out.

For options of duration at most L, with identical initiation, intra-option action, termination, and randomization semantics whenever histories agree, uniform primitive-step TV discrepancy epsilonP gives
dTV(QMω,QNω) <= min(1,L epsilonP).
The within-option reward discrepancy and semi-MDP Bellman contraction then give the stated value-transfer bound. Different initial decision-state laws add a separate TV term.

## Verification scope

The isolated Lean target checks the stationary-policy Bellman residual and advantage interval, guard-routing and interval logic, a semi-MDP residual algebra consequence, a bounded option-kernel min/union-bound consequence, and the primitive-to-option discounted Bellman residual algebra. It does **not** formalize the stochastic coupling, OPE concentration, change-of-measure proof, logging assumptions, or empirical task certificates.

Python and SageMath check exact two-step per-decision importance-sampling identities, bounded-duration option transition/reward fixtures, semi-MDP radius arithmetic, contradictory evidence, and the existing transfer fixtures.

- **Phase 05 and Phase 06 Lean/Python/Sage:** see the latest isolated PR workflow linked in the final verification section below.
- **External peer review and empirical transfer experiments:** not performed.

## Assumption boundaries

The extraction guarantee is within the predeclared dictionary; it does not identify a unique skill or prove an optimal policy exists in that dictionary. OPE requires target-support overlap, bounded horizon/rewards, IID held-out episodes, and independent extraction/validation. Clipping requires an explicit bias bound. The primitive-to-option coupling requires uniform transition control on reachable state/action pairs, shared option semantics, aligned observed histories, no task-specific hidden option inputs, and a deterministic duration cap. Unbounded durations require a separate tail/coupling argument. Option or guard composition alone does not imply global improvement; the full composite must be evaluated.

**Novelty:** no novelty or priority claim. Per-decision IS, finite-class Hoeffding, maximal coupling, TV Bellman sensitivity, options, and semi-MDP semantics are established methods. The bounded-duration coupling is a scoped derivation from standard maximal coupling, not claimed as a new principle.

**Acceptance:** conditional mathematical requirements complete; general discovery beyond the dictionary and transfer outside the explicit support/semantics assumptions remain outside the theorem.
