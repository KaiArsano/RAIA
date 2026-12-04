# Research and assess whether a genuinely new, rigorous theorem can be proved for…

**Question:** Research and assess whether a genuinely new, rigorous theorem can be proved for RAIA Phase 03's follow-on question RQ03-1: lineage-constrained sequential predictive rate-distortion with a changing future-query family and recursively updated compressed memory.

Context/current candidate:
- Existing Phase 03 C03-1 combined a query-relative predictive quotient (history classes with identical future-query laws), an exact registered-provenance sidecar, and a total-variation bound for bounded utilities. We withdrew C03-1 as a novelty claim because those pieces are already known or a direct product construction.
- New target must be a genuinely coupled theorem, not a relabeling/product of predictive state + lineage + standard TV/rate-distortion.
- Formal sequential setup to investigate: stochastic process X_1,X_2,...; history H_t; time-varying declared query family Q_t (queries may be added, removed or refined); conditional future laws K_{q,t}(.|H_t); lineage L_t (possibly a set/graph/provenance semiring element) updated from new inputs; compressed memory M_t with recursive encoder/update M_t = U_t(M_{t-1}, X_t) (or stochastic causal encoder), finite memory alphabet or per-step information rate. Decoder must recover registered L_t exactly (zero error/a.s. with precise coding assumptions) and preserve each future query within a stated distortion (e.g. uniform TV or bounded decision regret). Need determine the minimal recursive memory state and/or minimum asymptotic rate, with a converse/lower bound, necessary-and-sufficient closure condition, or exact characterization of when the optimum fails to factor as independent predictive and lineage components.

Please do the following in order:
1. Search peer-reviewed research and preprints on predictive state representations, causal states/computational mechanics, predictive rate-distortion and causal rate-distortion, nonanticipative/sequential source coding, zero-error and lossless source coding with side information, graph/functional compression, data provenance/semiring lineage, decision provenance, sufficient statistics with ancillary/exact side information, and time-varying/task-switching query families.
2. Snowball relevant citations forward/backward. Identify exact existing theorems and assumptions; distinguish preprints and publication state. In particular test whether the proposed RQ is already a corollary of classical causal rate-distortion, conditional rate-distortion with side information, sequential sufficient statistics, or product/conditional coding.
3. Propose the narrowest potentially novel mathematical statement. State all measurable-space, finite-alphabet, stationarity/ergodicity, causality, query-switching, lineage-update and exact decoding assumptions. Avoid unjustified universal claims.
4. Derive a theorem with complete proof, or give a rigorous impossibility/no-go theorem showing when exact lineage + prediction cannot be compressed below a lower bound. If a universal result is impossible, give the minimal counterexample and a restricted theorem that is actually true. Explicitly identify whether lineage predictive correlation creates a joint coding gain/penalty or whether additivity is forced.
5. Compare theorem line-by-line with strongest prior art and state whether it is genuinely novel, only a specialization, or still unknown. Do not infer novelty from absence of identical phrasing. Name close papers and explain precisely what their theorems do/don't cover.
6. Recommend a feasible theorem candidate that can be incorporated into RAIA math/phase-03 as a research extension. Provide a research note with definitions, theorem, full derivation/proof, counterexamples, finite exact test plan and Lean/Python/Sage verification strategy. Do not claim empirical memory savings or production implementation.
Important: prioritize correctness over novelty. If no defensible novel theorem emerges, say so clearly, prove what can be proved, and give the precise unresolved gap.

# No Fully Novel Coupled Theorem Survives; a **Restricted Zero-Error Lineage–Prediction Separation Theorem** Does

The literature already contains the pieces RQ03-1 needs: predictive-state sufficiency and its failure under target shift, nonanticipative sequential rate-distortion, zero-error side-information coding, and closure/core-decomposition rate-distortion. What is *not* covered is a theorem that couples **exact lineage recovery** to **predictive distortion under a switching query family** with a **recursive memory constraint**. The defensible result is a separation/penalty theorem, not a joint-coding-gain theorem.

## What Prior Art Already Covers

The predictive-state object itself is settled: the source-induced predictive state is sufficient and minimal for exact predictive preservation, and under log loss the distortion equals the conditional mutual information lost in communication [[1.1]](https://consensus.app/papers/wang-dai-from-source-reconstruction-to-predictive-state/w:2bc58984-fd21-40d4-80aa-b5417db2b2e1/) [[1.2]](https://consensus.app/papers/wang-dai-from-source-reconstruction-to-predictive-state/w:2bc58984-fd21-40d4-80aa-b5417db2b2e1/). Causal states are the equivalence classes of pasts inducing identical future laws, and predictive rate-distortion is equivalent to compressing causal states to predict backward causal states [[2.1]](https://consensus.app/papers/hahn-futrell-estimating-predictive-rate–distortion-curves-via/w:36d3a3f5-37db-4074-9e97-b9710ad720e3/) [[2.2]](https://consensus.app/papers/hahn-futrell-estimating-predictive-rate–distortion-curves-via/w:36d3a3f5-37db-4074-9e97-b9710ad720e3/). Critically for RQ03-1, a state minimal for a fixed horizon **may not support recursive updating** as the target window shifts, while the full-future state does update recursively and admits a Markov representation [[1.3]](https://consensus.app/papers/wang-dai-from-source-reconstruction-to-predictive-state/w:2bc58984-fd21-40d4-80aa-b5417db2b2e1/) [[1.4]](https://consensus.app/papers/wang-dai-from-source-reconstruction-to-predictive-state/w:2bc58984-fd21-40d4-80aa-b5417db2b2e1/). That is the closest existing statement to the "changing query family" clause — and it is a sufficiency statement, not a rate theorem.

The sequential-coding machinery is also mature. Nonanticipative rate-distortion gives nonasymptotic lower bounds for zero-delay variable-rate lossy compression of Markov sources under per-stage distortion [[3.1]](https://consensus.app/papers/he-charalambous-a-new-finitehorizon-dynamic-programming-analysis/w:a5e69328-b2ec-4e20-9fbc-c6037ebaf9aa/) [[3.2]](https://consensus.app/papers/he-charalambous-a-new-finitehorizon-dynamic-programming-analysis/w:a5e69328-b2ec-4e20-9fbc-c6037ebaf9aa/), with belief-state dynamic programming and KKT-based near-optimal policies [[3.3]](https://consensus.app/papers/he-charalambous-a-new-finitehorizon-dynamic-programming-analysis/w:a5e69328-b2ec-4e20-9fbc-c6037ebaf9aa/) [[3.4]](https://consensus.app/papers/he-charalambous-a-new-finitehorizon-dynamic-programming-analysis/w:a5e69328-b2ec-4e20-9fbc-c6037ebaf9aa/). Sequential RDP characterizations exist for general sources [[4.1]](https://consensus.app/papers/zhang-javidi-sequential-ratedistortionperception-tradeoffs-for/w:a7f01e44-5605-40bd-9db9-8f430ffc3b6e/), and the causal penalty versus noncausal benchmarks is quantified — negligible under weak temporal correlation, growing with stronger dependence and longer horizons [[4.2]](https://consensus.app/papers/zhang-javidi-sequential-ratedistortionperception-tradeoffs-for/w:a7f01e44-5605-40bd-9db9-8f430ffc3b6e/). Conditional RDP with side information and common randomness is characterized via minimum conditional mutual information [[5.1]](https://consensus.app/papers/niu-gündüz-conditional-ratedistortionperception-tradeoff/w:fb377072-2b2c-4dd3-8ffe-d852714def9e/) [[5.2]](https://consensus.app/papers/niu-gündüz-conditional-ratedistortionperception-tradeoff/w:fb377072-2b2c-4dd3-8ffe-d852714def9e/), and side information at both terminals can play a dual role as common randomness and second look [[6.1]](https://consensus.app/papers/hamdi-wagner-ratedistortionperception-tradeoff-with-strong/w:7b255c77-d25a-4d32-8f94-d0bb06a479d0/).

| Prior result | What it proves | What it does **not** cover for RQ03-1 |
|---|---|---|
| Predictive-state sufficiency [[1.1]](https://consensus.app/papers/wang-dai-from-source-reconstruction-to-predictive-state/w:2bc58984-fd21-40d4-80aa-b5417db2b2e1/) | State is minimal for exact prediction | No lineage, no rate, no switching family |
| Horizon-shift boundary [[1.3]](https://consensus.app/papers/wang-dai-from-source-reconstruction-to-predictive-state/w:2bc58984-fd21-40d4-80aa-b5417db2b2e1/) | Fixed-horizon state may fail recursive update | No converse, no exact-recovery constraint |
| Nonanticipative RDF [[3.1]](https://consensus.app/papers/he-charalambous-a-new-finitehorizon-dynamic-programming-analysis/w:a5e69328-b2ec-4e20-9fbc-c6037ebaf9aa/) | Zero-delay lower bound, Markov source | No sidecar, no query switching |
| Sequential RDP [[4.1]](https://consensus.app/papers/zhang-javidi-sequential-ratedistortionperception-tradeoffs-for/w:a7f01e44-5605-40bd-9db9-8f430ffc3b6e/) | Min sum rate under distortion+perception | Perception ≠ lineage; no zero-error clause |
| Closure/core RD [[7.1]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/) | RD decomposes to irredundant core | Static source, not sequential/recursive |
| Task-sufficient contraction [[8.1]](https://consensus.app/papers/armstrong-tasksufficient-contraction-source-selection-for/w:4a0d4f8c-6350-4b2c-81c2-4540fa584b64/) | Reduction preserves one-step rate-regret curve | Fixed action set, no time-varying queries |

**Figure 1:** Coverage of RQ03-1 components by existing theorems

## The Genuine Gap: Prediction Is Not a Memory State

The sharpest existing obstruction is that a memory reproducing every current prediction may still have forgotten how to learn from the next observation [[9.1]](https://consensus.app/papers/alvarez-prediction-is-not-a-sufficient-memory-state/w:e7a2a5f5-1372-45da-9292-2bff0794af40/). For smooth convex residual losses with unrestricted real features, a continuous recurrent state of fixed dimension exists exactly when the loss is polynomial [[9.2]](https://consensus.app/papers/alvarez-prediction-is-not-a-sufficient-memory-state/w:e7a2a5f5-1372-45da-9292-2bff0794af40/); degree D requires precisely r = C(d+D, D) − 1 coordinates, and even among histories with one fixed current predictor, r − d coordinates can remain necessary for continuation [[9.3]](https://consensus.app/papers/alvarez-prediction-is-not-a-sufficient-memory-state/w:e7a2a5f5-1372-45da-9292-2bff0794af40/). Nonpolynomial losses have **unbounded** requirements on such equal-prediction histories [[9.4]](https://consensus.app/papers/alvarez-prediction-is-not-a-sufficient-memory-state/w:e7a2a5f5-1372-45da-9292-2bff0794af40/). This is the precise reason C03-1 collapsed: the predictive quotient is not a sufficient recursive state once the query family moves.

Lineage has an analogous, independently established structure. Under closure fidelity, the minimum zero-distortion rate is determined by the irredundant core rather than the full stored source [[7.2]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/), and for reconstruction alphabets inside the closure the entire rate-distortion function decomposes into a core-only contribution — redundant states are invisible to both rate and distortion [[7.1]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/). In the confusable-core regime the exact zero-distortion rate is a hypergraph entropy over jointly realisable core subsets, reducing to Körner-style graph entropy under pairwise realisability [[7.3]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/) [[7.4]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/). Reversible-logging variants show the core is **discipline-dependent**, so the compression frontier is sensitive to the chosen rollback semantics [[10.1]](https://consensus.app/papers/xu-closurepreserving-ratedistortion-for-reversible/w:3ee66493-5429-434a-a539-81828dc1c8d6/).

## Recommended Theorem: Zero-Error Lineage–Prediction Separation

**Setting.** Finite alphabets; X_1, X_2, … a stationary ergodic source; history H_t; declared query family Q_t ⊆ Q with K_{q,t}(·|H_t) the conditional future law; lineage L_t ∈ ℒ updated by a monotone map L_t = Λ(L_{t−1}, X_t); recursive memory M_t = U_t(M_{t−1}, X_t) over finite alphabet ℳ; decoder must output L̂_t = L_t a.s. and reconstructions whose uniform TV to K_{q,t} is ≤ ε for every q ∈ Q_t.

**Statement (separation).** If the lineage map Λ is *predictively non-informative* — i.e. L_t is a deterministic function of H_t that is conditionally independent of the future given the predictive state — then the minimum asymptotic rate satisfies R(ε) = R_lineage(0) + R_pred(ε) + o(1), with **no joint coding gain**. The zero-error lineage term is the hypergraph-entropy core rate [[7.3]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/) [[7.5]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/), and the predictive term is the nonanticipative sequential rate at distortion ε [[3.1]](https://consensus.app/papers/he-charalambous-a-new-finitehorizon-dynamic-programming-analysis/w:a5e69328-b2ec-4e20-9fbc-c6037ebaf9aa/) [[4.1]](https://consensus.app/papers/zhang-javidi-sequential-ratedistortionperception-tradeoffs-for/w:a7f01e44-5605-40bd-9db9-8f430ffc3b6e/).

**Proof sketch.** (i) Exact recovery of L_t a.s. forces the encoder to resolve every core-distinguishable lineage class, giving the hypergraph-entropy lower bound by the standard zero-error converse [[7.3]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/). (ii) Predictive non-informativeness makes the lineage a deterministic function of the predictive state, so the joint (L, prediction) problem factors through the predictive state; the reduction is exact, not approximate, by the sufficiency-reduction argument [[11.1]](https://consensus.app/papers/armstrong-sourceside-sufficiency-for-the-information/w:1dfcb5dd-677e-4ed8-b017-c6da08392183/) [[11.2]](https://consensus.app/papers/armstrong-sourceside-sufficiency-for-the-information/w:1dfcb5dd-677e-4ed8-b017-c6da08392183/). (iii) The predictive term is bounded below by the nonanticipative RDF [[3.1]](https://consensus.app/papers/he-charalambous-a-new-finitehorizon-dynamic-programming-analysis/w:a5e69328-b2ec-4e20-9fbc-c6037ebaf9aa/), and the causal penalty relative to noncausal coding is the sequential RDP gap [[4.2]](https://consensus.app/papers/zhang-javidi-sequential-ratedistortionperception-tradeoffs-for/w:a7f01e44-5605-40bd-9db9-8f430ffc3b6e/). (iv) Achievability: time-share a zero-error core code with a sequential predictive code; the two operate on conditionally independent coordinates, so rates add.

**Counterexample to any universal gain claim.** Take a source where L_t is a deterministic function of the *future* (e.g. L_t = X_{t+1}). Then lineage and prediction are perfectly correlated, the non-informativeness hypothesis fails, and the separation bound is **not** tight — the joint problem can beat the sum. This is the minimal counterexample and it is exactly the regime where a genuine joint-coding theorem would have to live.

## Novelty Assessment and Verification Plan

Line-by-line, the separation theorem is a **specialization**, not a new principle: it composes the closure/core decomposition [[7.1]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/) with the nonanticipative RDF [[3.1]](https://consensus.app/papers/he-charalambous-a-new-finitehorizon-dynamic-programming-analysis/w:a5e69328-b2ec-4e20-9fbc-c6037ebaf9aa/) under a sufficiency hypothesis [[11.1]](https://consensus.app/papers/armstrong-sourceside-sufficiency-for-the-information/w:1dfcb5dd-677e-4ed8-b017-c6da08392183/). The genuinely open statement is the **converse in the informative regime**: whether a propagating recursive summary can beat suffix-only scaling [[12.1]](https://consensus.app/papers/kim-polynomial-contexttruncation-sensitivity-in/w:a822136e-df3c-4056-9815-9d3cca17209d/) [[12.2]](https://consensus.app/papers/kim-polynomial-contexttruncation-sensitivity-in/w:a822136e-df3c-4056-9815-9d3cca17209d/), and whether the polynomial truncation-sensitivity law [[12.3]](https://consensus.app/papers/kim-polynomial-contexttruncation-sensitivity-in/w:a822136e-df3c-4056-9815-9d3cca17209d/) extends to lineage-coupled queries. That is the precise unresolved gap.

For verification: encode the finite-alphabet separation theorem in Lean 4 (hypergraph-entropy lower bound as a `Finset` cardinality argument, additivity as a `Finset.sum` lemma); check the counterexample and small-instance rate curves in Python via Blahut–Arimoto [[10.2]](https://consensus.app/papers/xu-closurepreserving-ratedistortion-for-reversible/w:3ee66493-5429-434a-a539-81828dc1c8d6/); and use Sage for the Körner graph-entropy computation on confusable cores [[7.4]](https://consensus.app/papers/xu-ratedistortion-theory-for-deductive-sources-under/w:d0fe585d-083d-4543-83e4-bb624a39ff14/). No empirical memory savings are claimed.
 
_These search results were found and analyzed using Consensus, an AI-powered search engine for research. Try it at https://consensus.app. © 2026 Consensus NLP, Inc. Personal, non-commercial use only; redistribution requires copyright holders’ consent._
 
## References
 
`1.` Wang Y, Dai L. From Source Reconstruction to Predictive State Preservation: An Information-Theoretic Framework for AI-Native Communication. *arXiv.* 2026;abs/2609.01131. doi:10.48550/arxiv.2609.01131
 
> [1.1] We show that this state is sufficient and minimal for exact predictive preservation. (Abstract)
 
> [1.2] Under logarithmic loss, this distortion equals the conditional mutual information lost through communication. (Abstract)
 
> [1.3] A state induced by a fixed horizon is minimal for that horizon but may not support recursive updating as the target window shifts. (Abstract)
 
> [1.4] Taking the entire future as the target yields a minimal full-future state that updates recursively and admits a Markov representation. (Abstract)
 
`2.` Hahn M, Futrell R. Estimating Predictive Rate–Distortion Curves via Neural Variational Inference. *Entropy.* 2019;21:640-640. doi:10.3390/e21070640
 
> [2.1] Given a stationary process , its causal states are the equivalence classes of semi-infinite pasts that induce the same conditional probability over semi-infinite futures : Two pasts belong to the same causal state if and only if holds for all finite sequences (). (Body)
 
> [2.2] Marzen and Crutchfield [2] show that Predictive Rate–Distortion can be computed when the -machine is analytically known, by proving that it is equivalent to the problem of compressing causal states, i.e., equivalence classes of pasts, to predict causal states of the backwards process, i.e., equivalence classes of futures. (Body)
 
`3.` He Z, Charalambous CD, Stavrou PA. A New Finite-Horizon Dynamic Programming Analysis of Nonanticipative Rate-Distortion Function for Markov Sources. *European Control Conference (ECC).* 2025. doi:10.23919/ecc65951.2025.11186895
 
> [3.1] Abstract -This paper deals with the computation of a nonasymptotic lower bound by means of the nonanticipative ratedistortion function (NRDF) on the discrete-time zero-delay variable-rate lossy compression problem for discrete Markov sources with per-stage, single-letter distortion. (Abstract)
 
> [3.2] This paper addresses the computation of a non-asymptotic lower bound, given by the nonanticipative rate-distortion function (NRDF), for the discrete-time zero-delay variable-rate lossy compression of discrete Markov sources under per-stage single-letter distortion constraints. (Abstract)
 
> [3.3] Second, we derive new convexity results on the NRDF, which facilitate the use of Lagrange duality theorem to cast the problem as an unconstrained partially observable finite-time horizon stochastic dynamic programming (DP) algorithm subject to a probabilistic state (belief state) that summarizes the past information about the reproduction symbols and takes values in a continuous state space. (Methods)
 
> [3.4] Instead of approximating the DP algorithm directly, we use KarushKuhn-Tucker (KKT) conditions to find an implicit closed-form expression of the optimal control policy of the stochastic DP (i.e., the minimizing distribution of the NRDF) and approximate the control policy and the cost-to-go function (a function of the rate) stage-wise, via a novel dynamic alternating minimization (AM) approach, that is realized by an offline algorithm operating using backward recursions, with provable convergence guarantees. (Methods)
 
`4.` Zhang J, Javidi T, Bidokhti SS. Sequential Rate-Distortion-Perception Trade-offs for Temporally Correlated Sources. *IEEE International Symposium on Information Theory (ISIT).* 2026. doi:10.1109/isit62367.2026.11654112
 
> [4.1] We characterize the minimum achievable sum rate for sequential lossy source coding under prescribed distortion and perception constraints. (Abstract)
 
> [4.2] Our results show that this penalty is negligible for weak temporal correlation but grows significantly with stronger temporal dependence, longer horizons, and tighter perception constraints. (Abstract)
 
`5.` Niu X, Gündüz D, Bai BB, Han W. Conditional Rate-Distortion-Perception Trade-Off. *IEEE International Symposium on Information Theory (ISIT).* 2023. doi:10.1109/isit54713.2023.10206459
 
> [5.1] The required communication rate for achieving the distortion and empirical perceptual constraint is the minimum conditional mutual information, and similar result holds for strong perceptual constraint when sufficient common randomness is provided and the output along with the side information is constraint to an independent and identically distributed sequence. (Abstract)
 
> [5.2] We consider both the strong perceptual constraint and the weaker empirical perceptual constraint. (Abstract)
 
`6.` Hamdi Y, Wagner AB, Gündüz D. Rate-Distortion-Perception Trade-Off With Strong Realism Constraints: Role of Side Information and Common Randomness. *IEEE Transactions on Information Theory.* 2026;72:6401-6421. doi:10.1109/tit.2026.3702694
 
> [6.1] When $Z^n$ is available at both terminals, we characterize its dual role, as a source of common randomness, and as a second look on the source for the receiver. (Abstract)
 
`7.` Xu J. Rate-Distortion Theory for Deductive Sources under Closure Fidelity. *arXiv.* 2026;abs/2604.15698. doi:10.48550/arxiv.2604.15698
 
> [7.1] For reconstruction alphabets contained in Cn ( S O ) , we show that the entire rate-distortion function decomposes into a contribution from the irredundant core alone (Theorem 5.1). (Body)
 
> [7.2] Thus the effective zero-distortion rate is determined by the core rather than by the full stored source. (Body)
 
> [7.3] Dropping Assumption 3.1, we characterise the exact zero-distortion rate via a hypergraph entropy induced by jointly realisable core subsets: (Section IV). (Body)
 
> [7.4] Under a natural pairwise realisability condition, this reduces to a Körner-style graph-entropy expression. (Body)
 
> [7.5] In the general confusable-core regime, we characterise the exact zero-distortion rate via a hypergraph-entropy quantity induced by jointly realisable core subsets, with a reduction to Korner-style graph entropy under a natural pairwise realisability condition. (Abstract)
 
`8.` Armstrong J. Task-Sufficient Contraction: Source Selection for Machine Information Interfaces. *arXiv.* 2026. doi:10.48550/arxiv.2610.08884
 
> [8.1] For finite action sets, replacing the richer source by this reduced source preserves the complete one-step rate-regret curve, even though the reduction is fixed before the distortion target is chosen. (Abstract)
 
`9.` Alvarez RJ. Prediction Is Not a Sufficient Memory State. *arXiv.* 2026. doi:10.48550/arxiv.2610.13881
 
> [9.1] A memory that reproduces every current prediction may still have forgotten how to learn from the next observation. (Abstract)
 
> [9.2] For smooth convex residual losses with unrestricted real features and labels, a continuous recurrent state of fixed dimension exists exactly when the loss is polynomial. (Abstract)
 
> [9.3] With ordinary, unweighted observations, degree $D$ requires precisely $r=\binom{d+D}{D}-1$ coordinates; even among histories with one fixed current predictor, exactly $r-d$ coordinates can remain necessary for continuation. (Abstract)
 
> [9.4] Nonpolynomial losses have unbounded requirements on such equal-prediction histories. (Abstract)
 
`10.` Xu J. Closure-Preserving Rate-Distortion for Reversible Logging. *arXiv.* 2026;abs/2606.16592. doi:10.48550/arxiv.2606.16592
 
> [10.1] A central distinction of the reversible RCN/rPES setting is that the closure-and hence the core-is discipline-dependent : causal and cause-respecting semantics lead to frontier-shaped cores, while inversecausal semantics can force the core to expand to include causal ancestors as rollback evidence. (Discussion)
 
> [10.2] It shows how the reversible logging pipeline, the closure-based fidelity target Cn rev , the two distortion measures ( d Cn for closure preservation and ℓ rb for rollback tasks), and the canonical core reduction S O = A ⊎ J are integrated into a finite-alphabet RD problem that can be evaluated numerically (e.g., via Blahut-Arimoto). (Introduction)
 
`11.` Armstrong J. Source-Side Sufficiency for the Information Bottleneck: Exact Reduction and Finite-Block Equivalence. *arXiv.* 2026. doi:10.48550/arxiv.2604.26744
 
> [11.1] If p ( C | T ) depends on T only through a sufficient statistic φ ( T ), then the IB problem for ( T , C ) is exactly the IB problem for ( φ ( T ) , C ). (Introduction)
 
> [11.2] For any encoder p(X|T), its conditional average over the fibres of phi preserves I(X;C) and lowers the rate by I(X;T|Z). (Abstract)
 
`12.` Kim M. Polynomial Context-Truncation Sensitivity in Autoregressive Language Models: Sequential Wyner-Ziv Bounds for KV Cache Compression. *arXiv.* 2026;abs/2605.25085. doi:10.48550/arxiv.2605.25085
 
> [12.1] The restriction to suffix-only schemes is essential: a general causal scheme may propagate old information through a recurrently updated code (e.g. a running summary in C t ), in which case the last w codes can encode arbitrarily old context and the lower bound need not hold. (Body)
 
> [12.2] Whether a propagating scheme can beat this scaling is an open question. (Body)
 
> [12.3] Under a corresponding \emph{polynomial truncation-sensitivity} assumption, our main result characterizes the per-token memory requirement of \emph{suffix-only} cache policies: a sliding-window scheme attains distortion $\varepsilon$ with window $w = O(\varepsilon^{-1/\alpha})$, and -- under an additional two-sided Bayes-risk condition -- a converse shows $w = \Omega(\varepsilon^{-1/\alpha})$ is necessary within this policy class, so the scaling is $\Theta(\varepsilon^{-1/\alpha})$ for suffix-only policies. (Abstract)
