# Phase 08 — Lean 4 Formal-Verification Scope

The standalone Lean project formalises the finite-set transition and core algebra.

## Targeted declarations
- \`transition\`: \(T_{F,N}\) on a pair of finite sets.
- \`transition_comp\`: exact two-operation composition into the union normal form.
- \`transition_commute\`: commutativity derived from that normal form.
- \`transition_idempotent\`: replay idempotence and the fixed-point property.
- \`transition_preserves_consistency\`: disjoint active/blocked sets remain disjoint.
- \`blocked_monotone\`: blocked identifiers are never removed.
- \`runSequence_normal_form\`: finite-sequence reduction.

## Exclusions
The module does not formalise provenance capture, a mutable skill-slot registry, artifact semantic content, distributed delivery, or computational complexity. The slot-conflict counterexample and provenance assumptions remain explicit in the paper and finite fixtures.

Build from \`math/phase-08/verification/lean\`:
\`\`\`sh
lake update
lake build RAIA.Phase08
\`\`\`
A successful build certifies only the finite-set declarations compiled by this target.
