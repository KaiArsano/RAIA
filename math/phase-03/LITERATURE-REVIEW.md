# Phase 03 — Literature Review and Novelty Audit

**Status:** Initial targeted review; C03-1 novelty remains unestablished.

## Scope

The review checks whether trajectory representations, belief-state sufficiency, predictive-state representations, state abstraction/bisimulation, and bounded decision-value loss are established. The purpose is to avoid relabeling known results as new.

## Relevant work

### POMDP belief states

Kaelbling, Littman, and Cassandra, “Planning and Acting in Partially Observable Stochastic Domains,” Artificial Intelligence 101 (1998), 99–134. Belief distributions over latent states are sufficient statistics for action-observation history under the POMDP model and usual control objective.

- Paper: https://people.csail.mit.edu/lpk/papers/aij98-pomdp.pdf
- Further explanation: https://pmc.ncbi.nlm.nih.gov/articles/PMC2748358/

This does not justify assuming belief sufficiency under omitted model uncertainty, misspecified observations/rewards, or arbitrary expanded query classes.

### Predictive representations of state

Littman and Sutton, “Predictive Representations of State,” Advances in Neural Information Processing Systems 14 (2001). They represent state through action-conditional predictions of future observations and compare predictive representations with POMDP and finite-order Markov representations.

- Proceedings: https://proceedings.neurips.cc/paper/2001/hash/1e4d36177d71bbb3558e43af9577d70e-Abstract.html

This is a direct antecedent to predictive query signatures. RAIA cannot claim to introduce predictive state representations.

### State abstraction and bisimulation

Abel, Hershkowitz, and Littman, “On the Necessity of Abstraction” (2019). This review discusses compact task-sufficient state abstractions, including exact and approximate bisimulation-based methods.

- Review: https://pmc.ncbi.nlm.nih.gov/articles/PMC6706087/

The Phase 03 quotient over histories is closely related to predictive equivalence and state abstraction. The equivalence-class minimality proof is elementary partition mathematics and is not claimed as novel.

### Total variation and bounded utilities

The bound from total variation to bounded-function expectation differences is standard probability theory. It is restated to fix the convention TV(P,Q)=sup_B|P(B)-Q(B)|, under which the utility-range constant is M-m.

## Comparison

| Phase 03 element | Existing relationship | Novelty assessment |
|---|---|---|
| Episode as temporal trajectory | Standard MDP/POMDP model | Established |
| Belief as POMDP information state | Classical POMDP result | Established |
| Predictive query signature | Predictive-state representations and abstraction | Strong overlap |
| Coarsest quotient by equal future-query laws | Equivalence-class construction | Not claimed novel |
| TV-to-bounded-utility bound | Standard inequality | Not claimed novel |
| Provenance carried as a separate sidecar | Related to data lineage and Phase 02 | Combination may be useful; novelty unestablished |
| Versioned future-query class attached to experience | Task-relative framing | Not yet a new theorem |

## Research gap assessment

The defensible question is not whether experience can be compressed; task-specific sufficient representations already exist. A sharper question is whether a provenance-constrained predictive representation can be characterized jointly with (i) a changing family of future decision queries, (ii) a quantitative decision-loss bound, and (iii) explicit lineage-retention cost or lower bounds.

The present phase establishes a clean mathematical interface and finite verification fixture. It does not prove a new storage lower bound, compression algorithm, or generalization guarantee. Further work must compare the joint formulation against predictive-state representations, bisimulation metrics, statistical sufficiency, and provenance semirings before any novelty claim.

## References

1. L. P. Kaelbling, M. L. Littman, A. R. Cassandra. “Planning and Acting in Partially Observable Stochastic Domains.” Artificial Intelligence 101 (1998), 99–134. https://people.csail.mit.edu/lpk/papers/aij98-pomdp.pdf
2. M. L. Littman, R. S. Sutton. “Predictive Representations of State.” Advances in Neural Information Processing Systems 14 (2001). https://proceedings.neurips.cc/paper/2001/hash/1e4d36177d71bbb3558e43af9577d70e-Abstract.html
3. D. Abel, D. Hershkowitz, M. L. Littman. “On the Necessity of Abstraction.” 2019. https://pmc.ncbi.nlm.nih.gov/articles/PMC6706087/
4. “A primer on partially observable Markov decision processes (POMDPs).” Methods in Ecology and Evolution (2021). https://besjournals.onlinelibrary.wiley.com/doi/10.1111/2041-210X.13692

## Conclusion

The core mathematics is sound at the stated abstraction level, subject to the assumptions in FOUNDATIONS.md. The obvious ingredients are established. **C03-1 remains a candidate research direction, not a verified novel contribution.**
