# Math Skeptic Audit (fifth, scoped pass): the revised §1.3 running-time passage and the nonnegative-k definition of WCS

**Target**: [horn-circuit-proof-note-2026-12-20.md](horn-circuit-proof-note-2026-12-20.md) (594 lines; read from the working tree, which equals `HEAD`)
**Target SHA-256 (verified with `shasum -a 256` before reading, and pinned)**: `49efe110c281b41268df0d2fad85ff0d30f539ab4e7f584264f74436266bdcfd` (the coordinator's copy `wp-candidate5.md` has the same hash)
**Text audited in pass 4**: SHA-256 `6edf9f68e6d5283092c64847244fb81b2b5136740baf06c4116d35aa0a24b2fe`, reconstructed by `git show HEAD~1:docs/proofs/horn-circuit-proof-note-2026-12-20.md` (re-hashed: equal to the pin of the fourth report)
**Text certified in pass 3**: SHA-256 `b58f871bde846855571b0843bb4840d137c199bfc0585583fb8d2f7b0b34915a` (copy `wp-certified-old.md`; re-hashed, equal)
**Earlier reports**: [first](skeptic-horn-circuit-proof-note-2026-12-20.md), [second](skeptic-horn-circuit-proof-note-2026-12-20-2.md), [third](skeptic-horn-circuit-proof-note-2026-12-20-3.md), [fourth](skeptic-horn-circuit-proof-note-2026-12-20-4.md) (not modified by this pass)
**Date**: 2026-12-20
**Verdict**: **CERTIFIED for the pinned text 49efe110…** (scope below).
**Blocking findings**: 0. Non-blocking: 1 CLARIFY (N1: §6 still says "an integer k"; a one-word change is recommended, and is not required for the label) and 3 STRENGTHEN CANDIDATE (N2 to N4).
**Claims audited**: 8 ledger entries of changed text (8 confirmed at the stated label; 0 downgraded, 0 upgraded, 0 to restate, 1 to clarify (N1), 3 strengthen candidates (N2 to N4)); plus the disposition of the six non-blocking points of the fourth report and a re-check of the use of k in every statement of §§1.3 to 6.

## Scope

- **Covered.** The three changed places and nothing else: line 81 (the definition of WCS), the passage in lines 86 to 93, and the §8 table row (line 572). I re-derived the truth of the passage against the body, checked what the restriction "nonnegative integer k" does to every statement and proof that uses k (including the second conversion, Lemma 5, the k > n case, the proof of Theorem (a) and §6), checked how §4 and §6 use the construction I(C, k), and scanned the whole target for the banned and weasel words.
- **Not redone.** All other text is byte-identical to the text of the fourth report (diff below) and rests on the first four reports. The closing `{{NEEDS_UPDATE}}` paragraph (line 577) is a placeholder and is not audited. No Lean build; Flum–Grohe [1] not read.

## Diff

1. **Against the pass-4 text** (`diff -u` of `git show HEAD~1:…` against the target; no git command changed anything): two hunks (`@@ -78,17 +78,19 @@` and `@@ -567,7 +569,7 @@`) containing three changes, and nothing else differs.
   - Line 81: "an integer k" becomes "a nonnegative integer k" in the definition of WCS.
   - Lines 86–93: the passage of the fourth report (old lines 86 to 91 of that text) is replaced by the revised passage.
   - One table row (old line 570, new line 572): replaced by the revised row.
   The file grows from 592 to 594 lines (the hunk header of the first two changes is `@@ -78,17 +78,19 @@`).
2. **Against the pass-3 certified text** (`wp-certified-old.md`): two hunks. One covers line 81 and the passage (lines 78–96 of the target); the other is one added table row (line 572). The only differences are therefore the changes to line 81 and to lines 86–93, plus the one table row, as the coordinator described.
3. **Passage versus the wording proposed in the fourth report.** I compared the whitespace-normalized text of lines 86–93 (from "Every reduction in §§1.3 to 6" to "(§1.3 and §§2 to 6).") with the replacement text given under "Required before CERTIFIED" in the fourth report: **they are identical, word for word**. The Basis cell of the row ("§1.3 (the two conversions), §2 (the map to D), Lemma 5, the size statement of §4, the proof of Theorem (b), §6") is identical to the one proposed, and the claim cell carries the same exception list as the passage. The passage therefore is the text whose truth I argued in the fourth report; this pass re-derives that truth independently of the fourth report's ruling (F2, F3).

## Summary

The revised passage is true as written, the restriction of WCS to nonnegative k leaves every statement and proof of §§1.3 to 6 correct, and the only place where a negative k could still be read into the text is the Hitting Set definition in §6 ("an integer k"). Details:

- **The three named maps are exactly the ones whose cost grows with k.** The first conversion adds k inputs, and the construction I(C, k) of §4 and the reduction of §6 have R = k + 1 copies. Every other reduction in §§1.3 to 6 is polynomial in the input size with k and g in binary (F2). No further reduction grows with k or g.
- **Naming I(C, k) is consistent with §4 and §6** (F3). The passage calls it "the construction", lists it with the two reductions as running in time polynomial in the input size and k, and §6 itself says "the construction also reduces that problem to HG". The Proposition of §5 does not use k ≤ n, so §6 may apply the construction for every k ≥ 0; I checked this on five instances with k > n.
- **WCS with k ≥ 0** (F4): Lemma 5 (0 ≤ k ≤ n), §4 (k ≥ 0), the proof of Theorem (b) (k > n, else 0 ≤ k ≤ n), both conversions and the proof of Theorem (a) (outputs k = d − g ≥ 0, and fixed instances with k = 0 exist) use only k ≥ 0. No statement uses a negative k.
- **§6** (N1): "an integer k" for Hitting Set admits k < 0, where §4 ("Let k ≥ 0") does not define I(C, k). A one-word change, "a nonnegative integer k", is recommended: the label is supported without it, and with it "for every k" (lines 88–89) agrees with lines 81 and 301. The fourth report's N3 did not name this place in its Location line (F5). On the standard reading that a parameter is a natural number, the passage's label is supported without the change, so the finding does not block.
- The passage carries one label, the row carries one label and agrees with the body, and no banned or weasel word occurs in the changed text or elsewhere.

## Claim ledger (changed text; line numbers refer to the pinned target)

| ID | Location | Claim | Stated label | Supported label | Verdict |
|----|----------|-------|--------------|-----------------|---------|
| C1 | 81 | WCS: "a Boolean circuit F with n inputs and a nonnegative integer k"; the parameter is k | definition | n/a (definition); consequences checked in F4 | OK |
| C2 | 86 | "Every reduction in §§1.3 to 6 of this note is a fixed-parameter reduction." | PROVEN (pen-and-paper), by line 92 | PROVEN (pen-and-paper) | OK; N1 (§6, k < 0), N2 |
| C3 | 86–90 | The first conversion, the construction I(C, k) of §4 and the reduction of §6 "run in time polynomial in the input size and k" | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) | OK |
| C4 | 89–90 | "that is polynomial in the input size if k is written in unary or k is at most the input size" | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) | OK |
| C5 | 90–91 | "Every other reduction in §§1.3 to 6 runs in time polynomial in the input size." | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) | OK |
| C6 | 91–93 | Label sentence and pointer "each where the reduction is given (§1.3 and §§2 to 6)" | PROVEN (pen-and-paper) | label supported; the pointer now names every section that gives one of the reductions | OK |
| C7 | 572 | The §8 row: one label; claim cell and Basis cell agree with lines 86 to 93 | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) | OK |
| C8 | whole target | Prose rules (banned and weasel words); consistency with every other time or size statement | n/a | clean | OK |

## Findings

### F1: the diffs are the described ones
- **Pass**: negative
- **Location**: whole file
- **Evidence present**: see "Diff" above. Hashes verified: target `49efe110…`, `HEAD~1` text `6edf9f68…`, certified copy `b58f871b…`. Against the pass-4 text there are two hunks (`@@ -78,17 +78,19 @@`, containing the changes at line 81 and at lines 86–93, and `@@ -567,7 +569,7 @@`, the table row); against the pass-3 text there are two hunks (`@@ -78,12 +78,19 @@`, line 81 with the passage, and `@@ -562,6 +569,7 @@`, the added table row). Nothing outside these places changed, including the `{{NEEDS_UPDATE}}` paragraph.
- **Verdict**: **OK**

### F2: the revised passage is true as written for every reduction in §§1.3 to 6
- **Pass**: negative, then positive
- **Location**: lines 86–93
- **Quote**: "Every other reduction in §§1.3 to 6 runs in time polynomial in the input size." (lines 90–91)
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: The changed lines are 81, 86–93 and 572 only, so the body that the fourth report's F2 analyzed (the reductions R1 to R8, their costs and parameter bounds) is unchanged, byte for byte. I re-read each reduction against the body and re-derived the cost, again with k, g and every integer in binary:

  | Reduction (where given) | Cost | Grows with k or g? | In the passage |
  |---|---|---|---|
  | Theorem (a): (instance, g) ↦ (D, d − g) (§2, lines 207–235) | polynomial; g is only compared with 0 and d, g ≤ 0 and g > d give fixed instances; d − g ∈ [0, d − 1] | no | "every other" |
  | Lemma 5 (§3, 0 ≤ k ≤ n) | \|F'\| ≤ 2\|F\|; thresholds of at most 2nk gates, n + 1 of them: O(n²k) ≤ O(n³) because k ≤ n ≤ \|F\| | k only through k ≤ n | "every other" |
  | first conversion (§1.3, lines 103–107) | adds k inputs: Θ(\|F\| + k) | yes (linear in k) | named, with the unary remark |
  | second conversion (§1.3, lines 107–110) | conjoins T(k; x_1…x_n): at most 2nk gates for k ≤ n, the constant 0 for k > n (the base case "constant 0 for j > i", lines 261–262) | no (constant for k > n) | "every other" |
  | construction I(C, k) (§4) | O(R·(n + size of C)) with R = k + 1 (line 379) | yes (linear in k + 1) | named |
  | Theorem (b): (F, k) ↦ (I(C, k), g = 1) (§5, lines 504–512) | k > n: one fixed instance after one comparison; k ≤ n: R ≤ n + 1 and \|C\| = O(\|F\| + n³), so O(n\|F\| + n⁴) | k only through k ≤ n | "every other" |
  | §6: Hitting Set ↦ (I(C, k), g = 1) (lines 514–525) | C has at most Σ\|E_ℓ\| + m binary gates; I(C, k) as above, with no k > n case | yes (linear in k + 1) | named |

  - **The three named maps are the ones that grow with k, and the named costs are exact.** First conversion: Θ(\|F\| + k). I(C, k) and §6: O((k + 1)·(n + size of C)), and Ω(k + 1) because the R root paths alone have R roots. Example family showing that no further exception is needed and that these are needed: Theorem (b) with k = 2^m and small n gives a constant output; the first conversion with F fixed and k = 2^m, and I(C, k) with one input and no gate and k = 2^m, have more than 2^m inputs or initial nodes in an input of O(m) bits. I(C, k) has size 134 + 136(R − 1) for a fixed random circuit (n = 4, 8 gates, R = 1 to 11), measured in the fourth pass with the checker script; the script has the same SHA-256 prefix `0cd1ae34f7dea6d3…`.
  - **No other map grows with k or g.** The places where k occurs as a size parameter, other than the three, are Lemma 5, the second conversion and Theorem (b), and in all three k ≤ n (or a constant output for k > n). g occurs only in Theorem (a), where it is compared with 0 and d.
  - **The three named maps are fixed-parameter reductions** under the definition at lines 83–86, with f(κ) = c(κ + 1) and new parameters k, k + 1 and k + 1; a polynomial p(\|x\|, k) of degree D is at most A(k + 1)^D(\|x\| + 1)^D, so "polynomial in the input size and k" is of the form f(κ)·poly(\|x\|). All others have f = 1 and new parameters d − g ≤ d − 1, k, k, k + 1 (0 for k > n), and k. The step is not written in the note (N2).
  - **The unary remark** is true: with k in unary, \|x\| ≥ k, so a polynomial in \|x\| and k is a polynomial in \|x\|; likewise if k ≤ \|x\|.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK** (C2, C3, C4, C5)

### F3: naming the construction I(C, k) is consistent with how §4, §5 and §6 use it
- **Pass**: negative
- **Location**: lines 87–89; §4 (line 301); §5 (Proposition, Theorem (b)); §6 (lines 514–525)
- **Evidence present**:
  - **The wording.** The passage does not call I(C, k) a reduction. It lists "the construction I(C, k) of §4, whose output has size proportional to k + 1" as one of three maps that run in time polynomial in the input size and k. Under either reading of "reduction" the passage is true. If the construction is not a reduction, listing it is a harmless exception. If it is one, (C, k) ↦ (I(C, k), g = 1) is a fixed-parameter reduction: the parameter becomes d = k + 1 (line 301), the time is O((k + 1)(n + size of C)), and the answers agree in both directions by the Proposition of §5 (h(C) ≤ k gives Δ = R − h(C) ≥ 1, and Δ ≥ 1 gives h(C) ≤ R − 1 = k), as the proof of Theorem (b) and §6 both use it.
  - **§4.** §4 builds I(C, k) for every monotone circuit C with binary gates and every k ≥ 0, with no hypothesis k ≤ n ("Let k ≥ 0 and R = k + 1", line 301). §4 states its size as O(R·(n + size of C)) (line 379), which is the size source that the passage cited as "(§4)" in the fourth-pass text and now cites implicitly through "whose output has size proportional to k + 1".
  - **§5.** The proof of the Proposition uses R ≥ 1, the number of roots d = R, the copies i = 1, …, R and the satisfying set S with \|S\| = h(C); it never uses k ≤ n. Where R < h(C) the lower bound only gives Δ ≥ 0, and the statement is Δ = max(0, R − h(C)). So the Proposition holds for every k ≥ 0, which is what §6 needs.
  - **§6.** §6 applies I(C, k) with no k > n case and says "So the construction also reduces that problem to HG with parameter d = k + 1" (line 523). The passage's "the reduction of §6, which applies that construction for every k" matches §6 for every k ≥ 0 (see N1 for k < 0). Theorem (b) applies the construction only for k ≤ n, where the whole reduction is polynomial in the input size, as the passage says ("every other reduction").
  - **Check of the Proposition at k > n** (`uv run --no-project python -B -I`, importing the checker's `Gadget` and its `closure_optimum`; empirical, scope: these five instances only): identity circuit, n = 1: k = 3 and k = 4 (R = 4, 5), h = 1, closure optimum 3 and 4 = max(0, R − h); one-input AND with repeated input, n = 1, k = 3: 3; AND of two inputs, n = 2, k = 3: 2 (h = 2); OR of two inputs, n = 2, k = 3: 3 (h = 1). All equal max(0, R − h(C)). This does not prove the Proposition (the proof does, with no use of k ≤ n), and the script's own suite already includes n = 1, k = 2.
- **Actual label**: PROVEN (pen-and-paper), for the Proposition at every k ≥ 0 and for the cost of the construction; EMPIRICALLY VERIFIED for the five k > n instances above, as a supplementary control only
- **Verdict**: **OK**

### F4: what the restriction to a nonnegative k does to §§1.3 to 6
- **Pass**: negative
- **Location**: line 81; every statement that uses k
- **Quote**: "**WCS** is: given a Boolean circuit F with n inputs and a nonnegative integer k, decide whether some assignment of weight exactly k makes F true; the parameter is k."
- **Evidence present**: I searched the target for "integer", "k ≥ 0", "0 ≤ k", "k < 0", "negative", "nonnegative", "k ≤ n", "k > n", "k + 1" and read every hit. Each use of k:
  - **Line 81 (WCS):** the domain is now k ≥ 0; the parameter is a natural number, which is the standard range of a parameter and the one the proofs use.
  - **Conversions (lines 102–110).** Both are maps between the exactly-k and at-most-k versions of WCS, with the same k ≥ 0. First: adds k unread inputs, and the step "setting k − w of the added inputs to 1" has k − w ≥ 0 because w ≤ k. Second: conjoins T(k; x_1…x_n), which is defined for every integer j ≥ 0 (line 260) and is the constant 0 for k > n (line 261), the correct answer because n inputs have weight at most n. Neither step needs k < 0, and neither needs k ≤ n.
  - **Lemma 5 (line 243):** "0 ≤ k ≤ n". The lower bound is now implied by the definition of WCS and is harmless; T(k; …) and the recursion use j − 1 ≥ 0 only for j ≥ 1.
  - **Theorem (b) (lines 504–512):** the case split "k > n" and "k ≤ n" is complete for k ≥ 0, and the second case is exactly the hypothesis of Lemma 5 and of §4 ("Let k ≥ 0"). No case remains with k < 0. The fixed instance for k > n (one support pair, d = 0, g = 1) is unchanged. The one thing this proof does not say is "0 ≤ k ≤ n" in the second case; it takes k ≥ 0 from line 81 (N4).
  - **Theorem (a) (lines 207–235).** The output is the WCS instance (D, d − g) for 1 ≤ g ≤ d, and 0 ≤ d − g ≤ N holds (line 228). The two fixed instances (g ≤ 0: a yes-instance; g > d: a no-instance) must have k ≥ 0; they exist (a circuit with constant output 1 and k = 0, a circuit with constant output 0 and k = 0), so the case analysis is unaffected. The note does not exhibit them (N4).
  - **§4 and §5.** "Let k ≥ 0 and R = k + 1" (line 301): R ≥ 1; "R − 1" in §5 is ≥ 0.
  - **§1.3, remark on the class.** "WCS is W[P]-hard" and the composition of reductions: a reduction to WCS now outputs k ≥ 0, which is how the problem is defined in the literature the note cites, and no step needs a negative output.
  - **§7 and Lean:** k = 0, 1, 2 and |R| = k + 1; no negative k.
  - **Where an integer is still allowed:** g in HG and in Lemma 3 (negative g is handled by the case g ≤ 0 of Theorem (a)); and k in the definition of the Hitting Set instance at line 516 ("an integer k"), see N1.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK** for C1 and for every use of k in §§1.3 to 5; N1 for §6, N4 for two unstated points.

### F5: the Hitting Set definition in §6 still says "an integer k" (N1) and the fourth report's N3 did not list it
- **Pass**: negative
- **Location**: line 516; line 301; lines 514–525
- **Quote**: "Let a Hitting Set instance be given by sets E₁, …, E_m ⊆ {1, …, n} and an integer k."
- **Stated label**: PROVEN (pen-and-paper) for the reduction (line 524, row at line 570)
- **Evidence present**: see N1. The ledger entry C2 ("every reduction … is a fixed-parameter reduction") and C3 ("the reduction of §6, which applies that construction for every k") include §6. §6 builds I(C, k), which §4 defines only for k ≥ 0. For a Hitting Set instance with k < 0 the answer is no (no set has negative size), and the text gives no output. The fourth report's N3 gave, under Location, lines 81, 241, 299 and 502 (in the numbering of that text); its first path-forward option was "a nonnegative integer k at line 81", which is the option the author adopted. Its second option ended "the conversions and §6 then need the same clause", and its F7(f) lists the §6 reduction (R7) among the maps not defined for a negative k; but its Location line and the instruction in its handback ("Fix: a nonnegative integer k at line 81") did not name §6's "an integer k". That omission is in the fourth report's Location line and handback, not in the author's change.
- **Verdict**: **CLARIFY** (non-blocking); the ruling and the exact text are in N1.

### F6: labels, the §8 row and the prose rules in the changed text
- **Pass**: negative
- **Location**: lines 81, 86–93, 572, whole target
- **Evidence present**:
  - **Labels.** The text of §1.3 from line 74 to line 116 contains two labels: line 92 (the passage) and line 103 (the weight-convention remark, third report F1). The passage has exactly one. Every proved sentence of the passage (the fixed-parameter claim, the three named costs, the unary remark, the claim for every other reduction) is covered by "These statements about the reductions are PROVEN (pen-and-paper)". The following sentence on composition is unchanged text, ruled in the third report as a property of the notion defined in the same paragraph.
  - **The row.** One label. The claim cell ("every reduction in §§1.3 to 6 is a fixed-parameter reduction; the first conversion, the construction I(C, k) of §4 and the reduction of §6 run in time polynomial in the input size and k, every other reduction in §§1.3 to 6 in time polynomial in the input size") says the same as lines 86 to 91, and does not contain the unary remark, which is a corollary. The Basis cell now names §1.3 for both conversions, §2 for Theorem (a), Lemma 5 for the thresholds (also the threshold of the second conversion), the size statement of §4 (line 379) for I(C, k), the proof of Theorem (b) for the case k > n and for R ≤ n + 1, and §6. Each named place contains the argument the row needs (F2), and the omission of §1.3 that the fourth report's N1 recorded is gone.
  - **The pointer** "(§1.3 and §§2 to 6)" now names every section that gives one of the reductions: the conversions (§1.3), Theorem (a)'s map (§2), Lemma 5 (§3), the construction (§4), Theorem (b) (§5) and §6.
  - **Banned and weasel words.** Case-insensitive search of the whole target for: equivalent, equivalence, logically the same, iff, if and only if, exactly when, precisely when, ⇔, ⟺, clearly, obvious(ly), trivial(ly), it follows, one can show, can show, without loss, WLOG, similarly, should, likely, presumably, naturally, simply, easily, immediate, straightforward, routine, well-known, evidently, of course, essentially, merely, seems, appears to, we believe, clear, surely, note that, standard, readily, just. The only hit is "standard" in "Python standard library" (line 539). The changed text (lines 81, 86 to 93, 572) contains none of them. Markers: one `{{NEEDS_UPDATE}}` (line 577), the placeholder; no other marker.
  - **Consistency with the other time and size statements** (every hit of "polynomial", "size", "O(", "input size" read): lines 118 (matching in polynomial time; a subroutine of Theorem (a)), 210 and 226 (D is polynomial), 234 (the map of Theorem (a) runs in polynomial time), 244 (Lemma 5 in polynomial time, 0 ≤ k ≤ n), 269 and 274 (O(mk) and O(n²k) gates), 379 (O(R·(n + size of C))), 508 (in the branch k ≤ n of Theorem (b), "Both are computed in polynomial time"), 561 (polynomial bounds not formalized in Lean). None contradicts the passage.
- **Verdict**: **OK** (C6, C7, C8)

## Non-blocking observations

### N1: §6 still says "an integer k"; it needs the change "a nonnegative integer k" (CLARIFY, non-blocking)
- **Pass**: negative
- **Location**: line 516 (§6); related: line 301 (§4: "Let k ≥ 0"), lines 86–89 ("the reduction of §6, which applies that construction for every k")
- **Quote**: "Let a Hitting Set instance be given by sets E₁, …, E_m ⊆ {1, …, n} and an integer k."
- **Stated label**: PROVEN (pen-and-paper) for the reduction
- **Evidence present**: On the literal reading of line 516, a Hitting Set instance may have k < 0, for which I(C, k) is not defined (§4 requires k ≥ 0), and the sentence "the reduction of §6 … is a fixed-parameter reduction" is not covered at those instances. The author fixed the same point for WCS at line 81 and left §6. Hitting Set parameterized by the solution size has a natural-number parameter ([4]), the answer for k < 0 is no, and a no-instance output exists, so nothing mathematical is open. This is the same domain point as N3 of the fourth report, ruled non-blocking there on the same ground, and I rule it the same way here: the label is supported for k ≥ 0, which is the range of a parameter and the only range in which §6 is used.
- **Actual label**: PROVEN (pen-and-paper) for k ≥ 0
- **Verdict**: **CLARIFY** (non-blocking). **Answer to the question whether it needs a change: the change is recommended and is not required for the label.** The label is supported for k ≥ 0 without it (the same ruling as the fourth report's N3). The one-word change "and a nonnegative integer k" at line 516 makes line 516 agree with lines 81 and 301 and makes "for every k" in lines 88–89 literally true. No other text depends on it.
- **Path forward**: line 516: "…⊆ {1, …, n} and a nonnegative integer k."

### N2: the step from "polynomial in the input size and k" to f(κ)·poly(input size), and f itself, are not written (STRENGTHEN CANDIDATE, non-blocking; the fourth report's N4, not adopted)
- **Pass**: negative
- **Location**: lines 83–91
- **Evidence present**: F2 (the inequality p(\|x\|, k) ≤ A(k + 1)^D(\|x\| + 1)^D, so f(κ) = A(κ + 1)^D for the three named maps and f = 1 for the others). It is elementary and standard; the note states neither it nor any f. The label is supported.
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: after "polynomial in the input size and k" add "(so at most (k + 1)^c times a polynomial in the input size, which is of the form f(κ) times a polynomial in the input size)".

### N3: the parameter of the two conversions is unchanged, but this is implicit (STRENGTHEN CANDIDATE, non-blocking; the fourth report's N5, not adopted)
- **Pass**: negative
- **Location**: lines 103–110
- **Evidence present**: both conversions output an instance whose question is "weight exactly k" or "weight at most k" with the same k, so the new parameter is k. The text does not say it. The label is supported.
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: "In both conversions the parameter stays k."

### N4: two uses of k ≥ 0 are taken from line 81 and not restated where they are used (STRENGTHEN CANDIDATE, non-blocking, new)
- **Pass**: negative
- **Location**: line 506 ("If k ≤ n, let C be the monotone circuit of Lemma 5"); lines 207–209 (the fixed yes-instance and no-instance of WCS)
- **Evidence present**: Lemma 5 requires 0 ≤ k ≤ n, and the proof of Theorem (b) says "If k ≤ n"; the lower bound comes from line 81 (F4). In Theorem (a) the two fixed WCS instances must have k ≥ 0, since line 81 now excludes negative k; they exist (constant circuits with k = 0) but the note does not name them. Both are consequences of the new definition that a reader has to supply. Neither affects a label.
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: "If 0 ≤ k ≤ n" in the proof of Theorem (b) (and "k > n" unchanged), and "a fixed yes-instance of WCS (a circuit whose output is the constant 1, with k = 0)" and "a fixed no-instance (a circuit whose output is the constant 0, with k = 0)" in the proof of Theorem (a).

## Disposition of the fourth report's non-blocking points

| Fourth report | Revision | Re-check |
|---|---|---|
| N1 (CLARIFY): pointer "(§§2 to 6)" and Basis cell omit §1.3 | pointer is "(§1.3 and §§2 to 6)"; Basis starts "§1.3 (the two conversions)" | resolved: OK (F6) |
| N2 (CLARIFY): quantifier reaches the Lean `Circuit.reduction` of §7 | "Every reduction in §§1.3 to 6" in the passage and the row | resolved: OK (F2, F6); §7 makes no running-time claim and says so (line 561) |
| N3 (STRENGTHEN CANDIDATE): domain of k | line 81 now says "a nonnegative integer k" | adopted for WCS: OK (F4); §6 left: N1 of this report; the fourth report's own text omitted §6 (F5) |
| N4 (STRENGTHEN CANDIDATE): step to f(κ)·poly, explicit f | not changed | open: N2 of this report |
| N5 (STRENGTHEN CANDIDATE): parameter of the conversions | not changed | open: N3 of this report |
| N6 (CLARIFY): I(C, k) not among the exceptions | exception list names it | resolved: OK (F3) |

## Weasel words

See F6. None of the banned words occurs; none of the weasel words occurs in a proof context. The one extra hit, "standard" at line 539, is "Python standard library".

## Scope conflation

- The label of the passage is PROVEN (pen-and-paper) for statements about the reductions of §§1.3 to 6. It is not used for the Lean theorem `Circuit.reduction` (row at line 574), for the finite controls (EMPIRICALLY VERIFIED), or for the statement that the §1.3 class is the W[P] of the literature, which the note places on [1] and [2] (lines 113 to 114).
- The five k > n instances in F3 are EMPIRICALLY VERIFIED, scope as listed, and support nothing in the note. The Proposition at k > n rests on the proof.
- Polynomial in the input size versus polynomial in (input size, k): the passage keeps them apart, and F2 shows the three exceptions are exactly the maps whose cost grows with k.

## Lean sorry graph

Not applicable: the changed text makes no Lean claim. No Lean build; no Lean file was touched in this revision.

## Underclaims

None.

## Strengthen candidates

N2 (explicit f), N3 (parameter of the conversions), N4 (restating k ≥ 0 where it is used). N1 is a CLARIFY (change recommended, not required for the label). N2 to N4 are optional.

## Label drift

- Changes from the text of the fourth report: line 81 gained "nonnegative"; the passage was replaced by the wording proposed in the fourth report (scope "§§1.3 to 6", the construction I(C, k) in the exception list, the pointer "(§1.3 and §§2 to 6)"); the row was updated to the same wording and Basis. No label was strengthened or weakened: the passage and the row keep PROVEN (pen-and-paper), and the evidence for it is F2 to F4 (hand derivation and the five-instance control).
- The pinned status paragraph (the placeholder) still says "has not been audited"; the placeholder is the only text outside the scope that is known to change.
- No label is above its evidence. No label is below its evidence.

## Required before CERTIFIED

Nothing. **CERTIFIED for the pinned text 49efe110c281b41268df0d2fad85ff0d30f539ab4e7f584264f74436266bdcfd** is final for the bytes with that SHA-256.

The verdict rests on the ruling in N1 that the §6 definition "an integer k" is a CLARIFY and does not block, on the ground used for N3 in the fourth report (the label is supported for the parameter range k ≥ 0, which is the range of a parameter and the only range §6 uses). A reader who rules the other way can treat N1 as the one change before the pinned text can be called certified: write "a nonnegative integer k" at line 516 (one word; it changes the SHA-256, so the new text is a new pin). The `{{NEEDS_UPDATE}}` paragraph (line 577) is the remaining placeholder; replacing it also changes the SHA-256, and these audits do not cover the replacement wording.

## Computation record (my scratch files in the session scratch directory were deleted at the end of the audit)

1. **Hashes.** `shasum -a 256` of the target and of `wp-candidate5.md`: `49efe110c281b41268df0d2fad85ff0d30f539ab4e7f584264f74436266bdcfd`; of `git show HEAD~1:…`: `6edf9f68…` (equal to the fourth report's pin); of `wp-certified-old.md`: `b58f871b…`; `scripts/check_horn_circuit_reduction.py` prefix `0cd1ae34f7dea6d3…` (equal to the earlier reports).
2. **Diffs.** `diff -u` of the pass-4 text against the target (2 hunks containing 3 changes) and of the pass-3 text against the target (2 hunks), F1.
3. **Passage versus the fourth report's proposed wording.** Whitespace-normalized text comparison of lines 86 to 93 and of the Basis cell: identical.
4. **Proposition at k > n.** `uv run --no-project python -B -I` (no bytecode written), importing the checker's `Gadget`: identity n = 1, k = 3 and 4; one-input AND n = 1, k = 3; AND of two inputs n = 2, k = 3; OR of two inputs n = 2, k = 3. In each case `closure_optimum()` equals max(0, R − h); the instances have 35 to 75 outer vertices, so the script's exhaustive outer-assignment control (limit 21) was not run on them. Timing 0.3 to 12.3 s each.
5. **Prose scan and use of k.** `grep` over the whole target (F4, F6).
6. **Process note.** No bare Python. No git command that changes anything (read-only `git show`, `git log` and `git status` calls); no edit of the target or of any other repository file; the one file written is this report. The report is not committed. The fourth report was not modified. The coordinator's scratch directory files (`wp-candidate5.md`, `wp-certified-old.md` and the rest) were left in place.

## What I did not check

- **Text outside the three changed places**: rests on the first four reports.
- **Flum–Grohe [1]**: not read; the definition of fixed-parameter reduction is the note's own and is audited as stated.
- **Lean**: no build and no re-hash.
- **Machine time**: the bounds are hand-derived and checked on small instances; no asymptotic measurement.
