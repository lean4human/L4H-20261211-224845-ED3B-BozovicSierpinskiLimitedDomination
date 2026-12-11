-- trureturing-ref: 6249a973776f791ad37508d19405cdb8bb8b7b9a
import Target
import D5.S3.Combinatorics.Graph.SierpinskiLimitedDomination

open D5.S3.Combinatorics.Graph.SierpinskiLimitedDomination
  (claim gamma isKLimited sierGraph sierAdj result)

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, gamma, isKLimited,
    SimpleGraph.IsDominating, sierGraph, sierAdj] using (result : claim)
