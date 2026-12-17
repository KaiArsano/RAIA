# Phase 05 — Lean 4 Machine-Verification Scope

**Toolchain:** Lean 4 v4.36.0  
**Mathlib:** v4.36.0  
**Project:** math/phase-05/verification/lean  
**Target:** RAIA.Phase05

## Formalized declarations

- `bellman_gap_bound`: from the explicit Bellman one-step residual inequality d ≤ εr + γ(R/(1−γ))εP + γd, prove d ≤ εr/(1−γ) + γRεP/(1−γ)² for 0≤γ<1.
- `target_gain_interval`: combine a source-advantage evaluation interval with a two-policy task-shift bound to produce the target-advantage interval.
- `positive_transfer_certified`: a strictly positive lower endpoint implies positive target advantage.
- `negative_transfer_certified`: a strictly negative upper endpoint implies negative target advantage.
- `SkillPartition`, `composeSkillPolicies`, and `composed_skill_is_guarded`: define a guard cover with uniqueness and prove the selected skill is applicable at each state.
- `disjoint_intervals_have_no_common_value`: incompatible scalar evidence intervals cannot both contain the same value.

## Explicit exclusions

The module does not machine-check the full finite-MDP Bellman derivation from arbitrary transition kernels, the finite total-variation duality lemma, source-evaluation concentration, or sampling-based estimation of reward/transition discrepancies. Those arguments are stated and proved in FOUNDATIONS.md or left as explicit empirical certificate obligations. It does not import Mathlib's or RAIA's previous phase modules except for Mathlib itself; in particular it does not import RAIA.Phase00, RAIA.Phase01_02, RAIA.Phase03, RAIA.Phase03_Formal, or RAIA.Phase04.

The Lean declarations consume abstract real-valued residual, source-coverage, and task-shift premises. They do not encode an MDP transition kernel or prove that a policy is stationary Markov. That policy-class restriction and the validity of the external certificates are stated at the paper level in `FOUNDATIONS.md`.

No `sorry`, `admit`, or user-added axiom is intended in the source. The workflow builds the Phase 05 target in this standalone project only.


## Extension declarations

The extension branch adds semi_mdp_gap_bound. It proves the algebraic consequence of a supplied semi-MDP Bellman residual inequality, with the transition-discrepancy value-range term represented by rewardTVBound. It does not define option trajectories, prove the TV expectation bound, establish the residual inequality from a stochastic semi-MDP, or formalize the full option simulation theorem.


## CI result for the extension declaration

The [isolated Phase 05–06 verification run 49302692066](https://github.com/KaiArsano/RAIA/actions/runs/49302692066) completed successfully on source commit \`17ed3455d218b4cddd81e89deeeeddabdf1c9d08\`. The Phase 05 module, including \`semi_mdp_gap_bound\`, compiled successfully. This declaration proves only the scalar Bellman-residual inequality; it does not formalize option trajectories, the TV expectation inequality, or the stochastic semi-MDP simulation theorem.


## Advanced option-transfer declarations

The completed extension source also contains:

- `bounded_option_kernel_tv_bound`: from a supplied probability cap and a supplied duration-times-primitive-TV coupling bound, derive their minimum.
- `primitive_option_bellman_gap_bound`: convert a supplied primitive-to-option semi-MDP Bellman residual into the corresponding discounted value-gap algebra.

These declarations do not construct the maximal coupling, prove the probability of path divergence is at most \(L\varepsilon_P\), derive the within-option reward discrepancy, define the stochastic option model, or prove the full OPE/change-of-measure concentration results. Those remain paper proofs, with finite Python/Sage fixtures.


## Final isolated compiler verification — 2026-12-15

The corrected Phase 05 module passed its explicit standalone build in
[workflow 49525336602](https://github.com/KaiArsano/RAIA/actions/runs/49525336602),
job 152475302651, on source snapshot
435c83d6f66e9ccbc7bbf63de1858fecec1d667b. The
executed command was lake build RAIA.Phase05. This confirms the current
Phase 05 Lean source compiles under the pinned Lean 4.36.0 and Mathlib
dependencies used by CI.

The successful module includes the finite-horizon doubly robust residual
telescoping declarations and corrected finite-sum membership binders. This
does not prove the probabilistic doubly robust OPE theorem, nuisance-model
correctness, likelihood-ratio change of measure, or the finite-class
concentration inequality.
