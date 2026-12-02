# Phase 00 — Execution, Verification and Research Log

**Phase:** 00 — Mathematical universe and formal preliminaries  
**Record version:** 0.1  
**Scope:** Definitions and mathematical verification only

## 1. Scope decisions

1. Followed the Phase 00 restriction: no RAIA software implementation, model training or practical model experiment.
2. Treated Lean 4 as a proof assistant for foundational lemmas, not as a deployed system component.
3. Used Python with exact rational arithmetic for the quick numerical check.
4. Prepared an independent SageMath exact-arithmetic check.
5. Added a GitHub Actions workflow for Python, Lean 4 and SageMath; results are only marked as passing after the workflow actually completes.
6. Kept changes on phase-00/mathematical-universe. The main branch was not modified.

## 2. Starting repository inspection

At the inspected starting revision, the repository contained the two research-plan documents and a placeholder math/README.md. It had no .github/workflows directory, no Phase 00 verification source and zero existing Actions runs.

## 3. Successful mathematical work

The Phase 00 foundation now defines sets, relations, mappings, operators, typed state spaces, tagged events, deterministic and stochastic transitions, probability and measurable spaces, stochastic processes, directed graphs and hypergraphs, linear and tensor spaces, optimization, convergence, information measures, and proof/result statuses.

The proposed state is retained as R = (theta, M, K, G), but its coordinates have separately declared carrier spaces. No independence between coordinates is assumed.

A provenance hypergraph is used for joint derivations. Strict time rank is a sufficient acyclicity condition for the derivation subgraph to which it is applied; it is not imposed on every relationship.

## 4. Python exact-arithmetic result

Python's fractions.Fraction was used to avoid floating-point rounding:

- P = (4/5, 1/5)
- Q = (3/10, 7/10)
- K = ((9/10, 1/10), (1/5, 4/5))
- P K = (19/25, 6/25)
- Q K = (41/100, 59/100)
- TV(P,Q) = 1/2
- TV(PK,QK) = 7/20

Both rows of K sum to one and both output vectors are probability distributions. The inequality is confirmed for this finite example only.

## 5. Failures, dead ends and corrections

### 5.1 No existing CI workflow

**Observation:** There was no existing Actions workflow or workflow run to reuse.  
**Dead end:** Looking for an existing Lean/Sage workflow in the repository could not succeed because the workflow directory was absent.  
**Correction:** A dedicated Phase 00 workflow is being added.

### 5.2 Overly strong DAG assumption

**Initial simplification considered:** Treat every provenance relationship as a DAG.  
**Problem:** Reference and feedback relationships need not be derivation edges; forcing them all into a DAG would impose an unjustified restriction.  
**Correction:** Use directed hyperedges for joint derivations, and impose strict time rank only on selected derivation subgraphs.

### 5.3 Deterministic transition used for stochastic evolution

**Problem:** A total function returns one next state, whereas a random update is represented by a conditional probability measure.  
**Correction:** Distinguish deterministic transition functions from measurable probability kernels.

### 5.4 Markov property assumed without justification

**Problem:** Earlier history may affect the next state even when the current state and current event are fixed.  
**Correction:** State the Markov condition explicitly and require a sufficiency argument; otherwise retain history dependence or enlarge the state.

### 5.5 Numerical example mistaken for universal proof

**Problem:** A single finite example with decreasing total variation is not a proof that every stochastic kernel contracts total variation.  
**Correction:** Classify the computation as a finite sanity check, not a theorem.

### 5.6 Novelty not established

**Problem:** A newly named combination or notation is not evidence of mathematical novelty.  
**Correction:** Keep the candidate contribution marked Conjectured and novelty unchecked until a proper literature comparison and independent review occur.

## 6. Verification status at the time of branch preparation

| Check | Tool | Status |
|---|---|---|
| Exact rational arithmetic in the working session | Python | Passed |
| Reproducible Python source in repository | Python / Actions | Pending workflow |
| Formal state and function lemmas | Lean 4 | Source prepared; CI pending |
| Independent rational matrix check | SageMath | Source prepared; CI pending |
| General probability-kernel theorem | Not claimed | Deferred |
| Novelty review | Literature review | Not performed |

A prepared source file is not a passing test. Workflow failures, environment errors and mathematical counterexamples must be distinguished and retained in later log updates.

## 7. Completion boundary

The foundational definitions and notation have been prepared. Python's exact-arithmetic example passed in the working session. Lean and SageMath are not reported as verified until their GitHub Actions jobs pass.

Even after CI passes, completion refers only to the Phase 00 foundational-definition deliverable. It does not establish the proposed novel contribution, complete Phase I, or prove the RAIA Research Conjecture.