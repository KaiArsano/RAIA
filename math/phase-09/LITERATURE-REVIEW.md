# Phase 09 — Targeted Literature Review

**Search scope:** peer-reviewed and preprint work on algorithm-level proof of unlearning, behavioral and parametric verification, statistical audit errors, executable release evidence, and black-box identifiability. Preprints are marked as such; their presence is not treated as peer review.

## Directly relevant prior art

1. **Weng et al., “Proof of Unlearning: Definitions and Instantiation” (2022), arXiv:2210.11334.** Develops algorithm-level proof-of-unlearning definitions and a trusted-hardware instantiation that combines data lineage and proof support. This predates and materially overlaps the general goal of an auditable unlearning contract.
2. **Xue et al., “Towards Reliable Forgetting: A Survey on Machine Unlearning Verification” (2025), arXiv:2506.15115.** Organizes verification methods into behavioral and parametric categories and surveys assumptions and limitations. The Phase 09 evidence layers must not be presented as the first verification taxonomy.
3. **Brimhall et al., “Mirror Mirror on the Wall, Have I Forgotten it All? A New Framework for Evaluating Machine Unlearning” (2025 preprint), arXiv:2505.08138.** Formalizes computational unlearning through adversarial indistinguishability from retraining. This reinforces the need to state precisely which observations and adversaries an audit claim covers.
4. **Zhao et al., “From Mathematical to Executable Certificates for Machine Unlearning” (2026 preprint), arXiv:2610.02268.** Addresses the gap between mathematical guarantees and the concrete finite-precision artifact actually released. Phase 09 therefore treats evidence authenticity and artifact binding as premises, not as consequences of the abstract proof.
5. **Zhou et al., “Rethinking the Verification of Machine Unlearning” (2026 preprint), arXiv:2611.18658.** Studies output-level deceptive responses and a gray-box representation verifier. Its reported results are empirical and its scope differs from the abstract impossibility theorem here, but it directly warns against treating response conformity as internal forgetting.
6. **Sun et al., “SMI: Statistical Membership Inference for Reliable Unlearned Model Auditing” (2026 preprint), arXiv:2602.01150.** Proposes a statistical membership-inference audit with quantified reference ranges and discusses limitations of naïve membership-inference interpretations.
7. **“Auditing of Unlearning Algorithms” (2026 preprint), arXiv:2607.05898.** Develops hypothesis-testing audits for certified-unlearning privacy parameters, illustrating that statistical audit guarantees are model- and parameter-specific rather than universal.

## Synthesis and boundary

Prior work already covers algorithm-level proof definitions, behavioral/parametric taxonomies, indistinguishability, attacks against output-only verification, and concrete executable-release certification. The contribution of this phase is therefore a scoped formal interface that keeps five different obligations separate, machine-checks the logical soundness/completeness contract, aggregates a finite set of declared event-risk bounds without independence, and makes an observation-collision limit explicit.

The formal union bound does not supply valid alpha or beta values. Those must come from a justified statistical model, a valid confidence construction, or an external certificate. Likewise, the impossibility theorem is a general identifiability argument, not a claim to have invented black-box verification limits.

## References

- Weng et al. (2022), arXiv: https://arxiv.org/abs/2210.11334
- Xue et al. (2025), arXiv: https://arxiv.org/abs/2506.15115
- Brimhall et al. (2025), arXiv: https://arxiv.org/abs/2505.08138
- Zhao et al. (2026), arXiv: https://arxiv.org/abs/2610.02268
- Zhou et al. (2026), arXiv: https://arxiv.org/abs/2611.18658
- Sun et al. (2026), arXiv: https://arxiv.org/abs/2602.01150
- “Auditing of Unlearning Algorithms” (2026), arXiv: https://arxiv.org/abs/2607.05898
