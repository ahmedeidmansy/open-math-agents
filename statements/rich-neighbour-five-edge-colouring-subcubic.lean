import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Logic.Relation

/-!
# Rich-neighbour five-edge-colourings of subcubic multigraphs

Petruševski and Škrekovski's conjecture, restated as Conjecture 1 in
Kashima, Petruševski, Sedlar and Škrekovski,
*Two results on rich-neighbour 5-colouring of subcubic graphs*,
https://arxiv.org/html/2611.24297v1#Thmtheorem1.

Vertices and edges have separate finite types. An arbitrary ordering of the
endpoints of each edge is only a representation choice. Parallel edges keep
their distinct edge identities and count separately towards degree.
-/

namespace OMA.S_rich_neighbour_five_edge_colouring_subcubic

variable {V E : Type} (ends : E → V × V)

/-- An edge has the given endpoints in either order. -/
def Joins (e : E) (u v : V) : Prop :=
  ends e = (u, v) ∨ ends e = (v, u)

/-- Distinct edges adjacent at at least one endpoint. -/
def EdgeAdj (e f : E) : Prop :=
  e ≠ f ∧ (∃ v : V,
    ((ends e).1 = v ∨ (ends e).2 = v) ∧
    ((ends f).1 = v ∨ (ends f).2 = v))

/-- In a loopless multigraph, this describes exactly the simple graph K₄. -/
def IsK4 : Prop :=
  Nat.card V = 4 ∧ ∀ u v : V, u ≠ v → ∃! e : E, Joins ends e u v

/-- An edge is rich when its distinct adjacent edges have distinct colours. -/
def Rich (colour : E → Fin 5) (e : E) : Prop :=
  ∀ f g : E, EdgeAdj ends e f → EdgeAdj ends e g → f ≠ g → colour f ≠ colour g

theorem main : ∀ (V E : Type) [Finite V] [Finite E] (ends : E → V × V),
    (∀ e : E, (ends e).1 ≠ (ends e).2) →
    (Nonempty V ∧ ∀ u v : V,
      Relation.ReflTransGen (fun x y : V => ∃ e : E, Joins ends e x y) u v) →
    (∀ v : V, Nat.card {e : E // (ends e).1 = v ∨ (ends e).2 = v} ≤ 3) →
    (¬ IsK4 ends) →
    ∃ colour : E → Fin 5,
      (∀ e f : E, EdgeAdj ends e f → colour e ≠ colour f) ∧
      (∀ e : E, (∃ f : E, EdgeAdj ends e f) →
        ∃ f : E, EdgeAdj ends e f ∧ Rich ends colour f) := by
  sorry

end OMA.S_rich_neighbour_five_edge_colouring_subcubic
