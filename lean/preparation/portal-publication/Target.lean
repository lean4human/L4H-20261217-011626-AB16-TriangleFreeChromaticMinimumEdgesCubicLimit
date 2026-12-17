import Mathlib

open Filter

noncomputable def triangleFreeMinEdges (k : ℕ) : ℕ :=
  sInf {m : ℕ | ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
    G.CliqueFree 3 ∧ G.chromaticNumber = k ∧ G.edgeSet.ncard = m}

def wishpool_target_prop : Prop :=
  ∃ C : ℝ,
    Tendsto (fun k : ℕ ↦ (triangleFreeMinEdges k : ℝ) / (k : ℝ) ^ 3) atTop (nhds C)
