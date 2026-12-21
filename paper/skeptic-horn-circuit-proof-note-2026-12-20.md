# Math Skeptic Audit: the W[P] Horn proof note (standalone rewrite)

**Target**: [horn-circuit-proof-note-2026-12-20.md](horn-circuit-proof-note-2026-12-20.md) (551 lines; committed as `97ecb0fe7`)
**Target SHA-256 (verified before reading)**: `aec2306ba86f88ccd623eba8b4a49955a372dc8c752c70cefdec3eb3a0c6776f`
**Compared against**: docs/proofs/horn-circuit-2026-12-14.md (project-internal, not published here), SHA-256 `515a6a23ad6e6b730a24e34283ccde85c8707f76ccf313ca8a035ad61cc23cd0` (313 lines; verified)
**Other files pinned**: `scripts/check_horn_circuit_reduction.py` `0cd1ae34f7dea6d3f148fac200a9247b04c253dd0a6d98f93ec4a42df0b0e608` (equals the hash in the checker audit); `lean/ModularSchur/TauHornFormal.lean` `f2c00c0a…`, `TauHornReduction.lean` `226eec89…`, `TauProjectedHitting.lean` `0903fa1d…`, `TauHornAudit.lean` `1a0ccc70…` (all four equal the prefixes pinned in `docs/skeptic-horn-circuit-lean-2026-12-19.md`); `Basic.lean` `8e487a4b…`
**Date**: 2026-12-20
**Verdict**: **NEEDS WORK**
**Blocking findings**: 4 (F1 REJECT as worded; F2, F3, F4 CLARIFY). Non-blocking: 8 STRENGTHEN CANDIDATE findings (F5–F12).
**Claims audited**: 30 ledger entries: 25 confirmed at the stated label (10 of them carry a non-blocking STRENGTHEN CANDIDATE: C2, C7, C8, C11, C12, C14, C15, C20, C24, C29), 1 rejected as worded [C1], 3 to clarify [C25, C26, C28], and 1 placeholder that is not a claim [C30]; 0 downgraded, 0 upgraded. F2 attaches to the confirmed claims C4, C9 and C14 (their mathematics is confirmed; the wording of the condition is the finding). Rule applied: every finding that is not OK, other than a STRENGTHEN CANDIDATE, blocks CERTIFIED.

## Summary

**Mathematics.** I re-derived every lemma, the Proposition and both parts of the Theorem from the target's own text, without using the earlier audits, and then checked them by computation on inputs the earlier checker does not cover. I found **no mathematical defect** in §§1–6: Lemmas 1–5, the dual circuit, the forcing argument, the construction and restrictions 1–4, the upper and lower bound of the Proposition (including every edge of the explicit cover C_S, the case R = 1, constants, h = ∞, repeated arguments and spare nodes), Theorem (a) and Theorem (b) (including k > n) are correct as written. The supported label for Theorem (a) and for Theorem (b) is **PROVEN (pen-and-paper)**; both rest on the same premise, the definition of W[P] in §1.3 (see F2).

**What blocks CERTIFIED.** (F1) The abstract mis-describes the parameter d: "the number of outer vertices that no maximum matching of the support pairs covers" is not |W| − ν (counterexample in F1). §1.1 defines d correctly. (F2) The condition "conditional on the definition of W[P]" is attached to hardness only; membership rests on the same definition, and the status table treats the two differently. (F3) §7 says the script solves instances "by the bounded allowance closure of §2"; the script runs a related but different root/defect closure. (F4) §6 makes mathematical claims that have no label and no row in the §8 table, and uses an AND/OR of unbounded fan-in where §4 requires binary gates.

**Largest underclaim.** None that blocks. The note could state that Lemma 3 holds for every integer g (its hypothesis 1 ≤ g ≤ d is unused; F5), and that the Proposition is verified beyond the checker's scope by an independent construction (this report's Computation record), but the note's labels are not below its evidence.

**Citations.** Both quoted passages of [2] (p. 40:2 and p. 40:7) and the sentence of [4] (p. 55:4) are verbatim in the library corpora and on the stated pages. Flum–Grohe is not in the library and the note claims nothing about it beyond what [2] says (F10).

**The `{{NEEDS_UPDATE}}` marker** (line 534) is not counted as a finding. Suggested content for it is in "Required before CERTIFIED".

## Claim ledger

| ID | Location | Claim | Stated label | Supported label | Verdict |
|----|----------|-------|--------------|-----------------|---------|
| C1 | 9–10 | d is "the number of outer vertices that no maximum matching of the support pairs covers" | implicit PROVEN (definition) | false as worded (§1.1 line 36–37 is correct) | **REJECT as worded** (F1) |
| C2 | 10–16 | Summary of results and restrictions | implicit | PROVEN (pen-and-paper), (b) conditional on §1.3 | OK; F2, F7 |
| C3 | 24–40 | Definitions; W is a cover; Δ ≥ 0; d = \|W\| − ν | definition | n/a | OK |
| C4 | 43–64 | Theorem (a), (b), restrictions 1–4, "complete, also on the instances of (b)" | PROVEN, (b) conditional | PROVEN (pen-and-paper); conditional on §1.3 for both parts | OK; F2 |
| C5 | 61–64 | Instances of (b) are not restricted further; terminals in support pairs and triples, paths with equal counts, isolated terminals | implicit PROVEN | PROVEN (pen-and-paper), §4.2 | OK |
| C6 | 66–70 | Note [3] proves NP-completeness for the same abstract problem under other restrictions; not used below | pointer | pointer (file exists, title matches, its own audit is CERTIFIED; not re-audited here) | OK |
| C7 | 74–82 | Definitions of circuit, WCS, W[P], fpt-reduction | definition | n/a | OK; F6 |
| C8 | 84–88 | Quotations of [2] at p. 40:2 and p. 40:7; [1] not re-read | citation | verified | OK; F10 |
| C9 | 88–93 | The two weight conventions reduce to each other; WCS is W[P]-hard under the §1.3 definition | PROVEN, conditional | PROVEN (pen-and-paper), relative to the §1.3 definition | OK; F2 |
| C10 | 106–124 | Lemma 1 (cost identity); Δ ≤ d; gain of W is 0 | PROVEN | PROVEN (pen-and-paper) | OK |
| C11 | 126–165 | Lemma 2 (closure) (1) and (2) | PROVEN | PROVEN (pen-and-paper) | OK; F12 |
| C12 | 167–177 | Lemma 3 | PROVEN | PROVEN (pen-and-paper) | OK; F5 |
| C13 | 179–183 | Lemma 4 (monotonicity) | PROVEN | PROVEN (pen-and-paper) | OK |
| C14 | 185–210 | Theorem (a): circuit D and the reduction to WCS | PROVEN | PROVEN (pen-and-paper) | OK; F2, F8 |
| C15 | 218–247 | Lemma 5 (at-most-k monotone circuit, fan-in 2) | PROVEN | PROVEN (pen-and-paper) | OK; F6 |
| C16 | 249–260 | Dual circuit: B(b) = 1 − C(NOT b); B(b^S) = 0 when S is satisfying and 1 when it is not | PROVEN | PROVEN (pen-and-paper) | OK |
| C17 | 268–284 | Paths, matching M maximum, roots, d = R | PROVEN | PROVEN (pen-and-paper) | OK |
| C18 | 289–297 | Forcing | PROVEN | PROVEN (pen-and-paper) | OK |
| C19 | 299–310 | Occurrences: at most two nodes per use; each occurrence in one triple | PROVEN | PROVEN (pen-and-paper) | OK |
| C20 | 312–352 | Components, restrictions 1–4, size, d = R | PROVEN | PROVEN (pen-and-paper) | OK; F9 |
| C21 | 354–364 | Reader's guide | not a claim ("the proofs of §5 do not use it") | HEURISTIC | OK |
| C22 | 371–403 | Proposition, upper bound | PROVEN | PROVEN (pen-and-paper) | OK |
| C23 | 405–466 | Proposition, lower bound (cover C_S, every edge, gain) | PROVEN | PROVEN (pen-and-paper) | OK |
| C24 | 468–476 | Theorem (b): k > n, k ≤ n, R = 1 | PROVEN | PROVEN (pen-and-paper) | OK; F9 |
| C25 | 478–487 | §6: the construction reduces Hitting Set to HG with d = k + 1 | none stated | PROVEN (pen-and-paper) for the reduction; W[2]-completeness is quoted from [4] | **CLARIFY** (F4) |
| C26 | 491–501 | §7 finite controls | EMPIRICALLY VERIFIED | EMPIRICALLY VERIFIED; scope statement matches the printed scope; method description inexact | **CLARIFY** (F3); F11 |
| C27 | 503–522 | §7 Lean paragraph | PROVEN (Lean) | PROVEN (Lean), core axioms only | OK |
| C28 | 524–532 | §8 status table | table | rows (a)/(b) asymmetric; no row for §6 | **CLARIFY** (F2, F4) |
| C29 | 540–551 | References [1]–[4] | citation | verified (library + PDF) | OK; F10 |
| C30 | 534–538 | Verification-status paragraph with `{{NEEDS_UPDATE}}` | placeholder | not a finding | n/a |

## Findings

### F1: The abstract defines the parameter d incorrectly
- **Pass**: negative
- **Location**: `docs/proofs/horn-circuit-proof-note-2026-12-20.md:8-10`
- **Quote**: "parameterized by the support deficiency d (the number of outer vertices that no maximum matching of the support pairs covers)"
- **Stated label**: implicit PROVEN (a definition in the abstract, restating §1.1)
- **Evidence present**: §1.1 (lines 36–37) defines d = |W| − ν correctly. The working document has no such parenthetical.
- **Actual label**: the parenthetical is false. "Outer vertices that no maximum matching covers" counts the vertices missed by *every* maximum matching. d counts the vertices missed by *one* maximum matching (the same number for all of them). The two numbers differ.
- **Counterexample**: W = {w₁, w₂}, Z = {z}, support pairs {w₁, z} and {w₂, z}. Then ν = 1 and d = 1, but each of w₁, w₂ is covered by some maximum matching, so the number of outer vertices that no maximum matching covers is 0. I enumerated all maximum matchings by brute force on 3000 random instances (Computation record 1): in 392 of them the abstract's count differs from |W| − ν.
- **Verdict**: **REJECT** (as worded). The mathematics of the note is unaffected, because every proof uses d = |W| − ν and the roots of one fixed maximum matching M.
- **Path forward**: replace the parenthetical by, for example, "(the number of outer vertices that a maximum matching of the support pairs leaves uncovered; it is the same for every maximum matching)". The author decides the wording.

### F2: "Conditional on the definition of W[P]" is attached to hardness only
- **Pass**: negative
- **Location**: `:15-16`, `:57-59`, `:91-93`, table rows `:528-529`
- **Quote**: "The hardness in (b) is **conditional on the definition of W[P] by weighted circuit satisfiability** that §1.3 takes from the literature." and, for (a), the table label "PROVEN (pen-and-paper)" with no condition.
- **Stated label**: (a) PROVEN, unconditional; (b) PROVEN, conditional.
- **Evidence present**: §1.3 (lines 78–79) defines W[P] as the class of problems fpt-reducible to WCS. The proof of (a) is an fpt-reduction of HG to WCS (lines 207–210), which shows membership in the class so defined. The proof of (b) is an fpt-reduction of WCS to HG, which shows hardness for the class so defined. Both use the same definition, and both are exactly as good as the identification of this definition with the W[P] of the literature. Under the definition of §1.3 neither part is conditional on anything open.
- **Actual label**: PROVEN (pen-and-paper) for both parts, relative to the §1.3 definition of W[P]. If the author keeps the phrase "conditional on", it must be attached to both parts. The project's rule reserves "conditional on" for an open premise; the premise here is a definitional identification, and the note needs to say so.
- **Verdict**: **CLARIFY**
- **Path forward**: state the same premise for Theorem (a) in the abstract, §1.2 and the §8 table, or state once that "W[P]" in the note means the class of §1.3 and drop the asymmetry. Do not change the theorem.

### F3: §7 describes the checker's closure as "the bounded allowance closure of §2"
- **Pass**: negative
- **Location**: `:496-497`; script `scripts/check_horn_circuit_reduction.py:318-356`
- **Quote**: "solves each instance by the bounded allowance closure of §2"
- **Stated label**: EMPIRICALLY VERIFIED
- **Evidence present**: I ran the script (stdlib only). Its printed output is: `circuit/k cases checked: 18`, `bounded root/defect closure cases: 18`, `independent exhaustive outer-assignment controls: 6 [('identity', 0, 9, 9), ('identity', 1, 17, 17), ('repeat-and', 0, 15, 15), ('repeat-or', 0, 13, 13), ('and', 0, 18, 18), ('or', 0, 16, 16)]`, `all support-path restrictions, full-triple restrictions, and deficiencies R verified`, `all Δ values match max(0, R-h)`, `scope: input-fed monotone circuits only; constants and h=∞ are not tested`.
- **Actual label**: EMPIRICALLY VERIFIED, scope exactly as printed, which the note states correctly (18 instances, six circuits, k = 0, 1, 2, six exhaustive controls, no constants, no h = ∞). The method description is inexact. The script enumerates sets of *omitted roots* and sets of *paid terminals* (`closure_optimum`, lines 348–356) and calls `closure_feasible` (lines 318–346), which pins the owner of every paid terminal to "selected" (`fixed_false`, line 321) and applies the forcing rules of §2. In Lemma 2 an allowance terminal z ∈ A does not pin o(z). The script's search is therefore an exact-payment variant of the §2 test, not the §2 test with allowances.
- **Verdict**: **CLARIFY**
- **Path forward**: say "by a root/defect closure in the style of §2 (exact sets of omitted roots and paid terminals)" or a wording that names the exact-payment search. The EMPIRICALLY VERIFIED label and the scope sentence need no change.

### F4: §6 has no label, no table row, and uses unbounded fan-in where §4 needs binary gates
- **Pass**: negative
- **Location**: `:478-487`; table `:526-532`
- **Quote**: "Let C be the monotone circuit that is the AND over ℓ of the OR over j ∈ E_ℓ of the input j; an empty OR is the constant 0." … "So the construction also reduces that problem to HG with parameter d = k + 1."
- **Stated label**: none
- **Evidence present**: The argument is correct given the Proposition (checked: h(C) = least hitting set size, or ∞ if some E_ℓ is empty; Δ = max(0, k + 1 − h(C)), so h(C) ≤ k gives Δ ≥ 1 and Δ ≥ 1 gives h(C) ≤ k; the empty AND, for m = 0, is the constant 1 with h = 0). §4 requires "a monotone circuit with binary gates" (line 264), and §6 does not say that the long AND and OR are split into binary gates (a one-argument OR or AND has no gate at all, and an empty one is a constant). The W[2]-completeness of Hitting Set is taken from [4, p. 55:4] (verified in F10). **Why §6 is singled out**: the lemmas, the Proposition, Lemma 5 and the §1.3 convention conversions are not labelled one by one, but each appears in the Basis column of row (a) or (b) of the §8 table and is an input to (a) or (b). §6 is an input to neither and appears in no row, so no label of the note covers it.
- **Actual label**: PROVEN (pen-and-paper) for the reduction; the W[2]-completeness is a cited fact. The §8 table has no row for §6, so the status table does not cover all claims of the note.
- **Verdict**: **CLARIFY**
- **Path forward**: add a table row ("Hitting Set reduces to HG with d = k + 1": PROVEN (pen-and-paper); W[2]-completeness of Hitting Set cited from [4]) and one sentence "the long AND and OR are split into binary gates, as in Lemma 5".

### F5: Lemma 3 does not use its hypothesis 1 ≤ g ≤ d
- **Pass**: positive
- **Location**: `:167-177`
- **Quote**: "**Lemma 3.** Let 1 ≤ g ≤ d."
- **Evidence present**: Neither bullet's proof uses the range of g. I checked both implications of Lemma 3 (Δ ≥ g implies some non-rejected A with |A| ≤ d − g, and such an A implies Δ ≥ g) for every integer g from −2 to d + 2 on 3000 random instances, including 15,000 (instance, g) pairs outside [1, d] (Computation record 1). Theorem (a) disposes of g ≤ 0 and g > d separately before invoking the Lemma, so the note is consistent as written.
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: Lemma 3 can be stated for every integer g. Confirm by re-reading the two bullets (they use only Lemma 1, Lemma 2 and the definition of A). The author decides whether to widen the statement.

### F6: Lemma 5 leaves three points implicit
- **Pass**: negative
- **Location**: `:74-77`, `:225-229`, `:231-234`
- **Quote**: "Keep a positive copy and a negative copy of every gate of F …" and "has O(mk) gates for j ≤ k"
- **Evidence present**: (i) The treatment of NOT gates, constants and gates of fan-in 0 or 1 in the negative-copy construction is not stated (positive copy of NOT g = negative copy of g; negative copy of a constant is the opposite constant; the output is the positive copy of F's output node). The definition of a circuit (line 74) does not designate an output node, though Lemma 5, D and WCS all use one. (ii) The count O(mk) holds only if the recursion T(j; u₁…u_i) is built as a DAG with one gate per pair (i′, j′); read as a tree, the recursion is exponential. The note's circuits are DAGs (line 74), so the reading is available but not stated. (iii) "correct by cases on u_i" is a compressed proof of a two-case induction (correct: u_i = 0 gives T(j; u₁…u_{i−1}); u_i = 1 gives T(j; …) OR T(j−1; …)).
- **Check**: I implemented Lemma 5 with exactly these conventions and tested both implications of the Lemma, and the stronger statements "C true at weight ≤ k implies weight exactly k and F true" and "F true at weight k implies C true there", on 5186 pairs (F, k) from 1500 random circuits with NOT gates, constants and gates of fan-in 1–3, all k from 0 to n, n ≤ 4 (3276 satisfiable). All held.
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking). The claims are true and the proof is complete for a reader who supplies these conventions; none of the points changes a statement.
- **Path forward**: add the output node to the circuit definition and one sentence each for (i) and (ii).

### F7: The abstract says the reduction is "from weighted monotone circuit satisfiability"
- **Pass**: negative
- **Location**: `:11-12`
- **Quote**: "Hardness is proved by a reduction from weighted monotone circuit satisfiability."
- **Evidence present**: The reduction of the note starts from WCS (general circuits, weight exactly k), passes through the monotone at-most-k problem by Lemma 5, and then builds I(C, k) (lines 468–476). The W[P]-hardness of the monotone problem is proved in the note, not quoted.
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking). The sentence is not false, but a reader can take the monotone problem's W[P]-hardness as an input from the literature.
- **Path forward**: "… by a reduction from weighted circuit satisfiability, through a monotone at-most-k problem (Lemma 5)".

### F8: The step "after |W| rounds the bits are those of X(A)" is compressed
- **Pass**: negative
- **Location**: `:192-201`
- **Quote**: "After |W| rounds the bits X_w are those of X(A), because each round before stabilization adds an outer vertex."
- **Evidence present**: The stated reason shows that |W| rounds suffice to reach a stable set. That the stable set equals X(A) needs two further facts: every vertex added by a round lies in X(A) (by induction on rounds, since the round applies the closure condition to a subset of X(A)), and the stable set is closed and contains the roots outside A, so it contains X(A) (X(A) is the smallest such set). Both are one line each. Also D uses ORs and ANDs of unbounded fan-in ("OR over support pairs"), while the definition of WCS (line 74) does not fix a fan-in convention; splitting into binary gates is polynomial and is what Lemma 5 does.
- **Check**: I simulated D (|W| parallel rounds, then the rejection flag) for every allowance set A on 3000 random abstract instances (including outer pairs, unmatched terminals, repeated edges): the bits equal X(A), the output is "not rejected" in every case, and both implications of Theorem (a) held for every 1 ≤ g ≤ d (Δ ≥ g implies a non-rejected A of size exactly d − g, hence a satisfying assignment of D of weight d − g; and conversely) (Computation record 1).
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: add the two facts and say that long gates are split into binary gates.

### F9: Cross-reference to the restrictions
- **Pass**: negative
- **Location**: `:475`
- **Quote**: "The instances satisfy restrictions 1 to 4 of §4.2."
- **Evidence present**: The restrictions are listed in §1.2 (lines 50–55) and checked in §4.2 under "Size and restrictions" (lines 343–352). The sentence is true if read as "verified in §4.2".
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: "restrictions 1 to 4 of §1.2, verified in §4.2". The same remark covers the k > n instance of the same proof (one support pair; it satisfies all four).

### F10: Citations [1]–[4] checked against the library and the PDFs
- **Pass**: negative (library-first rule observed: a listing of the project's document library, then `docs search`/`docs show` before anything else)
- **Location**: `:84-88`, `:486`, `:540-551`
- **Evidence present**:
  - [2] (corpus `hmpr21-parameterised-counting-in-logspace`, chunk `A6YATW`; text and page markers confirmed in the source PDF `scratch/tau14/hmpr21-parameterised-counting-in-logspace.pdf` via `pdftotext`, on pages 40:2 and 40:7). p. 40:2: "The machine-based characterisation of W[P] (the class of problems that are fpt-reducible to a weighted circuit satisfiability question)". The target's quotation "the class of problems that are fpt-reducible to a weighted circuit satisfiability question" is verbatim and on p. 40:2. p. 40:7 (chunk `XAW1PZ`): "Two central classes in parameterised complexity theory are W[1] and W[P] which were originally defined via special types of circuit satisfiability [33]." The target's paraphrase is accurate, and [33] in that paper is Flum and Grohe, *Parameterized Complexity Theory*, Springer, 2006. The 40:2 referral "(see the book by Flum and Grohe [33] for more details)" is attached to "machine-based and logical characterisations of parameterised complexity classes", the sentence before the W[P] parenthetical; the target's "and refer for details to the book of Flum and Grohe [1]" reads as a referral about W[P] specifically (see the separate verdict below). Neither passage states a weight convention: confirmed.
  - [1] Flum–Grohe is not in the library (`docs lookup`, `docs list`). The note says "I did not re-read [1]" and "Cited as referred to in [2]; not re-read". No sentence claims more. Publisher, year and title agree with the entry [33] of [2].
  - [4] (corpus `ikkps23-fair-hitting-set-mfcs2023`, chunk `PG6SDB`; PDF page 55:4): "Hitting Set is known to be W[2]-complete parameterized by the solution size in general." Supports the target's sentence. It is a statement in a survey paragraph of a related paper, not the original proof.
  - [3] exists at `docs/proofs/horn-np-complete-2026-12-18.md`; the title matches; its header says audited, and `docs/skeptic-horn-np-complete-2026-12-18.md` has verdict CERTIFIED. I read only the headers and did not re-audit [3].
  - Not checked: no DOI is given in the entries; the URLs equal the library's recorded URLs; I did not fetch them.
- **Verdicts, one per item**:
  - Quotations from [2] and their pages (p. 40:2, p. 40:7): **OK**.
  - [4] quotation and page (p. 55:4): **OK**.
  - [1] not re-read; no sentence of the note claims anything about its content beyond what [2] says: **OK**.
  - The sentence "and refer for details to the book of Flum and Grohe [1]" (lines 85–87): **STRENGTHEN CANDIDATE**, non-blocking. In [2] the referral on p. 40:2 is attached to "machine-based and logical characterisations of parameterised complexity classes" (the sentence before the W[P] parenthetical), not to the definition of W[P] alone. The sentence is still supported, because p. 40:7 cites the same book [33] for the original definition of W[P], which the note also reports. It does not block CERTIFIED. Suggested wording: "and refer to the book of Flum and Grohe [1] for characterisations of the classes of the W-hierarchy".
  - Entry [2] lists "pp. 40:2 and 40:7" (the cited pages) where the article's page range is 40:1–40:17: **STRENGTHEN CANDIDATE**, non-blocking.
  - For the W[2]-completeness of Hitting Set a primary source (Downey–Fellows, or Flum–Grohe) is preferable to [4], which only states it: **STRENGTHEN CANDIDATE**, non-blocking.

### F11: Finite-controls paragraph: scope, the 500,224 figure, the Lean docstrings
- **Pass**: positive and negative
- **Location**: `:489-501`, `:503-522`
- **Evidence present**: The note's scope (18 instances, six input-fed circuits, k = 0, 1, 2, six exhaustive controls, no constants, no h = ∞) equals the script's printed scope (F3 quotes it). The figure "500,224 in total" is not printed; it is the sum of 2^m over the printed outer-vertex counts m = 9, 17, 15, 13, 18, 16 (512 + 131,072 + 32,768 + 8,192 + 262,144 + 65,536 = 500,224) and equals the figure in `docs/skeptic-horn-circuit-checker-2026-12-14.md` F3. The paragraph does not repeat the checker audit's claims about the separate 192-instance probe, and it correctly says the script "does not test h(C) = ∞"; my own sweep (Computation record 2) does cover constants and h = ∞, but is not part of the note. The working document's run command was dropped.
- **Verdict**: **OK** for the scope sentence; **STRENGTHEN CANDIDATE** (non-blocking): say that 500,224 is computed from the printed counts, and restore the run command `uv run python scripts/check_horn_circuit_reduction.py` (reproducibility). Observation, not a finding on the target: the docstrings of `TauHornFormal.lean`, `TauHornReduction.lean` and `TauHornAudit.lean` cite `docs/proofs/horn-circuit-2026-12-14.md`, not the proof note.

### F12: "The same argument gives z ∈ C"
- **Pass**: negative
- **Location**: `:153-156`
- **Quote**: "If a terminal z ∉ A that is required by X(A) were not matched, the same argument gives z ∈ C, and z would be paid, contradicting that C respects A."
- **Evidence present**: "The same argument" is the step "some edge containing z has all its outer vertices omitted, so z ∈ C" (lines 150–152). It applies here because C ∩ X(A) = ∅ was just proved, so the vertices of X(A) that make z required are omitted. The case differs from the induction step in that z is unmatched (so it is paid as soon as it is in C), and the sentence says that. Verified by brute force (Lemma 2(1) for every cover and every A on 3000 instances).
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking): replace "the same argument" by the one-line argument.

F13–F19 record confirmations. Each has the fields Pass, Location, Stated label, Quote, Evidence present, Actual label and Verdict.

### F13: Lemmas 1–4 and Theorem (a) re-derived and tested
- **Pass**: negative and positive
- **Location**: `:97-210`
- **Quote**: "For every cover C, the gain of C is d − |C ∩ roots| − (number of paid terminals)." (line 106–107); "This is a fixed-parameter reduction, so HG is in W[P]." (line 209–210)
- **Stated label**: PROVEN (pen-and-paper), §8 row (a)
- **Evidence present**: Hand derivation of each proof (all steps hold; the only edge case that needs attention, an unmatched terminal required by X(A), is handled by the second rejection clause). Brute force (Computation record 1): 3000 random instances with |P|, |Q|, |Z| ≤ 3 and up to 9 edges of the three kinds (outer pairs included), 96,657 covers; every cover satisfies Lemma 1; for every allowance set A: Lemma 2(1) for every cover respecting A, Lemma 2(2) (C* is a cover and respects A), Lemma 4 for every pair A ⊆ A′, Lemma 3 for g from −2 to d + 2, and both implications of Theorem (a) for 1 ≤ g ≤ d (Δ ≥ g implies a non-rejected A of size exactly d − g; a non-rejected A of that size implies Δ ≥ g). Distribution of (d, Δ): d from 0 to 6, Δ from 0 to d, with Δ < d in many cases.
- **Verdict**: **OK**. PROVEN (pen-and-paper).

### F14: Lemma 5 and the dual circuit
- **Pass**: negative and positive
- **Location**: `:218-260`
- **Quote**: "If h(C) ≤ k, then F is true on some assignment of weight exactly k." (line 223); "B(b^S) = 0 if S is satisfying, and B(b^S) = 1 if S is not satisfying." (line 257)
- **Stated label**: PROVEN (pen-and-paper), §8 row (b), Basis "Lemma 5"
- **Evidence present**: Hand derivation (correctness of T; the replacement of ¬x_i by the threshold on the other inputs at weight exactly k; the conjunction with T(k; x₁…x_n); the cases k = 0 and k = n). Computation: F6 (5186 pairs). Dual identity B(b) = 1 − C(NOT b) checked at every gate and every input vector for 2000 random monotone circuits with constants (n ≤ 4, up to 6 gates), and hence B(b^S) = 0 when S is satisfying and B(b^S) = 1 when it is not.
- **Verdict**: **OK**. PROVEN (pen-and-paper); presentation points in F6.

### F15: The construction, forcing, d = R and restrictions 1–4
- **Pass**: negative and positive
- **Location**: `:262-352`
- **Quote**: "The matching M described in §4.1 is maximum and the support deficiency is d = R." (lines 351–352)
- **Stated label**: PROVEN (pen-and-paper), §8 row (b), Basis "§4"
- **Evidence present**: Hand derivation of each claim in §4.1 and §4.2. Independent construction I wrote from the prose of §4 (not from the checker): rooted paths ρ_i with no initial nodes, input paths with R initial nodes, AND paths with one initial node, OR paths with two, constant-0 paths φ^i, final terminals; each use gets a fresh tail node, with a spare node inserted when the alternating type is wrong; the choice of which reading of a triple takes type P is random. On 2120 instances (Computation record 2) the following hold: every component with more than one vertex is a path, the outer types alternate along every path, triples are pairwise disjoint, no pair of vertices lies in two edges, no support pair lies inside a triple, degree ≤ 3 (and 3 is attained), and the support deficiency computed by an independent augmenting-path matching equals R.
- **Verdict**: **OK**. PROVEN (pen-and-paper).

### F16: The Proposition, both bounds
- **Pass**: negative and positive
- **Location**: `:366-466`
- **Quote**: "The instance I(C, k) has Δ = max(0, R − h(C)), where Δ = 0 when h(C) = ∞." (lines 368–369)
- **Stated label**: PROVEN (pen-and-paper), §8 row (b), Basis "the Proposition of §5"
- **Evidence present**: Hand derivation of the upper bound (pigeonhole over copies; set S; the claim by induction over B for inputs, constants 0 and 1, AND and OR; the final terminal) and the lower bound (every support pair path by path; the triples τ_{j,i}, gate triples, final triples; the payments). The OR-gate monotonicity val(s₁) ≤ val(s) that makes the omission pattern non-decreasing holds because B's OR gate has val(s) = val(s₁) ∨ val(s₂). Computation: on the same 2120 instances Δ = |W| − (minimum cover) was computed by an exact MaxSAT solver (RC2: one hard clause per edge, one unit soft clause per vertex; the encoding was validated against brute force on 40 small hypergraphs) and equals max(0, R − h(C)) in every case. The instances include constant gates (372 instances of sweep 1, plus the targeted cases of sweep 2), repeated arguments (a gate reading one signal twice), outputs that are inputs or constants, n = 0, h = ∞ (112 instances), R = 1 to 4, and up to 472 vertices (sweep 2). For every satisfying set S of every instance (5824 sets in total, not only minimum ones) the cover C_S built from the recipe in lines 410–425 is a cover with gain exactly R − |S|.
- **Verdict**: **OK**. PROVEN (pen-and-paper).

### F17: Theorem (b), including k > n and R = 1
- **Pass**: negative and positive
- **Location**: `:468-476`
- **Quote**: "So WCS reduces to HG by a fixed-parameter reduction, which proves hardness; together with (a) this proves completeness." (lines 475–476)
- **Stated label**: PROVEN (pen-and-paper), conditional on the definition of W[P] (§8 row (b))
- **Evidence present**: k > n: the fixed instance (one support pair {w, z}) has d = 0, Δ = 0 and satisfies restrictions 1–4. k ≤ n: by the Proposition (Δ = max(0, R − h), and h = ∞ gives Δ = 0), h(C) ≤ k implies Δ ≥ 1 and Δ ≥ 1 implies h(C) ≤ k; Lemma 5 gives the translation to weight exactly k. R = 1 (k = 0) is covered by the sweeps above (k = 0 in every instance). d = k + 1 depends only on k.
- **Verdict**: **OK**. PROVEN (pen-and-paper), relative to §1.3 (F2).

### F18: Lean paragraph
- **Pass**: negative and positive
- **Location**: `:503-522`; table row `:531`
- **Quote**: "The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`; this is measured by TauHornAudit.lean." (lines 513–515)
- **Stated label**: PROVEN (Lean), core axioms only
- **Evidence present**: see "Lean sorry graph": statements read, no `sorry` or custom axiom by grep, axioms by the earlier run on byte-identical sources; I did not run Lean.
- **Actual label**: PROVEN (Lean), core axioms only (the axiom measurement is the 2026-12-19 run's, not mine)
- **Verdict**: **OK**

### F19: Fidelity to the working document
- **Pass**: positive and negative
- **Location**: whole target against `docs/proofs/horn-circuit-2026-12-14.md`; table in "Fidelity" below
- **Quote**: "The hardness part is conditional on the definition of W[P] by weighted circuit satisfiability, which I take from the literature." (lines 15–16), against the working document's "conditional on the published W[P]-completeness of this weighted circuit satisfiability problem" (its lines 96–98)
- **Stated label**: changed premise (published W[P]-completeness of WCS, now the definition of W[P] by WCS)
- **Evidence present**: line-by-line comparison; the 17 differences are listed in the table below
- **Actual label**: the new premise is the accurate one (the §1.3 definition makes WCS W[P]-hard by construction)
- **Verdict**: **OK**. No change is mathematically harmful; the changed premise is the only change that touches a label, and its consequence for Theorem (a) is F2.

## Weasel words

Searched the target (case-insensitive) for: equivalent/equivalence, logically the same, iff, clearly, obvious(ly), trivial(ly), it follows, one can show, WLOG/without loss, similarly, should, likely, presumably, naturally, simply, easily, immediate, straightforward, routine, standard, well-known, evidently, of course, essentially, merely, just, seems, appears to, we believe.

- **Banned words ("equivalent", "equivalence", "logically the same", prose "iff")**: none. Lean `↔` appears only in Lean source (not in the target). `Circuit.saving` is described as "two implications" (lines 509–512), which is correct for the Lean `↔`.
- **Weasel words**: none of the listed words occurs. The only hit of the search is line 500, "the Python standard library", which is a description, not a hedge.
- **Borderline phrases (not weasel words, but compressed)**: line 155 "the same argument" (F12); line 234 "correct by cases on u_i" and "has O(mk) gates" (F6); lines 196–198 "because each round before stabilization adds an outer vertex" (F8). Line 290 "Likewise" occurs in the *statement* of Forcing, and the proof (line 296) treats the second case separately, so it is not an unspecified "similarly". No unjustified WLOG.
- **Marker**: line 534 `{{NEEDS_UPDATE}}`: intentional, not a finding.

## Scope conflation

- **Lean versus pen-and-paper**: kept apart. The Lean paragraph says the Lean instance is not the path construction and lists what is not formalized (lines 517–522). The table separates the labels "PROVEN (pen-and-paper)" and "PROVEN (Lean)" and gives the finite-controls row its own label. No Lean claim is used as a premise of a pen-and-paper claim.
- **Finite controls versus theorem**: kept apart. The note says the suite "does not test h(C) = ∞", and no theorem is supported by the controls.
- **Membership versus hardness conditionality**: conflated in the status wording (F2).
- **Parameter**: the abstract's wording of d (F1) conflates "uncovered by one maximum matching" with "uncovered by every maximum matching".
- **Modular Schur arithmetic**: kept out ("no claim", line 532; lines 66–68).

## Lean sorry graph

- **Files read in full**: `lean/ModularSchur/TauHornFormal.lean` (286 lines), `TauHornReduction.lean` (342 lines), `TauHornAudit.lean` (133 lines). `TauProjectedHitting.lean` and `Basic.lean` were not read beyond a grep; the note uses only the definition `Hits` of the former (as stated in the 2026-12-19 audit).
- **Closure**: the list `auditedModules` declared in `TauHornAudit.lean` (lines 35–37): `Basic`, `TauProjectedHitting`, `TauHornFormal`, `TauHornReduction`. The file's `#eval` checks this list against the project-internal import closure; that check was run in the 2026-12-19 audit on byte-identical sources, not by me.
- **Grep for `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial` over the five files**: no occurrence except the word "admits" in a comment of `Basic.lean` (line 16).
- **Axioms**: not re-measured by me. I did not run `lake build`, `lake-build` or `lake env lean` (shared machine, per the task). The four hashes of `TauHornFormal.lean`, `TauHornReduction.lean`, `TauProjectedHitting.lean`, `TauHornAudit.lean` are identical to the hashes pinned in `docs/skeptic-horn-circuit-lean-2026-12-19.md`, whose F-item on `TauHornAudit.lean` records a re-run (303 constants checked, 31 public theorems of the two cited namespaces, union of axioms `propext`, `Classical.choice`, `Quot.sound`, each of the eight cited theorems printing those three). I rely on that run for the axiom claim, because the sources are byte-identical to it; the build products' freshness is the earlier audit's inference from timestamps, not mine.
- **Statements read against the prose** (lines 503–522):
  - "finite matching-cost identity" is `Matching.cost_identity` (|selection X Y| + |roots| = |W| + |roots \ X| + |Y \ free X|); "bounded omission propagation" is `Matching.stable` and `closure_subset`; "a saving criterion in both directions" is `Matching.saving_iff` (a cover C with |C| + g ≤ |W| exists implies that allowances A ⊆ roots, B with |A| + |B| + g ≤ |roots| and `Accept A B` exist, and such allowances imply such a cover). The note's definition "A saving of g means a cover C with |C| + g ≤ |W|" matches. The Lean setting is more general than the note's problem (rows with any number of outer vertices and at most one terminal, any matching, no P/Q types). That is a deliberate generalisation, so the prose is not an underclaim.
  - `Circuit.saving` is an `↔` for every `g > 0`: from (∃ cover C with |C| + g ≤ |Outer|) one obtains (∃ S, `c.eval S c.output` and |S| + g ≤ |R|), and conversely. The note's "two implications" matches. `Circuit.reduction` is the case R = Fin (k + 1) and "C.card < |Outer|"; the note says "the case |R| = k + 1 and g = 1".
  - The claim "In it an outer pair can lie in two different full triples" holds: the rule for `.either a b` returns the same antecedent pair `(wire i false a, wire i true b)` for both terminals `(i, false, g)` and `(i, true, g)`. "The outer vertex of a gate can occur in the rows of several gates that read it" holds: `wire i s g` is read by every gate that has g as argument. Both support "restriction 3 fails for some of its instances".
  - "Not formalized in Lean": consistent with the sources (no path or degree restriction, no §3, no circuit D, no size bound, no complexity class).
- **Verdict**: no `sorry`; no non-core axiom (by the earlier run on identical sources); the label **PROVEN (Lean), core axioms only** is supported.

## Computation record (all scratch scripts were deleted at the end of the audit)

The scripts were written for this audit from the target's prose. They test the target's statements; they do not test anything in the checker script.

1. **Lemmas 1–4, Theorem (a), the definition of d.** Pure standard library. 3000 random abstract instances (|P|, |Q|, |Z| ≤ 3, ≤ 9 edges of the three kinds, outer pairs included), 96,657 covers enumerated by bitmask. Checks as in F13, F5, F8. The abstract's parenthetical (F1) was tested against an enumeration of all maximum matchings: 392 mismatches in 3000. Run: random seeds 20261220 (first 300) and 7 (3000). All assertions held.
2. **The construction and the Proposition.** Python with `python-sat` (RC2), `uv run --no-project --offline --with python-sat python -I`. Encoding validated against brute-force minimum cover on 40 small hypergraphs. Sweep 1: 400 random monotone circuits (n ≤ 3, ≤ 4 gates, constants, repeated arguments, random P/Q choice of readings), k = 0..3: 1600 instances. Sweep 2: 120 random circuits (n ≤ 4, 2–6 gates) plus 10 targeted circuits (constant outputs 0 and 1, outputs that are inputs, n = 0, constant arguments), k = 0..3: 520 instances. Totals: 2120 instances, 112 with h = ∞, 5824 explicit covers C_S. All assertions held.
3. **Lemma 5 and the dual.** Standard library. 5186 pairs (F, k) (see F6); dual identity (see F14). All held.
4. **The checker script.** I ran `uv run --no-project python -I scripts/check_horn_circuit_reduction.py`; the printed output is quoted in F3. I read its source in full. I did not mutation-test it (the earlier checker audit did).
5. **Process note.** One edit of a scratch file (a string replacement in one of my own scripts) was done with a bare `python3` invocation before I switched to `uv run --no-project python -I`; the harness flagged it. It touched only my scratch file. No other bare Python was used.

## Fidelity: target compared with the working document

| # | Change | Direction | Harmless? |
|---|--------|-----------|-----------|
| 1 | Header audit-status paragraphs dropped (known) | weaker | yes |
| 2 | Hardness premise: "conditional on the published W[P]-completeness of weighted circuit satisfiability" becomes "conditional on the definition of W[P] by weighted circuit satisfiability" | different premise; the note's version is accurate | yes, but see F2 (applies equally to (a)) |
| 3 | Restrictions 2, 3, 8 of the August NP theorem dropped (known) | weaker | yes |
| 4 | "Whether the instances that this arithmetic produces from the complete CRT prefix can realize comparable hardness remains open" becomes "makes no claim about the instances that the arithmetic … produces". The sentence marking an open question is dropped (not on the list of known drops) | weaker | yes (no claim removed that anything depends on); the open-question record survives only in the working document |
| 5 | "The problem was extracted from a study of modular Schur numbers", "A separate note [3] proves NP-completeness for the same abstract problem under different restrictions. The proofs below do not use it." added | new pointer | yes (checked in F10) |
| 6 | Weight-convention conversions made explicit in both directions (working document: padding by k ignored bits, and "the reverse is in §3") | stronger, proved | yes (checked: add k unread inputs; conjoin T(k; x₁…x_n)) |
| 7 | Theorem split into (a) and (b); "it remains W[P]-complete on the instances of (b)" added | stronger in form; follows from (a) and (b) because the restricted problem is a subproblem in W[P] and contains the hard case | yes |
| 8 | Membership: padding bits replaced by Lemma 4 (monotonicity) and exactly d − g ones (known) | proof changed | yes (Lemma 4 verified by brute force; see F13) |
| 9 | Lemma 5 stated with explicit gate counts and the k ≤ n hypothesis; k > n moved into the proof of (b) | more precise | yes |
| 10 | Dual circuit stated with b^S and "satisfying" explicitly | more precise | yes |
| 11 | §4: types of rooted/rootless paths, spare nodes, occurrences, constant-1 gate without a path, degree-three check, "no pair in two edges" made explicit | more precise | yes (F15) |
| 12 | §5 written out as a full proof (the working document is a sketch) | stronger | yes (F16) |
| 13 | §6: explicit correctness argument added; second paragraph (August argument and November assessment) dropped (known) | mixed | yes; the unlabelled/binary-gate points are F4 |
| 14 | §7: "500,224" added; the sentences "The independent checks include separate constant-output instances" and the run command dropped | weaker (conservative) | yes; run command: F11 |
| 15 | Lean: constant counts (303 constants, 31 public theorems) dropped (known); the sentence "This is the same statement as Δ ≥ g of §1" dropped; "the arithmetic realization" dropped from the list of unformalized items; pointer to Appendix A of the 2026-12-19 audit dropped | weaker | yes (the identification of a saving with Δ ≥ g follows from the definitions in §1.1; no arithmetic claim is made) |
| 16 | §8 status table added | new | needs F2 and F4 |
| 17 | Abstract added | new | contains F1 and F7 |

Claims of the working document dropped: the August-argument paragraph (known), the restrictions-2/3/8 paragraph (known), header statuses (known), the open-question sentence (row 4), the constant-output independent probe sentence (row 14), the run command (row 14). Claims of the target stronger than the working document: rows 6, 7, 9–12 (all proved above); no claim of the target exceeds its proof.

## Underclaims

None that blocks. F5 (Lemma 3 hypothesis) and the Computation record (checks beyond the finite-controls scope) are the only places where evidence exceeds the stated range; both are STRENGTHEN CANDIDATE.

## Strengthen candidates

F5 (Lemma 3 for every integer g); F6 (Lemma 5 conventions); F7 (abstract source problem); F8 (rounds; fan-in); F9 (cross-reference); F10 (bibliographic: page range, primary source for W[2]); F11 (500,224, run command); F12 (the one-line argument).

## Label drift

- Working document → target: no label was strengthened without new evidence. The new evidence for the table's labels is this audit (the pen-and-paper proofs are new text, and I re-derived them).
- The working document's header said "PROVEN (pen-and-paper, audit)" with a link to an audit whose pinned draft matches no committed version. The target has no such link, and its paragraph at line 534 is a placeholder. Until that paragraph is replaced, the note does not say it has been audited, which is accurate.
- Per the project rule, PROVEN is used only after an adversarial audit. This audit supports the label for the mathematics; its verdict NEEDS WORK is about wording and labels (F1–F4). After F1–F4 are fixed, the changed sentences need one more reading; the proofs need no re-derivation.
- No label is above its evidence. No label is below its evidence.

## Required before CERTIFIED

1. **F1**: correct the parenthetical definition of d in the abstract.
2. **F2**: apply "relative to the §1.3 definition of W[P]" (or "conditional on") to Theorem (a) and (b) alike, in the abstract, §1.2, and the table.
3. **F3**: describe the checker's method as a root/defect closure, not "the bounded allowance closure of §2".
4. **F4**: add a table row for §6, a label for its reduction claim, and "split into binary gates".
5. Replace the `{{NEEDS_UPDATE}}` paragraph (line 534). Suggested content, for the author to adapt: "This note was audited on 2026-12-20 ([report](skeptic-horn-circuit-proof-note-2026-12-20.md); target SHA-256 aec2306b…; verdict NEEDS WORK). The audit re-derived Lemmas 1 to 5, the Proposition and Theorem (a) and (b) and found no mathematical defect; it reported findings on wording and labels (F1 to F4), which the revision addresses." Do not cite the 2026-12-14 audit as covering this text: its pinned draft matches no committed version (see the working document's header).
6. Re-read only the changed sentences after the edits (any edit changes the SHA-256 pinned above).

STRENGTHEN CANDIDATES (F5–F12) are optional and do not block CERTIFIED.

## What I did not check

- **Flum–Grohe [1]**: absent from the library and not read; I did not verify the W[P] definition, the "weight exactly k" convention, or the circuit conventions (gates, fan-in) against the book. The note's W[P] hardness is accordingly relative to the §1.3 definition, which is the point of F2.
- **Lean**: no `lake build`, `lake-build` or `lake env lean` was run. Axioms rest on the earlier audit's run on byte-identical sources. I read the three Horn files in full and grepped the closure; I did not read `TauProjectedHitting.lean` or `Basic.lean` beyond that.
- **Note [3]** (NP-completeness): headers only.
- **Hitting Set W[2]-completeness** beyond the sentence in [4]; the DOI/URL of [2], [4] were not fetched (the library's recorded copies and local PDFs were used).
- **Polynomial-time claims**: argued by hand (O(R·(n + size of C)) vertices; O(n²k) threshold gates) and observed on instances of ≤ 472 vertices; no asymptotic measurement.
- **The checker script** was run and read, not mutation-tested.
- **The staged public copies** of the note and README (mentioned in the 2026-12-19 audit) were not examined.
- **git**: no git command was run (shared checkout), so I cannot say whether the file in the working tree differs from commit `97ecb0fe7`; I verified only the SHA-256 given in the task.
