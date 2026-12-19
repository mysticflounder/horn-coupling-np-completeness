/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.DegreeSum

/-!
# Independent Set and abstract Horn coupling: shared core

Formal counterpart of the common part of §3.3 and of §4–§5 of
`docs/proofs/horn-np-complete-2026-12-18.md` (plan:
`docs/proofs/horn-np-complete-lean-plan-2026-12-18.md`). The Lean route differs from the
prose: `Blocks.lower` merges Lemma 4.1, the normalization of Lemma 4.3 and the
independent-set extraction of Proposition 4.4 into one lower-bound argument, and there is
no separate statement of `γ(X)` or of `Δ = max γ(X)`.

An instance of abstract three-axis Horn coupling (`HC`) has outer vertices `W`
(split into `P` and `Q` by `side`), terminals `Z`, support pairs, outer pairs and
full triples. A *cover* meets every edge, and `Value k` says that some cover `T`
has `|T| + k ≤ |W|`, that is, `Δ ≥ k`.

`Blocks` packages what both constructions of the note share: every outer vertex
and every support terminal belongs to the block of one vertex of a graph `G`, an
orientation of `G` gives one head terminal and one full triple per arc, each proper
subset of a block has at least as many support neighbours as vertices (`gain_lt`, the
strict half of Lemma 4.2), and a block has one more outer vertex than support terminals
(`card_blk`). Under these hypotheses every cover has `|W| ≤ |T| + α(G)` and the cover
`C_I` of Lemma 5.1, for `I` a maximum independent set, has `|C_I| + α(G) = |W|`.
`value_iff_exists_indepSet` states that `Δ ≥ k` holds exactly when `G` has an independent
set of `k` vertices.

Not formalized here: the complexity class NP, polynomial-time computability of
the constructions, and Karp's theorem. The statements are about finite
combinatorics only.
-/

namespace ModularSchur.HornIndep

open Finset

/-! ### Orientations -/

section Graph

variable {V : Type*} (G : SimpleGraph V)

/-- An orientation of `G`: every edge of `G` appears as exactly one arc. -/
structure Orientation where
  /-- The arcs `(u, v)`, read `u → v`. -/
  arcs : Finset (V × V)
  adj : ∀ ⦃u v⦄, (u, v) ∈ arcs → G.Adj u v
  total : ∀ ⦃u v⦄, G.Adj u v → (u, v) ∈ arcs ∨ (v, u) ∈ arcs
  asymm : ∀ ⦃u v⦄, (u, v) ∈ arcs → (v, u) ∉ arcs

variable {G}

/-- The arcs with both ends in `S`. -/
def Orientation.within [DecidableEq V] (O : Orientation G) (S : Finset V) : Finset (V × V) :=
  O.arcs.filter fun p => p.1 ∈ S ∧ p.2 ∈ S

/-- Removing the tail of every arc inside `S` leaves an independent set, so
`|S| ≤ α(G) + (number of arcs inside S)`. -/
theorem card_le_indepNum_add_within [Fintype V] [DecidableEq V] (O : Orientation G)
    (S : Finset V) : S.card ≤ G.indepNum + (O.within S).card := by
  set F : Finset V := (O.within S).image Prod.fst with hF
  have hFc : F.card ≤ (O.within S).card := card_image_le
  have hind : G.IsIndepSet ((S \ F : Finset V) : Set V) := by
    intro u hu v hv _ hadj
    simp only [coe_sdiff, Set.mem_sdiff, mem_coe] at hu hv
    rcases O.total hadj with h | h
    · exact hu.2 (mem_image.mpr ⟨(u, v), mem_filter.mpr ⟨h, hu.1, hv.1⟩, rfl⟩)
    · exact hv.2 (mem_image.mpr ⟨(v, u), mem_filter.mpr ⟨h, hv.1, hu.1⟩, rfl⟩)
  have h1 := hind.card_le_indepNum
  have h2 : S.card ≤ (S \ F).card + F.card := card_le_card_sdiff_add_card
  omega

/-- `G` has `k` pairwise non-adjacent vertices if and only if `k ≤ α(G)`: this connects
the decision problem Independent Set to `indepNum`. -/
theorem exists_isNIndepSet_iff_le_indepNum [Fintype V] (k : ℕ) :
    (∃ s, G.IsNIndepSet k s) ↔ k ≤ G.indepNum := by
  constructor
  · rintro ⟨s, hs⟩
    rw [← hs.card_eq]
    exact hs.isIndepSet.card_le_indepNum
  · intro hk
    obtain ⟨s, hs⟩ := G.exists_isNIndepSet_indepNum
    obtain ⟨t, hts, htc⟩ := exists_subset_card_eq (hs.card_eq ▸ hk)
    exact ⟨t, Set.Pairwise.mono (coe_subset.mpr hts) hs.isIndepSet, htc⟩

/-- Every finite graph has an orientation. -/
theorem exists_orientation [Fintype V] [DecidableEq V] (G : SimpleGraph V) :
    Nonempty (Orientation G) := by
  classical
  let e : V ≃ Fin (Fintype.card V) := Fintype.equivFin V
  refine ⟨⟨Finset.univ.filter fun p => G.Adj p.1 p.2 ∧ e p.1 < e p.2, ?_, ?_, ?_⟩⟩
  · intro u v h
    exact (mem_filter.mp h).2.1
  · intro u v h
    have hne : e u ≠ e v := fun h' => G.ne_of_adj h (e.injective h')
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact Or.inl (mem_filter.mpr ⟨mem_univ _, h, hlt⟩)
    · exact Or.inr (mem_filter.mpr ⟨mem_univ _, h.symm, hlt⟩)
  · intro u v h h'
    have h1 := (mem_filter.mp h).2.2
    have h2 := (mem_filter.mp h').2.2
    exact lt_asymm h1 h2

end Graph

/-! ### Abstract Horn coupling instances -/

/-- An abstract three-axis Horn coupling instance. The outer vertices are `W`, with
`P = {w | side w = true}` and `Q = {w | side w = false}`; `Z` is the set of terminals.
The three kinds of edges are support pairs `{w, z}`, outer pairs `{a, b}` and full
triples `{a, b, z}`. -/
structure HC (W Z : Type*) where
  side : W → Bool
  support : Finset (W × Z)
  outer : Finset (W × W)
  triple : Finset (W × W × Z)

namespace HC

variable {W Z : Type*} (H : HC W Z)

/-- Outer pairs and full triples have their first vertex in `P` and second in `Q`. -/
def WellTyped : Prop :=
  (∀ p ∈ H.outer, H.side p.1 = true ∧ H.side p.2 = false) ∧
  (∀ t ∈ H.triple, H.side t.1 = true ∧ H.side t.2.1 = false)

/-- A set of vertices that contains at least one vertex of every edge. -/
def Covers (T : Finset (W ⊕ Z)) : Prop :=
  (∀ p ∈ H.support, Sum.inl p.1 ∈ T ∨ Sum.inr p.2 ∈ T) ∧
  (∀ p ∈ H.outer, Sum.inl p.1 ∈ T ∨ Sum.inl p.2 ∈ T) ∧
  (∀ t ∈ H.triple, Sum.inl t.1 ∈ T ∨ Sum.inl t.2.1 ∈ T ∨ Sum.inr t.2.2 ∈ T)

/-- `Δ ≥ k`: some cover `T` has `|W| − |T| ≥ k`. This is the decision problem HC. -/
def Value [Fintype W] (k : ℕ) : Prop :=
  ∃ T, H.Covers T ∧ T.card + k ≤ Fintype.card W

end HC

/-! ### Block constructions -/

variable {V : Type*} {G : SimpleGraph V}

/-- The arcs of an orientation, as a type. -/
abbrev Orientation.Arc (O : Orientation G) : Type _ := ↥O.arcs

/-- The data shared by the constructions of Theorems A and B: outer vertices `W` and
support terminals `S`, each in the block of one vertex of `G`; a support neighbourhood
`nbr w ⊆ S` for each outer vertex; and for each arc `e` two outer vertices `aW e`
(in the block of the tail) and `bW e` (in the block of the head), joined with a fresh
head terminal in a full triple. `gain_lt` is Lemma 4.2 for the block (a proper subset of the block has at least as many
support neighbours as vertices; the bound `|Y| ≤ |N(Y)| + 1` for the whole block follows,
see `gain_le`); `card_blk` says a block has one more outer vertex than support
terminals. -/
structure Blocks (O : Orientation G) (W S : Type*) [Fintype W] [Fintype S]
    [DecidableEq W] [DecidableEq S] [DecidableEq V] where
  side : W → Bool
  bw : W → V
  bs : S → V
  nbr : W → Finset S
  aW : O.Arc → W
  bW : O.Arc → W
  nbr_blk : ∀ w s, s ∈ nbr w → bs s = bw w
  aW_blk : ∀ e, bw (aW e) = e.1.1
  bW_blk : ∀ e, bw (bW e) = e.1.2
  gain_lt : ∀ (v : V) (Y : Finset W), (∀ w ∈ Y, bw w = v) → (∃ w, bw w = v ∧ w ∉ Y) →
    Y.card ≤ (Y.biUnion nbr).card
  card_blk : ∀ v, (univ.filter fun w => bw w = v).card =
    (univ.filter fun s => bs s = v).card + 1

namespace Blocks

variable {O : Orientation G} {W S : Type*} [Fintype W] [Fintype S] [DecidableEq W]
  [DecidableEq S] [DecidableEq V] (B : Blocks O W S)

/-- Removing one vertex gives a proper subset of the block, so `|Y| ≤ |N(Y)| + 1`
(the block gain of Lemma 4.2 is at most `1`). -/
theorem gain_le (v : V) (Y : Finset W) (hY : ∀ w ∈ Y, B.bw w = v) :
    Y.card ≤ (Y.biUnion B.nbr).card + 1 := by
  classical
  rcases Y.eq_empty_or_nonempty with rfl | ⟨w₀, hw₀⟩
  · simp
  · have hY' : ∀ w ∈ Y.erase w₀, B.bw w = v := fun w hw => hY w (mem_of_mem_erase hw)
    have h1 := B.gain_lt v (Y.erase w₀) hY' ⟨w₀, hY w₀ hw₀, notMem_erase w₀ Y⟩
    have h2 : (Y.erase w₀).biUnion B.nbr ⊆ Y.biUnion B.nbr :=
      biUnion_subset_biUnion_of_subset_left _ (erase_subset w₀ Y)
    have h3 := card_le_card h2
    have h4 := card_erase_add_one hw₀
    omega

/-- The instance: one support pair `{w, s}` for each `s ∈ nbr w`, no outer pairs, and
for each arc `e` the triple `{aW e, bW e, head e}`. -/
def toHC : HC W (S ⊕ O.Arc) where
  side := B.side
  support := (univ : Finset (W × S)).filter (fun p => p.2 ∈ B.nbr p.1) |>.image
    fun p => (p.1, Sum.inl p.2)
  outer := ∅
  triple := (univ : Finset O.Arc).image fun e => (B.aW e, B.bW e, Sum.inr e)

theorem mem_support {w : W} {z : S ⊕ O.Arc} :
    (w, z) ∈ B.toHC.support ↔ ∃ s, z = Sum.inl s ∧ s ∈ B.nbr w := by
  simp only [toHC, mem_image, mem_filter, mem_univ, true_and, Prod.exists, Prod.mk.injEq]
  constructor
  · rintro ⟨a, s, hs, rfl, rfl⟩
    exact ⟨s, rfl, hs⟩
  · rintro ⟨s, rfl, hs⟩
    exact ⟨w, s, hs, rfl, rfl⟩

theorem mem_triple {a b : W} {z : S ⊕ O.Arc} :
    (a, b, z) ∈ B.toHC.triple ↔ ∃ e, a = B.aW e ∧ b = B.bW e ∧ z = Sum.inr e := by
  simp only [toHC, mem_image, mem_univ, true_and, Prod.mk.injEq]
  constructor
  · rintro ⟨e, rfl, rfl, rfl⟩
    exact ⟨e, rfl, rfl, rfl⟩
  · rintro ⟨e, rfl, rfl, rfl⟩
    exact ⟨e, rfl, rfl, rfl⟩

/-- Restriction 4: there are no outer pairs. -/
theorem outer_eq_empty : B.toHC.outer = ∅ := rfl

/-- Lemma 3.3 (a): a head terminal is in no support pair. -/
theorem head_not_support (e : O.Arc) (w : W) :
    (w, (Sum.inr e : S ⊕ O.Arc)) ∉ B.toHC.support := by
  rw [mem_support]
  simp

/-- Lemma 3.3 (a): a support terminal is in no full triple. -/
theorem support_terminal_not_triple (s : S) (a b : W) :
    (a, b, (Sum.inl s : S ⊕ O.Arc)) ∉ B.toHC.triple := by
  rw [mem_triple]
  simp

/-- Restriction 5: every terminal that lies in a full triple lies in exactly one. -/
theorem head_in_one_triple (z : S ⊕ O.Arc) (hz : ∃ a b, (a, b, z) ∈ B.toHC.triple) :
    (B.toHC.triple.filter fun t => t.2.2 = z).card = 1 := by
  obtain ⟨a, b, hab⟩ := hz
  obtain ⟨e, rfl, rfl, rfl⟩ := B.mem_triple.mp hab
  rw [card_eq_one]
  refine ⟨(B.aW e, B.bW e, Sum.inr e), ?_⟩
  ext ⟨a', b', z'⟩
  rw [mem_filter, B.mem_triple]
  constructor
  · rintro ⟨⟨e', rfl, rfl, rfl⟩, hz'⟩
    simp only [Sum.inr.injEq] at hz'
    subst hz'
    simp
  · intro h
    simp only [mem_singleton, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl⟩ := h
    exact ⟨⟨e, rfl, rfl, rfl⟩, rfl⟩

/-- There is one full triple per arc. -/
theorem card_triple : B.toHC.triple.card = O.arcs.card := by
  have : B.toHC.triple =
      (univ : Finset O.Arc).image fun e => (B.aW e, B.bW e, Sum.inr e) := rfl
  rw [this, card_image_of_injective _
    (fun e e' h => by simpa using (Prod.mk.inj (Prod.mk.inj h).2).2)]
  simp

private theorem card_filter_mem_eq_sum {α β : Type*} [Fintype α] [DecidableEq β] (f : α → β)
    (I : Finset β) :
    (univ.filter fun a => f a ∈ I).card = ∑ v ∈ I, (univ.filter fun a => f a = v).card := by
  rw [card_eq_sum_card_fiberwise (s := univ.filter fun a => f a ∈ I) (f := f) (t := I)
    (fun a ha => (mem_filter.mp ha).2)]
  refine sum_congr rfl fun v hv => ?_
  congr 1
  ext a
  simp only [mem_filter, mem_univ, true_and]
  constructor
  · exact fun h => h.2
  · intro h
    exact ⟨h ▸ hv, h⟩

/-- Lower bound: every cover has `|W| ≤ |T| + α(G)`. -/
theorem lower [Fintype V] (T : Finset (W ⊕ (S ⊕ O.Arc))) (hT : B.toHC.Covers T) :
    Fintype.card W ≤ T.card + G.indepNum := by
  classical
  obtain ⟨hsup, -, htri⟩ := hT
  set TW : Finset W := T.toLeft with hTW
  set TS : Finset S := T.toRight.toLeft with hTS
  set TA : Finset O.Arc := T.toRight.toRight with hTA
  have hcard : T.card = TW.card + TS.card + TA.card := by
    have h1 : TW.card + T.toRight.card = T.card := card_toLeft_add_card_toRight
    have h2 : TS.card + TA.card = T.toRight.card := card_toLeft_add_card_toRight
    omega
  set X : Finset W := univ \ TW with hX
  have hmemX : ∀ w, w ∈ X ↔ Sum.inl w ∉ T := by
    intro w
    simp [hX, hTW, mem_toLeft]
  set NX : Finset S := X.biUnion B.nbr with hNX
  have hNXsub : NX ⊆ TS := by
    intro s hs
    obtain ⟨w, hw, hws⟩ := mem_biUnion.mp hs
    rcases hsup (w, Sum.inl s) ((B.mem_support).mpr ⟨s, rfl, hws⟩) with h | h
    · exact absurd h ((hmemX w).mp hw)
    · simpa [hTS, mem_toLeft, mem_toRight] using h
  set S0 : Finset V := univ.filter fun v => ∀ w, B.bw w = v → w ∈ X with hS0
  have hwithin : (O.within S0).card ≤ TA.card := by
    have hsub : O.within S0 ⊆ TA.image fun e => e.1 := by
      intro p hp
      obtain ⟨hpa, hp1, hp2⟩ := mem_filter.mp hp
      have hp1' := (mem_filter.mp hp1)
      have hp2' := (mem_filter.mp hp2)
      refine mem_image.mpr ⟨⟨p, hpa⟩, ?_, rfl⟩
      have ha : B.aW ⟨p, hpa⟩ ∈ X := hp1'.2 _ (B.aW_blk ⟨p, hpa⟩)
      have hb : B.bW ⟨p, hpa⟩ ∈ X := hp2'.2 _ (B.bW_blk ⟨p, hpa⟩)
      rcases htri (B.aW ⟨p, hpa⟩, B.bW ⟨p, hpa⟩, Sum.inr ⟨p, hpa⟩)
          ((B.mem_triple).mpr ⟨⟨p, hpa⟩, rfl, rfl, rfl⟩) with h | h | h
      · exact absurd h ((hmemX _).mp ha)
      · exact absurd h ((hmemX _).mp hb)
      · simpa [hTA, mem_toRight] using h
    exact (card_le_card hsub).trans card_image_le
  have hX_le : X.card ≤ NX.card + S0.card := by
    have hXsum : X.card = ∑ v, (X.filter fun w => B.bw w = v).card :=
      card_eq_sum_card_fiberwise (f := B.bw) (t := univ) (fun _ _ => mem_univ _)
    have hNsum : NX.card = ∑ v, (NX.filter fun s => B.bs s = v).card :=
      card_eq_sum_card_fiberwise (f := B.bs) (t := univ) (fun _ _ => mem_univ _)
    have hS0sum : S0.card = ∑ v, (if v ∈ S0 then 1 else 0) := by
      rw [sum_boole]; simp
    have hblock : ∀ v, (X.filter fun w => B.bw w = v).card ≤
        (NX.filter fun s => B.bs s = v).card + (if v ∈ S0 then 1 else 0) := by
      intro v
      set Y := X.filter fun w => B.bw w = v with hY
      have hYv : ∀ w ∈ Y, B.bw w = v := fun w hw => (mem_filter.mp hw).2
      have hsub : Y.biUnion B.nbr ⊆ NX.filter fun s => B.bs s = v := by
        intro s hs
        obtain ⟨w, hw, hws⟩ := mem_biUnion.mp hs
        refine mem_filter.mpr ⟨mem_biUnion.mpr ⟨w, (mem_filter.mp hw).1, hws⟩, ?_⟩
        rw [B.nbr_blk w s hws]
        exact hYv w hw
      have hle := card_le_card hsub
      by_cases hv : v ∈ S0
      · have := B.gain_le v Y hYv
        simp only [hv, ite_true]
        omega
      · have hex : ∃ w, B.bw w = v ∧ w ∉ Y := by
          by_contra hcon
          push Not at hcon
          apply hv
          refine mem_filter.mpr ⟨mem_univ _, fun w hw => ?_⟩
          have := hcon w hw
          exact (mem_filter.mp this).1
        have := B.gain_lt v Y hYv hex
        simp only [hv, ite_false]
        omega
    rw [hXsum, hNsum, hS0sum, ← sum_add_distrib]
    exact sum_le_sum fun v _ => hblock v
  have hW : Fintype.card W = X.card + TW.card := by
    have := card_sdiff_add_card_eq_card (subset_univ TW)
    rw [card_univ] at this
    rw [hX]
    exact this.symm
  have hgraph := card_le_indepNum_add_within O S0
  have hNle := card_le_card hNXsub
  omega

/-- The cover `C_I` of Lemma 5.1, for a set `I` of vertices of `G`: every outer vertex
outside the blocks of `I`, and every support terminal of a block of `I`. No head is
in it. -/
def coverOf (I : Finset V) : Finset (W ⊕ (S ⊕ O.Arc)) :=
  (univ.filter fun w => B.bw w ∉ I).disjSum
    ((univ.filter fun s => B.bs s ∈ I).disjSum (∅ : Finset O.Arc))

theorem inl_mem_coverOf {I : Finset V} {w : W} :
    Sum.inl w ∈ B.coverOf I ↔ B.bw w ∉ I := by
  simp [coverOf]

theorem inr_inl_mem_coverOf {I : Finset V} {s : S} :
    Sum.inr (Sum.inl s) ∈ B.coverOf I ↔ B.bs s ∈ I := by
  simp [coverOf]

theorem inr_inr_notMem_coverOf {I : Finset V} (e : O.Arc) :
    Sum.inr (Sum.inr e) ∉ B.coverOf I := by
  simp [coverOf]

/-- For an independent set `I`, `C_I` is a cover. -/
theorem covers_coverOf {I : Finset V} (hI : G.IsIndepSet (I : Set V)) :
    B.toHC.Covers (B.coverOf I) := by
  refine ⟨?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨w, z⟩ := p
    obtain ⟨s, rfl, hs⟩ := (B.mem_support).mp hp
    by_cases hv : B.bw w ∈ I
    · right
      exact B.inr_inl_mem_coverOf.mpr (by rw [B.nbr_blk w s hs]; exact hv)
    · left
      exact B.inl_mem_coverOf.mpr hv
  · intro p hp
    simp [toHC] at hp
  · intro t ht
    obtain ⟨a, b, z⟩ := t
    obtain ⟨e, rfl, rfl, rfl⟩ := (B.mem_triple).mp ht
    by_cases h1 : e.1.1 ∈ I
    · by_cases h2 : e.1.2 ∈ I
      · exact absurd (O.adj e.2) (hI (mem_coe.mpr h1) (mem_coe.mpr h2) (G.ne_of_adj (O.adj e.2)))
      · right; left
        exact B.inl_mem_coverOf.mpr (by rw [B.bW_blk e]; exact h2)
    · left
      exact B.inl_mem_coverOf.mpr (by rw [B.aW_blk e]; exact h1)

/-- `|C_I| + |I| = |W|`: each block of `I` loses one outer vertex more than it gains
support terminals. -/
theorem card_coverOf [Fintype V] (I : Finset V) : (B.coverOf I).card + I.card =
    Fintype.card W := by
  classical
  have hcardT : (B.coverOf I).card =
      (univ.filter fun w => B.bw w ∉ I).card + (univ.filter fun s => B.bs s ∈ I).card := by
    simp [coverOf, card_disjSum]
  have hWc : Fintype.card W =
      (univ.filter fun w => B.bw w ∉ I).card + (univ.filter fun w => B.bw w ∈ I).card := by
    have := card_filter_add_card_filter_not (s := (univ : Finset W)) (fun w => B.bw w ∈ I)
    rw [card_univ] at this
    omega
  have hWI := card_filter_mem_eq_sum B.bw I
  have hTSI := card_filter_mem_eq_sum B.bs I
  have hsum : ∑ v ∈ I, (univ.filter fun w => B.bw w = v).card =
      ∑ v ∈ I, (univ.filter fun s => B.bs s = v).card + I.card := by
    rw [sum_congr rfl fun v _ => B.card_blk v, sum_add_distrib]
    simp
  omega

/-- Upper bound: some cover has `|T| + α(G) = |W|`; it is `C_I` for a maximum
independent set `I`. -/
theorem upper [Fintype V] : ∃ T, B.toHC.Covers T ∧ T.card + G.indepNum = Fintype.card W := by
  classical
  obtain ⟨I, hI⟩ := G.exists_isNIndepSet_indepNum
  refine ⟨B.coverOf I, B.covers_coverOf hI.isIndepSet, ?_⟩
  have := B.card_coverOf I
  rw [hI.card_eq] at this
  exact this

/-- `Δ ≥ k` for the instance implies `k ≤ α(G)`, and `k ≤ α(G)` implies `Δ ≥ k`. -/
theorem value_iff [Fintype V] (k : ℕ) : B.toHC.Value k ↔ k ≤ G.indepNum := by
  constructor
  · rintro ⟨T, hT, hk⟩
    have := B.lower T hT
    omega
  · intro hk
    obtain ⟨T, hT, hc⟩ := B.upper
    exact ⟨T, hT, by omega⟩

/-- **Reduction correctness.** The instance has `Δ ≥ k` if and only if `G` has `k`
pairwise non-adjacent vertices: Independent Set on `(G, k)` has the same answer as HC on
the instance with threshold `k`. -/
theorem value_iff_exists_indepSet [Fintype V] (k : ℕ) :
    B.toHC.Value k ↔ ∃ s, G.IsNIndepSet k s :=
  (B.value_iff k).trans (exists_isNIndepSet_iff_le_indepNum k).symm

end Blocks

end ModularSchur.HornIndep
