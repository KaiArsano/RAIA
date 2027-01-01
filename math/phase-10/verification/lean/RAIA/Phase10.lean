import Mathlib

namespace RAIA.Phase10

/-- Selective work for one maintenance operation, in normalized integer
    cost units. -/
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

/-- Full-retraining work for one operation. -/
def fullRetrainingCost (fullRate totalSize : Nat) : Nat :=
  fullRate * totalSize

/-- Locality upper bound with a separate budget for no-op or otherwise
    non-local requests. This avoids silently forcing requests to zero when
    the affected closure is empty. -/
theorem selective_cost_local_affine_upper_bound
    (nodeRate edgeRate unlearnRate checkpointRate retainedRate requestRate
      assuranceRate verificationRate maxDegree checkpointsPerAffected
      retainedPerAffected requestsPerAffected maxAssurance affected
      affectedEdges affectedCheckpoints retainedVolume requests assuranceStrength
      noOpRequestBudget : Nat)
    (hEdges : affectedEdges <= maxDegree * affected)
    (hCheckpoints : affectedCheckpoints <= checkpointsPerAffected * affected)
    (hRetained : retainedVolume <= retainedPerAffected * affected)
    (hRequests : requests <= requestsPerAffected * affected + noOpRequestBudget)
    (hAssurance : assuranceStrength <= maxAssurance) :
    selectiveCost nodeRate edgeRate unlearnRate checkpointRate retainedRate
      requestRate assuranceRate verificationRate affected affectedEdges
      affectedCheckpoints retainedVolume requests assuranceStrength <=
    localCoefficient nodeRate edgeRate unlearnRate checkpointRate retainedRate
      requestRate assuranceRate verificationRate maxDegree checkpointsPerAffected
      retainedPerAffected requestsPerAffected maxAssurance * affected +
      requestRate * noOpRequestBudget := by
  unfold selectiveCost localCoefficient
  calc
    nodeRate * affected + edgeRate * affectedEdges + unlearnRate * affected +
        checkpointRate * affectedCheckpoints + retainedRate * retainedVolume +
        requestRate * requests + assuranceRate * (assuranceStrength * affected) +
        verificationRate * affected
      <= nodeRate * affected + edgeRate * (maxDegree * affected) +
        unlearnRate * affected + checkpointRate * (checkpointsPerAffected * affected) +
        retainedRate * (retainedPerAffected * affected) +
        requestRate * (requestsPerAffected * affected + noOpRequestBudget) +
        assuranceRate * (maxAssurance * affected) + verificationRate * affected := by
          gcongr
    _ = (nodeRate + edgeRate * maxDegree + unlearnRate +
        checkpointRate * checkpointsPerAffected + retainedRate * retainedPerAffected +
        requestRate * requestsPerAffected + assuranceRate * maxAssurance +
        verificationRate) * affected + requestRate * noOpRequestBudget := by
      ring

/-- Add the initial closure-root lookup cost for every request, including
    no-op requests, to the locality-bound operation cost. -/
theorem selective_cost_with_root_lookup_affine_upper_bound
    (cost rootLookupRate requestRate requestsPerAffected noOpRequestBudget
      affected : Nat)
    (hCost : cost <=
      localCoefficient 0 0 0 0 0 requestRate 0 0 0 0 0
        requestsPerAffected 0 * affected + requestRate * noOpRequestBudget)
    (hRequests : requests <= requestsPerAffected * affected + noOpRequestBudget) :
    cost + rootLookupRate * requests <=
      (localCoefficient 0 0 0 0 0 requestRate 0 0 0 0 0
        requestsPerAffected 0 + rootLookupRate * requestsPerAffected) * affected +
      (requestRate + rootLookupRate) * noOpRequestBudget := by
  calc
    cost + rootLookupRate * requests
      <= localCoefficient 0 0 0 0 0 requestRate 0 0 0 0 0
          requestsPerAffected 0 * affected +
        requestRate * noOpRequestBudget + rootLookupRate * requests :=
          Nat.add_le_add_right hCost _
    _ <= localCoefficient 0 0 0 0 0 requestRate 0 0 0 0 0
          requestsPerAffected 0 * affected +
        requestRate * noOpRequestBudget +
        rootLookupRate * (requestsPerAffected * affected + noOpRequestBudget) := by
          gcongr
    _ = (localCoefficient 0 0 0 0 0 requestRate 0 0 0 0 0
          requestsPerAffected 0 + rootLookupRate * requestsPerAffected) *
        affected + (requestRate + rootLookupRate) * noOpRequestBudget := by
          ring

/-- Total selective work across B operations, charging index build and
    refresh once over that horizon. The per-operation term includes closure
    discovery, request processing, verification, and root lookups. -/
def amortizedSelectiveBatchCost
    (batchSize perOperationCost indexBuildCost indexRefreshCost : Nat) : Nat :=
  batchSize * perOperationCost + indexBuildCost + indexRefreshCost

/-- The full-retraining baseline is charged for the same B operations. -/
def fullRetrainingBatchCost
    (batchSize fullRate totalSize : Nat) : Nat :=
  batchSize * (fullRate * totalSize)

/-- End-to-end lifecycle comparison. The strict inequality charges index
    construction and refresh and compares like-for-like operation counts. -/
theorem selective_cost_beats_full_retraining
    (batchSize perOperationCost indexBuildCost indexRefreshCost
      totalCoefficient affected fixedBatchOverhead rho totalSize fullRate : Nat)
    (hCost : perOperationCost <=
      totalCoefficient * affected + fixedBatchOverhead)
    (hLocal : affected <= rho * totalSize)
    (hLifecycle :
      batchSize * (totalCoefficient * (rho * totalSize) +
        fixedBatchOverhead) + indexBuildCost + indexRefreshCost <
      batchSize * (fullRate * totalSize)) :
    amortizedSelectiveBatchCost batchSize perOperationCost
      indexBuildCost indexRefreshCost <
    fullRetrainingBatchCost batchSize fullRate totalSize := by
  unfold amortizedSelectiveBatchCost fullRetrainingBatchCost
  calc
    batchSize * perOperationCost + indexBuildCost + indexRefreshCost
      <= batchSize * (totalCoefficient * affected + fixedBatchOverhead) +
        indexBuildCost + indexRefreshCost := by
          exact Nat.add_le_add_right
            (Nat.mul_le_mul_left batchSize hCost) _
    _ <= batchSize * (totalCoefficient * (rho * totalSize) +
        fixedBatchOverhead) + indexBuildCost + indexRefreshCost := by
          have hAffected :
              totalCoefficient * affected + fixedBatchOverhead <=
                totalCoefficient * (rho * totalSize) + fixedBatchOverhead :=
            Nat.add_le_add_right (Nat.mul_le_mul_left totalCoefficient hLocal) _
          exact Nat.add_le_add_right
            (Nat.mul_le_mul_left batchSize hAffected) _
    _ < batchSize * (fullRate * totalSize) := hLifecycle

/-- The local lower bound is an accounting identity: the declared cost
    function contains unlearningRate * affected as one of its nonnegative
    summands. It is not an algorithm-independent lower bound. -/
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

/-- Dense-closure accounting regime: when m=n and the declared per-component
    update rate is at least the full-retraining rate, the model's selective
    cost is no smaller. -/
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

/-- Cost when closure discovery must scan every system component. -/
def unindexedDiscoveryCost (scanRate totalSize localUpdateCost : Nat) : Nat :=
  scanRate * totalSize + localUpdateCost

theorem global_scan_lower_bound
    (scanRate totalSize localUpdateCost : Nat) :
    scanRate * totalSize <=
      unindexedDiscoveryCost scanRate totalSize localUpdateCost := by
  unfold unindexedDiscoveryCost
  omega

/-- Within this additive accounting model, a full scan whose per-component
    rate matches or exceeds the full-retraining rate removes the advantage. -/
theorem global_scan_removes_advantage
    (scanRate totalSize localUpdateCost fullRate : Nat)
    (hRate : fullRate <= scanRate) :
    fullRetrainingCost fullRate totalSize <=
      unindexedDiscoveryCost scanRate totalSize localUpdateCost := by
  have hMultiply : fullRate * totalSize <= scanRate * totalSize :=
    Nat.mul_le_mul_right totalSize hRate
  unfold fullRetrainingCost unindexedDiscoveryCost
  omega

/-- Persistent memory occupied by a provenance/checkpoint index. -/
def indexStorage
    (vertexStorageRate edgeStorageRate checkpointStorageRate
      totalVertices totalEdges totalCheckpoints : Nat) : Nat :=
  vertexStorageRate * totalVertices +
  edgeStorageRate * totalEdges +
  checkpointStorageRate * totalCheckpoints

end RAIA.Phase10
