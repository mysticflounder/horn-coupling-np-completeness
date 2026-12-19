/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ModularSchur.HornIndepPaths
import ModularSchur.HornIndepThreeVertex

/-!
# Axiom checks for the Independent Set reduction

`#print axioms` for the core theorems, for the restriction and cardinality statements of
Theorems A and B, and for the existence lemmas. The two one-vertex statements are
instantiations of `value_iff` at the one-vertex graph, where `Δ = 1`; they exercise the
statements on a concrete graph but are corollaries of `value_iff`, not independent checks
of `Covers` or `Value`.
-/

namespace ModularSchur.HornIndep.Audit

open Finset

/-- The one-vertex graph has independence number `1`. -/
theorem indepNum_one_vertex : (⊥ : SimpleGraph (Fin 1)).indepNum = 1 := by
  apply le_antisymm
  · obtain ⟨s, hs⟩ := (⊥ : SimpleGraph (Fin 1)).exists_isNIndepSet_indepNum
    rw [← hs.card_eq]
    simpa using card_le_univ s
  · have h : (⊥ : SimpleGraph (Fin 1)).IsIndepSet ((univ : Finset (Fin 1)) : Set (Fin 1)) := by
      intro a _ b _ hab
      exact absurd (Subsingleton.elim a b) hab
    simpa using h.card_le_indepNum

/-- Instantiation of `value_iff`, Theorem A: for the one-vertex graph `Δ = 1`. -/
theorem paths_one_vertex (O : Orientation (⊥ : SimpleGraph (Fin 1))) (σ : Paths.Slots O) :
    (Paths.hc O σ).Value 1 ∧ ¬ (Paths.hc O σ).Value 2 := by
  rw [Paths.value_iff, Paths.value_iff, indepNum_one_vertex]
  omega

/-- Instantiation of `value_iff`, Theorem B: for the one-vertex graph `Δ = 1`. -/
theorem threeVertex_one_vertex (O : Orientation (⊥ : SimpleGraph (Fin 1))) :
    (ThreeVertex.hc O).Value 1 ∧ ¬ (ThreeVertex.hc O).Value 2 := by
  rw [ThreeVertex.value_iff, ThreeVertex.value_iff, indepNum_one_vertex]
  omega

-- core
#print axioms Blocks.lower
#print axioms Blocks.upper
#print axioms Blocks.value_iff
#print axioms Blocks.value_iff_exists_indepSet
#print axioms Blocks.Owners.isMaximumMatching
#print axioms Blocks.Owners.restriction_eight_exists
#print axioms exists_orientation
-- Theorem A
#print axioms Paths.delta_eq
#print axioms Paths.value_iff_exists_indepSet
#print axioms Paths.wellTyped
#print axioms Paths.mem_support
#print axioms Paths.side_alternates
#print axioms Paths.support_degree_two
#print axioms Paths.head_in_one_triple
#print axioms Paths.outer_in_one_triple
#print axioms Paths.pair_in_one_triple
#print axioms Paths.restriction_eight_exists
#print axioms Paths.block_deficiency
#print axioms Paths.card_roots
#print axioms Paths.mem_roots
#print axioms Paths.card_outer
#print axioms Paths.card_sup
#print axioms Paths.card_support
#print axioms Paths.card_triple
#print axioms Paths.card_arcs
#print axioms Paths.exists_slots
-- Theorem B
#print axioms ThreeVertex.delta_eq
#print axioms ThreeVertex.value_iff_exists_indepSet
#print axioms ThreeVertex.wellTyped
#print axioms ThreeVertex.mem_support
#print axioms ThreeVertex.support_degree_two
#print axioms ThreeVertex.head_in_one_triple
#print axioms ThreeVertex.pair_in_one_triple
#print axioms ThreeVertex.restriction_eight_exists
#print axioms ThreeVertex.block_deficiency
#print axioms ThreeVertex.card_roots
#print axioms ThreeVertex.mem_roots
#print axioms ThreeVertex.card_support
#print axioms ThreeVertex.card_triple
-- instantiations
#print axioms paths_one_vertex
#print axioms threeVertex_one_vertex

end ModularSchur.HornIndep.Audit
