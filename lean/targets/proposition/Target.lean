import Mathlib

open Filter
open scoped Topology

/-- For an edge, each common neighbor supplies one triangle containing that edge. -/
noncomputable def erdos600Codegree {n : ℕ} (G : SimpleGraph (Fin n)) (u v : Fin n) : ℕ :=
  (G.commonNeighbors u v).ncard

/-- Ordered adjacent pairs represent the edges. Repeating each edge in reverse leaves its
codegree and the maximum unchanged. The supremum of the empty finset is zero. -/
noncomputable def erdos600BookSize {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ := by
  classical
  exact (Finset.univ.filter (fun uv : Fin n × Fin n => G.Adj uv.1 uv.2)).sup
    (fun uv => erdos600Codegree G uv.1 uv.2)

/-- Every graph with at least this many edges and with every edge in a triangle
has an edge in at least r triangles. -/
def Erdos600ForcesBook (n r m : ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin n), m ≤ G.edgeSet.ncard →
    (∀ u v, G.Adj u v → 1 ≤ erdos600Codegree G u v) →
    r ≤ erdos600BookSize G

/-- The least edge count with the forcing property. The set is nonempty since a
count larger than the number of possible edges satisfies the property vacuously. -/
noncomputable def erdos600BookThreshold (n r : ℕ) : ℕ :=
  sInf {m : ℕ | Erdos600ForcesBook n r m}

def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 2 ≤ r →
    Tendsto (fun n : ℕ => (erdos600BookThreshold n (r + 1) : ℝ) / (erdos600BookThreshold n r : ℝ))
      atTop (𝓝 (1 : ℝ))
