/-!
# Axiom audit for Paper-A

Run with: lake env lean AxiomAudit.lean
The output records the axioms used by each headline theorem.
-/

import RAIA

#print axioms RAIA.rank_strict_along_path
#print axioms RAIA.no_directed_cycle_of_rank
#print axioms RAIA.PureExpr.evaluate_replace_of_not_mem
#print axioms RAIA.dist_le_sum_range
#print axioms RAIA.fixed_point_residual_bound
#print axioms RAIA.reachable_mono
#print axioms RAIA.reachabilityClosure_mono_relation
#print axioms RAIA.reachable_preserves_forward_closed
#print axioms RAIA.sources_subset_inspectionClosure
#print axioms RAIA.inspectionClosure_forward_closed
#print axioms RAIA.inspectionClosure_least
#print axioms RAIA.inspectionClosure_mono_sources
#print axioms RAIA.inspectionClosure_mono_edges
#print axioms RAIA.inspectionClosure_idempotent
#print axioms RAIA.predictiveCode_eq_iff
#print axioms RAIA.predictiveCode_exactly_sufficient
#print axioms RAIA.exact_representation_refines_predictive_quotient
#print axioms RAIA.paired_representation_preserves_components
#print axioms RAIA.transformation_semantics_bound
#print axioms RAIA.lineage_preserved_along_chain
#print axioms RAIA.FinitePOMDP.predictiveWeight_nonnegative
#print axioms RAIA.FinitePOMDP.bayesPosterior_nonnegative
#print axioms RAIA.FinitePOMDP.bayesPosterior_sum_one

#print axioms RAIA.positiveVariation_eq_negative_of_equal_mass
#print axioms RAIA.finiteTotalVariation_eq_positive_of_equal_mass
#print axioms RAIA.abs_expectationDifference_le_totalVariation
#print axioms RAIA.abs_expectationDifference_le_positiveVariation
#print axioms RAIA.dag_residual_le_majorant
#print axioms RAIA.no_cycle_of_strict_topological_rank
#print axioms RAIA.conditional_rate_distortion_variational_identity
#print axioms RAIA.zero_distortion_implies_exact_reconstruction
#print axioms RAIA.sequential_conditional_information_identity
