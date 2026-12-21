/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ModularSchur.TauHornFormal

/-!
# From monotone circuits to unrestricted three-axis Horn incidences

An adaptation of the private copies and shared inputs of
`docs/proofs/horn-circuit-2026-12-14.md`, §§3–5. We allow unrestricted
fan-out. Each gate has a vertex on each outer side in each private copy.
This lets both arguments of a conjunction be used even when they coincide.
The shared input vertices are the only place a payment can affect several
copies. The theorem concerns finite feasibility and positive savings.
It does not assert the path or occurrence restrictions of the paper.
-/

namespace ModularSchur.TauHornReduction

open Finset TauProjectedHitting TauHornFormal

inductive Op (J G : Type) where
  | input (j : J)
  | lit (value : Bool)
  | both (a b : G)
  | either (a b : G)

def Op.args {J G : Type} : Op J G → List G
  | .both a b | .either a b => [a, b]
  | _ => []

/-- Input labels J can be reused. Each operand precedes its gate in rank. -/
structure Circuit (J G : Type) where
  gate : G → Op J G
  output : G
  rank : G → ℕ
  earlier : ∀ g a, a ∈ (gate g).args → rank a < rank g

namespace Circuit

variable {J G : Type} (c : Circuit J G)

/-- The original circuit on the purchased input set. -/
def eval (S : Finset J) (g : G) : Prop :=
  match _he : c.gate g with
  | .input j => j ∈ S
  | .lit v => v = true
  | .both a b => eval S a ∧ eval S b
  | .either a b => eval S a ∨ eval S b
termination_by c.rank g
decreasing_by all_goals apply c.earlier; simp [_he, Op.args]

theorem eval_eq (S : Finset J) (g : G) : c.eval S g =
    match c.gate g with
    | .input j => j ∈ S
    | .lit v => v = true
    | .both a b => c.eval S a ∧ c.eval S b
    | .either a b => c.eval S a ∨ c.eval S b := by
  rw [eval]
  split <;> simp_all

variable (R : Type)

/-- Each index owns a matched support pair. -/
abbrev Index (J G R : Type) := J ⊕ R × Bool × G
abbrev Outer (J G R : Type) := R ⊕ Index J G R
abbrev Terminal (J G R : Type) := Index J G R ⊕ R

/-- Matched edges, root activations, gate rules, and final checks. -/
abbrev Row (J G R : Type) :=
  Index J G R ⊕ (R × J) ⊕ (R × Bool × G × Bool) ⊕ R

/-- Number of indexed rows before removing duplicates. -/
theorem row_count (J G R : Type) [Fintype J] [Fintype G] [Fintype R] :
    Fintype.card (Row J G R) =
      Fintype.card J + Fintype.card R * (6 * Fintype.card G + Fintype.card J + 1) := by
  simp [Row, Index]
  ring

variable {R}

def wire (i : R) (s : Bool) (g : G) : Outer J G R := .inr (.inr (i, s, g))

/-- Two equal antecedents encode a support pair. Two distinct antecedents
encode a full triple. Gate rules propagate *failure* of the original gate. -/
def rule : Row J G R → Outer J G R × Outer J G R × Terminal J G R
  | .inl m => (.inr m, .inr m, .inl m)
  | .inr (.inl (i, j)) => (.inl i, .inl i, .inl (.inl j))
  | .inr (.inr (.inl (i, s, g, choice))) =>
    let z : Terminal J G R := .inl (.inr (i, s, g))
    match c.gate g with
    | .input j => (.inr (.inl j), .inr (.inl j), z)
    | .lit false => (.inl i, .inl i, z)
    | .lit true => (wire i s g, wire i s g, z)
    | .both a b =>
      let w := wire i false (if choice then b else a)
      (w, w, z)
    | .either a b => (wire i false a, wire i true b, z)
  | .inr (.inr (.inr i)) => (.inl i, wire i true c.output, .inr i)

/-- Roots and shared inputs belong to the first outer part. -/
def side : Outer J G R → Bool
  | .inr (.inr (_, s, _)) => s
  | _ => false

theorem axes (e : Row J G R) :
    (c.rule e).1 = (c.rule e).2.1 ∨ side (c.rule e).1 ≠ side (c.rule e).2.1 := by
  rcases e with m | ⟨i,j⟩ | ⟨i,s,g,b⟩ | i
  · exact .inl rfl
  · exact .inl rfl
  · simp only [rule]
    cases c.gate g with
    | lit v => cases v <;> exact .inl rfl
    | _ => simp [side, wire]
  · exact .inr (by simp [rule, side, wire])

theorem final_distinct (e : Row J G R) (i : R) (h : (c.rule e).2.2 = .inr i) :
    (c.rule e).1 ≠ (c.rule e).2.1 := by
  rcases e with m | ⟨j,x⟩ | ⟨j,s,g,b⟩ | j
  · cases h
  · cases h
  · simp only [rule] at h
    split at h <;> cases h
  · simp [rule, wire]

variable [DecidableEq J] [DecidableEq G] [DecidableEq R]

def rows (e : Row J G R) : Finset (Outer J G R ⊕ Terminal J G R) :=
  let p := c.rule e
  ({p.1, p.2.1} : Finset _).disjSum {p.2.2}

variable (R) in
theorem horn : Horn (c.rows (R := R)) := by
  intro e a ha b hb
  simp [rows] at ha hb
  exact ha.trans hb.symm

variable (R) in
def matching : Matching (c.rows (R := R)) (Index J G R) where
  outer := ⟨Sum.inr, Sum.inr_injective⟩
  term := ⟨Sum.inl, Sum.inl_injective⟩
  edge := by
    intro m
    refine ⟨.inl m, ?_⟩
    ext (w | z) <;> simp [rows, rule]

variable [Fintype J] [Fintype G] [Fintype R]

theorem hits_rules (X : Finset (Outer J G R)) (Y : Finset (Terminal J G R)) :
    Hits c.rows (selection X Y) ↔
      ∀ e, (c.rule e).1 ∈ X → (c.rule e).2.1 ∈ X → (c.rule e).2.2 ∈ Y := by
  rw [hits_selection]
  simp [rows, insert_subset_iff, and_imp]

theorem root_count : (c.matching R).roots.card = Fintype.card R := by
  have h := (c.matching R).roots_card
  rw [show Fintype.card (Outer J G R) = _ from Fintype.card_sum] at h
  omega

/-- Every other support matching also avoids the final terminals. Hence
our matching, saturating all remaining terminals, is maximum. -/
theorem maximum {L : Type} [Fintype L] (M : Matching (c.rows (R := R)) L) :
    Fintype.card L ≤ Fintype.card (Index J G R) := by
  have hsub : univ.image M.term ⊆ univ.image (Sum.inl : Index J G R → Terminal J G R) := by
    intro z hz
    obtain ⟨l, _, rfl⟩ := mem_image.mp hz
    cases ht : M.term l with
    | inl m => exact mem_image_of_mem _ (mem_univ m)
    | inr i =>
      obtain ⟨e, he⟩ := M.edge l
      rw [ht] at he
      have hz : (c.rule e).2.2 = .inr i := by
        have hx : Sum.inr (c.rule e).2.2 ∈ c.rows e := by simp [rows]
        simpa [he] using hx
      have hw : ∀ w ∈ (c.rows e).toLeft, w = M.outer l := by simp [he]
      exact (c.final_distinct e i hz ((hw _ (by simp [rows])).trans
        (hw _ (by simp [rows])).symm)).elim
  simpa only [card_image_of_injective _ M.term.injective,
    card_image_of_injective _ Sum.inl_injective, card_univ] using card_le_card hsub

theorem root_mem (i : R) : Sum.inl i ∈ (c.matching R).roots := by
  simp [Matching.roots, matching]

theorem free_mem (X : Finset (Outer J G R)) (m : Index J G R) :
    Sum.inl m ∈ (c.matching R).free X ↔ Sum.inr m ∈ X := by
  rw [Matching.mem_free]
  simp [matching]

/-- Every payment affects either one input or one private copy. -/
def bucket : Terminal J G R → J ⊕ R
  | .inl (.inl j) => .inl j
  | .inl (.inr (i, _, _)) | .inr i => .inr i

omit [DecidableEq G] [Fintype J] [Fintype G] in
/-- A positive saving leaves at least one omitted root whose private
terminals are all outside the allowance. -/
theorem clean_copy (A : Finset (Outer J G R)) (B : Finset (Terminal J G R))
    (h : A.card + B.card < Fintype.card R) :
    ∃ i, Sum.inl i ∉ A ∧ Sum.inr i ∉ B.image bucket := by
  have ht : (A.toLeft ∪ (B.image bucket).toRight).card < Fintype.card R := by
    exact (card_union_le _ _).trans_lt
      ((Nat.add_le_add card_toLeft_le (card_toRight_le.trans card_image_le)).trans_lt h)
  rw [← card_univ] at ht
  obtain ⟨i, _, hi⟩ := exists_mem_notMem_of_card_lt_card ht
  exact ⟨i, by simpa using hi⟩

variable {X : Finset (Outer J G R)} {Y B : Finset (Terminal J G R)}

/-- In a clean copy, failure propagates from shared inputs up to every gate.
The purchased inputs are those whose terminals are allowed a payment. -/
theorem failure (h : Hits c.rows (selection X Y))
    (hb : Y \ (c.matching R).free X ⊆ B) (i : R) (hi : Sum.inl i ∈ X)
    (hc : Sum.inr i ∉ B.image bucket) (g : G) (s : Bool)
    (hf : ¬ c.eval (B.image bucket).toLeft g) : wire i s g ∈ X := by
  have move (m : Index J G R) (hp : Sum.inl m ∈ Y)
      (hn : bucket (Sum.inl m) ∉ B.image bucket) : Sum.inr m ∈ X := by
    apply (c.free_mem _ _).mp
    by_contra hnf
    exact hn (mem_image_of_mem _ (hb (mem_sdiff.mpr ⟨hp, hnf⟩)))
  apply move (.inr (i,s,g)) _ hc
  have gate := fun b => (c.hits_rules X Y).mp h (.inr (.inr (.inl (i,s,g,b))))
  simp only [rule] at gate
  rw [eval_eq] at hf
  cases he : c.gate g with
  | input j =>
    simp only [he, mem_toLeft] at hf gate
    have hj := (c.hits_rules X Y).mp h (.inr (.inl (i,j))) hi hi
    have hx := move (.inl j) hj hf
    exact gate false hx hx
  | lit v =>
    cases v
    · simp only [he] at gate
      exact gate false hi hi
    · simp [he] at hf
  | both a b =>
    simp only [he] at gate hf
    by_cases ha : c.eval (B.image bucket).toLeft a
    · have hy := failure h hb i hi hc b false (fun hx => hf ⟨ha, hx⟩)
      exact gate true hy hy
    · have hx := failure h hb i hi hc a false ha
      exact gate false hx hx
  | either a b =>
    simp only [he] at gate hf
    exact gate false (failure h hb i hi hc a false (fun hx => hf (.inl hx)))
      (failure h hb i hi hc b true (fun hx => hf (.inr hx)))
termination_by c.rank g
decreasing_by all_goals apply c.earlier; simp [he, Op.args]

/-- The final terminal is unmatched, so a clean copy cannot fail. -/
theorem satisfies_of_clean (h : Hits c.rows (selection X Y))
    (hb : Y \ (c.matching R).free X ⊆ B) (i : R) (hi : Sum.inl i ∈ X)
    (hc : Sum.inr i ∉ B.image bucket) :
    c.eval (B.image bucket).toLeft c.output := by
  by_contra hf
  have hw := c.failure h hb i hi hc c.output true hf
  have hy : Sum.inr i ∈ Y := (c.hits_rules X Y).mp h (.inr (.inr (.inr i))) hi hw
  have hn : Sum.inr i ∉ (c.matching R).free X := by
    rw [Matching.mem_free]
    simp [matching]
  exact hc (mem_image_of_mem bucket (hb (mem_sdiff.mpr ⟨hy, hn⟩)))

def omitted (S : Finset J) : Outer J G R → Prop
  | .inl _ => True
  | .inr (.inl j) => j ∉ S
  | .inr (.inr (_, _, g)) => ¬ c.eval S g

def selected (S : Finset J) : Terminal J G R → Prop
  | .inl (.inl _) => True
  | .inl (.inr (_, _, g)) => ¬ c.eval S g
  | .inr _ => False

omit [DecidableEq J] [DecidableEq G] [DecidableEq R] [Fintype J] [Fintype G] [Fintype R] in
theorem rule_valid {S : Finset J} (hs : c.eval S c.output) (e : Row J G R) :
    c.omitted S (c.rule e).1 → c.omitted S (c.rule e).2.1 →
      c.selected S (c.rule e).2.2 := by
  rcases e with (j | ⟨i,s,g⟩) | ⟨i,j⟩ | ⟨i,s,g,b⟩ | i
  · simp [rule, selected]
  · simp [rule, omitted, selected]
  · simp [rule, selected]
  · simp only [rule]
    cases he : c.gate g with
    | input j => simp [omitted, selected, c.eval_eq S g, he]
    | lit v => cases v <;> simp [omitted, selected, wire, c.eval_eq S g, he]
    | both a d =>
      cases b <;> simp [omitted, selected, wire, c.eval_eq S g, he] <;> tauto
    | either a d =>
      simp [omitted, selected, wire, c.eval_eq S g, he]
      exact And.intro
  · simp [rule, omitted, selected, wire, hs]

variable (R) in
/-- Omit all roots and pay once per purchased input. -/
theorem accept_of_satisfying {S : Finset J} (hs : c.eval S c.output) :
    (c.matching R).Accept ∅ (S.image fun j => Sum.inl (Sum.inl j)) := by
  classical
  let X : Finset (Outer J G R) := univ.filter (c.omitted S)
  let Y : Finset (Terminal J G R) := univ.filter (c.selected S)
  have hh : Hits c.rows (selection X Y) := by
    rw [hits_rules]
    simpa [X, Y] using (c.rule_valid (R := R) hs)
  apply (c.matching R).accept_of_hits (c.horn R) hh
  · rintro (i | m) hw
    · simp [X, omitted] at hw
    · simp [Matching.roots, matching] at hw
  · rintro ((j | ⟨i,s,g⟩) | i) hz
    · simp [c.free_mem, X, omitted] at hz
      exact mem_image_of_mem _ hz.2
    · simp [c.free_mem, X, Y, omitted, selected] at hz
    · simp [Y, selected] at hz

/-- Exact positive saving thresholds for an arbitrary finite set of copies.
A positive saving forces at least one copy without private payments. -/
theorem saving (g : ℕ) (hg : 0 < g) :
    (∃ C, Hits (c.rows (R := R)) C ∧ C.card + g ≤ Fintype.card (Outer J G R)) ↔
    ∃ S, c.eval S c.output ∧ S.card + g ≤ Fintype.card R := by
  rw [(c.matching R).saving_iff (c.horn R), c.root_count]
  constructor
  · rintro ⟨A, B, _, hab, h⟩
    obtain ⟨i, ha, hc⟩ := clean_copy A B (by omega)
    obtain ⟨hh, hx, hb⟩ := (c.matching R).hits_of_accept h
    have hi : Sum.inl i ∈ (c.matching R).closure A B := by
      by_contra hn
      exact ha (hx (mem_sdiff.mpr ⟨c.root_mem i, hn⟩))
    refine ⟨_, c.satisfies_of_clean hh hb i hi hc, ?_⟩
    have ht : (B.image bucket).toLeft.card ≤ B.card := card_toLeft_le.trans card_image_le
    omega
  · rintro ⟨S, hs, h⟩
    refine ⟨∅, _, empty_subset _, ?_, c.accept_of_satisfying R hs⟩
    rw [card_empty, zero_add]
    exact (Nat.add_le_add_right card_image_le g).trans h

/-- With k+1 copies, a strict improvement over the all-outer cover decides
whether the monotone circuit can be satisfied by at most k inputs. -/
theorem reduction (k : ℕ) :
    (∃ C, Hits (c.rows (R := Fin (k+1))) C ∧ C.card < Fintype.card (Outer J G (Fin (k+1)))) ↔
    ∃ S, c.eval S c.output ∧ S.card ≤ k := by
  simpa only [Fintype.card_fin, Nat.add_le_add_iff_right, Nat.lt_iff_add_one_le] using
    c.saving (R := Fin (k+1)) 1 (by decide)

end Circuit
end ModularSchur.TauHornReduction
