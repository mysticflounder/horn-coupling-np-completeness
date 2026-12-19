/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ModularSchur.HornIndepCore

/-!
# Maximum support matching and restriction 8

Formal counterpart of Lemma 3.3 (c), the deficiency part of restriction 3, and
Lemma 5.1 of `docs/proofs/horn-np-complete-2026-12-18.md`.

`HC.IsMatching H M` says that `M` is a set of support pairs no two of which share an
outer vertex or a terminal; `HC.Paid M T z` is the note's definition of a paid terminal
(`z ∈ T` is unmatched, or its owner is in `T`). `Blocks.Owners` gives each support
terminal an owner in its own block, and `Owners.matching` is the matching `M` of §3.

For a block construction with owners we prove: `M` is a maximum support matching; the
`M`-unmatched outer vertices number `|V|` (so `d = n`); each block has a maximum
matching of size `|W_v| − 1` (deficiency `1`, in local form); and, for the cover
`C_I` of a maximum independent set `I`, `C_I` is a minimum cover with no paid
terminal (restriction 8).
-/

namespace ModularSchur.HornIndep

open Finset

namespace HC

variable {W Z : Type*}

/-- A matching of the support graph: support pairs, no two sharing an outer vertex or
a terminal. -/
def IsMatching (H : HC W Z) (M : Finset (W × Z)) : Prop :=
  M ⊆ H.support ∧ (∀ p ∈ M, ∀ q ∈ M, p.1 = q.1 → p = q) ∧
    (∀ p ∈ M, ∀ q ∈ M, p.2 = q.2 → p = q)

/-- A maximum support matching. -/
def IsMaximumMatching (H : HC W Z) (M : Finset (W × Z)) : Prop :=
  H.IsMatching M ∧ ∀ M', H.IsMatching M' → M'.card ≤ M.card

/-- A terminal `z` of the cover `T` is paid for the matching `M` if it is unmatched, or
it is matched and its owner lies in `T`. -/
def Paid (M : Finset (W × Z)) (T : Finset (W ⊕ Z)) (z : Z) : Prop :=
  Sum.inr z ∈ T ∧ ∀ w, (w, z) ∈ M → Sum.inl w ∈ T

/-- The outer vertices not matched by `M` (the roots). -/
def Roots [Fintype W] [DecidableEq W] (M : Finset (W × Z)) : Finset W :=
  univ.filter fun w => ∀ p ∈ M, p.1 ≠ w

end HC

variable {V : Type*} {G : SimpleGraph V} {O : Orientation G} {W S : Type*} [Fintype W]
  [Fintype S] [DecidableEq W] [DecidableEq S] [DecidableEq V]

namespace Blocks

/-- Every matching of the support graph has at most one pair per support terminal. -/
theorem card_le_of_isMatching (B : Blocks O W S) {M' : Finset (W × (S ⊕ O.Arc))}
    (h : B.toHC.IsMatching M') : M'.card ≤ Fintype.card S := by
  obtain ⟨hsub, -, hinj⟩ := h
  have h1 : M'.card = (M'.image Prod.snd).card :=
    (card_image_of_injOn fun p hp q hq hpq => hinj p hp q hq hpq).symm
  have h2 : M'.image Prod.snd ⊆ (univ : Finset S).map ⟨Sum.inl, Sum.inl_injective⟩ := by
    intro z hz
    obtain ⟨p, hp, rfl⟩ := mem_image.mp hz
    obtain ⟨w, z⟩ := p
    obtain ⟨s, rfl, -⟩ := (B.mem_support).mp (hsub hp)
    simp
  have h3 := card_le_card h2
  simp only [card_map, card_univ] at h3
  omega

/-- A block has one more outer vertex than support terminals, so over all blocks
`|W| = |S| + |V|`. -/
theorem card_outer [Fintype V] (B : Blocks O W S) :
    Fintype.card W = Fintype.card S + Fintype.card V := by
  classical
  have h1 : Fintype.card W = ∑ v, (univ.filter fun w => B.bw w = v).card := by
    rw [← card_univ]
    exact card_eq_sum_card_fiberwise (f := B.bw) (t := univ) (fun _ _ => mem_univ _)
  have h2 : Fintype.card S = ∑ v, (univ.filter fun s => B.bs s = v).card := by
    rw [← card_univ]
    exact card_eq_sum_card_fiberwise (f := B.bs) (t := univ) (fun _ _ => mem_univ _)
  rw [h1, h2, sum_congr rfl fun v _ => B.card_blk v, sum_add_distrib]
  simp

end Blocks

/-- An owner for each support terminal: an outer vertex of its block that is adjacent
to it, with distinct terminals having distinct owners. -/
structure Blocks.Owners (B : Blocks O W S) where
  own : S → W
  own_blk : ∀ s, B.bw (own s) = B.bs s
  own_mem : ∀ s, s ∈ B.nbr (own s)
  own_inj : Function.Injective own

namespace Blocks.Owners

variable {B : Blocks O W S} (ow : B.Owners)

/-- The matching `M = {{own s, s}}` of §3. -/
def matching : Finset (W × (S ⊕ O.Arc)) :=
  univ.image fun s => (ow.own s, Sum.inl s)

theorem mem_matching {p : W × (S ⊕ O.Arc)} :
    p ∈ ow.matching ↔ ∃ s, p = (ow.own s, Sum.inl s) := by
  simp [matching, eq_comm]

theorem card_matching : ow.matching.card = Fintype.card S := by
  rw [matching, card_image_of_injective _ (fun a b h => (Prod.mk.inj h).2 |> Sum.inl_injective),
    card_univ]

theorem isMatching : B.toHC.IsMatching ow.matching := by
  refine ⟨?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨s, rfl⟩ := (ow.mem_matching).mp hp
    exact (B.mem_support).mpr ⟨s, rfl, ow.own_mem s⟩
  · intro p hp q hq h
    obtain ⟨s, rfl⟩ := (ow.mem_matching).mp hp
    obtain ⟨s', rfl⟩ := (ow.mem_matching).mp hq
    have : s = s' := ow.own_inj h
    rw [this]
  · intro p hp q hq h
    obtain ⟨s, rfl⟩ := (ow.mem_matching).mp hp
    obtain ⟨s', rfl⟩ := (ow.mem_matching).mp hq
    have : s = s' := Sum.inl_injective h
    rw [this]

/-- **Lemma 3.3 (c).** `M` is a maximum support matching. -/
theorem isMaximumMatching : B.toHC.IsMaximumMatching ow.matching :=
  ⟨ow.isMatching, fun _ h => ow.card_matching ▸ B.card_le_of_isMatching h⟩

/-- The `M`-unmatched outer vertices are exactly those that are not owners. -/
theorem mem_roots {w : W} : w ∈ HC.Roots ow.matching ↔ ∀ s, ow.own s ≠ w := by
  simp only [HC.Roots, mem_filter, mem_univ, true_and, ow.mem_matching]
  constructor
  · intro h s
    exact h _ ⟨s, rfl⟩
  · rintro h p ⟨s, rfl⟩
    exact h s

/-- **Lemma 3.3 (c).** There are `|V|` unmatched outer vertices (`d = n`). -/
theorem card_roots [Fintype V] : (HC.Roots ow.matching).card = Fintype.card V := by
  classical
  have h1 : HC.Roots ow.matching = univ \ univ.image ow.own := by
    ext w
    rw [ow.mem_roots]
    simp
  have h2 := card_sdiff_add_card_eq_card (subset_univ (univ.image ow.own))
  rw [card_image_of_injective _ ow.own_inj, card_univ, card_univ] at h2
  have := B.card_outer
  rw [h1]
  omega

/-- **Restriction 8 (Lemma 5.1).** For an independent set `I` of maximum size, `C_I` is a
cover that no cover beats, and it contains no paid terminal. -/
theorem restriction_eight [Fintype V] :
    ∃ T, B.toHC.Covers T ∧ (∀ T', B.toHC.Covers T' → T.card ≤ T'.card) ∧
      ∀ z, ¬ HC.Paid ow.matching T z := by
  classical
  obtain ⟨I, hI⟩ := G.exists_isNIndepSet_indepNum
  refine ⟨B.coverOf I, B.covers_coverOf hI.isIndepSet, ?_, ?_⟩
  · intro T' hT'
    have h1 := B.card_coverOf I
    have h2 := B.lower T' hT'
    rw [hI.card_eq] at h1
    omega
  · rintro (s | e) ⟨hz, howner⟩
    · have hs : B.bs s ∈ I := B.inr_inl_mem_coverOf.mp hz
      have hown := howner (ow.own s) ((ow.mem_matching).mpr ⟨s, rfl⟩)
      have := B.inl_mem_coverOf.mp hown
      rw [ow.own_blk s] at this
      exact this hs
    · exact B.inr_inr_notMem_coverOf e hz

include ow in
/-- **Restriction 8 (Lemma 5.1), as stated in §2.** For some maximum support matching `M`
some minimum cover contains no paid terminal. The hypothesis `ow` is the owner map of
`Owners`, which supplies `M`. -/
theorem restriction_eight_exists [Fintype V] :
    ∃ M, B.toHC.IsMaximumMatching M ∧ ∃ T, B.toHC.Covers T ∧
      (∀ T', B.toHC.Covers T' → T.card ≤ T'.card) ∧ ∀ z, ¬ HC.Paid M T z :=
  ⟨ow.matching, ow.isMaximumMatching, ow.restriction_eight⟩

include ow

/-- **Restriction 3, local form.** Block `v` has a matching of size `|W_v| − 1` and no
matching of the support pairs of block `v` is larger: its deficiency is `1`. -/
theorem block_deficiency (v : V) :
    (∃ Mv, B.toHC.IsMatching Mv ∧ (∀ p ∈ Mv, B.bw p.1 = v) ∧
      Mv.card + 1 = (univ.filter fun w => B.bw w = v).card) ∧
    ∀ Mv, B.toHC.IsMatching Mv → (∀ p ∈ Mv, B.bw p.1 = v) →
      Mv.card + 1 ≤ (univ.filter fun w => B.bw w = v).card := by
  classical
  have hcb := B.card_blk v
  constructor
  · refine ⟨ow.matching.filter fun p => B.bw p.1 = v, ?_, fun p hp => (mem_filter.mp hp).2, ?_⟩
    · obtain ⟨hsub, h1, h2⟩ := ow.isMatching
      exact ⟨fun p hp => hsub (mem_filter.mp hp).1,
        fun p hp q hq => h1 p (mem_filter.mp hp).1 q (mem_filter.mp hq).1,
        fun p hp q hq => h2 p (mem_filter.mp hp).1 q (mem_filter.mp hq).1⟩
    · have : (ow.matching.filter fun p => B.bw p.1 = v) =
          ((univ.filter fun s => B.bs s = v)).image fun s => (ow.own s, Sum.inl s) := by
        ext p
        simp only [mem_filter, ow.mem_matching, mem_image, mem_univ, true_and]
        constructor
        · rintro ⟨⟨s, rfl⟩, h⟩
          exact ⟨s, by rw [← ow.own_blk s]; exact h, rfl⟩
        · rintro ⟨s, hs, rfl⟩
          exact ⟨⟨s, rfl⟩, by rw [ow.own_blk s]; exact hs⟩
      rw [this, card_image_of_injective _ (fun a b h => (Prod.mk.inj h).2 |> Sum.inl_injective)]
      omega
  · intro Mv hM hv
    obtain ⟨hsub, -, hinj⟩ := hM
    have h1 : Mv.card = (Mv.image Prod.snd).card :=
      (card_image_of_injOn fun p hp q hq hpq => hinj p hp q hq hpq).symm
    have h2 : Mv.image Prod.snd ⊆
        ((univ.filter fun s => B.bs s = v)).map ⟨Sum.inl, Sum.inl_injective⟩ := by
      intro z hz
      obtain ⟨p, hp, rfl⟩ := mem_image.mp hz
      obtain ⟨w, z⟩ := p
      obtain ⟨s, rfl, hs⟩ := (B.mem_support).mp (hsub hp)
      simp only [mem_map, mem_filter, mem_univ, true_and, Function.Embedding.coeFn_mk]
      exact ⟨s, by rw [B.nbr_blk w s hs]; exact hv _ hp, rfl⟩
    have h3 := card_le_card h2
    rw [card_map] at h3
    omega

end Blocks.Owners

end ModularSchur.HornIndep
