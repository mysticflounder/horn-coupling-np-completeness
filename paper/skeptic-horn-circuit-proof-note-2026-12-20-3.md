# Math Skeptic Audit (third, narrowest pass): the W[P] Horn proof note, revision of 2026-12-20

**Target**: [horn-circuit-proof-note-2026-12-20.md](horn-circuit-proof-note-2026-12-20.md) (586 lines; the coordinator reports commit `828ae82b0`; I ran no git command and did not check the commit)
**Target SHA-256 (verified before reading, and pinned)**: `b58f871bde846855571b0843bb4840d137c199bfc0585583fb8d2f7b0b34915a`
**Previous text**: SHA-256 `58e146ff74fecbf4b50422dd65f868091a86496bd1df672eedcb6ec884e6e7ae` (copy `proofnote-58e146ff.md`: same hash)
**Earlier reports**: [first](skeptic-horn-circuit-proof-note-2026-12-20.md) (text `aec2306b…`, NEEDS WORK, F1–F4), [second](skeptic-horn-circuit-proof-note-2026-12-20-2.md) (text `58e146ff…`, NEEDS WORK, one blocking finding F5)
**Other files pinned**: `scripts/check_horn_circuit_reduction.py` `0cd1ae34f7dea6d3…`; `lean/ModularSchur/TauHornFormal.lean` `f2c00c0a…`, `TauHornReduction.lean` `226eec89…`, `TauProjectedHitting.lean` `0903fa1d…`, `TauHornAudit.lean` `1a0ccc70…`, `Basic.lean` `8e487a4b…` (all six re-hashed today and equal to the prefixes pinned in the first and second reports)
**Date**: 2026-12-20
**Verdict**: **CERTIFIED for the pinned text b58f871b…** (scope below)
**Blocking findings**: 0. Non-blocking: 3 STRENGTHEN CANDIDATE observations (N1 to N3); N2 is the one a careful author may want to fix.
**Claims audited**: 7 ledger entries of changed text (7 confirmed at the stated label; 0 downgraded, 0 upgraded, 0 to restate, 0 to clarify); the re-check of the second report's F5 (OK), N1 (partly adopted) and N3 (adopted); the whole-target prose-rule scan (clean).

## Scope

- **Covered.** The four changed hunks, read in the context of the full target. I rebuilt the diff myself (`diff -u` of `proofnote-58e146ff.md` against the target, no git): 4 hunks, and the changed lines are identical to the supplied `proofnote-diff2.patch`. The hunks are: the sentence that fixed-parameter reductions compose (lines 86–87); the proof that the exactly-k and at-most-k versions of WCS reduce to each other (lines 94–103); the k > n sentence in the proof of Theorem (b) (line 504); the new row of the §8 table (line 564). In addition, the prose-rule scan over the whole target.
- **Not redone.** Everything else is byte-identical to the text of the second report and rests on the first and second reports. The verdict for those parts is inherited from them (no mathematical defect found there; their non-blocking candidates N2 and N4 of the second report are unchanged by this revision and remain optional).
- **The `{{NEEDS_UPDATE}}` marker** (line 569) is a placeholder for these audits' outcome and is not a finding. It is the only remaining edit; replacing it changes the file's SHA-256, so the pin b58f871b… will no longer name the new file.

## Summary

The blocking finding of the second report (F5, the weight-convention remark with no label and no row) is resolved: the remark now carries "**PROVEN (pen-and-paper)**" in the text (line 96), a proof of both directions (lines 96–103), and a row in the §8 table (line 564) with one label and the basis "§1.3 and Lemma 5". I re-derived both directions, checked them by computation, and checked the case k > n. Both directions are correct; the threshold circuit that the remark invokes is the circuit T(k; x_1…x_n) defined in the proof of Lemma 5, which is the constant 0 for k > n, so the second direction holds for every k ≥ 0. The sentence on composition is correct as a standard property of the notion defined in the same paragraph. The k > n sentence in the proof of Theorem (b) is correct. The whole-target scan finds none of the banned or weasel words.

Three non-blocking wording points remain (N1 to N3). The one with content: the direction "add k inputs that no gate reads" outputs a circuit of size at least k, so for a k that is exponential in the bit length of the instance it is a fixed-parameter reduction (time O(|F| + k)) but not a polynomial-time one, while line 86 says "Every reduction in this note runs in polynomial time" (N2).

## Claim ledger (changed text; line numbers refer to the pinned target)

| ID | Location | Claim | Stated label | Supported label | Verdict |
|----|----------|-------|--------------|-----------------|---------|
| L1 | 86–87 | "Fixed-parameter reductions compose: the parameter bounds compose, and so do the running times." | none (property of the notion defined at lines 83–86) | PROVEN (pen-and-paper) as a standard property; no row needed (F3) | OK; N3 |
| L2 | 95–100 | The two conventions reduce to each other, "PROVEN (pen-and-paper)"; from at most k to exactly k, add k unread inputs: an assignment of weight w ≤ k satisfying F extends by setting k − w added inputs to 1; an assignment of weight exactly k of the new circuit has weight at most k on the inputs of F | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) | OK; N1, N2 |
| L3 | 100–103 | From exactly k to at most k, conjoin the threshold circuit "at least k inputs are 1" of Lemma 5: weight at most k and satisfying the conjunction gives weight at least k, so exactly k, and F true; weight exactly k and F true gives the conjunction true | PROVEN (pen-and-paper) | PROVEN (pen-and-paper), for every k ≥ 0 including k > n | OK |
| L4 | 103–107 | "With W[P] defined as … WCS is W[P]-hard …; Both parts therefore hold for W[P] as defined here" (unchanged text, now preceded by the proved remark) | PROVEN, relative to §1.3 | PROVEN (pen-and-paper), relative to §1.3 | OK (second report's L7) |
| L5 | 504 | "(the fixed instance for k > n has one support pair and satisfies all four)" | PROVEN | PROVEN (pen-and-paper) | OK |
| L6 | 564 | Row "§1.3: the weight-exactly-k and weight-at-most-k versions of WCS reduce to each other \| PROVEN (pen-and-paper) \| §1.3 and Lemma 5" | table row | one label; matches the label sentence at line 96; basis correct | OK |
| L7 | whole target | Prose rules | n/a | no occurrence of the banned or weasel words | OK |

## Findings

### F1: the §1.3 proof that the exactly-k and at-most-k versions reduce to each other
- **Pass**: negative, then positive
- **Location**: `docs/proofs/horn-circuit-proof-note-2026-12-20.md:94-103`
- **Quote**: "The two conventions (weight exactly k, weight at most k) reduce to each other, which is **PROVEN (pen-and-paper)** as follows. From at most k to exactly k, add k inputs that no gate reads: an assignment of weight w ≤ k that satisfies F extends, by setting k − w of the added inputs to 1, to an assignment of weight exactly k that satisfies the new circuit, and an assignment of weight exactly k of the new circuit has weight at most k on the inputs of F. From exactly k to at most k, conjoin the threshold circuit "at least k inputs are 1" of Lemma 5 to F: an assignment of weight at most k that satisfies the conjunction has weight at least k, so exactly k, and satisfies F; an assignment of weight exactly k that satisfies F satisfies the conjunction."
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**:
  - *At most k to exactly k.* The map is (F, k) ↦ (F', k), where F' has the n inputs of F and k further inputs that no gate reads, and the same output node. Forward: let x satisfy F with weight w ≤ k. Since k − w ≤ k, setting k − w of the k added inputs to 1 gives an assignment of weight w + (k − w) = k on F'. F' computes F on the first n inputs, so it is satisfied. Backward: a satisfying assignment of F' of weight exactly k restricts to the first n inputs with weight at most k (the added inputs contribute the rest), and F computes the same value there, so F is satisfied at weight at most k. The parameter is k in both instances.
  - *Exactly k to at most k.* The map is (F, k) ↦ (F AND T(k; x_1…x_n), k). T(k; x_1…x_n) is the circuit defined in the proof of Lemma 5 (lines 253–263): it is true on a bit vector if at least k of the bits are 1 and false otherwise, proved there by induction on the number of bits for every integer j ≥ 0, with T = constant 1 for j = 0 and constant 0 for j > i. Forward: an assignment of weight exactly k that satisfies F has T true (weight k ≥ k), so the conjunction is true at weight k ≤ k. Backward: an assignment of weight at most k that satisfies the conjunction has T true, hence weight at least k, hence exactly k, and F true. This is the same step as the last sentence of the proof of Lemma 5 (lines 273–276).
  - *The threshold circuit is the one of Lemma 5.* The text invokes "the threshold circuit 'at least k inputs are 1' of Lemma 5". The statement of Lemma 5 has no threshold circuit; it is defined in the proof (lines 253–263) and used in line 266 as T(k; x_1…x_n), which is the circuit invoked. It does not depend on §1.3, so there is no circularity (Lemma 5 is used by Theorem (b) and now by this remark, and nothing in Lemma 5's proof uses the remark).
  - *The case k > n.* The remark does not assume k ≤ n. For the second direction, T(k; x_1…x_n) with k > n is the constant 0 (the case j > i of the definition, lines 253–254), so the conjunction is unsatisfiable, which is the correct answer: an assignment of n inputs cannot have weight exactly k. The "at least k" reading is also correct for k = 0 (constant 1) and n = 0. For the first direction, k > n is also correct (the argument above uses only w ≤ k), but see N2 for the size of the output.
  - *Computation* (standard library, `uv run --no-project python -I`): 10,730 pairs (circuit, k) from 1,800 random circuits (n ≤ 4, NOT gates, constants, fan-in 1 to 3, n = 0 included) and every k from 0 to n + 3: the answer of the at-most-k problem on (F, k) agrees with the answer of the exactly-k problem on (F', k) with k unread inputs added, and the answer of the exactly-k problem on (F, k) agrees with the answer of the at-most-k problem on (F AND T(k; x), k); every satisfying assignment of the conjunction of weight at most k has weight exactly k. All held.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK**. The label sentence, the proof and the table row now agree; the finding F5 of the second report is resolved.
- **Path forward**: none required. Optional wording points: N1 (the first direction's second clause), N2 (range and size of k).

### F2: the new status-table row and its label
- **Pass**: negative
- **Location**: `:564`; `:96`
- **Quote**: "| §1.3: the weight-exactly-k and weight-at-most-k versions of WCS reduce to each other | PROVEN (pen-and-paper) | §1.3 and Lemma 5 |"
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: The row has one label and matches the label sentence at line 96 ("which is **PROVEN (pen-and-paper)** as follows"). The basis names the two places the argument uses: §1.3 (the proof) and Lemma 5 (the threshold circuit and its correctness). I re-ran the coverage inventory of the second report's F5 against the table after the edit: Theorem (a), Theorem (b), §6, the weight-convention remark, the finite controls, the Lean results and the modular Schur arithmetic each have a row with one label; the lemmas, the dual circuit, §4, the Proposition and the circuit D are named in the Basis cells; the completeness sentence is the conjunction of rows (a) and (b); the remark that the instances of (b) are not restricted further rests on §4, which row (b) names; [3] is a pointer listed under References; §4.3 says it is not used by §5 and is narrative. The composition sentence is ruled on in F3.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK**
- **Path forward**: none.

### F3: "Fixed-parameter reductions compose: the parameter bounds compose, and so do the running times."
- **Pass**: negative
- **Location**: `:86-87`
- **Quote**: "Fixed-parameter reductions compose: the parameter bounds compose, and so do the running times."
- **Stated label**: none
- **Evidence present**: The sentence is correct for the notion defined at lines 83–86. Let (x, κ) ↦ (x', κ') have κ' ≤ p₁(κ) and run in time f₁(κ)·poly(|x|), so |x'| ≤ f₁(κ)·poly(|x|); let (x', κ') ↦ (x'', κ'') have κ'' ≤ p₂(κ') and run in time f₂(κ')·poly(|x'|). With p₂ and f₂ replaced by their running maxima (non-decreasing), κ'' ≤ p₂(p₁(κ)), and the total time is at most f₁(κ)·poly(|x|) + f₂(p₁(κ))·poly(f₁(κ)·poly(|x|)), which has the form f(κ)·poly(|x|). The sentence is used for one step: "WCS is W[P]-hard, and part (b) follows by reducing WCS to HG" (lines 103–105), where a reduction from an arbitrary problem of W[P] to WCS is composed with the reduction from WCS to HG. Part (a) needs no composition. **Ruling on table coverage**: I treat this sentence as a property of the notion of fixed-parameter reduction, defined in the same paragraph and taken with the definition of W[P] from the literature (abstract lines 16–18; lines 106–107), and not as a result of the note; it therefore needs no row of its own. The remark of F1 differs: it is a construction of the note (adding unread inputs, conjoining T) with a proof, and the second report treated it as a claim for that reason. If the author wants a closed table, one row "fixed-parameter reductions compose" would cost nothing.
- **Actual label**: PROVEN (pen-and-paper), as a standard property of the notion; supported as worded
- **Verdict**: **OK**; N3 records what the sentence leaves implicit.
- **Path forward**: none required.

### F4: the k > n sentence in the proof of Theorem (b)
- **Pass**: negative
- **Location**: `:497-505`
- **Quote**: "The instances satisfy restrictions 1 to 4 of §1.2, as verified in §4.2 (the fixed instance for k > n has one support pair and satisfies all four)."
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: The fixed instance (lines 498–499) has W = {w}, Z = {z} and one support pair {w, z}. Restriction 1 (no outer pairs): there is no other edge. Restriction 2: the support graph is the single edge {w, z}, a path with two vertices and one outer vertex, so alternation of outer types is vacuous. Restriction 3: no full triple exists, and no pair of vertices lies in two edges. Restriction 4: w and z each lie in one edge. d = |W| − ν = 1 − 1 = 0; the covers {w}, {z}, {w, z} have gains 0, 0, −1, so Δ = 0 and the question g = 1 is answered no, as required for k > n. The parenthesis states the instance, the property and the count that justify "satisfies all four", so the sentence is no longer inexact for that instance (N3 of the second report resolved).
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK**
- **Path forward**: none.

### F5: prose rules over the whole target
- **Pass**: negative
- **Location**: whole target (586 lines)
- **Evidence present**: Case-insensitive search for: equivalent, equivalence, logically the same, iff, exactly when, if and only if, ⇔, ↔, ⟺, precisely when, clearly, obvious(ly), trivial(ly), it follows, one can show, can show, without loss, WLOG, similarly, should, likely, presumably, naturally, simply, easily, immediate, straightforward, routine, standard, well-known, evidently, of course, essentially, merely, just, seems, appears to, we believe, follows, directly, necessarily, clear, surely, conditional, note that.
  - **Banned words** ("equivalent", "equivalence", "logically the same", prose "iff", "exactly when"): none. Line 10, "the number is the same for every maximum matching", says a number does not depend on the matching.
  - **Weasel words**: none. Hits, all descriptive: line 96 "as follows" (introduces the proof; not "it follows"); line 104 "part (b) follows by reducing WCS to HG" (a stated reduction); line 358 "directly" ("reads true occurrences of ρ_i directly", a description of the construction); line 532 "Python standard library". The one "Likewise" (line 319) is inside the statement of Forcing; its proof treats the second case separately. No unjustified WLOG, no unspecified "similarly".
  - **Markers**: one `{{NEEDS_UPDATE}}` at line 569 (the verification-status placeholder, not a finding); no other marker.
  - **New text**: the added sentences (lines 86–87, 95–103, 504, 564) contain none of these words.
- **Actual label**: n/a
- **Verdict**: **OK**
- **Path forward**: none.

### N1: the first direction's second clause omits that satisfaction is preserved (non-blocking)
- **Pass**: negative
- **Location**: `:97-100`
- **Quote**: "and an assignment of weight exactly k of the new circuit has weight at most k on the inputs of F"
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: The clause states the weight half of the backward direction. The half that the restriction of a satisfying assignment of the new circuit satisfies F is left to the words "add k inputs that no gate reads" (the new circuit computes F on the inputs of F); it is stated in neither clause. The statement as written is true and the omitted step is the construction itself, so the proof is complete for a reader who supplies it. Same class as the compressed steps recorded as STRENGTHEN CANDIDATE in the first report (F8, F12).
- **Actual label**: PROVEN (pen-and-paper); the label is supported
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: "an assignment of weight exactly k that satisfies the new circuit restricts to an assignment of weight at most k that satisfies F".

### N2: range and size of k in the conversions, against "Every reduction in this note runs in polynomial time" (non-blocking)
- **Pass**: negative
- **Location**: `:81-86`, `:95-100`
- **Quote**: "Every reduction in this note runs in polynomial time." (line 86) and "add k inputs that no gate reads" (lines 96–97)
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: The note defines WCS for "an integer k" and does not say how k is encoded or that 0 ≤ k ≤ n. The first direction outputs a circuit with n + k inputs, so its size and running time are O(|F| + k). If k is written in binary and is exponential in |F|, this is not polynomial in the length of the instance. It is a fixed-parameter reduction under the definition at lines 83–86 (time O(|F| + k) is of the form f(κ)·poly with f(κ) = κ + 1, and the parameter is unchanged), so the remark, which says the conventions "reduce to each other" in the sense of that definition, and the label are unaffected. The blanket sentence "Every reduction in this note runs in polynomial time" is exact for every reduction used by (a), (b) and §6 (Lemma 5 takes k ≤ n, and Theorem (b) handles k > n by a fixed instance), and it is exact for the conversions if k is encoded in unary or if k ≤ |F| is assumed; it is not exact for this one conversion in the corner of a binary k that is exponentially larger than |F|. The second direction has no such issue (T(k; x) has size O(nk) for k ≤ n and is a constant for k > n). A negative k is not covered by either direction (T is defined for j ≥ 0). The ambiguity is in the unstated encoding of k, which is why I record it as a wording point and not as a false statement. This is the one point of this report that a careful author may want to fix.
- **Actual label**: PROVEN (pen-and-paper) as a fixed-parameter reduction; the label is supported
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: either say that k is written in unary (or restrict WCS to 0 ≤ k), or add "when k > n, output F with n unread inputs added and the parameter n" to the first direction (an assignment of weight w ≤ n extends by n − w ones to weight exactly n; the answer for k > n is unchanged because every assignment of F has weight at most n ≤ k, and the new parameter n is at most k), or weaken line 86 to "Every reduction in this note except the first conversion of this paragraph runs in polynomial time". The author decides.

### N3: what the composition sentence leaves implicit (non-blocking)
- **Pass**: negative
- **Location**: `:83-87`
- **Quote**: "A fixed-parameter reduction maps an instance with parameter κ to an instance whose parameter is at most a function of κ, in time f(κ) times a polynomial in the input size. … Fixed-parameter reductions compose: the parameter bounds compose, and so do the running times."
- **Stated label**: none
- **Evidence present**: The derivation of F3 needs three things that the sentence does not state: the bounding functions are taken non-decreasing (replace them by running maxima), the size of the intermediate instance is at most its construction time, and f is computable. The definition also does not state that a reduction maps yes-instances to yes-instances and no-instances to no-instances (the proofs of the note do prove "the answers agree in both directions"). This is the part of the first report's N1 that the author did not adopt; it is optional.
- **Actual label**: n/a (definition-level wording)
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: "a reduction maps yes-instances to yes-instances and no-instances to no-instances, and the functions f and the parameter bound are computable and non-decreasing".

## Disposition of the second report's findings

| Second report | Revision | Re-check |
|---|---|---|
| F5 (blocking): weight-convention remark with no label and no row | label sentence (line 96), proof of both directions (lines 96–103), table row (line 564) | resolved: OK (F1, F2 above) |
| N1: composition of fpt-reductions; answer preservation, computable f | composition sentence added (lines 86–87); answer preservation and computability not added | composition: OK (F3); remainder optional (N3 above) |
| N2: residual circuit conventions (empty and one-argument gates, positive copies, fan-in "at most 2", the "ANDs … unbounded fan-in" clause) | not changed | optional, unchanged |
| N3: k > n instance and "as verified in §4.2" | parenthesis added (line 504) | resolved: OK (F4 above) |
| N4: referral wording [1] | not changed | optional, unchanged |

## Weasel words

See F5 above. None of the banned words occurs; none of the weasel words occurs in a proof context.

## Scope conflation

- The new row's label is PROVEN (pen-and-paper) for a statement about reductions between two versions of WCS. It is not used to support the statement that the §1.3 class is the W[P] of the literature, which the note still places on [1] and [2] (lines 106–107).
- Lean versus pen-and-paper, finite controls versus theorem, and membership versus hardness: unchanged from the second report.

## Lean sorry graph

Not re-audited. The five Lean files were re-hashed and equal the prefixes pinned in the first and second reports; the first report's closure reading (no `sorry`, no custom axiom; core axioms only, by the 2026-12-19 run on byte-identical sources) applies. No Lean build was run.

## Underclaims

None.

## Strengthen candidates

N1 (satisfaction clause in the first direction); N2 (range and encoding of k; size of the first direction against line 86); N3 (proviso, answer preservation and computability for the composition sentence). Optional and unchanged from the second report: its N2 and N4, and a primary source for the W[2]-completeness of Hitting Set.

## Label drift

- Changes from the text of the second report: the weight-convention remark gained the label PROVEN (pen-and-paper) with its proof and a table row; no label was strengthened or weakened elsewhere. The evidence for the new label is F1 above (hand derivation of both directions and the computation).
- The pinned text's status paragraph (the placeholder) still says "has not been audited"; this is accurate for the pinned text as written and is the only remaining edit.
- No label is above its evidence. No label is below its evidence.

## Required before CERTIFIED

Nothing. **CERTIFIED for the pinned text b58f871b…** is final for the bytes with that SHA-256.

The `{{NEEDS_UPDATE}}` placeholder (line 569) is the only remaining edit. Replacing it changes the file's SHA-256, so the pin b58f871b… will no longer name the new file; these audits do not cover the replacement paragraph's wording, so it is to state facts only and to name the audited text by its pinned SHA-256 (b58f871b…), not by the new file's. Suggested content, for the author to adapt: "This note was audited on 2026-12-20 in three passes ([first](skeptic-horn-circuit-proof-note-2026-12-20.md), text SHA-256 aec2306b…; [second](skeptic-horn-circuit-proof-note-2026-12-20-2.md), text SHA-256 58e146ff…; [third](skeptic-horn-circuit-proof-note-2026-12-20-3.md), text SHA-256 b58f871b…). The first two reported wording and label findings, which the revisions address; the third found no blocking finding in the changed text and certified that text. The working document horn-circuit-2026-12-14.md was audited on 2026-12-14 and 2026-12-19." N1 to N3 are optional.

## Computation record (scratch scripts were deleted at the end of the audit)

1. **Diff reconstruction.** `diff -u` of the previous text against the target: 4 hunks; the changed-line multiset equals the supplied patch's (both counted 4 hunks).
2. **Weight-convention conversions** (standard library, `uv run --no-project python -I`; three runs of 600 random circuits, seeds 1, 20261220, 77; n from 0 to 4; NOT gates, constants, fan-in 1 to 3; every k from 0 to n + 3): 10,730 pairs. Direction 1: the answer for (F, k) at weight at most k agrees with the answer for (F with k unread inputs added, k) at weight exactly k. Direction 2: the answer for (F, k) at weight exactly k agrees with the answer for (F AND T(k; x), k) at weight at most k, with T the recursive circuit of Lemma 5 (constant 0 for k > n, constant 1 for k = 0); every satisfying assignment of the conjunction of weight at most k has weight exactly k. All assertions held.
3. **Theorem (b), k > n instance.** Checked by hand (F4): one support pair, d = 0, Δ = 0, restrictions 1 to 4.
4. **Hashes.** The checker script and the five Lean files re-hashed; equal to the pins of the earlier reports.
5. **Prose-rule scan.** `grep` over the whole target (F5).
6. **Process note.** No bare Python was used; the one script ran under `uv run --no-project python -I`. No git command, no Lean build, no edit of the target or of any repository file other than this report. The report is not committed (git was off limits).

## What I did not check

- **Text outside the four hunks**: rests on the first and second reports; not redone.
- **The commit `828ae82b0`**: no git command was run; I verified only the SHA-256 given.
- **Flum–Grohe [1]**: not in the library and not read. The weight convention and circuit conventions of the literature's W[P] are not verified against the book; the note's claims are relative to the §1.3 definition, and the note says so (lines 106–107).
- **Lean**: no build; axioms rest on the 2026-12-19 run on byte-identical sources (hashes re-compared).
- **Note [3]**, Hitting Set W[2]-completeness beyond [4], DOIs and URLs, the staged public copies: as in the earlier reports.
