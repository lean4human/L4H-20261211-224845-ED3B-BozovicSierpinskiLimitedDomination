import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact ∀ n m k : ℕ, 1 ≤ n → 2 ≤ m → 1 ≤ k → k ≤ m - 1 →
    let r := n - 1
    let Vertex := Fin (r + 1) → Fin m
    let adj (u v : Vertex) : Prop :=
      ∃ h : Fin (r + 1),
        (∀ t : Fin (r + 1), t < h → u t = v t) ∧
        u h ≠ v h ∧
        (∀ t : Fin (r + 1), h < t → u t = v h ∧ v t = u h)
    let graph : SimpleGraph Vertex := {
      Adj := adj
      symm := ⟨fun u v huv => by
        rcases huv with ⟨h, hp, hd, hs⟩
        exact ⟨h, fun t ht => (hp t ht).symm, hd.symm,
          fun t ht => ⟨(hs t ht).2, (hs t ht).1⟩⟩⟩
      loopless := ⟨fun u huu => by
        rcases huu with ⟨h, _, hd, _⟩
        exact hd rfl⟩ }
    let limited (D : Finset Vertex) : Prop :=
      (∀ u : Vertex, u ∈ (D : Set Vertex) ∨
        ∃ v ∈ (D : Set Vertex), graph.Adj u v) ∧
      ∀ u ∈ D, (graph.neighborFinset u \ D).card ≤ k
    sInf {s : ℕ | ∃ D : Finset Vertex, limited D ∧ D.card = s} =
      (m - k) * m ^ r
