/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ModularSchur.HornIndepMatching

/-!
# Theorem B: three-vertex support paths

Formal counterpart of §3.2 of `docs/proofs/horn-np-complete-2026-12-18.md`. For a graph
`G` with an orientation `O`, the outer vertices are `a_v = (v, true) ∈ P` and
`b_v = (v, false) ∈ Q`, the support terminal is `s_v = v`, the support pairs are
`{a_v, s_v}` and `{b_v, s_v}`, and each arc `e = (u → v)` has a head terminal
`t_e` and the triple `{a_u, b_v, t_e}`.

Proved (finite combinatorics): `Δ = α(G)` through `Blocks.value_iff`, the exact
description of the support pairs and triples (Lemma 3.3 (a), (b)), restrictions
2, 4, 5, 7 and the typing, and the cardinalities of §3.2 (in terms of the number of arcs `m`;
`Paths.card_arcs` shows `m = |E|` for any orientation). Restrictions 1 and 3
are given in their local form (the support pairs of block `v` are exactly the
two pairs above and no support pair joins two blocks), not as statements about
connected components.
-/

namespace ModularSchur.HornIndep.ThreeVertex

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V}

/-- The block data of §3.2. -/
def blocks (O : Orientation G) : Blocks O (V × Bool) V where
  side := fun w => w.2
  bw := Prod.fst
  bs := id
  nbr := fun w => {w.1}
  aW := fun e => (e.1.1, true)
  bW := fun e => (e.1.2, false)
  nbr_blk := by
    intro w s hs
    simpa using hs
  aW_blk := fun _ => rfl
  bW_blk := fun _ => rfl
  gain_lt := by
    intro v Y hY hex
    obtain ⟨⟨c1, c2⟩, hc1, hc⟩ := hex
    rcases Y.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
    · simp
    · have hbU : (Y.biUnion fun w : V × Bool => ({w.1} : Finset V)) = {v} := by
        ext s
        simp only [mem_biUnion, mem_singleton]
        constructor
        · rintro ⟨w, hw, rfl⟩
          exact hY w hw
        · rintro rfl
          exact ⟨y, hy, (hY y hy).symm⟩
      rw [hbU, card_singleton]
      apply card_le_one.mpr
      rintro ⟨a1, a2⟩ ha ⟨b1, b2⟩ hb
      have h1 : a1 = v := hY _ ha
      have h2 : b1 = v := hY _ hb
      simp only at hc1
      subst h1 h2 hc1
      cases a2 <;> cases b2 <;> cases c2 <;> simp_all
  card_blk := by
    intro v
    have h1 : (univ.filter fun w : V × Bool => w.1 = v) = {(v, true), (v, false)} := by
      ext ⟨a, b⟩
      cases b <;> simp
    have h2 : (univ.filter fun s : V => id s = v) = {v} := by
      ext s
      simp
    rw [h1, h2]
    simp

variable (O : Orientation G)

/-- The abstract Horn coupling instance of §3.2. -/
abbrev hc : HC (V × Bool) (V ⊕ O.Arc) := (blocks O).toHC

/-- **Proposition 4.4 for Theorem B.** Every cover `T` satisfies `|W| ≤ |T| + α(G)`
and some cover attains equality, so `Δ = α(G)`. -/
theorem delta_eq :
    (∀ T, (hc O).Covers T → Fintype.card (V × Bool) ≤ T.card + G.indepNum) ∧
    ∃ T, (hc O).Covers T ∧ T.card + G.indepNum = Fintype.card (V × Bool) :=
  ⟨fun T hT => (blocks O).lower T hT, (blocks O).upper⟩

/-- `Δ ≥ k` for the instance implies `k ≤ α(G)`, and `k ≤ α(G)` implies `Δ ≥ k`. -/
theorem value_iff (k : ℕ) : (hc O).Value k ↔ k ≤ G.indepNum :=
  (blocks O).value_iff k

/-- **Reduction correctness for Theorem B.** The instance has `Δ ≥ k` if and only if `G`
has `k` pairwise non-adjacent vertices. -/
theorem value_iff_exists_indepSet (k : ℕ) : (hc O).Value k ↔ ∃ s, G.IsNIndepSet k s :=
  (blocks O).value_iff_exists_indepSet k

/-! ### Lemma 3.3: structure of the instance -/

theorem mem_support {w : V × Bool} {z : V ⊕ O.Arc} :
    (w, z) ∈ (hc O).support ↔ z = Sum.inl w.1 := by
  rw [(blocks O).mem_support]
  simp [blocks]

theorem mem_triple {a b : V × Bool} {z : V ⊕ O.Arc} :
    (a, b, z) ∈ (hc O).triple ↔
      ∃ e : O.Arc, a = (e.1.1, true) ∧ b = (e.1.2, false) ∧ z = Sum.inr e :=
  (blocks O).mem_triple

/-- Restriction 4: there are no outer pairs. -/
theorem outer_eq_empty : (hc O).outer = ∅ := rfl

/-- The typing of the instance: `a ∈ P`, `b ∈ Q`. -/
theorem wellTyped : (hc O).WellTyped := by
  refine ⟨by simp [hc, Blocks.toHC], ?_⟩
  intro t ht
  obtain ⟨a, b, z⟩ := t
  obtain ⟨e, rfl, rfl, rfl⟩ := mem_triple O |>.mp ht
  simp [hc, Blocks.toHC, blocks]

/-- Lemma 3.3 (a): heads are not support terminals, and support terminals lie in no
triple. -/
theorem head_not_support (e : O.Arc) (w : V × Bool) :
    (w, (Sum.inr e : V ⊕ O.Arc)) ∉ (hc O).support :=
  (blocks O).head_not_support e w

theorem support_terminal_not_triple (s : V) (a b : V × Bool) :
    (a, b, (Sum.inl s : V ⊕ O.Arc)) ∉ (hc O).triple :=
  (blocks O).support_terminal_not_triple s a b

/-- Restriction 2: every terminal in a support pair has exactly two support neighbours. -/
theorem support_degree_two (z : V ⊕ O.Arc) (hz : ∃ w, (w, z) ∈ (hc O).support) :
    (univ.filter fun w : V × Bool => (w, z) ∈ (hc O).support).card = 2 := by
  obtain ⟨w, hw⟩ := hz
  rw [mem_support] at hw
  subst hw
  have : (univ.filter fun w' : V × Bool => (w', (Sum.inl w.1 : V ⊕ O.Arc)) ∈
      (hc O).support) = {(w.1, true), (w.1, false)} := by
    ext ⟨a, b⟩
    rw [mem_filter, mem_support]
    cases b <;> simp [eq_comm]
  rw [this]
  simp

/-- Restriction 5: every terminal in a full triple lies in exactly one triple. -/
theorem head_in_one_triple (z : V ⊕ O.Arc) (hz : ∃ a b, (a, b, z) ∈ (hc O).triple) :
    ((hc O).triple.filter fun t => t.2.2 = z).card = 1 :=
  (blocks O).head_in_one_triple z hz

/-- Restriction 7: every pair `{a, b}` lies in at most one full triple. -/
theorem pair_in_one_triple {a b : V × Bool} {z z' : V ⊕ O.Arc}
    (h : (a, b, z) ∈ (hc O).triple) (h' : (a, b, z') ∈ (hc O).triple) :
    z = z' := by
  obtain ⟨e, rfl, rfl, rfl⟩ := (mem_triple O).mp h
  obtain ⟨e', h1, h2, rfl⟩ := (mem_triple O).mp h'
  have : e.1 = e'.1 := Prod.ext (by simpa using h1) (by simpa using h2)
  rw [Subtype.ext this]

/-! ### Cardinalities (§3.2) -/

omit [DecidableEq V] in
theorem card_outer : Fintype.card (V × Bool) = 2 * Fintype.card V := by
  simp [mul_comm]

omit [DecidableEq V] in
theorem card_terminals (O : Orientation G) :
    Fintype.card (V ⊕ O.Arc) = Fintype.card V + O.arcs.card := by
  simp

theorem card_support : (hc O).support.card = 2 * Fintype.card V := by
  have : (hc O).support = (univ : Finset (V × Bool)).image fun w => (w, Sum.inl w.1) := by
    ext ⟨w, z⟩
    rw [mem_support]
    simp only [mem_image, mem_univ, true_and, Prod.mk.injEq, Prod.exists]
    constructor
    · rintro rfl
      exact ⟨w.1, w.2, by simp, rfl⟩
    · rintro ⟨a, b, rfl, rfl⟩
      rfl
  rw [this, card_image_of_injective _ (fun a b h => (Prod.mk.inj h).1)]
  simp [mul_comm]

theorem card_triple : (hc O).triple.card = O.arcs.card :=
  (blocks O).card_triple

/-! ### The matching `M = {{a_v, s_v}}` and restriction 8 -/

/-- Each support terminal `s_v` is owned by `a_v`. -/
def owners : (blocks O).Owners where
  own := fun s => (s, true)
  own_blk := fun _ => rfl
  own_mem := by
    intro s
    simp [blocks]
  own_inj := fun _ _ h => (Prod.mk.inj h).1

/-- `M = {{a_v, s_v}}` is a maximum support matching (Lemma 3.3 (c)). -/
theorem matching_isMaximum : (hc O).IsMaximumMatching (owners O).matching :=
  (owners O).isMaximumMatching

/-- The `M`-unmatched outer vertices are exactly the vertices `b_v` of `Q`. -/
theorem mem_roots {w : V × Bool} : w ∈ HC.Roots (owners O).matching ↔ w.2 = false := by
  rw [(owners O).mem_roots]
  obtain ⟨a, b⟩ := w
  cases b <;> simp [owners]

/-- There is one `M`-unmatched outer vertex per vertex of `G` (`d = n`). -/
theorem card_roots : (HC.Roots (owners O).matching).card = Fintype.card V :=
  (owners O).card_roots

/-- **Restriction 8 (Lemma 5.1) for Theorem B.** Some minimum cover contains no paid
terminal for `M`. -/
theorem restriction_eight :
    ∃ T, (hc O).Covers T ∧ (∀ T', (hc O).Covers T' → T.card ≤ T'.card) ∧
      ∀ z, ¬ HC.Paid (owners O).matching T z :=
  (owners O).restriction_eight

/-- **Restriction 8 (Lemma 5.1) for Theorem B, as stated in §2.** For some maximum support
matching some minimum cover contains no paid terminal. -/
theorem restriction_eight_exists :
    ∃ M, (hc O).IsMaximumMatching M ∧ ∃ T, (hc O).Covers T ∧
      (∀ T', (hc O).Covers T' → T.card ≤ T'.card) ∧ ∀ z, ¬ HC.Paid M T z :=
  (owners O).restriction_eight_exists

/-- **Restriction 3, local form.** Each block has deficiency `1`: a maximum matching of
its support pairs has `|W_v| − 1` pairs. -/
theorem block_deficiency (v : V) :
    (∃ Mv, (hc O).IsMatching Mv ∧ (∀ p ∈ Mv, p.1.1 = v) ∧
      Mv.card + 1 = (univ.filter fun w : V × Bool => w.1 = v).card) ∧
    ∀ Mv, (hc O).IsMatching Mv → (∀ p ∈ Mv, p.1.1 = v) →
      Mv.card + 1 ≤ (univ.filter fun w : V × Bool => w.1 = v).card :=
  (owners O).block_deficiency v

end ModularSchur.HornIndep.ThreeVertex
