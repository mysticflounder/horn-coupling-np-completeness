/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ModularSchur.TauProjectedHitting

/-!
# Horn coupling by bounded propagation of omissions

The finite cost identity and allowance test of
`docs/proofs/horn-circuit-2026-12-14.md`, §2. Outer vertices from both
parts live in `W` and terminals in `Z`. Rows may have any number of outer
vertices and at most one terminal. A matching need not be maximum.
The theorem `saving_iff` relates the original hitting problem directly to
a bounded computation on guesses for selected roots and paid terminals.
No complexity claim or assumption on arithmetic realizability is needed.
-/

namespace ModularSchur.TauHornFormal

open Finset TauProjectedHitting

variable {Row W Z I : Type*} [DecidableEq W] [DecidableEq Z]

/-- Once all outer vertices of a row are omitted, there is at most one
terminal that can cover it. A row without a terminal forbids that omission. -/
def Horn (rows : Row → Finset (W ⊕ Z)) : Prop :=
  ∀ e, ∀ a ∈ (rows e).toRight, ∀ b ∈ (rows e).toRight, a = b

/-- Two injections into the sides of the support graph with an actual
two-element row for each paired index. -/
structure Matching (rows : Row → Finset (W ⊕ Z)) (I : Type*) where
  outer : I ↪ W
  term : I ↪ Z
  edge : ∀ i, ∃ e, rows e = {Sum.inl (outer i), Sum.inr (term i)}

variable {rows : Row → Finset (W ⊕ Z)} [Fintype W]

/-- Select the complement of the omissions and precisely the terminals in Y. -/
def selection (X : Finset W) (Y : Finset Z) : Finset (W ⊕ Z) :=
  (univ \ X).disjSum Y

omit [DecidableEq Z] in
theorem hits_selection (X : Finset W) (Y : Finset Z) :
    Hits rows (selection X Y) ↔
      ∀ e, (rows e).toLeft ⊆ X → ∃ z ∈ (rows e).toRight, z ∈ Y := by
  constructor
  · intro h e hX
    obtain ⟨w | z, hw, hc⟩ := h e
    · exact ((mem_sdiff.mp (inl_mem_disjSum.mp hc)).2 (hX (mem_toLeft.mpr hw))).elim
    · exact ⟨z, mem_toRight.mpr hw, inr_mem_disjSum.mp hc⟩
  · intro h e
    by_cases hX : (rows e).toLeft ⊆ X
    · obtain ⟨z, hz, hy⟩ := h e hX
      exact ⟨.inr z, mem_toRight.mp hz, inr_mem_disjSum.mpr hy⟩
    · obtain ⟨w, hw, hx⟩ := not_subset.mp hX
      exact ⟨.inl w, mem_toLeft.mp hw, inl_mem_disjSum.mpr
        (mem_sdiff.mpr ⟨mem_univ _, hx⟩)⟩

namespace Matching

variable [Fintype I] (M : Matching rows I)

/-- Unmatched outer vertices. -/
def roots : Finset W := univ \ univ.image M.outer

/-- Terminals whose owners are omitted. -/
def free (X : Finset W) : Finset Z :=
  (univ.filter fun i => M.outer i ∈ X).image M.term

omit [Fintype W] in
theorem mem_free (X : Finset W) (z : Z) :
    z ∈ M.free X ↔ ∃ i, M.outer i ∈ X ∧ M.term i = z := by
  simp [free]

theorem free_subset {X : Finset W} {Y : Finset Z}
    (h : Hits rows (selection X Y)) : M.free X ⊆ Y := by
  intro z hz
  obtain ⟨i, hi, rfl⟩ := (M.mem_free X z).mp hz
  obtain ⟨e, he⟩ := M.edge i
  obtain ⟨a, ha, hac⟩ := h e
  rw [he, mem_insert, mem_singleton] at ha
  rcases ha with rfl | rfl
  · exact ((mem_sdiff.mp (inl_mem_disjSum.mp hac)).2 hi).elim
  · exact inr_mem_disjSum.mp hac

theorem roots_card : M.roots.card + Fintype.card I = Fintype.card W := by
  simpa [roots, card_image_of_injective _ M.outer.injective] using
    card_sdiff_add_card_eq_card (subset_univ (univ.image M.outer))

/-- Each omitted matched vertex cancels one selected terminal. -/
theorem cost_identity {X : Finset W} {Y : Finset Z}
    (h : Hits rows (selection X Y)) :
    (selection X Y).card + M.roots.card =
      Fintype.card W + (M.roots \ X).card + (Y \ M.free X).card := by
  have hmatched : (X ∩ univ.image M.outer).card = (M.free X).card := by
    have heq : X ∩ univ.image M.outer =
        (univ.filter fun i => M.outer i ∈ X).image M.outer := by
      ext w
      simp only [mem_inter, mem_image, mem_filter, mem_univ, true_and]
      constructor
      · rintro ⟨hw, i, rfl⟩
        exact ⟨i, hw, rfl⟩
      · rintro ⟨i, hi, rfl⟩
        exact ⟨hi, i, rfl⟩
    rw [heq, free, card_image_of_injective _ M.outer.injective,
      card_image_of_injective _ M.term.injective]
  have hr : X \ univ.image M.outer = M.roots ∩ X := by
    ext w
    simp [roots, and_comm]
  have hx := card_sdiff_add_card_inter X (univ.image M.outer)
  rw [hr, hmatched] at hx
  have hy := card_sdiff_add_card_eq_card (M.free_subset h)
  have hu := card_sdiff_add_card_eq_card (subset_univ X)
  rw [card_univ] at hu
  have hf := card_sdiff_add_card_inter M.roots X
  rw [selection, card_disjSum]
  omega

end Matching

variable [Fintype Row] [Fintype Z]

/-- Terminal requirements from all rows whose outer vertices are omitted. -/
def need (rows : Row → Finset (W ⊕ Z)) (X : Finset W) : Finset Z :=
  univ.filter fun z => ∃ e, (rows e).toLeft ⊆ X ∧ z ∈ (rows e).toRight

omit [Fintype W] in
theorem mem_need (X : Finset W) (z : Z) :
    z ∈ need rows X ↔ ∃ e, (rows e).toLeft ⊆ X ∧ z ∈ (rows e).toRight := by
  simp [need]

theorem need_subset {X X' : Finset W} {Y : Finset Z} (hrows : Horn rows)
    (h : Hits rows (selection X Y)) (hsub : X' ⊆ X) :
    need rows X' ⊆ Y := by
  intro z hz
  obtain ⟨e, he, hz⟩ := (mem_need X' z).mp hz
  obtain ⟨a, ha, hy⟩ := (hits_selection X Y).mp h e (he.trans hsub)
  exact (hrows e a ha z hz) ▸ hy

namespace Matching

variable [Fintype I] (M : Matching rows I)

/-- An unpaid requirement forces omission of its owner, when one exists. -/
def step (B : Finset Z) (X : Finset W) : Finset W :=
  X ∪ (univ.filter fun i => M.term i ∈ need rows X ∧ M.term i ∉ B).image M.outer

/-- Start from the roots that cannot be selected. -/
def omissions (A : Finset W) (B : Finset Z) : ℕ → Finset W
  | 0 => M.roots \ A
  | n + 1 => M.step B (omissions A B n)

/-- The omissions after as many rounds as there are outer vertices. -/
def closure (A : Finset W) (B : Finset Z) : Finset W :=
  M.omissions A B (Fintype.card W)

theorem stable (A : Finset W) (B : Finset Z) :
    M.step B (M.closure A B) = M.closure A B := by
  have aux (n : ℕ) : M.step B (M.omissions A B n) = M.omissions A B n ∨
      n ≤ (M.omissions A B n).card := by
    induction n with
    | zero => omega
    | succ n ih =>
      by_cases he : M.step B (M.omissions A B n) = M.omissions A B n
      · left
        rw [omissions, he, he]
      · have lt := card_lt_card (ssubset_of_subset_of_ne
          (show M.omissions A B n ⊆ M.step B (M.omissions A B n) from
            subset_union_left) (Ne.symm he))
        rw [omissions]
        exact .inr (Nat.succ_le_of_lt ((ih.resolve_left he).trans_lt lt))
  unfold closure
  have h := aux (Fintype.card W)
  by_contra hn
  have lt := card_lt_card (ssubset_of_subset_of_ne
    (show M.omissions A B (Fintype.card W) ⊆ M.step B (M.omissions A B (Fintype.card W))
      from subset_union_left) (Ne.symm hn))
  exact (Nat.not_lt_of_ge (card_le_univ _)) ((h.resolve_left hn).trans_lt lt)

/-- No triggered row lacks a terminal, and no required terminal is both
unpaid and ownerless. Both tests are made after propagation. -/
def Accept (A : Finset W) (B : Finset Z) : Prop :=
  (∀ e, (rows e).toLeft ⊆ M.closure A B → (rows e).toRight.Nonempty) ∧
    need rows (M.closure A B) ⊆ B ∪ univ.image M.term

instance (A : Finset W) (B : Finset Z) : Decidable (M.Accept A B) := by
  unfold Accept
  infer_instance

/-- Every omission inferred by the iteration is forced by the allowances. -/
theorem closure_subset (hrows : Horn rows) {A X : Finset W} {B Y : Finset Z}
    (h : Hits rows (selection X Y)) (hA : M.roots \ X ⊆ A)
    (hB : Y \ M.free X ⊆ B) : M.closure A B ⊆ X := by
  suffices ∀ n, M.omissions A B n ⊆ X from this _
  intro n
  induction n with
  | zero =>
    rw [omissions]
    intro w hw
    obtain ⟨hr, ha⟩ := mem_sdiff.mp hw
    by_contra hx
    exact ha (hA (mem_sdiff.mpr ⟨hr, hx⟩))
  | succ n ih =>
    rw [omissions, step]
    refine union_subset ih ?_
    intro w hw
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hw
    obtain ⟨hz, hb⟩ := (mem_filter.mp hi).2
    have hfree : M.term i ∈ M.free X := by
      by_contra hn
      exact hb (hB (mem_sdiff.mpr ⟨need_subset hrows h ih hz, hn⟩))
    obtain ⟨j, hj, he⟩ := (M.mem_free _ _).mp hfree
    exact M.term.injective he ▸ hj

theorem accept_of_hits (hrows : Horn rows) {A X : Finset W} {B Y : Finset Z}
    (h : Hits rows (selection X Y)) (hA : M.roots \ X ⊆ A)
    (hB : Y \ M.free X ⊆ B) : M.Accept A B := by
  have hx := M.closure_subset hrows h hA hB
  constructor
  · intro e he
    obtain ⟨z, hz, _⟩ := (hits_selection X Y).mp h e (he.trans hx)
    exact ⟨z, hz⟩
  · intro z hz
    by_cases hf : z ∈ M.free X
    · obtain ⟨i, _, rfl⟩ := (M.mem_free _ _).mp hf
      exact mem_union_right _ (mem_image_of_mem _ (mem_univ i))
    · exact mem_union_left _ (hB (mem_sdiff.mpr ⟨need_subset hrows h hx hz, hf⟩))

/-- Construct the cover by selecting exactly the required terminals. -/
theorem hits_of_accept {A : Finset W} {B : Finset Z} (h : M.Accept A B) :
    Hits rows (selection (M.closure A B) (need rows (M.closure A B))) ∧
    M.roots \ M.closure A B ⊆ A ∧
    need rows (M.closure A B) \ M.free (M.closure A B) ⊆ B := by
  refine ⟨(hits_selection _ _).mpr ?_, ?_, ?_⟩
  · intro e he
    obtain ⟨z, hz⟩ := h.1 e he
    exact ⟨z, hz, (mem_need _ _).mpr ⟨e, he, hz⟩⟩
  · have init (n : ℕ) : M.roots \ A ⊆ M.omissions A B n := by
      induction n with
      | zero => exact Subset.rfl
      | succ n ih => exact ih.trans subset_union_left
    intro w hw
    obtain ⟨hr, hx⟩ := mem_sdiff.mp hw
    by_contra ha
    exact hx (init _ (mem_sdiff.mpr ⟨hr, ha⟩))
  · intro z hz
    obtain ⟨hn, hf⟩ := mem_sdiff.mp hz
    by_contra hb
    obtain ⟨i, _, rfl⟩ := mem_image.mp ((mem_union.mp (h.2 hn)).resolve_left hb)
    apply hf
    refine (M.mem_free _ _).mpr ⟨i, ?_, rfl⟩
    have hi : M.outer i ∈ M.step B (M.closure A B) := by
      exact mem_union_right _ (mem_image_of_mem _
        (mem_filter.mpr ⟨mem_univ i, hn, hb⟩))
    rwa [M.stable] at hi

/-- A saving of at least `g` is possible precisely when the root and
terminal allowances can be chosen within the remaining deficiency budget.
The use of addition avoids truncated subtraction when `g` exceeds the
number of unmatched outer vertices. -/
theorem saving_iff (hrows : Horn rows) (g : ℕ) :
    (∃ C, Hits rows C ∧ C.card + g ≤ Fintype.card W) ↔
    ∃ A B, A ⊆ M.roots ∧ A.card + B.card + g ≤ M.roots.card ∧ M.Accept A B := by
  constructor
  · rintro ⟨C, h, hc⟩
    let X := univ \ C.toLeft
    have he : selection X C.toRight = C := by
      have hX : univ \ X = C.toLeft := by ext w; simp [X]
      rw [selection, hX, toLeft_disjSum_toRight]
    have hsel : Hits rows (selection X C.toRight) := he.symm ▸ h
    refine ⟨M.roots \ X, C.toRight \ M.free X, sdiff_subset, ?_,
      M.accept_of_hits hrows hsel Subset.rfl Subset.rfl⟩
    have hi := M.cost_identity hsel
    rw [he] at hi
    omega
  · rintro ⟨A, B, _, hc, h⟩
    obtain ⟨hsel, ha, hb⟩ := M.hits_of_accept h
    refine ⟨_, hsel, ?_⟩
    have hi := M.cost_identity hsel
    have ha' := card_le_card ha
    have hb' := card_le_card hb
    omega

end Matching
end ModularSchur.TauHornFormal
