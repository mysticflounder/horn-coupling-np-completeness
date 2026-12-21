# Math Skeptic Audit (scoped re-audit): the W[P] Horn proof note, revision of 2026-12-20

**Target**: [horn-circuit-proof-note-2026-12-20.md](horn-circuit-proof-note-2026-12-20.md) (578 lines; committed as `2a833ba9a`)
**Target SHA-256 (verified before reading, and pinned)**: `58e146ff74fecbf4b50422dd65f868091a86496bd1df672eedcb6ec884e6e7ae`
**Previously audited text**: SHA-256 `aec2306ba86f88ccd623eba8b4a49955a372dc8c752c70cefdec3eb3a0c6776f` (copy checked: same hash); first report: [skeptic-horn-circuit-proof-note-2026-12-20.md](skeptic-horn-circuit-proof-note-2026-12-20.md) (verdict NEEDS WORK, blocking findings F1 to F4)
**Other files pinned**: `scripts/check_horn_circuit_reduction.py` `0cd1ae34f7dea6d3…` (equals the hash in the first report); `lean/ModularSchur/TauHornFormal.lean` `f2c00c0a…`, `TauHornReduction.lean` `226eec89…`, `TauProjectedHitting.lean` `0903fa1d…`, `TauHornAudit.lean` `1a0ccc70…`, `Basic.lean` `8e487a4b…` (all five equal the prefixes pinned in the first report)
**Date**: 2026-12-20
**Verdict**: **NEEDS WORK**. One blocking finding (F5, a labelling gap in the §8 table). The mathematics of every changed sentence is confirmed, and F1 to F4 of the first report are resolved. This report does not certify the pinned text 58e146ff…
**Blocking findings**: 1 (F5, CLARIFY). Non-blocking: 4 STRENGTHEN CANDIDATE observations (N1 to N4).
**Claims audited**: 20 ledger entries of changed text or changed context (19 confirmed at the stated label; 0 downgraded, 0 upgraded, 0 to restate, 1 to clarify [L20]); the re-check of F1 to F4 (4 OK); the disposition of the optional F5 to F12 of the first report (7 adopted in full, 1 [first report F10] adopted in part). 4 STRENGTHEN CANDIDATE observations attach to 7 ledger entries (L6, L7, L10, L11, L12, L14, L15).

## Scope

- **What this audit covers.** Every changed hunk of the revision, read in the context of the full target. I rebuilt the diff myself (`diff -u` of the audited copy against the target, no git): 12 hunks, and the set of changed lines is identical to the supplied patch `proofnote-diff.patch`.
- **What it does not redo.** Text outside the 12 hunks is byte-identical to the audited text. Its labels and the re-derivations of Lemmas 1, 2(2), 4, the rest of the proof of Lemma 5, the dual circuit, §4, the Proposition, Theorem (b) apart from the cross-reference, the Lean paragraph, and references [1], [3], [4] rest on the first report. I re-checked only that the checker script and the five Lean files still have the hashes pinned there.
- **The `{{NEEDS_UPDATE}}` marker** (line 561) is a placeholder for this audit's outcome and is not a finding.

## Summary

F1 to F4 are resolved. F1: the abstract now says that d is "the number of outer vertices that a maximum matching of the support pairs leaves uncovered; the number is the same for every maximum matching", which is |W| − ν. F2: the premise "W[P] as defined in §1.3" is now stated for both parts in the abstract, §1.2, §1.3 and the §8 table, and no "conditional on" remains. F3: §7 now describes a root/defect closure that enumerates sets of omitted roots and sets of paid terminals, which is what `closure_optimum` does. F4: §6 carries one label, a table row, and the binary-gate sentence.

I read each changed sentence as new text and found no mathematical, label or citation error in it. Lemma 3 holds for every integer g (both implications re-derived by hand and checked by brute force for g from −3 to d + 3). The argument that the stable bits of circuit D equal X(A) is correct. The conventions and the induction for Lemma 5 and the threshold circuit T are correct, and the O(mk) size claim holds. The 500,224 figure is the stated sum, and the literal run command works from the repository root.

**What blocks.** The §8 table is the note's only statement of labels, and one mathematical claim of the note appears in none of its rows: the remark in §1.3 that the two weight conventions reduce to each other (F5). It is proved in place and correct, but no theorem or lemma uses it, so no Basis cell covers it. This is the same class as the first report's F4 (§6), and I apply the same standard. The fix is one table row or one label sentence; after it, only the changed lines need re-reading.

**Non-blocking.** A few circuit conventions are left implicit (N2), the fixed k > n instance is not covered by "as verified in §4.2" (N3), composition of fpt-reductions is not stated (N1), and the referral sentence is slightly narrower than [2]'s own words (N4).

## Claim ledger (changed text or changed context; line numbers refer to the pinned target)

| ID | Location | Claim | Stated label | Supported label | Verdict |
|----|----------|-------|--------------|-----------------|---------|
| L1 | 9–10 | d is "the number of outer vertices that a maximum matching of the support pairs leaves uncovered; the number is the same for every maximum matching" | implicit PROVEN (definition restating §1.1) | true: a maximum matching M of the support graph covers exactly \|M\| outer vertices (each support pair has one outer vertex), so d = \|W\| − ν for every maximum M | OK (F1 resolved) |
| L2 | 12–13 | Hardness is proved by a reduction from weighted circuit satisfiability through a monotone at-most-k problem | implicit PROVEN | PROVEN (pen-and-paper): WCS → Lemma 5 (h(C) ≤ k) → I(C, k) | OK |
| L3 | 16–18 | Both parts use the definition of W[P] as the class of problems fixed-parameter reducible to WCS, which the author takes from the literature | premise statement | accurate; no open premise | OK (F2 resolved) |
| L4 | 59–61 | In both parts W[P] is the class defined in §1.3 | premise statement | accurate | OK |
| L5 | 76–79 | Circuit definition with "one designated output node"; "true on an assignment when its output node evaluates to 1" | definition | n/a; consistent with every use of "output" (D, F', C, B, §4) | OK |
| L6 | 88–93 | Quotation from [2, p. 40:2]; referral to [1] "for characterisations of the classes of the W-hierarchy"; p. 40:7 paraphrase | citation | verified against library chunks `A6YATW`, `XAW1PZ` and the PDF text; referral slightly narrower than the source (N4) | OK; N4 |
| L7 | 96–100 | WCS is W[P]-hard by definition; (b) follows by reducing WCS to HG; (a) is an fpt-reduction of HG to WCS; both parts hold for W[P] as defined; identification with the literature's W[P] rests on [1] and [2] | PROVEN, relative to §1.3 | PROVEN (pen-and-paper), relative to the §1.3 definition | OK; N1 |
| L8 | 161–164 | Lemma 2(1), unmatched required terminal: edge containing z has all outer vertices omitted, so z ∈ C, z unmatched so paid, contradiction | PROVEN | PROVEN (pen-and-paper) | OK |
| L9 | 175–185, 193–221 | Lemma 3 for every integer g; Theorem (a)'s use for 1 ≤ g ≤ d | PROVEN | PROVEN (pen-and-paper) | OK |
| L10 | 200–209 | Bits after \|W\| rounds are those of X(A) (every added vertex lies in X(A); stable set contains X(A)) | PROVEN | PROVEN (pen-and-paper) | OK; N2 |
| L11 | 211–212 | Unbounded fan-in ORs/ANDs are split into binary gates; size of D polynomial | PROVEN | PROVEN (pen-and-paper) | OK; N2 |
| L12 | 236–244 | Lemma 5: positive and negative copies for NOT, constants, inputs; output of F' | PROVEN | PROVEN (pen-and-paper) | OK; N2 |
| L13 | 246–256 | Threshold circuit T(j; u_1…u_i): correct by induction on i; O(mk) gates when shared per pair (i', j') | PROVEN | PROVEN (pen-and-paper) | OK |
| L14 | 497 | "The instances satisfy restrictions 1 to 4 of §1.2, as verified in §4.2." | PROVEN | PROVEN (pen-and-paper) for I(C, k); the fixed k > n instance is not verified in §4.2 (N3) | OK; N3 |
| L15 | 503–505 | §6: long ANDs and ORs split into binary gates as in Lemma 5 | PROVEN | PROVEN (pen-and-paper) | OK (F4 resolved); N2 |
| L16 | 509–511 | "This remark is PROVEN (pen-and-paper) for the reduction; the W[2]-completeness of Hitting Set is cited from [4]." | PROVEN | PROVEN (pen-and-paper) for the reduction; the cited fact is a citation, not a claim of the note | OK (F4 resolved) |
| L17 | 515–527 | §7 checker: root/defect closure in the style of §2; enumerates sets of omitted roots and paid terminals; 500,224 = sum of 2^m over m = 9, 17, 15, 13, 18, 16; run command | EMPIRICALLY VERIFIED | EMPIRICALLY VERIFIED, scope equals the printed scope | OK (F3 resolved) |
| L18 | 552–559 | §8 table rows (a), (b), §6, finite controls, Lean, modular Schur; Basis cell of the §6 row ("§5 and Lemma 5") | table | each row carries one label (the §6 row's second clause is a citation); the §6 Basis cell is acceptable (F5, last paragraph) | OK for the rows present; coverage gap in L20 |
| L19 | 571–573 | Reference [2] entry "…, article 40; cited at pp. 40:2 and 40:7." | citation | verified (article 40, pp. 40:1–40:17; the two cited pages) | OK |
| L20 | 93–96 | The two weight conventions (weight exactly k, weight at most k) reduce to each other: add k unread inputs; conjoin the threshold circuit | no label; no table row | PROVEN (pen-and-paper) | **CLARIFY** (F5) |

## Findings

### F1 (re-check): the abstract's definition of d
- **Pass**: negative
- **Location**: `docs/proofs/horn-circuit-proof-note-2026-12-20.md:8-11`
- **Quote**: "the support deficiency d (the number of outer vertices that a maximum matching of the / support pairs leaves uncovered; the number is the same for every maximum matching)"
- **Stated label**: implicit PROVEN (a definition in the abstract, restating §1.1, lines 37–40)
- **Evidence present**: §1.1: ν is the size of a maximum matching of the support graph, d = |W| − ν. Every support pair has exactly one outer vertex, so a matching of size ν covers exactly ν outer vertices and leaves |W| − ν = d uncovered. This count does not depend on which maximum matching is used, which is the second clause.
- **Actual label**: PROVEN (definition-level statement, correct)
- **Verdict**: **OK**. The counterexample of the first report (W = {w₁, w₂}, Z = {z}, pairs {w₁, z}, {w₂, z}: ν = 1, d = 1, but zero outer vertices are missed by every maximum matching) no longer applies: the new wording counts the vertices missed by one maximum matching.
- **Path forward**: none.

### F2 (re-check): the premise is stated for both parts
- **Pass**: negative
- **Location**: `:16-18`, `:59-61`, `:96-100`, table rows `:554-555`
- **Quote**: "Both parts use the definition of W[P] as the class of / problems fixed-parameter reducible to weighted circuit satisfiability, which I take from / the literature." (16–18); "In both parts, W[P] is the class defined in §1.3 by fixed-parameter reducibility to weighted circuit satisfiability; I take this definition from the literature." (59–61); "…part (a) is a fixed-parameter reduction of HG to WCS. Both parts therefore hold for W[P] as defined here. That this class is the W[P] of the literature rests on [1] and [2]." (98–100); table: "Theorem (a): HG is in W[P], with W[P] as defined in §1.3" and "Theorem (b): HG is W[P]-hard, with W[P] as defined in §1.3, already for g = 1 under restrictions 1 to 4" (554–555)
- **Stated label**: (a) and (b) PROVEN (pen-and-paper), both relative to the §1.3 definition
- **Evidence present**: Under the §1.3 definition (W[P] = problems fixed-parameter reducible to WCS), (a) is an fpt-reduction of HG to WCS (lines 193–221) and (b) is an fpt-reduction of WCS to HG (lines 490–498) together with the fact that every problem of W[P] reduces to WCS. "WCS is W[P]-hard by definition" is correct: every L in W[P] reduces to WCS by the definition of the class. Hardness of HG additionally uses that fpt-reductions compose (standard; N1). The word "conditional" no longer occurs in the note (grep), and the premise is a definitional identification, not an open premise, so the project rule that reserves "conditional on" for open premises is respected.
- **Actual label**: PROVEN (pen-and-paper) for both parts, relative to the §1.3 definition
- **Verdict**: **OK**. The asymmetry between (a) and (b) is gone in all four places the first report named (abstract, §1.2, §1.3, table).
- **Path forward**: none.

### F3 (re-check): §7 description of the checker's closure
- **Pass**: negative
- **Location**: `:515-527`; `scripts/check_horn_circuit_reduction.py:318-356`
- **Quote**: "solves each instance by a root/defect closure in the style of §2 (it enumerates sets of / omitted roots and sets of paid terminals)"
- **Stated label**: EMPIRICALLY VERIFIED
- **Evidence present**: `closure_optimum` (lines 348–356) loops over sets of "active" roots (the roots that start in the omitted set `true`; the others are `fixed_false`, i.e. selected) and over sets `defects` of terminals; `closure_feasible` (318–346) skips the rules of defect terminals and fixes the owners of matched defects to selected, which is the paid-terminal condition of §2; the gain computed is `size − dsize`, the number of omitted roots minus the number of paid terminals, which is Lemma 1. The new wording therefore describes the script faithfully, and "in the style of §2" no longer claims that the script runs the allowance closure of §2 (the first report's objection). The printed scope, run by me (stdlib only, `uv run --no-cache --no-project python -B scripts/check_horn_circuit_reduction.py`, and also the note's literal command `uv run python scripts/check_horn_circuit_reduction.py`, whose first three output lines matched; no `pyproject.toml` exists in the repository or in its ancestors up to the home directory, so the literal command does not sync a project environment): `circuit/k cases checked: 18`; `bounded root/defect closure cases: 18`; `independent exhaustive outer-assignment controls: 6 [('identity', 0, 9, 9), ('identity', 1, 17, 17), ('repeat-and', 0, 15, 15), ('repeat-or', 0, 13, 13), ('and', 0, 18, 18), ('or', 0, 16, 16)]`; `all support-path restrictions, full-triple restrictions, and deficiencies R verified`; `all Δ values match max(0, R-h)`; `scope: input-fed monotone circuits only; constants and h=∞ are not tested`. The note's scope sentences (six input-fed circuits, k = 0, 1, 2, 18 instances, six exhaustive controls, no constants, no h = ∞, circuits include shared and repeated inputs) equal this. I claim nothing beyond the printed scope.
  - 500,224: the exhaustive control enumerates `product((0,1), repeat=len(outer))`, i.e. 2^m assignments with m the third entry of each printed tuple (outer vertices; the fourth entry is the terminal count): 2⁹ + 2¹⁷ + 2¹⁵ + 2¹³ + 2¹⁸ + 2¹⁶ = 512 + 131,072 + 32,768 + 8,192 + 262,144 + 65,536 = 500,224 (also recomputed by machine).
  - The incidence restrictions named in the sentence (alternating outer types, disjoint full triples, degree at most three) are asserted in `check_structure` (support degree ≤ 2 for outer vertices and terminals, at most one triple per vertex, hence degree ≤ 3; alternation along each path; pairs not repeated or contained in two edges; deficiency equals R).
- **Actual label**: EMPIRICALLY VERIFIED, scope as printed
- **Verdict**: **OK**
- **Path forward**: none.

### F4 (re-check): §6 label, table row, binary gates
- **Pass**: negative
- **Location**: `:500-511`; table row `:556`
- **Quote**: "an empty OR is the constant 0, and the long ANDs and ORs are split into binary gates as in Lemma 5." (503–505); "This remark is **PROVEN (pen-and-paper)** for the reduction; the W[2]-completeness of Hitting Set is cited from [4]." (509–511); row: "§6: Hitting Set reduces to HG with d = k + 1 | PROVEN (pen-and-paper) for the reduction; the W[2]-completeness of Hitting Set is cited from [4] | §5 and Lemma 5" (556)
- **Stated label**: PROVEN (pen-and-paper) for the reduction; cited fact from [4]
- **Evidence present**: The reduction was confirmed in the first report (h(C) is the least hitting-set size or ∞ if some E_ℓ is empty; Δ = max(0, k + 1 − h(C)) by the Proposition; h(C) ≤ k gives Δ ≥ 1 and Δ ≥ 1 gives h(C) ≤ k; I(C, k) has size O(R(n + size of C)) and d = k + 1). The three things the first report asked for are present: a label in the text, a table row, and the sentence on binary gates. The statement "Hitting Set is W[2]-complete" is a quotation of [4, p. 55:4] (verified in the first report), not a claim of the note, so the row has one label. The note claims only that the construction reduces Hitting Set to HG; it does not claim W[2]-hardness of HG.
- **Actual label**: PROVEN (pen-and-paper) for the reduction
- **Verdict**: **OK**. Residual convention gaps (empty AND for m = 0, one-argument ORs) are recorded in N2.
- **Path forward**: none.

### F5: the weight-convention remark of §1.3 has no label and no row in the §8 table (blocking)
- **Pass**: negative
- **Location**: `:93-96`; table `:552-559`
- **Quote**: "The two / conventions (weight exactly k, weight at most k) reduce to each other. From at most k to / exactly k, add k inputs that no gate reads. From exactly k to at most k, conjoin the / threshold circuit "at least k inputs are 1" of §3 to F."
- **Stated label**: none (the sentence is stated as a fact with its proof; no label sentence; no row)
- **Evidence present**: The remark is correct and proved in place. At most k to exactly k: from F with n inputs build F' with n + k inputs, the added k unread; a satisfying x of F with weight w ≤ k extends by k − w ones among the added inputs to a satisfying assignment of F' of weight exactly k, and a satisfying assignment of F' of weight exactly k restricts to a satisfying assignment of F of weight at most k. Exactly k to at most k: F AND T(k; x₁…x_n) is satisfied by an assignment of weight at most k only if the weight is at least k, hence exactly k, and F is true; a satisfying assignment of F of weight k satisfies the conjunction. Is it used by a labelled claim? (a) reduces HG to the problem WCS with weight exactly k, so it uses no conversion. (b) starts from WCS with weight exactly k and passes through Lemma 5, which contains the conjunction step (the exactly-k-to-at-most-k direction) inside its own proof; the direction "add k unread inputs" is used by no proof in the note. The remark supports only the sentence "That this class is the W[P] of the literature rests on [1] and [2]" (lines 99–100), that is, the identification of the §1.3 class with the literature's. It is therefore a mathematical assertion of the note that appears in no Basis cell and in no row, the same situation as §6 in the first report's F4 ("an input to neither and appears in no row, so no label of the note covers it"). The first report's F4 text said that the §1.3 convention conversions each appear in a Basis cell; for the at-most-k-to-exactly-k direction that was inaccurate, and I correct it here.
  - Inventory of the other statements without a row of their own, and why they are covered: the completeness sentence (lines 59–60) is the conjunction of rows (a) and (b), both relative to §1.3; the remark that the instances of (b) are not restricted further (lines 63–66) is supported by §4, which row (b) names as its basis; the description of [3] (line 71) is a pointer to another note, listed under References, not a result of this note; §4.3 (the reader's guide) says in its first sentence that "the proofs of §5 do not use it" and is narrative framing, treated as HEURISTIC and not as a claim (as in the first report, C21). The weight-convention remark differs from these: it is a stated mathematical result with a proof, and nothing in the table names it.
  - Basis cell of the §6 row ("§5 and Lemma 5"), ruled separately: §6 uses the Proposition of §5 (which is stated for I(C, k) of §4) for both directions and cites Lemma 5 only for splitting long gates into binary gates. The cell names both sources the argument cites; it does not name §4 (row (b) does). I rule the cell acceptable, with the omission of §4 as a non-blocking wording point.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **CLARIFY** (blocking, under the same standard as F4 of the first report)
- **Path forward**: add a label to the remark, either a sentence in §1.3 ("This remark is PROVEN (pen-and-paper)") or a row in §8, for example: "§1.3: the conventions 'weight exactly k' and 'weight at most k' reduce to each other (add k unread inputs; conjoin the threshold circuit) | PROVEN (pen-and-paper) | §1.3 and the threshold circuit T of Lemma 5". The author decides the wording; the mathematics needs no change. After the edit only the changed lines need re-reading; nothing needs re-derivation.

### N1: fpt-reductions compose; definition of fpt-reduction (non-blocking)
- **Pass**: negative
- **Location**: `:83-86` (unchanged definition), `:96-98` (new use)
- **Quote**: "With W[P] defined as the class of / problems fixed-parameter reducible to WCS, WCS is W[P]-hard, and part (b) follows by / reducing WCS to HG"
- **Stated label**: PROVEN (pen-and-paper), relative to §1.3
- **Evidence present**: The step from "WCS reduces to HG" to "every problem in W[P] reduces to HG" uses that fpt-reductions compose. Composition holds for the definition at lines 83–86: let (x, κ) ↦ (x', κ') have κ' ≤ p₁(κ) and run in time f₁(κ)·poly(|x|), so |x'| ≤ f₁(κ)·poly(|x|); let (x', κ') ↦ (x'', κ'') have κ'' ≤ p₂(κ') and time f₂(κ')·poly(|x'|). With p₂ and f₂ non-decreasing (replace them by running maxima), κ'' ≤ p₂(p₁(κ)) and the total time is at most f₁(κ)·poly(|x|) + f₂(p₁(κ))·poly(f₁(κ)·poly(|x|)), which has the form f(κ)·poly(|x|). The two reductions of the note itself are polynomial-time with explicit parameter maps (k ↦ k + 1, (d, g) ↦ d − g), so composition is needed only against an arbitrary reduction from a problem of W[P] to WCS. The definition omits that a reduction preserves the answer and that f is computable; both are implicit in the word "reduction" and in the proofs, which state "the answers agree in both directions" (lines 218–219).
- **Actual label**: PROVEN (pen-and-paper); the label is supported
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: add "a reduction maps yes-instances to yes-instances and no-instances to no-instances, f is computable, and fixed-parameter reductions compose".

### N2: residual circuit conventions (non-blocking)
- **Pass**: negative
- **Location**: `:200-212` (circuit D), `:236-244` (Lemma 5), `:229-231` and `:286` (fan-in "at most 2" versus "binary gates"), `:503-505` (§6)
- **Quote**: "The ORs and ANDs above have unbounded fan-in and are split into / binary gates, so the size of D is polynomial in the size of the instance." (211–212)
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: (i) The quoted sentence is literally inexact: in D only the ORs have unbounded fan-in, while the ANDs ("X_a AND X_b", "req_z AND NOT a_z") are already binary. The error is harmless: the statement that every gate is split into binary gates holds, and the size bound is unaffected. It is the same class as F9 of the first report (wording inside a proof that does not change a statement). The points below are conventions the text leaves implicit; none makes a statement false. (ii) An empty OR (a terminal in no support pair and no full triple) is the constant 0 and a one-argument OR is its argument; the note says this only for the empty OR in §6. (iii) In §6 the empty AND (m = 0 sets) is the constant 1 with h(C) = 0, the correct value, but only the empty OR is mentioned. (iv) Lemma 5 promises "fan-in at most 2" while §4 starts from "a monotone circuit with binary gates": a gate of fan-in 1 (or 0) of F has to be replaced by its argument (or a constant), which "split into binary gates" does not say. (v) The Lemma 5 sentence lists the negative copies and the positive copy of NOT, of an input and of the output, but not the positive copy of an AND gate, an OR gate or a constant (the gate itself over the positive copies of its arguments; the constant itself), which "Keep a positive copy" implies. (vi) The base of the induction in the D argument (the initial bits, the roots outside A, lie in X(A) by the definition of X(A)) is covered by the definition but not stated in "Every vertex that a round adds lies in X(A)".
- **Check**: I implemented Lemma 5 with exactly the conventions of lines 236–244 (positive copy of AND/OR/constant as in (v)) and the threshold circuit of lines 246–256 and tested them (Computation record 3 and 4); all held.
- **Actual label**: PROVEN (pen-and-paper); the label is supported
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: one sentence: "A gate of fan-in 0 is a constant, a gate of fan-in 1 is replaced by its argument, and a gate of fan-in m ≥ 3 is a tree of binary gates; the positive copy of an AND gate, OR gate or constant is the gate over the positive copies of its arguments, or the constant itself."

### N3: cross-reference to restrictions covers I(C, k) but not the fixed k > n instance (non-blocking)
- **Pass**: negative
- **Location**: `:490-498`
- **Quote**: "The instances satisfy restrictions 1 to 4 of §1.2, as verified in §4.2."
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: The cross-reference is correct for I(C, k): the restrictions are listed in §1.2 (lines 52–57) and checked in §4.2 under "Size and restrictions" (lines 365–374). The fixed instance for k > n (lines 491–492) has one support pair {w, z}, no outer pair, no full triple, one component that is a path with one outer vertex, and degree 1, so it satisfies all four restrictions, but §4.2 does not contain this check. The sentence is true; "as verified in §4.2" is inexact for that instance.
- **Actual label**: PROVEN (pen-and-paper); the label is supported
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: add "the fixed instance for k > n has one support pair and satisfies them by inspection".

### N4: the referral to [1] is slightly narrower than [2]'s wording (non-blocking)
- **Pass**: negative
- **Location**: `:88-91`
- **Quote**: "and refer / to the book of Flum and Grohe [1] for characterisations of the classes of the / W-hierarchy."
- **Stated label**: citation
- **Evidence present**: Library first, as the project rule requires: a listing of the project's document library (corpora `hmpr21-parameterised-counting-in-logspace` and `ikkps23-fair-hitting-set-mfcs2023` present; Flum–Grohe absent), then a search of the library corpus `hmpr21-parameterised-counting-in-logspace` … and a full-text read of library chunks for chunks `A6YATW` and `XAW1PZ`, then `pdftotext` on `scratch/tau14/hmpr21-parameterised-counting-in-logspace.pdf` for the page markers (header `40:2` precedes the passages; header `40:7` precedes "originally defined"). [2, p. 40:2] reads: "…and to address structural aspects of the classes in the W-hierarchy and related complexity classes [33]. This led to the development of machine-based and logical characterisations of parameterised complexity classes (see the book by Flum and Grohe [33] for more details)." and, a few lines later, "The machine-based characterisation of W[P] (the class of problems that are fpt-reducible to a weighted circuit satisfiability question)…". The quotation in the note is verbatim. The referral in the note is no longer attached to W[P] alone (the first report's objection) and is consistent with the preceding sentence of [2], which names "the classes in the W-hierarchy and related complexity classes". The source's own phrase for the referral is "parameterised complexity classes". The wording in the note is the one the first report suggested; it narrows the source's phrase a little, so the literal phrase is the safer one. p. 40:7 ("originally defined via special types of circuit satisfiability [33]") is paraphrased accurately; [33] of [2] is Flum–Grohe (first report). Entry [2] now reads "cited at pp. 40:2 and 40:7" (the article's own range is 40:1–40:17, per the PDF), which resolves the page-range candidate.
- **Actual label**: citation, supported as worded
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: "and refer to the book of Flum and Grohe [1] for more details on machine-based and logical characterisations of parameterised complexity classes". The first report's remaining optional point (a primary source for the W[2]-completeness of Hitting Set instead of [4]) is unchanged.

## Disposition of the optional findings F5 to F12 of the first report

(The first report's F5 to F12 are named "first-report F5" etc. here, to keep them apart from this report's F5.)

| First report | Revision | Re-check |
|---|---|---|
| first-report F5, Lemma 3 for every integer g | adopted (line 175: "Let g be an integer.") | OK: both implications re-derived and brute-forced for g from −3 to d + 3; Theorem (a) still splits off g ≤ 0 and g > d before using the lemma for 1 ≤ g ≤ d |
| first-report F6, Lemma 5 conventions, output node, DAG count | adopted (lines 76–79, 236–244, 246–256) | OK; residual conventions in N2 |
| first-report F7, abstract's source problem | adopted (lines 12–13) | OK |
| first-report F8, rounds and fan-in | adopted (lines 200–212) | OK; residuals in N2 |
| first-report F9, restrictions cross-reference | adopted (line 497) | OK; residual in N3 |
| first-report F10, citation items | referral and page-range wording adopted (lines 88–91, 571–573); primary source for W[2]-completeness not changed | OK; N4 |
| first-report F11, 500,224 and the run command | adopted (lines 520–527) | OK (F3 above) |
| first-report F12, "the same argument" | adopted (lines 161–164) | OK |

## Verification of the changed mathematics

- **Lemma 3 for every integer g (lines 175–185).** First implication: assume Δ ≥ g; take a cover C of gain at least g (it exists under the assumption, for any integer g; for g > d the assumption is false by Δ ≤ d and the statement is vacuous). Let A be the selected roots and paid terminals of C. C respects A, so A is not rejected by Lemma 2(1), and |A| = |C ∩ roots| + (number of paid terminals) = d − gain(C) ≤ d − g by Lemma 1 (roots and terminals are disjoint, so the two counts add). This uses no bound on g. For g ≤ 0 the conclusion holds too (take C = W: A = the roots, |A| = d ≤ d − g). Second implication: let A be not rejected with |A| ≤ d − g. Then C* of Lemma 2(2) is a cover respecting A; its selected roots and paid terminals all lie in A, so by Lemma 1 its gain is at least d − |A| ≥ g, hence Δ ≥ g. For g > d no such A exists (|A| ≥ 0 > d − g), so the statement is vacuous; for g ≤ 0 it holds because the conclusion Δ ≥ g is true. Both implications therefore hold for all integers g, and Theorem (a)'s use (lines 193–221: g ≤ 0 yes; g > d no; 1 ≤ g ≤ d via D with N = d + |Z| inputs, enlargement of A to exactly d − g inputs by Lemma 4, and the new parameter d − g ≤ d) is unaffected.
- **Circuit D (lines 200–212).** Let X^t be the bits after t rounds: X⁰ = the roots outside A (a subset of X(A) by the definition of X(A)); X^{t+1} = X^t ∪ {o(z) : z matched, z ∉ A, z required by X^t}. By induction X^t ⊆ X(A): if X^t ⊆ X(A) then every z required by X^t is required by X(A) ("required" is monotone in X), and the closure condition of X(A) gives o(z) ∈ X(A). If a round changes the set it adds an outer vertex, so X^{|W|} = X^{|W|+1} =: X^∞. X^∞ contains the roots outside A and satisfies the closure condition (stability means no addition applies), so it contains X(A), the smallest such set, which gives X^∞ = X(A). The rejection flag is then computed from X(A) as before. The size is polynomial (|W| copies of a round of polynomial size, with unbounded ORs split into binary gates; empty and one-argument ORs: N2).
- **Lemma 5 and T (lines 236–256).** Conventions: the negative copy of AND is an OR over negative copies, of OR an AND over negative copies, of a constant the opposite constant, of an input the literal ¬x_i; the positive copy of NOT g is the negative copy of g and the negative copy of NOT g is the positive copy of g (double negation); the output of F' is the positive copy of the output of F. These make every copy compute the value it is named for, by induction over the gates (De Morgan), so F'(x) = F(x). T: the base cases (j = 0 gives 1; j > i gives 0) cover i = 0. Step: if u_i = 0 the formula equals T(j; u₁…u_{i−1}), which is the value required (the first i bits have at least j ones exactly as the first i − 1 do); if u_i = 1 the formula is T(j; …) OR T(j − 1; …), and since at least j ones among the first i − 1 bits imply at least j − 1, the first disjunct adds nothing, leaving T(j − 1; …), which is the required value. Size: one OR and one AND per pair (i', j') with 1 ≤ j' ≤ min(k, i'), at most 2mk gates (equality at m = k = 1), plus constants.
- **Lemma 2(1) rewritten sentence (lines 161–164).** If a terminal z ∉ A required by X(A) were unmatched: X(A) contains the outer vertex of a support pair {w, z} or both outer vertices of a full triple {a, b, z}, and C ∩ X(A) = ∅ was just proved, so that edge has all its outer vertices omitted, hence z ∈ C; z unmatched means z is paid; z ∉ A contradicts that C respects A. Correct; the phrase "an edge that contains z" is the edge that makes z required.

## Weasel words

Searched the target (case-insensitive) for: equivalent, equivalence, logically the same, iff, exactly when, if and only if, ⇔, ↔, precisely when, clearly, obvious(ly), trivial(ly), it follows, one can show, can show, without loss, WLOG, similarly, should, likely, presumably, naturally, simply, easily, immediate, straightforward, routine, standard, well-known, evidently, of course, essentially, merely, just, seems, appears to, we believe, directly, necessarily, clear, surely, conditional.

- **Banned words ("equivalent", "equivalence", "logically the same", prose "iff", "exactly when")**: none. Line 10, "the number is the same for every maximum matching", states that a number does not depend on the matching; it is not "logically the same".
- **Weasel words**: none. The only hit of "standard" is line 525, "the Python standard library" (description). "follows" occurs at line 97 ("part (b) follows by reducing WCS to HG", a stated reduction, not the phrase "it follows"). The one "Likewise" (line 312) is inside the statement of Forcing, whose proof (lines 316–319) treats the second case separately (first report).
- **Removed by the revision**: "the same argument" (old line 155), "correct by cases on u_i" (old line 234), the bare "because each round before stabilization adds an outer vertex" (old lines 196–198).
- **Marker**: line 561 `{{NEEDS_UPDATE}}`: intentional, not a finding. No other marker.

## Scope conflation

- Lean versus pen-and-paper: unchanged and kept apart (first report). The §8 table has separate labels.
- Finite controls versus theorem: kept apart. The §7 paragraph says the suite "does not test h(C) = ∞", and no theorem is supported by the controls.
- Membership versus hardness: the asymmetry of the first report (F2) is removed; both parts are stated relative to the §1.3 definition in all four places.
- Definition of W[P] versus the literature's W[P]: the note states the identification rests on [1] and [2] (lines 99–100), and discloses that [1] was not re-read.
- The EMPIRICALLY VERIFIED scope (18 instances, six circuits, k = 0, 1, 2, no constants, no h = ∞) is not extended to any statement in §§2–6.

## Lean sorry graph

Not re-audited. The five Lean files have the same SHA-256 prefixes as pinned in the first report (`f2c00c0a…`, `226eec89…`, `0903fa1d…`, `1a0ccc70…`, `8e487a4b…`), so the first report's closure reading (no `sorry`, no custom axiom; core axioms only, by the 2026-12-19 run on byte-identical sources) still applies. No Lean build was run.

## Underclaims

None. The revision adopted the first report's strengthen candidates. Beyond N1 to N4, the note could cite a primary source for the W[2]-completeness of Hitting Set instead of [4], which is not a label below the evidence.

## Strengthen candidates

N1 (composition of fpt-reductions; answer preservation); N2 (empty and one-argument gates, positive copies, fan-in "at most 2" versus "binary", the inexact "ANDs … unbounded fan-in" clause, base of the induction in D); N3 (the fixed k > n instance and "as verified in §4.2"); N4 (literal wording of the referral to [1]; primary source for W[2]-completeness). Also non-blocking: §4 is not named in the Basis cell of the §6 row (F5, last bullet).

## Label drift

- Between the audited text and the target no label was strengthened. The changed labels are: the hardness premise is now stated for both parts (F2); the §6 reduction now carries PROVEN (pen-and-paper) with the cited fact separated (F4); the table's (b) row no longer says "conditional". The evidence for each is the first report's re-derivation of the unchanged mathematics plus this report's check of the changed sentences.
- Per the project rule, PROVEN is used only after an adversarial audit; the pinned text's own status paragraph still says "has not been audited" (the placeholder), which is accurate for the pinned text as written.
- No label is above its evidence. One mathematical remark carries no label (F5); no stated label is below its evidence.

## Required before CERTIFIED

1. **F5**: label the weight-convention remark (a label sentence in §1.3 or a row in §8), as in the Path forward of F5. Then re-read the changed lines only: the mathematics is confirmed and nothing needs re-derivation.
2. Replace the `{{NEEDS_UPDATE}}` paragraph (line 561) with a statement of facts. Replacing it changes the file's SHA-256, so any certification names the new bytes; the audit does not cover the new paragraph's wording. Suggested content, for the author to adapt: "This note was audited on 2026-12-20. The first audit ([report](skeptic-horn-circuit-proof-note-2026-12-20.md), text SHA-256 aec2306b…) found no mathematical defect and four wording and label findings, which the revision addresses. The revision (SHA-256 58e146ff…, commit 2a833ba9a) was re-audited ([report](skeptic-horn-circuit-proof-note-2026-12-20-2.md)); the re-audit confirmed the mathematics of the changed text and reported one labelling finding." The text of the paragraph is to follow the final verdict. The working document horn-circuit-2026-12-14.md was audited on 2026-12-14 and 2026-12-19.

N1 to N4 are optional.

## Computation record (scratch scripts were deleted at the end of the audit)

1. **Diff reconstruction.** `diff -u` of the audited copy against the target: 12 hunks; the changed-line multiset equals the supplied patch's.
2. **Lemma 3, Lemma 2, circuit D rounds** (standard library, `uv run --no-project python -I`). Random abstract instances (|P|, |Q| ≤ 3, 1 ≤ |Z| ≤ 3, up to 9 edges of the three kinds, outer pairs included); every cover enumerated by bitmask; a maximum matching by brute force; every allowance set A ⊆ roots ∪ Z; X(A) computed independently as the intersection of all closed supersets of the roots outside A (checked equal to the minimal closed set); the round iteration X⁰, X¹, … compared with it: every round's set lies in X(A), X^{|W|} = X^{|W|+1} = X(A). Lemma 2(1) (every cover respecting A misses X(A) and A is not rejected), Lemma 2(2) (C* is a cover that respects A), and Lemma 3 (both implications at once: a non-rejected A with |A| ≤ d − g exists if and only if Δ ≥ g, tested for every integer g from −3 to d + 3, so including g ≤ 0 and g > d). Runs: 1500 instances each with seeds 20261220, 7, 91, plus an earlier run of 400 (a prefix of the first stream). (d, Δ) distribution covered d from 0 to 6 with Δ < d in many cases (for example (1, 0), (2, 1), (3, 2), (5, 3)). All assertions held.
3. **Threshold circuit T.** Built as a DAG with one gate pair per (i', j'): correct on every bit vector for m ≤ 7, 0 ≤ k ≤ m + 1; gate count ≤ 2mk in every case (equality at m = k = 1; 0 gates when k = 0).
4. **Lemma 5 with the note's conventions.** About 5200 pairs (F, k) per run (1500 random circuits per run, n ≤ 4, NOT gates, constants, fan-in 1 to 3, all k from 0 to n): both implications of Lemma 5, the stronger statements "C true at weight ≤ k implies weight exactly k and F true" and "F true at weight exactly k gives C true there", and monotonicity of C. All held.
5. **Checker script.** Pinned hash equals the first report's; run with `--no-cache --no-project -B` (full output as quoted in F3) and with the literal `uv run python scripts/check_horn_circuit_reduction.py` from the repository root (first three output lines compared); I read the source in full (418 lines). I did not mutation-test it.
6. **Library and PDF.** a listing of the project's document library, `docs search --corpus hmpr21-parameterised-counting-in-logspace`, `docs show` (chunks `A6YATW`, `XAW1PZ`); `pdftotext -layout` on the local PDF for page markers, authors, article number and page range.
7. **Process note.** One stray no-op invocation of bare `python3 -c 1` (output discarded) was made while checking file hashes, before I noticed it; it read and wrote nothing. All of my own scripts used `uv run --no-project python -I`; the checker script was run as described in item 5. No git command, no Lean build, no edit of the target or of any repository file other than this report. The report is not committed (git was off limits).

## What I did not check

- **Text outside the 12 hunks**: rests on the first report (re-derivations of Lemmas 1, 2(2), 4, the rest of Lemma 5's proof, the dual circuit, §4, the Proposition, Theorem (b)). I did not redo them.
- **Flum–Grohe [1]**: not in the library and not read. The W[P] definition, the weight convention and the circuit conventions are not verified against the book; the note's claims are relative to the §1.3 definition, and the note says so.
- **Lean**: no build; axioms rest on the 2026-12-19 run on byte-identical sources (hashes re-compared).
- **Note [3]**: header level only (first report).
- **Hitting Set W[2]-completeness** beyond the sentence in [4].
- **DOIs and URLs** of [2] and [4] were not fetched; the library's local copies were used.
- **The checker script** was run and read, not mutation-tested.
- **The staged public copies** of the note and README were not examined.
- **Polynomial-time claims**: argued by hand and observed on small instances; no asymptotic measurement.
