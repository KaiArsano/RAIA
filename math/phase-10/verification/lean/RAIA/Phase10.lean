import Mathlib

namespace RAIA.Phase10

/-- Cost of discovery, unlearning, and verification in normalized integer work units. -/
def selectiveCost
    (nodeDiscoveryRate edgeDiscoveryRate unlearnRate checkpointRate
      retainedRate requestRate assuranceRate verificationRate
      affected affectedEdges affectedCheckpoints retainedVolume
      requests assuranceStrength : Nat) : Nat :=
  nodeDiscoveryRate * affected +
  edgeDiscoveryRate * affectedEdges +
  unlearnRate * affected +
  checkpointRate * affectedCheckpoints +
  retainedRate * retainedVolume +
  requestRate * requests +
  assuranceRate * (assuranceStrength * affected) +
  verificationRate * affected

/-- Linear coefficient implied by the locality/workload constants. -/
def localCoefficient
    (nodeDiscoveryRate edgeDiscoveryRate unlearnRate checkpointRate
      retainedRate requestRate assuranceRate verificationRate
      maxDegree checkpointsPerAffected retainedPerAffected
      requestsPerAffected maxAssurance : Nat) : Nat :=
  nodeDiscoveryRate +
  edgeDiscoveryRate * maxDegree +
  unlearnRate +
  checkpointRate * checkpointsPerAffected +
  retainedRate * retainedPerAffected +
  requestRate * requestsPerAffected +
  assuranceRate * maxAssurance +
  verificationRate

def fullRetrainingCost (fullRate totalSize : Nat) : Nat :=
  fullRate * totalSize

theorem selective_cost_local_upper_bound
    (nodeRate edgeRate unlearnRate checkpointRate retainedRate requestRate
      assuranceRate verificationRate maxDegree checkpointsPerAffected
      retainedPerAffected requestsPerAffected maxAssurance affected
      affectedEdges affectedCheckpoints retainedVolume requests assuranceStrength : Nat)
    (hEdges : affectedEdges <= maxDegree * affected)
    (hCheckpoints : affectedCheckpoints <= checkpointsPerAffected * affected)
    (hRetained : retainedVolume <= retainedPerAffected * affected)
    (hRequests : requests <= requestsPerAffected * affected)
    (hAssurance : assuranceStrength <= maxAssurance) :
    selectiveCost nodeRate edgeRate unlearnRate checkpointRate retainedRate
      requestRate assuranceRate verificationRate affected affectedEdges
      affectedCheckpoints retainedVolume requests assuranceStrength <=
    localCoefficient nodeRate edgeRate unlearnRate checkpointRate retainedRate
      requestRate assuranceRate verificationRate maxDegree checkpointsPerAffected
      retainedPerAffected requestsPerAffected maxAssurance * affected := by
  unfold selectiveCost localCoefficient
  calc
    nodeRate * affected + edgeRate * affectedEdges + unlearnRate * affected +
        checkpointRate * affectedCheckpoints + retainedRate * retainedVolume +
        requestRate * requests + assuranceRate * (assuranceStrength * affected) +
        verificationRate * affected
      <= nodeRate * affected + edgeRate * (maxDegree * affected) +
        unlearnRate * affected + checkpointRate * (checkpointsPerAffected * affected) +
        retainedRate * (retainedPerAffected * affected) +
        requestRate * (requestsPerAffected * affected) +
        assuranceRate * (maxAssurance * affected) + verificationRate * affected := by
          gcongr
    _ = (nodeRate + edgeRate * maxDegree + unlearnRate +
        checkpointRate * checkpointsPerAffected + retainedRate * retainedPerAffected +
        requestRate * requestsPerAffected + assuranceRate * maxAssurance +
        verificationRate) * affected := by ring

theorem selective_cost_beats_full_retraining
    (nodeRate edgeRate unlearnRate checkpointRate retainedRate requestRate
      assuranceRate verificationRate maxDegree checkpointsPerAffected
      retainedPerAffected requestsPerAffected maxAssurance affected
      affectedEdges affectedCheckpoints retainedVolume requests assuranceStrength
      rho totalSize fullRate : Nat)
    (hCost :
      selectiveCost nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate affected affectedEdges
        affectedCheckpoints retainedVolume requests assuranceStrength <=
      localCoefficient nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate maxDegree checkpointsPerAffected
        retainedPerAffected requestsPerAffected maxAssurance * affected)
    (hLocal : affected <= rho * totalSize)
    (hRate :
      localCoefficient nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate maxDegree checkpointsPerAffected
        retainedPerAffected requestsPerAffected maxAssurance * rho < fullRate)
    (hSize : 0 < totalSize) :
    selectiveCost nodeRate edgeRate unlearnRate checkpointRate retainedRate
      requestRate assuranceRate verificationRate affected affectedEdges
      affectedCheckpoints retainedVolume requests assuranceStrength <
    fullRetrainingCost fullRate totalSize := by
  calc
    selectiveCost nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate affected affectedEdges
        affectedCheckpoints retainedVolume requests assuranceStrength
      <= localCoefficient nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate maxDegree checkpointsPerAffected
        retainedPerAffected requestsPerAffected maxAssurance * affected := hCost
    _ <= localCoefficient nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate maxDegree checkpointsPerAffected
        retainedPerAffected requestsPerAffected maxAssurance * (rho * totalSize) :=
      Nat.mul_le_mul_left _ hLocal
    _ = (localCoefficient nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate maxDegree checkpointsPerAffected
        retainedPerAffected requestsPerAffected maxAssurance * rho) * totalSize := by
      simp [Nat.mul_assoc]
    _ < fullRate * totalSize :=
      Nat.mul_lt_mul_of_pos_right hRate hSize

theorem selective_cost_update_lower_bound
    (nodeRate edgeRate unlearnRate checkpointRate retainedRate requestRate
      assuranceRate verificationRate affected affectedEdges affectedCheckpoints
      retainedVolume requests assuranceStrength : Nat) :
    unlearnRate * affected <=
      selectiveCost nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate affected affectedEdges
        affectedCheckpoints retainedVolume requests assuranceStrength := by
  unfold selectiveCost
  omega

theorem dense_closure_removes_advantage
    (nodeRate edgeRate unlearnRate checkpointRate retainedRate requestRate
      assuranceRate verificationRate affected affectedEdges affectedCheckpoints
      retainedVolume requests assuranceStrength totalSize fullRate : Nat)
    (hAllAffected : affected = totalSize)
    (hRate : fullRate <= unlearnRate) :
    fullRetrainingCost fullRate totalSize <=
      selectiveCost nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate affected affectedEdges
        affectedCheckpoints retainedVolume requests assuranceStrength := by
  calc
    fullRetrainingCost fullRate totalSize = fullRate * totalSize := rfl
    _ <= unlearnRate * affected := by
      rw [hAllAffected]
      exact Nat.mul_le_mul_right totalSize hRate
    _ <= selectiveCost nodeRate edgeRate unlearnRate checkpointRate retainedRate
        requestRate assuranceRate verificationRate affected affectedEdges
        affectedCheckpoints retainedVolume requests assuranceStrength :=
      selective_cost_update_lower_bound _ _ _ _ _ _ _ _ _ _ _ _ _ _

def unindexedDiscoveryCost (scanRate totalSize localUpdateCost : Nat) : Nat :=
  scanRate * totalSize + localUpdateCost

theorem global_scan_lower_bound
    (scanRate totalSize localUpdateCost : Nat) :
    scanRate * totalSize <= unindexedDiscoveryCost scanRate totalSize localUpdateCost := by
  unfold unindexedDiscoveryCost
  omega

theorem global_scan_removes_advantage
    (scanRate totalSize localUpdateCost fullRate : Nat)
    (hRate : fullRate <= scanRate) :
    fullRetrainingCost fullRate totalSize <=
      unindexedDiscoveryCost scanRate totalSize localUpdateCost := by
  have hMultiply : fullRate * totalSize <= scanRate * totalSize :=
    Nat.mul_le_mul_right totalSize hRate
  unfold fullRetrainingCost unindexedDiscoveryCost
  omega

def indexStorage
    (vertexStorageRate edgeStorageRate checkpointStorageRate
      totalVertices totalEdges totalCheckpoints : Nat) : Nat :=
  vertexStorageRate * totalVertices +
  edgeStorageRate * totalEdges +
  checkpointStorageRate * totalCheckpoints

end RAIA.Phase10
