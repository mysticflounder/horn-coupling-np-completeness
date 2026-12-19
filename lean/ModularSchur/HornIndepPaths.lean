/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ModularSchur.HornIndepMatching

/-!
# Theorem A: occurrence-simple alternating paths

Formal counterpart of §3.1 of `docs/proofs/horn-np-complete-2026-12-18.md`. For a
graph `G` with an orientation `O` and slot maps `σ`, block `v` is the path
`w_{v,0}, s_{v,0}, w_{v,1}, …, s_{v,2D_v−1}, w_{v,2D_v}` with `D_v` the degree of `v`
and `w_{v,i} ∈ P` for even `i`, `Q` for odd `i`. Each arc `e = (u → v)` has a head
terminal and the triple `{w_{u,σ.out e}, w_{v,σ.inn e}, t_e}`.

Block gain (Lemma 4.2) is proved by an injection and not by maximal runs, so the Lean
route differs from the argument of the note: if `w_{v,j₀} ∉ Y`, then `w_{v,j} ↦ s_{v,j}`
for `j < j₀` and `w_{v,j} ↦ s_{v,j−1}` for `j > j₀` is an injection of `Y` into `N(Y)`.
-/

namespace ModularSchur.HornIndep.Paths

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- Outer vertices: positions `0, …, 2D_v` of the path of `v`. -/
abbrev Out (G : SimpleGraph V) [DecidableRel G.Adj] := Σ v : V, Fin (2 * G.degree v + 1)

/-- Support terminals: `s_{v,i}` for `0 ≤ i < 2D_v`. -/
abbrev Sup (G : SimpleGraph V) [DecidableRel G.Adj] := Σ v : V, Fin (2 * G.degree v)

/-- Slot maps of §3.1. `out e` is an even position in `[2, 2D_u]` of the tail `u` of `e`,
`inn e` an odd position in `[1, 2D_v − 1]` of the head `v`; both are injective on arcs
sharing a tail, respectively a head. -/
structure Slots (O : Orientation G) where
  out : O.Arc → ℕ
  inn : O.Arc → ℕ
  out_pos : ∀ e, 0 < out e
  out_le : ∀ e, out e ≤ 2 * G.degree e.1.1
  out_even : ∀ e, Even (out e)
  inn_lt : ∀ e, inn e < 2 * G.degree e.1.2
  inn_odd : ∀ e, Odd (inn e)
  out_inj : ∀ e e', e.1.1 = e'.1.1 → out e = out e' → e = e'
  inn_inj : ∀ e e', e.1.2 = e'.1.2 → inn e = inn e' → e = e'

private theorem card_fiber {n : V → ℕ} (v : V) :
    (univ.filter fun w : (Σ u, Fin (n u)) => w.1 = v).card = n v := by
  have : (univ.filter fun w : (Σ u, Fin (n u)) => w.1 = v) =
      (univ : Finset (Fin (n v))).map ⟨Sigma.mk v, sigma_mk_injective⟩ := by
    ext ⟨a, i⟩
    simp only [mem_filter, mem_univ, true_and, mem_map, Function.Embedding.coeFn_mk]
    constructor
    · rintro rfl
      exact ⟨i, rfl⟩
    · rintro ⟨j, hj⟩
      exact (Sigma.mk.inj_iff.mp hj).1.symm
  rw [this, card_map, card_univ, Fintype.card_fin]

variable (O : Orientation G) (σ : Slots O)

/-- The block data of §3.1. -/
def blocks : Blocks O (Out G) (Sup G) where
  side := fun w => decide (Even (w.2 : ℕ))
  bw := Sigma.fst
  bs := Sigma.fst
  nbr := fun w => univ.filter fun s => s.1 = w.1 ∧
    ((s.2 : ℕ) = (w.2 : ℕ) ∨ (s.2 : ℕ) + 1 = (w.2 : ℕ))
  aW := fun e => ⟨e.1.1, ⟨σ.out e, by have := σ.out_le e; omega⟩⟩
  bW := fun e => ⟨e.1.2, ⟨σ.inn e, by have := σ.inn_lt e; omega⟩⟩
  nbr_blk := by
    intro w s hs
    exact (mem_filter.mp hs).2.1
  aW_blk := fun _ => rfl
  bW_blk := fun _ => rfl
  gain_lt := by
    intro v Y hY hex
    obtain ⟨⟨u, j₀⟩, hu, hnot⟩ := hex
    simp only at hu
    subst hu
    let idx : Out G → ℕ := fun w => if (w.2 : ℕ) < (j₀ : ℕ) then (w.2 : ℕ) else (w.2 : ℕ) - 1
    have hne : ∀ w ∈ Y, (w.2 : ℕ) ≠ (j₀ : ℕ) := by
      intro ⟨a, i⟩ hw hij
      apply hnot
      have ha : a = u := hY _ hw
      subst ha
      have : i = j₀ := Fin.ext hij
      subst this
      exact hw
    have hinj : Set.InjOn idx (Y : Set (Out G)) := by
      rintro ⟨a, i⟩ ha ⟨b, k⟩ hb hik
      have h1 : a = u := hY _ ha
      have h2 : b = u := hY _ hb
      subst h1 h2
      have hi := hne _ ha
      have hk := hne _ hb
      simp only [idx] at hik hi hk
      have : i = k := by
        apply Fin.ext
        split_ifs at hik <;> omega
      rw [this]
    have hsurj : Set.SurjOn (fun s : Sup G => (s.2 : ℕ)) ((Y.biUnion fun w => univ.filter
        fun s : Sup G => s.1 = w.1 ∧ ((s.2 : ℕ) = (w.2 : ℕ) ∨ (s.2 : ℕ) + 1 = (w.2 : ℕ))) :
        Set (Sup G)) (Y.image idx : Set ℕ) := by
      intro k hk
      obtain ⟨⟨a, i⟩, hw, rfl⟩ := mem_image.mp (mem_coe.mp hk)
      have h1 : a = u := hY _ hw
      subst h1
      have hi := hne _ hw
      have hbound : (i : ℕ) < 2 * G.degree a + 1 := i.2
      have hj₀ : (j₀ : ℕ) < 2 * G.degree a + 1 := j₀.2
      simp only [idx] at hi ⊢
      by_cases hlt : (i : ℕ) < (j₀ : ℕ)
      · refine ⟨⟨a, ⟨i, by omega⟩⟩, ?_, by simp [hlt]⟩
        exact mem_coe.mpr (mem_biUnion.mpr ⟨⟨a, i⟩, hw, mem_filter.mpr ⟨mem_univ _, rfl,
          Or.inl rfl⟩⟩)
      · refine ⟨⟨a, ⟨(i : ℕ) - 1, by omega⟩⟩, ?_, by simp [hlt]⟩
        exact mem_coe.mpr (mem_biUnion.mpr ⟨⟨a, i⟩, hw, mem_filter.mpr ⟨mem_univ _, rfl,
          Or.inr (by simp; omega)⟩⟩)
    have h1 := card_le_card_of_surjOn _ hsurj
    rw [card_image_of_injOn hinj] at h1
    exact h1
  card_blk := by
    intro v
    rw [card_fiber (n := fun u => 2 * G.degree u + 1) v,
      card_fiber (n := fun u => 2 * G.degree u) v]

/-- The abstract Horn coupling instance of §3.1. -/
abbrev hc : HC (Out G) (Sup G ⊕ O.Arc) := (blocks O σ).toHC

/-- **Proposition 4.4 for Theorem A.** Every cover `T` satisfies `|W| ≤ |T| + α(G)`
and some cover attains equality, so `Δ = α(G)`. -/
theorem delta_eq :
    (∀ T, (hc O σ).Covers T → Fintype.card (Out G) ≤ T.card + G.indepNum) ∧
    ∃ T, (hc O σ).Covers T ∧ T.card + G.indepNum = Fintype.card (Out G) :=
  ⟨fun T hT => (blocks O σ).lower T hT, (blocks O σ).upper⟩

/-- `Δ ≥ k` for the instance implies `k ≤ α(G)`, and `k ≤ α(G)` implies `Δ ≥ k`. -/
theorem value_iff (k : ℕ) : (hc O σ).Value k ↔ k ≤ G.indepNum :=
  (blocks O σ).value_iff k

/-- **Reduction correctness for Theorem A.** The instance has `Δ ≥ k` if and only if `G`
has `k` pairwise non-adjacent vertices. -/
theorem value_iff_exists_indepSet (k : ℕ) : (hc O σ).Value k ↔ ∃ s, G.IsNIndepSet k s :=
  (blocks O σ).value_iff_exists_indepSet k

/-- Restriction 1, alternation: along the path of `v` the outer vertices alternate between
`P` and `Q`. -/
theorem side_alternates (v : V) (i : ℕ) (hi : i < 2 * G.degree v) :
    (blocks O σ).side ⟨v, ⟨i, by omega⟩⟩ ≠ (blocks O σ).side ⟨v, ⟨i + 1, by omega⟩⟩ := by
  simp [blocks, Nat.even_add_one]
  intro h
  rcases Nat.even_or_odd i with he | ho
  · exact absurd he (by simpa using h.mp he)
  · exact absurd (h.mpr (by simpa using ho)) (by simpa using ho)

/-! ### Lemma 3.3: structure of the instance -/

/-- Restriction 1, local form: the support pairs are exactly `{w_{v,i}, s_{v,i}}` and
`{w_{v,i+1}, s_{v,i}}`; no support pair joins two blocks. -/
theorem mem_support {w : Out G} {z : Sup G ⊕ O.Arc} :
    (w, z) ∈ (hc O σ).support ↔ ∃ s : Sup G, z = Sum.inl s ∧ s.1 = w.1 ∧
      ((s.2 : ℕ) = (w.2 : ℕ) ∨ (s.2 : ℕ) + 1 = (w.2 : ℕ)) := by
  rw [(blocks O σ).mem_support]
  simp [blocks]

theorem mem_triple {a b : Out G} {z : Sup G ⊕ O.Arc} :
    (a, b, z) ∈ (hc O σ).triple ↔
      ∃ e : O.Arc, a = (blocks O σ).aW e ∧ b = (blocks O σ).bW e ∧ z = Sum.inr e :=
  (blocks O σ).mem_triple

/-- Restriction 4: there are no outer pairs. -/
theorem outer_eq_empty : (hc O σ).outer = ∅ := rfl

/-- The typing of the instance: `a ∈ P` (even position), `b ∈ Q` (odd position). -/
theorem wellTyped : (hc O σ).WellTyped := by
  refine ⟨by simp [hc, Blocks.toHC], ?_⟩
  intro t ht
  obtain ⟨a, b, z⟩ := t
  obtain ⟨e, rfl, rfl, rfl⟩ := (mem_triple O σ).mp ht
  refine ⟨?_, ?_⟩
  · simpa [hc, Blocks.toHC, blocks] using σ.out_even e
  · simp [hc, Blocks.toHC, blocks, Nat.not_even_iff_odd, σ.inn_odd e]

/-- Lemma 3.3 (a): heads are not support terminals. -/
theorem head_not_support (e : O.Arc) (w : Out G) :
    (w, (Sum.inr e : Sup G ⊕ O.Arc)) ∉ (hc O σ).support :=
  (blocks O σ).head_not_support e w

/-- Lemma 3.3 (a): support terminals lie in no full triple. -/
theorem support_terminal_not_triple (s : Sup G) (a b : Out G) :
    (a, b, (Sum.inl s : Sup G ⊕ O.Arc)) ∉ (hc O σ).triple :=
  (blocks O σ).support_terminal_not_triple s a b

/-- Restriction 2: every support terminal `s_{v,i}` has exactly the two support
neighbours `w_{v,i}` and `w_{v,i+1}`. -/
theorem support_degree_two (s : Sup G) :
    (univ.filter fun w : Out G => (w, (Sum.inl s : Sup G ⊕ O.Arc)) ∈ (hc O σ).support).card
      = 2 := by
  obtain ⟨v, i⟩ := s
  have hi : (i : ℕ) < 2 * G.degree v := i.2
  have : (univ.filter fun w : Out G => (w, (Sum.inl ⟨v, i⟩ : Sup G ⊕ O.Arc)) ∈
      (hc O σ).support) = {⟨v, ⟨i, by omega⟩⟩, ⟨v, ⟨i + 1, by omega⟩⟩} := by
    ext ⟨a, j⟩
    rw [mem_filter, mem_support]
    simp only [mem_univ, true_and, mem_insert, mem_singleton, Sum.inl.injEq,
      exists_eq_left']
    constructor
    · rintro ⟨h1, h2⟩
      subst h1
      rcases h2 with h2 | h2
      · left
        exact Sigma.ext rfl (heq_of_eq (Fin.ext h2.symm))
      · right
        exact Sigma.ext rfl (heq_of_eq (Fin.ext h2.symm))
    · rintro (h | h)
      · have h1 : a = v := congrArg Sigma.fst h
        have h2 : (j : ℕ) = i := congrArg (fun w : Out G => (w.2 : ℕ)) h
        exact ⟨h1.symm, Or.inl h2.symm⟩
      · have h1 : a = v := congrArg Sigma.fst h
        have h2 : (j : ℕ) = i + 1 := congrArg (fun w : Out G => (w.2 : ℕ)) h
        exact ⟨h1.symm, Or.inr h2.symm⟩
  rw [this, card_pair]
  intro h
  have := congrArg (fun w : Out G => (w.2 : ℕ)) h
  simp at this

/-- Restriction 5: every terminal in a full triple lies in exactly one triple. -/
theorem head_in_one_triple (z : Sup G ⊕ O.Arc) (hz : ∃ a b, (a, b, z) ∈ (hc O σ).triple) :
    ((hc O σ).triple.filter fun t => t.2.2 = z).card = 1 :=
  (blocks O σ).head_in_one_triple z hz

theorem aW_inj {e e' : O.Arc} (h : (blocks O σ).aW e = (blocks O σ).aW e') : e = e' := by
  have h1 : e.1.1 = e'.1.1 := congrArg Sigma.fst h
  have h2 : σ.out e = σ.out e' := congrArg (fun w : Out G => (w.2 : ℕ)) h
  exact σ.out_inj e e' h1 h2

theorem bW_inj {e e' : O.Arc} (h : (blocks O σ).bW e = (blocks O σ).bW e') : e = e' := by
  have h1 : e.1.2 = e'.1.2 := congrArg Sigma.fst h
  have h2 : σ.inn e = σ.inn e' := congrArg (fun w : Out G => (w.2 : ℕ)) h
  exact σ.inn_inj e e' h1 h2

/-- An even position and an odd position are different outer vertices. -/
theorem aW_ne_bW (e e' : O.Arc) : (blocks O σ).aW e ≠ (blocks O σ).bW e' := by
  intro h
  have h2 : σ.out e = σ.inn e' := congrArg (fun w : Out G => (w.2 : ℕ)) h
  exact Nat.not_even_iff_odd.mpr (σ.inn_odd e') (h2 ▸ σ.out_even e)

/-- Restriction 6: every outer vertex lies in at most one full triple. -/
theorem outer_in_one_triple (w : Out G) :
    ((hc O σ).triple.filter fun t => t.1 = w ∨ t.2.1 = w).card ≤ 1 := by
  rw [card_le_one]
  rintro ⟨a, b, z⟩ ha ⟨a', b', z'⟩ hb
  obtain ⟨hmem, hw⟩ := mem_filter.mp ha
  obtain ⟨hmem', hw'⟩ := mem_filter.mp hb
  obtain ⟨e, rfl, rfl, rfl⟩ := (mem_triple O σ).mp hmem
  obtain ⟨e', rfl, rfl, rfl⟩ := (mem_triple O σ).mp hmem'
  simp only at hw hw'
  have : e = e' := by
    rcases hw with h1 | h1 <;> rcases hw' with h2 | h2
    · exact aW_inj O σ (h1.trans h2.symm)
    · exact absurd (h1.trans h2.symm) (aW_ne_bW O σ _ _)
    · exact absurd (h2.trans h1.symm) (aW_ne_bW O σ _ _)
    · exact bW_inj O σ (h1.trans h2.symm)
  rw [this]

/-- Restriction 7: every pair `{a, b}` lies in at most one full triple. The pair is
ordered, `a` first: with `wellTyped` (triples have `a ∈ P`, `b ∈ Q`) this covers
unordered pairs. -/
theorem pair_in_one_triple {a b : Out G} {z z' : Sup G ⊕ O.Arc}
    (h : (a, b, z) ∈ (hc O σ).triple) (h' : (a, b, z') ∈ (hc O σ).triple) :
    z = z' := by
  obtain ⟨e, rfl, rfl, rfl⟩ := (mem_triple O σ).mp h
  obtain ⟨e', h1, -, rfl⟩ := (mem_triple O σ).mp h'
  rw [aW_inj O σ h1]

/-! ### The matching `M = {{w_{v,i+1}, s_{v,i}}}` and restriction 8 -/

/-- The support terminal `s_{v,i}` is owned by `w_{v,i+1}`. -/
def owners : (blocks O σ).Owners where
  own := fun s => ⟨s.1, ⟨(s.2 : ℕ) + 1, by have := s.2.2; omega⟩⟩
  own_blk := fun _ => rfl
  own_mem := by
    intro s
    simp [blocks]
  own_inj := by
    rintro ⟨a, i⟩ ⟨b, j⟩ h
    have h1 : a = b := congrArg Sigma.fst h
    have h2 : (i : ℕ) + 1 = (j : ℕ) + 1 := congrArg (fun w : Out G => (w.2 : ℕ)) h
    subst h1
    exact Sigma.ext rfl (heq_of_eq (Fin.ext (by dsimp only; omega)))

/-- `M` is a maximum support matching (Lemma 3.3 (c)). -/
theorem matching_isMaximum : (hc O σ).IsMaximumMatching (owners O σ).matching :=
  (owners O σ).isMaximumMatching

/-- The `M`-unmatched outer vertices are exactly the roots `w_{v,0}`. -/
theorem mem_roots {w : Out G} :
    w ∈ HC.Roots (owners O σ).matching ↔ (w.2 : ℕ) = 0 := by
  rw [(owners O σ).mem_roots]
  obtain ⟨a, j⟩ := w
  constructor
  · intro h
    by_contra hj
    have hj1 : (j : ℕ) ≠ 0 := hj
    have hj' : (j : ℕ) - 1 < 2 * G.degree a := by have := j.2; omega
    apply h ⟨a, ⟨(j : ℕ) - 1, hj'⟩⟩
    exact Sigma.ext rfl (heq_of_eq (Fin.ext (by simp [owners]; omega)))
  · intro h s hs
    have h1 : s.1 = a := congrArg Sigma.fst hs
    have h2 : (s.2 : ℕ) + 1 = (j : ℕ) := congrArg (fun w : Out G => (w.2 : ℕ)) hs
    simp only at h
    omega

/-- There is one root per vertex (`d = n`). -/
theorem card_roots : (HC.Roots (owners O σ).matching).card = Fintype.card V :=
  (owners O σ).card_roots

/-- **Restriction 8 (Lemma 5.1) for Theorem A, as stated in §2.** For some maximum support
matching some minimum cover contains no paid terminal. -/
theorem restriction_eight_exists :
    ∃ M, (hc O σ).IsMaximumMatching M ∧ ∃ T, (hc O σ).Covers T ∧
      (∀ T', (hc O σ).Covers T' → T.card ≤ T'.card) ∧ ∀ z, ¬ HC.Paid M T z :=
  (owners O σ).restriction_eight_exists

/-- **Restriction 8 (Lemma 5.1) for Theorem A.** Some minimum cover contains no paid
terminal for the explicit `M`. -/
theorem restriction_eight :
    ∃ T, (hc O σ).Covers T ∧ (∀ T', (hc O σ).Covers T' → T.card ≤ T'.card) ∧
      ∀ z, ¬ HC.Paid (owners O σ).matching T z :=
  (owners O σ).restriction_eight

/-- **Restriction 3, local form.** Block `v` has `2D_v + 1` outer vertices and a maximum
matching of its support pairs has `2D_v` pairs: deficiency `1`. -/
theorem block_deficiency (v : V) :
    (∃ Mv, (hc O σ).IsMatching Mv ∧ (∀ p ∈ Mv, p.1.1 = v) ∧
      Mv.card + 1 = 2 * G.degree v + 1) ∧
    ∀ Mv, (hc O σ).IsMatching Mv → (∀ p ∈ Mv, p.1.1 = v) →
      Mv.card + 1 ≤ 2 * G.degree v + 1 := by
  have h := (owners O σ).block_deficiency v
  have hc : (univ.filter fun w : Out G => w.1 = v).card = 2 * G.degree v + 1 :=
    card_fiber (n := fun u => 2 * G.degree u + 1) v
  rw [show (univ.filter fun w : Out G => (blocks O σ).bw w = v) =
    (univ.filter fun w : Out G => w.1 = v) from rfl, hc] at h
  exact h

/-! ### Cardinalities (§3.1) -/

/-- An orientation has one arc per edge: `m = |E|`. -/
theorem card_arcs (O : Orientation G) : O.arcs.card = G.edgeFinset.card := by
  have himg : G.edgeFinset = O.arcs.image fun p => s(p.1, p.2) := by
    ext e
    induction e using Sym2.ind with
    | _ u v =>
      simp only [SimpleGraph.mem_edgeFinset, SimpleGraph.mem_edgeSet, mem_image, Prod.exists,
        Sym2.eq_iff]
      constructor
      · intro h
        rcases O.total h with h' | h'
        · exact ⟨u, v, h', Or.inl ⟨rfl, rfl⟩⟩
        · exact ⟨v, u, h', Or.inr ⟨rfl, rfl⟩⟩
      · rintro ⟨a, b, hab, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
        · exact O.adj hab
        · exact (O.adj hab).symm
  rw [himg, card_image_of_injOn]
  rintro ⟨a, b⟩ hp ⟨c, d⟩ hq h
  simp only [Sym2.eq_iff] at h
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · exact absurd hq (O.asymm hp)

omit [DecidableEq V] in
private theorem card_sigma_fin (n : V → ℕ) :
    Fintype.card (Σ v : V, Fin (n v)) = ∑ v, n v := by
  simp [Fintype.card_sigma]

/-- `|W| = 4m + n`. -/
theorem card_outer : Fintype.card (Out G) = 4 * O.arcs.card + Fintype.card V := by
  have h1 : Fintype.card (Out G) = ∑ v, (2 * G.degree v + 1) :=
    card_sigma_fin (fun v => 2 * G.degree v + 1)
  have h2 := G.sum_degrees_eq_twice_card_edges
  rw [h1, sum_add_distrib, ← mul_sum, h2, card_arcs O]
  simp
  omega

/-- There are `4m` support terminals. -/
theorem card_sup : Fintype.card (Sup G) = 4 * O.arcs.card := by
  have h1 : Fintype.card (Sup G) = ∑ v, 2 * G.degree v := card_sigma_fin (fun v => 2 * G.degree v)
  have h2 := G.sum_degrees_eq_twice_card_edges
  rw [h1, ← mul_sum, h2, card_arcs O]
  omega

/-- There are `m` heads, hence `m` full triples (`m` is also the number of edges). -/
theorem card_triple : (hc O σ).triple.card = O.arcs.card :=
  (blocks O σ).card_triple

/-- There are `8m` support pairs: two for each of the `4m` support terminals. -/
theorem card_support : (hc O σ).support.card = 8 * O.arcs.card := by
  classical
  have h := card_eq_sum_card_fiberwise (f := Prod.snd) (s := (hc O σ).support)
    (t := (univ : Finset (Sup G ⊕ O.Arc))) (fun _ _ => mem_univ _)
  rw [h, Fintype.sum_sum_type]
  have hinl : ∀ s : Sup G, ((hc O σ).support.filter fun p => p.2 = Sum.inl s).card = 2 := by
    intro s
    have : ((hc O σ).support.filter fun p => p.2 = Sum.inl s) =
        (univ.filter fun w : Out G => (w, (Sum.inl s : Sup G ⊕ O.Arc)) ∈
          (hc O σ).support).image fun w => (w, Sum.inl s) := by
      ext ⟨w, z⟩
      simp only [mem_filter, mem_image, mem_univ, true_and, Prod.mk.injEq]
      constructor
      · rintro ⟨h1, rfl⟩
        exact ⟨w, h1, rfl, rfl⟩
      · rintro ⟨w', h1, rfl, rfl⟩
        exact ⟨h1, rfl⟩
    rw [this, card_image_of_injective _ (fun a b h => (Prod.mk.inj h).1)]
    exact support_degree_two O σ s
  have hinr : ∀ e : O.Arc, ((hc O σ).support.filter fun p => p.2 = Sum.inr e).card = 0 := by
    intro e
    rw [card_eq_zero, filter_eq_empty_iff]
    rintro ⟨w, z⟩ hp rfl
    exact head_not_support O σ e w hp
  simp only [hinl, hinr, sum_const, card_univ, smul_eq_mul, mul_zero, add_zero]
  have := card_sup O
  omega

/-! ### Existence of slots -/

omit [DecidableEq V] in
/-- Valid slot maps exist for every orientation: the position of an arc is determined by
the rank of its other end among the neighbours of the vertex. -/
theorem exists_slots (O : Orientation G) : Nonempty (Slots O) := by
  classical
  -- rank of `x` among the neighbours of `u`
  let rk : ∀ (u x : V), G.Adj u x → ℕ := fun u x h =>
    (((G.neighborFinset u).equivFin ⟨x, (SimpleGraph.mem_neighborFinset G u x).mpr h⟩ :
      Fin (G.neighborFinset u).card) : ℕ)
  have rk_lt : ∀ u x (h : G.Adj u x), rk u x h < G.degree u := by
    intro u x h
    have := ((G.neighborFinset u).equivFin ⟨x, (SimpleGraph.mem_neighborFinset G u x).mpr h⟩).2
    exact this.trans_eq (G.card_neighborFinset_eq_degree u)
  have rk_inj : ∀ u x y (hx : G.Adj u x) (hy : G.Adj u y), rk u x hx = rk u y hy → x = y := by
    intro u x y hx hy h
    have := (G.neighborFinset u).equivFin.injective (Fin.ext h)
    exact congrArg Subtype.val this
  refine ⟨⟨fun e => 2 * rk e.1.1 e.1.2 (O.adj e.2) + 2,
    fun e => 2 * rk e.1.2 e.1.1 (O.adj e.2).symm + 1, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro e; omega
  · intro e; have := rk_lt e.1.1 e.1.2 (O.adj e.2); omega
  · intro e; exact ⟨rk e.1.1 e.1.2 (O.adj e.2) + 1, by omega⟩
  · intro e; have := rk_lt e.1.2 e.1.1 (O.adj e.2).symm; omega
  · intro e; exact ⟨rk e.1.2 e.1.1 (O.adj e.2).symm, rfl⟩
  · rintro ⟨⟨u, v⟩, hp⟩ ⟨⟨u', v'⟩, hp'⟩ h1 h2
    simp only at h1 h2
    subst h1
    have h3 : rk u v (O.adj hp) = rk u v' (O.adj hp') := by omega
    have h4 := rk_inj u v v' (O.adj hp) (O.adj hp') h3
    subst h4
    rfl
  · rintro ⟨⟨u, v⟩, hp⟩ ⟨⟨u', v'⟩, hp'⟩ h1 h2
    simp only at h1 h2
    subst h1
    have h3 : rk v u (O.adj hp).symm = rk v u' (O.adj hp').symm := by omega
    have h4 := rk_inj v u u' (O.adj hp).symm (O.adj hp').symm h3
    subst h4
    rfl

end ModularSchur.HornIndep.Paths
