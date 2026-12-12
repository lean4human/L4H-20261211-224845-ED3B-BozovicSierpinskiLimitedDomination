-- trureturing-ref: 6249a973776f791ad37508d19405cdb8bb8b7b9a
import Target
import D5.S3.Combinatorics.Graph.SierpinskiLimitedDomination

open D5.S3.Combinatorics.Graph.SierpinskiLimitedDomination
  (claim gamma isKLimited sierGraph sierAdj result)

theorem wishpool_solution : wishpool_target_prop := by
  classical
  unfold wishpool_target_prop
  intro n m k hn hm hk hkm
  have upstream := result
  unfold claim at upstream
  refine Eq.trans ?_ (upstream n m k hn hm hk hkm)

  -- Compare the sets of attainable cardinalities before taking their infima.
  unfold gamma
  refine congrArg (fun sizes : Set ℕ => sInf sizes) ?_
  apply Set.ext
  intro s
  simp only [Set.mem_setOf_eq]
  refine exists_congr fun D => and_congr ?_ Iff.rfl
  unfold isKLimited SimpleGraph.IsDominating
  refine and_congr ?_ ?_
  · simp only [sierGraph, sierAdj] <;> rfl
  · refine forall_congr' fun u => imp_congr_right fun _ => ?_
    apply Iff.of_eq
    refine congrArg (fun outside : Finset (Fin ((n - 1) + 1) → Fin m) =>
      outside.card ≤ k) ?_
    -- Adjacency and exclusion from D characterize membership in both finsets.
    apply Finset.ext
    intro v
    simp only [Finset.mem_sdiff, SimpleGraph.mem_neighborFinset, sierGraph, sierAdj] <;> rfl
