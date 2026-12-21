# Math Skeptic Audit (fourth, scoped pass): the new running-time passage in §1.3 of the W[P] Horn proof note

**Target**: [horn-circuit-proof-note-2026-12-20.md](horn-circuit-proof-note-2026-12-20.md) (592 lines; apart from read-only `git status` and `git check-ignore` calls, I ran no git command)
**Target SHA-256 (verified with `shasum -a 256` before reading, and pinned)**: `6edf9f68e6d5283092c64847244fb81b2b5136740baf06c4116d35aa0a24b2fe`
**Previous (certified) text**: SHA-256 `b58f871bde846855571b0843bb4840d137c199bfc0585583fb8d2f7b0b34915a` (copy `wp-certified-old.md` in the session scratch directory; re-hashed, equal)
**Earlier reports**: [first](skeptic-horn-circuit-proof-note-2026-12-20.md), [second](skeptic-horn-circuit-proof-note-2026-12-20-2.md), [third](skeptic-horn-circuit-proof-note-2026-12-20-3.md) (certified `b58f871b…`; its non-blocking N2 is the origin of the passage audited here)
**Date**: 2026-12-20
**Verdict**: **CERTIFIED for the pinned text 6edf9f68…** (scope below), with six non-blocking observations (N1 to N6). None of them makes a claim of the new passage false or its label unsupported on the reading of "reduction" that the note's own wording supports. N1, N2 and N6 are wording points about the passage's own pointer and quantifier that a careful author may want to fix; N6 is the one on which the verdict depends (ruling in F7(g)).
**Blocking findings**: 0.
**Claims audited**: 7 ledger entries of changed text (7 confirmed at the stated label; 0 downgraded, 0 upgraded, 0 to restate, 3 to clarify (N1, N2, N6, non-blocking), 3 strengthen candidates (N3 to N5)); plus an inventory of 8 reductions (F2) and the whole-target prose scan.

## Scope

- **Covered.** The two changed hunks (diff below), read in the context of the whole target: the new passage in §1.3 (lines 86 to 91, from "Every reduction in this note is a fixed-parameter reduction." to "…each where the reduction is given (§§2 to 6).") and the new row of the §8 table (line 570). In addition: an independent derivation of the running time, output size and parameter bound of every reduction in the note with all integers in binary (F2, F4); a computation of the output size of the §4 construction and of the threshold circuits of Lemma 5 as functions of k (record at the end); the prose-rule scan over the whole target; a check of every other statement in the note about polynomial time or size.
- **Not redone.** All text outside the two hunks is byte-identical to the text certified in the third report and rests on the first three reports. The closing `{{NEEDS_UPDATE}}` paragraph (line 575) is a deliberate placeholder and is not audited. Lean files were not rebuilt; Flum–Grohe [1] was not read.

## Diff against the certified text

`diff -u wp-certified-old.md horn-circuit-proof-note-2026-12-20.md` gives exactly two hunks, and nothing else differs:

1. **§1.3, one sentence replaced by one passage** (old line 86 to new lines 86 to 91). Removed: "Every reduction in this note runs in polynomial time." Added: "Every reduction in this note is a fixed-parameter reduction. The first conversion in the next paragraph, which adds k inputs, and the reduction of §6, whose output has size proportional to k + 1 (§4), run in time polynomial in the input size and k; that is polynomial in the input size if k is written in unary or k is at most the input size. Every other reduction in this note runs in time polynomial in the input size. These statements about the reductions are **PROVEN (pen-and-paper)**, each where the reduction is given (§§2 to 6)." The following sentence ("Fixed-parameter reductions compose: …") is unchanged.
2. **§8 table, one new row** (new line 570, between the weight-convention row and the finite-controls row): "§1.3: every reduction of the note is a fixed-parameter reduction; the first conversion and the reduction of §6 run in time polynomial in the input size and k, every other reduction in time polynomial in the input size | PROVEN (pen-and-paper) | §2 (the map to D), Lemma 5, the size statement of §4, the proof of Theorem (b), §6".

This is what the task described: (i) the replaced sentence, now carrying a PROVEN (pen-and-paper) label, and (ii) one new §8 row. The file grew from 586 lines to 592 (hunk 1: +5 net lines wrapped; hunk 2: +1).

## Summary

The new passage is true. I enumerated every reduction in the note, derived its running time and output size with k, g and all other integers in binary, and found exactly two whose cost grows with the numerical value of an integer parameter beyond a polynomial in the input size: the first weight-convention conversion (adds k inputs) and the reduction of §6 (output has R = k + 1 copies); the sub-construction I(C, k) of §4, which §6 applies to every k, has the same cost as §6 and is dealt with in F7(g) and N6. The first two are named as exceptions, and the exceptions are necessary, not just sufficient: with k = 2^m and an input of O(m) bits, both outputs have more than 2^m vertices or inputs. Every other reduction is polynomial in the input size when k and g are in binary, because the case analysis in the proofs of (a) and (b) caps the numerical value (g ≤ 0 and g > d, resp. k > n, are answered by a fixed instance), and Lemma 5 and the second conversion are applied with k ≤ n or produce a constant for k > n. Every reduction is a fixed-parameter reduction under the definition of §1.3, with f(κ) = 1 for all but the two exceptions and f(κ) = κ + 1 for them, and every parameter bound holds. The sentence about unary k and k at most the input size is true. The passage carries one label, the new §8 row carries one label and agrees with the body, and no banned or weasel word occurs. I found no instance family that breaks a stated time claim or a named exception, on the ruling of F7(g) that the construction of §4 is not itself a "reduction in this note".

Six non-blocking points (N1 to N6): the range "(§§2 to 6)" omits §1.3, where both conversions (including the named exception) are given, and the Basis cell omits §1.3 too (N1); the quantifier "every reduction in this note" literally reaches the Lean theorem `Circuit.reduction` of §7, for which the note makes no time or parameter claim (N2); the domain of k (negative k) is not covered by Lemma 5, §4, Theorem (b) or the conversions (N3, pre-existing, recorded in the third report only for the conversions); the step from "polynomial in the input size and k" to the form f(κ)·poly is not written (N4); the unchanged parameter in the conversions is implicit (N5); the construction I(C, k) of §4, which has the cost of §6 for unrestricted k, is not in the exception list, and the verdict rests on the ruling that it is a construction and not a "reduction in this note" (N6, F7(g)).

## Claim ledger (changed text; line numbers refer to the pinned target)

| ID | Location | Claim | Stated label | Supported label | Verdict |
|----|----------|-------|--------------|-----------------|---------|
| C1 | 86 | "Every reduction in this note is a fixed-parameter reduction." (time f(κ)·poly(input size), new parameter at most a function of κ) | PROVEN (pen-and-paper), by line 90 to 91 | PROVEN (pen-and-paper), for the reductions of §1.3 to §6 and for k ≥ 0 | OK; N2, N3, N4 |
| C2 | 86–89 | The first conversion (adds k inputs) and the reduction of §6 (output size proportional to k + 1) "run in time polynomial in the input size and k" | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) | OK |
| C3 | 88–89 | "that is polynomial in the input size if k is written in unary or k is at most the input size" | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) | OK |
| C4 | 89–90 | "Every other reduction in this note runs in time polynomial in the input size." | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) | OK |
| C5 | 90–91 | "These statements about the reductions are PROVEN (pen-and-paper), each where the reduction is given (§§2 to 6)." | label and pointer | label supported; the pointer omits §1.3 | CLARIFY (non-blocking; N1) |
| C6 | 570 | The §8 row: one label, text agrees with lines 86 to 91 | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) | OK; Basis omission in N1 |
| C7 | whole target | Prose rules (banned and weasel words); consistency with every other time or size statement | n/a | clean | OK |

## Findings

### F1: the diff is the two described hunks and nothing else
- **Pass**: negative
- **Location**: whole file
- **Evidence present**: `diff -u` of the certified copy (SHA `b58f871b…`, re-hashed) against the target (SHA `6edf9f68…`, re-hashed) prints two hunks: `@@ -83,7 +83,12 @@` (the replaced sentence, now with the passage) and `@@ -562,6 +567,7 @@` (one added table row). No other line differs. The `{{NEEDS_UPDATE}}` paragraph is byte-identical to the certified copy.
- **Actual label**: n/a
- **Verdict**: **OK**

### F2: the inventory of reductions, and what each depends on (binary integers)
- **Pass**: negative, then positive
- **Location**: lines 86–91; the reductions at lines 101–108 (conversions), 205–233 (Theorem (a)), 241–281 (Lemma 5), 296–386 (§4), 502–510 (Theorem (b)), 512–523 (§6)
- **Quote**: "Every other reduction in this note runs in time polynomial in the input size." (lines 89–90)
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: I searched the target for "reduc" (all hits read) and for "polynomial", "size", "time", "O(" (all hits read). The reductions of the note are the eight maps below. The input size always includes the binary length of k and g. A map is polynomial in the input size if its time is bounded by a polynomial in n, |F|, |E| (the number of edges) and the bit length of k, g.

  | # | Reduction | Where | Cost, with k, g in binary | Parameter after | Verdict |
  |---|-----------|-------|---------------------------|-----------------|---------|
  | R1 | Theorem (a): (instance, g) ↦ (D, d − g) | 205–233 | d by augmenting paths; g is compared with 0 and with d (O(bit length of g)): g ≤ 0 gives a fixed yes-instance, g > d a fixed no-instance, so a large positive or negative g costs nothing. For 1 ≤ g ≤ d: D has N = d + \|Z\| inputs and \|W\| rounds of a round circuit with O(\|E\| + \|W\| + \|Z\|) gates, polynomial; the integer d − g lies in [0, d − 1] and is written with at most the bits of d | d − g ≤ d − 1, or a constant | polynomial in the input size, f(κ) = 1 for the time; the parameter bound is max(c, κ), with c the parameter of the fixed instances |
  | R2 | Lemma 5, 0 ≤ k ≤ n: (F, k) ↦ C | 241–281 | \|F'\| ≤ 2\|F\|; the thresholds T(k; …) have at most 2nk gates each (none for k = 0), n + 1 of them, so O(n²k) ≤ O(n³) because k ≤ n; and n ≤ \|F\| because the n inputs are nodes of F | k (h(C) ≤ k) | polynomial in the input size; k enters only through k ≤ n |
  | R3 | first conversion, at most k → exactly k | 101–105 | adds k unread inputs: output has n + k inputs; time Θ(\|F\| + k) plus O(log k) arithmetic. With F fixed and k = 2^m the output has 2^m inputs | k | polynomial in the input size and k; f(κ) = κ + 1. **Named exception, and necessary** |
  | R4 | second conversion, exactly k → at most k | 105–108 | conjoins T(k; x_1…x_n) of Lemma 5's proof. For k ≤ n it has ≤ 2nk ≤ 2n² gates. For k > n the definition at lines 258–260 makes T the constant 0 ("the constant 0 for j > i"), so the conjunct is one constant and the output size is \|F\| + O(1) however large k is; deciding k > n costs O(bit length of k) | k | polynomial in the input size, f(κ) = 1 |
  | R5 | construction I(C, k) | 296–386 | O(R·(n + size of C)) vertices and edges with R = k + 1 (line 377); built in time linear in that size. Computed here in the two contexts that use it: Theorem (b) with k ≤ n, and §6 with any k | d = k + 1 | not a reduction on its own; see R6, R7 |
  | R6 | Theorem (b): (F, k) ↦ (I(C, k), g = 1) | 502–510 | k > n: one fixed instance, after the comparison k > n (O(bit length of k)). k ≤ n: Lemma 5 gives \|C\| = O(\|F\| + n³), and R = k + 1 ≤ n + 1, so \|I(C, k)\| = O((n + 1)(n + \|C\|)) = O(n\|F\| + n⁴), polynomial in the input size | d = k + 1, or d = 0 for k > n | polynomial in the input size, f(κ) = 1 |
  | R7 | §6: Hitting Set (E_1…E_m, n, k) ↦ (I(C, k), g = 1) | 512–523 | C has at most Σ\|E_ℓ\| + m binary gates (linear). §6 has no k > n case, so R = k + 1 copies are built for every k: size and time Θ_E(k + 1), i.e. O((k + 1)(n + \|C\|)). With E_1 = {1}, n = 1 and k = 2^m, the input path ι_1 alone has 2^m + 1 initial nodes while the input has O(m) bits | d = k + 1 | polynomial in the input size and k, f(κ) = κ + 1. **Named exception, and necessary** |
  | R8 | the circuit D and the dual circuit B | 205–233, 283–294 | parts of R1 and R5; B is C with AND and OR exchanged (linear) | n/a | covered by R1, R5 |

  No other reduction exists: the composition of reductions (line 91) is not a map; the matching M of §2 is a subroutine of R1; the §7 script is an empirical control; the §7 Lean theorem `Circuit.reduction` is a correctness statement and is dealt with in N2; [3] and [4] are cited and not used.

  The two statements to audit follow. (i) "The first conversion … and the reduction of §6 … run in time polynomial in the input size and k": R3 costs Θ(\|F\| + k) and R7 costs O((k + 1)·(n + \|C\|)), both polynomial in (input size, k). True. (ii) "Every other reduction … runs in time polynomial in the input size": R1, R2, R4, R6 are polynomial as computed, with k and g capped by the case analyses (R1: g ≤ 0, g > d; R6: k > n; R2: hypothesis k ≤ n; R4: T is a constant for k > n); R5 and R8 are components of the others. True. In particular:
  - **I(C, k) as a function of k.** I measured it. For a fixed random circuit (n = 4, 8 gates) built by the checker script's `Gadget`, the number of vertices is 134 + 136(R − 1) for R = 1..11, exactly linear in R. Over a grid n ∈ {1, 2, 3, 5, 8}, gate counts {1, 3, 6, 12}, R ∈ {1, 2, 4, 8, 16, 32}, the ratio (vertices)/(R·(n + gates)) is at most 13. This agrees with line 377 and with a hand count (nR initial nodes on the input paths, at most two tail nodes per use, O(n + \|C\|) uses per copy, one root path and one terminal f_i per copy).
  - **Lemma 5 for 0 ≤ k ≤ n.** Threshold gate counts (my recursion count of the pairs (i′, j′) reachable from (n, k), over the n + 1 thresholds of Lemma 5): n = 8, k = 4: 296 gates; n = 16, k = 8: 2192; n = 32, k = 16: 16928 (n²k = 16384). In every case computed (n ∈ {4, 8, 16, 32}, k ∈ {0, 1, n/2, n}) the count is at most 2n²k, which is O(n³) for k ≤ n. At k = n the count is 2n.
  - **Theorem (b) for k > n.** One fixed instance; no dependence on k except the comparison.
  - **Theorem (a) for large or negative g.** No dependence on g except the comparisons; the new parameter d − g is only formed for 1 ≤ g ≤ d.
  - **Second conversion for k > n.** T has 0 gates for k > m (computed for m = 5, k = 10⁶ and m = 20, k = 2⁶⁰); the conjunct is the constant 0, which is the right answer (no assignment of n inputs has weight exactly k).
  - **Any unnamed map that grows with k or g.** Among the free-standing reductions (R1, R3, R4, R6, R7), none beyond the two named. The only unnamed place where k is a size parameter outside R2 and R6 with k ≤ n (where k is bounded by the input size) is the construction I(C, k) of §4 applied on its own to an unrestricted k: its output has size proportional to k + 1 (line 377), and it is reached with unrestricted k only through §6, which is a named exception. Whether I(C, k) is itself a "reduction in this note" decides whether the sentence of lines 89 to 90 omits a third exception; I rule on this in F7(g) and record N6.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK** (C2, C4). The inventory is complete for the algorithmic reductions of §§1.3 to 6; the one literal gap in the quantifier is N2.

### F3: "that is polynomial in the input size if k is written in unary or k is at most the input size"
- **Pass**: negative
- **Location**: lines 88–89
- **Evidence present**: Let T(|x|, k) be a polynomial bound for the time. If k is written in unary, the input size |x| is at least k, so T(|x|, k) ≤ T(|x|, |x|), a polynomial in |x|. If k ≤ |x|, the same bound holds. So the "that is" clause, which refers to "time polynomial in the input size and k", is true in both cases. The two cases are the ones that matter: the first conversion and §6 are polynomial in the input size when k is at most the input size (for example the range 0 ≤ k ≤ n of Lemma 5) and when the instance writes k in unary.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK** (C3)

### F4: "Every reduction in this note is a fixed-parameter reduction" under the definition of lines 83 to 86
- **Pass**: negative
- **Location**: lines 83–86 (definition), 86 (claim)
- **Evidence present**: The definition requires time f(κ)·poly(input size) and a new parameter at most a function of κ. Explicit bounds, from F2 and the text:
  - R1 (Theorem (a)): κ = d; time poly(input size), f = 1; new parameter d − g ≤ d − 1 (stated at line 231 as "at most d"), or a constant c for the fixed instances (f(κ) = max(c, κ)).
  - R3 (first conversion): κ = k; time ≤ c·(k + 1)·(\|F\| + 1) + O(log k), so f(κ) = c(κ + 1); new parameter k.
  - R4 (second conversion): f = 1; new parameter k.
  - R2 (Lemma 5): f = 1; parameter k.
  - R6 (Theorem (b)): κ = k; f = 1; new parameter k + 1, or 0 for k > n (line 506: "the parameter d = k + 1"; line 509: the fixed instance has d = 0).
  - R7 (§6): κ = k; time ≤ c(k + 1)·(n + Σ\|E_ℓ\| + m), so f(κ) = c(κ + 1); new parameter d = k + 1 (line 518).
  - The step from "polynomial in (input size, k)" to f(κ)·poly(input size): a polynomial p(|x|, k) = Σ a_ij |x|^i k^j is at most (Σ a_ij)·(k + 1)^D (|x| + 1)^D with D the degree, so f(κ) = A(κ + 1)^D. The note does not write this step (N4).
  The definition omits that a reduction maps yes-instances to yes-instances and no-instances to no-instances; the proofs of R1, R6 and R7 prove "the answers agree in both directions" (lines 230, 506–508, 518–520), and the conversions prove both directions (lines 101–108). That omission is the third report's N3 and is unchanged.
- **Actual label**: PROVEN (pen-and-paper), for k ≥ 0 (N3)
- **Verdict**: **OK** (C1)

### F5: label discipline, and the §8 row
- **Pass**: negative
- **Location**: lines 86–91; line 570; label count over lines 74 to 112
- **Evidence present**:
  - **One label in the passage.** The text of §1.3 from line 74 to 112 contains two labels, "PROVEN (pen-and-paper)" at line 91 (the new passage) and at line 101 (the weight-convention remark, third report F1). The new passage has exactly one.
  - **Coverage of the passage.** "These statements about the reductions" refers to the three preceding sentences (the fixed-parameter claim, the two exceptions with the unary remark, and the claim for every other reduction). All sentences of the passage that assert something proved are covered by that label. The sentence "Fixed-parameter reductions compose …" (lines 91–92) is unchanged text, ruled in the third report's F3 as a property of the notion defined in the same paragraph; I did not reopen it.
  - **The row.** One label (PROVEN (pen-and-paper)); its claim text matches lines 86 to 91 (same exceptions, same wording "polynomial in the input size and k" and "polynomial in the input size"); it does not contain the unary remark, which is a corollary and not an independent claim. No row is above or below its evidence.
  - **The Basis cell**: "§2 (the map to D), Lemma 5, the size statement of §4, the proof of Theorem (b), §6". Each named place contains an argument that the row needs: §2 for R1 (cases g ≤ 0 and g > d, rounds and size of D, the bound d − g ≤ d); Lemma 5 for R2 and for the threshold circuit of R4 (size O(mk) for j ≤ k, constant 0 for j > i, lines 258–268); the size statement of §4 (line 377) for R5; the proof of Theorem (b) for R6 including the k > n case and the bound R ≤ n + 1; §6 for R7. The place that gives the first conversion (adds k inputs) and the parameter k of both conversions is §1.3 itself (lines 100–108), which the Basis cell does not name (the claim cell of the row begins "§1.3:", so the row is locatable; see N1).
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK** for the labels (C5 label, C6); the pointer "(§§2 to 6)" and the Basis omission are N1.

### F6: banned and weasel words, and consistency with the rest of the note
- **Pass**: negative
- **Location**: whole target; lines 86–91; line 570
- **Evidence present**: Case-insensitive search of the whole target for: equivalent/equivalence, logically the same, iff, if and only if, exactly when, precisely when, ⇔, ⟺, clearly, obvious(ly), trivial(ly), it follows, one can show, can show, without loss, WLOG, similarly, should, likely, presumably, naturally, simply, easily, immediate, straightforward, routine, well-known, evidently, of course, essentially, merely, seems, appears to, we believe, clear, surely, note that, standard, readily, just. The only hit is "standard" in "Python standard library" (line 537), a description of the script. The new passage (lines 86 to 91) and the new row (line 570) contain none of them. Markers: one `{{NEEDS_UPDATE}}` at line 575 (the placeholder the task excludes); no other marker.
  Consistency with other statements about time or size, every hit read: line 116–117 ("M is found in polynomial time by augmenting paths"; subroutine of R1); line 208 and 224 ("I build in polynomial time a Boolean circuit D", "the size of D is polynomial in the size of the instance"; R1); line 232 ("the map runs in polynomial time"; R1, true for every g by F2); line 242 (Lemma 5 "compute in polynomial time" under 0 ≤ k ≤ n; R2); line 267–268, 272 (O(mk) and O(n²k) gate counts; R2, R4); line 377 (O(R·(n + size of C)); R5, used by the passage with "(§4)"); line 506 ("Both are computed in polynomial time" in the branch k ≤ n; R6, consistent because k ≤ n); line 559 ("Not formalized in Lean are … the polynomial bounds on size and time"; consistent with a pen-and-paper label for the passage). No statement of the note says that I(C, k) or the §6 reduction is polynomial in the input size for unrestricted binary k, and none contradicts the exceptions. The replaced sentence "Every reduction in this note runs in polynomial time" is gone and does not occur elsewhere.
- **Actual label**: n/a
- **Verdict**: **OK** (C7)

### F7: attempts to break the new claims
- **Pass**: negative
- **Location**: lines 86–91
- **Evidence present**: I tried to build a family on which a reduction named as polynomial is not, or on which an exception is wrongly stated.
  - (a) Theorem (a) with g = ±2^m: constant output after one comparison. Not a counterexample.
  - (b) Theorem (b) with k = 2^m and n small: constant output. Not a counterexample.
  - (c) Theorem (b) with k = n: R = n + 1, output O(n\|F\| + n⁴). Not a counterexample.
  - (d) The second conversion with k = 2^m: the conjunct is the constant 0 because the base case "constant 0 for j > i" of T is applied before any gate is built. Not a counterexample; a naive reader who builds all pairs (i′, j′) with j′ ≤ k would get O(nk) gates, but the text builds "one gate for each pair (i', j') that it needs" (lines 266–267), and none is needed for j > i.
  - (e) The first conversion and §6 with k = 2^m: both outputs are exponential in the bit length. This shows that the two exceptions are necessary and correctly stated. Whether a third map needs to be named is the question of (g).
  - (f) Negative k (N3): the reductions R2, R3, R4, R5, R6, R7 are not defined by the text. This is a domain point and not a running-time point.
  - (g) **The construction I(C, k) of §4 on its own.** Family: C a circuit with one input and no gate (n = 1, the output is the input), k = 2^m. The output has R = k + 1 = 2^m + 1 copies, so the input path ι_1 alone has 2^m + 1 initial nodes, while (C, k) has O(m) bits. If (C, k) ↦ I(C, k) counts as a "reduction in this note", it is a third map whose time is not polynomial in the input size, the sentence of lines 89 to 90 ("Every other reduction … polynomial in the input size") would be false for it, and the verdict would be REJECT on that sentence. **Ruling.** It is not a reduction in the note's own sense, for three reasons from the note's wording. (1) The words "reduction" and "reduces" occur for Theorem (a)'s map (line 232), Theorem (b)'s map (lines 509 to 510), §6 (line 521), the conversions (lines 100 and 110) and "the reduction of §3" (line 558, that is Lemma 5); §4 is headed "The construction" (line 296) and begins "I build an instance I(C, k)". (2) The note never states a parameterized problem on pairs (C, k) with "h(C) ≤ k" and never states that such a problem reduces to HG; the Proposition of §5 is a statement about Δ of I(C, k), used by Theorem (b) and by §6. (3) I(C, k) is applied only in Theorem (b), where k ≤ n (R6), and in §6, where k is unrestricted and the cost is a named exception whose size source the passage cites as "(§4)". On this reading the sentence is true as written. The reading is not forced: the abstract (lines 12 to 13) says "a reduction from weighted circuit satisfiability through a monotone at-most-k problem", which a reader can take as naming (C, k) ↦ I(C, k) as the second step. For that reader the passage omits a third exception, with the same cause and cost as §6; N6 gives the wording that closes it. **The verdict CERTIFIED depends on this ruling**; if the coordinator rejects the ruling, the sentence of lines 89 to 90 must take the change in N6 before the pinned text can be called certified.
  No family breaks a stated time claim or a named exception, on the ruling of (g).
- **Actual label**: n/a
- **Verdict**: **OK** on the ruling of (g) (the omission of I(C, k) from the exceptions is recorded as N6); (f) is N3.

## Non-blocking observations

**Why N1, N2 and N6 (CLARIFY) do not block CERTIFIED.** A CLARIFY verdict says that a citation or a wording is imprecise. It does not say that a label is above or below its evidence, and the skill's CERTIFIED condition is about labels. For each of the three: the label PROVEN (pen-and-paper) is supported by arguments present in the note (F2 to F4). N1: the passage itself locates the first conversion ("in the next paragraph"), the claim cell of the new row begins "§1.3:", and the pointer is one paragraph off. N2: the Lean result has its own row and label (line 572) and makes no running-time claim, and the passage's pointer "(§§2 to 6)" shows its intended scope. N6: the cost of I(C, k) is stated at line 377 and cited by the passage as "(§4)", and the only use at unrestricted k is a named exception. The earlier passes treated the same kind of defect as non-blocking: the second report (F5, line 104) rules the Basis cell of the §6 row "acceptable, with the omission of §4 as a non-blocking wording point", and its N2 (i) records a sentence about the circuit D as "literally inexact" and "harmless". I follow that practice. A reader who requires every finding to be OK can read this report as NEEDS WORK until the phrases listed under "Required before CERTIFIED" are changed; the exact replacement text is there.

### N1: the pointer "(§§2 to 6)" and the Basis cell omit §1.3, where both conversions are given (CLARIFY, non-blocking)
- **Pass**: negative
- **Location**: lines 90–91; line 570
- **Quote**: "These statements about the reductions are **PROVEN (pen-and-paper)**, each where the reduction is given (§§2 to 6)." and the Basis cell "§2 (the map to D), Lemma 5, the size statement of §4, the proof of Theorem (b), §6"
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: Two of the reductions the passage covers, the first conversion (named in the passage) and the second conversion, are given in the paragraph that follows the passage, in §1.3 (lines 101–108), not in §§2 to 6. The sentence itself says "the first conversion in the next paragraph". The argument for the conversions' size and parameter exists and is correct (F2, F4); only the pointer is incomplete.
- **Actual label**: PROVEN (pen-and-paper); the label is supported
- **Verdict**: **CLARIFY** (non-blocking: no claim is unsupported and the location is one paragraph away)
- **Path forward**: "each where the reduction is given (§1.3 and §§2 to 6)", and the Basis cell "§1.3 (the two conversions), §2 (the map to D), Lemma 5, the size statement of §4, the proof of Theorem (b), §6".

### N2: "Every reduction in this note" read literally reaches the Lean theorem `Circuit.reduction` of §7 (CLARIFY, non-blocking)
- **Pass**: negative (completeness of the list of reductions)
- **Location**: line 86; line 551; line 572
- **Quote**: "Every reduction in this note is a fixed-parameter reduction." and "The case |R| = k + 1 and g = 1 is `Circuit.reduction`."
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: The note itself calls the Lean statement a reduction (line 551; the §8 row at line 572: "the unrestricted fan-out circuit reduction of §7"). It states two implications (a satisfying input set gives a cover, and a cover gives a satisfying input set) for a different construction (unrestricted fan-out, finite set R of copies) and the note says that "the polynomial bounds on size and time" are not formalized (line 559). The passage says nothing about its time or its parameter, and its proof pointer "(§§2 to 6)" excludes §7. So the quantifier of line 86 is wider than the proof pointer: the intended scope is the algorithmic reductions of §§1.3 to 6, which F2 inventories completely.
- **Actual label**: PROVEN (pen-and-paper) for the reductions of §§1.3 to 6; no claim for `Circuit.reduction`
- **Verdict**: **CLARIFY** (non-blocking: the §8 row for the Lean result carries its own label and makes no running-time claim)
- **Path forward**: "Every reduction in §§1.3 to 6 of this note is a fixed-parameter reduction." (and the same words in the §8 row), or one sentence in §7 that `Circuit.reduction` is a correctness statement about a construction with no running-time claim.

### N6: the construction I(C, k) of §4, applied to an unrestricted k, is not named among the exceptions (CLARIFY, non-blocking on the ruling of F7(g))
- **Pass**: negative
- **Location**: lines 86–90; line 296 (§4 heading); line 377; line 12–13 (abstract)
- **Quote**: "Every other reduction in this note runs in time polynomial in the input size."
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: F7(g). The map (C, k) ↦ I(C, k) has time and output size Θ_C(k + 1) (line 377; measured in the computation record, item 3). The passage names the reduction of §6, which is the only place that applies it to an unrestricted k, and cites "(§4)" for its size. The note does not call §4 a reduction; the abstract describes the hardness proof as "a reduction from weighted circuit satisfiability through a monotone at-most-k problem".
- **Actual label**: PROVEN (pen-and-paper) on the ruling of F7(g)
- **Verdict**: **CLARIFY** (non-blocking on the ruling of F7(g))
- **Path forward**: name the construction in the exception list, for example: "The first conversion in the next paragraph, which adds k inputs, the construction I(C, k) of §4, whose output has size proportional to k + 1, and the reduction of §6, which applies that construction for every k, run in time polynomial in the input size and k; …" (and the same list in the §8 row).

### N3: the domain of k (negative k) (STRENGTHEN CANDIDATE, non-blocking, pre-existing)
- **Pass**: negative
- **Location**: line 81 (definition of WCS: "an integer k"); line 241 (Lemma 5: "0 ≤ k ≤ n"); line 299 (§4: "Let k ≥ 0"); line 502 (Theorem (b): "If k > n … If k ≤ n")
- **Quote**: "decide whether some assignment of weight exactly k makes F true" (line 81)
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: For k < 0 no assignment has weight k, so the answer is no. The branch "If k ≤ n" of Theorem (b) includes k < 0, where neither Lemma 5 (0 ≤ k) nor §4 (k ≥ 0, R = k + 1 ≥ 1) applies; the conversions are likewise undefined for k < 0 (the third report's N2 recorded this for the conversions only). The new sentence "Every reduction in this note is a fixed-parameter reduction" is therefore proved for WCS with k ≥ 0, which is the standard range of a parameter (a parameterization maps instances to natural numbers) and the only range in which k is used in the proofs. The same holds for the composition used at lines 109 to 112. It does not affect any running-time claim of the passage, and it is not introduced by this revision.
- **Actual label**: PROVEN (pen-and-paper) for k ≥ 0
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: write "a nonnegative integer k" at line 81, or add "k < 0 or" to the first case of Theorem (b) ("If k < 0 or k > n, no assignment has weight exactly k …"); the conversions and §6 then need the same clause.

### N4: the step from "polynomial in the input size and k" to f(κ)·poly(input size) is not written (STRENGTHEN CANDIDATE, non-blocking)
- **Pass**: negative
- **Location**: lines 83–89
- **Quote**: "run in time polynomial in the input size and k"
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: The definition at lines 83 to 86 asks for time f(κ)·poly(input size), and the passage proves a bound polynomial in two variables for the two exceptions. The conversion between the two forms is the inequality of F4 (f(κ) = A(κ + 1)^D). It is elementary and standard; the note does not state it, and it does not state f for any reduction.
- **Actual label**: PROVEN (pen-and-paper); the label is supported
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: add "(time at most (k + 1)^c times a polynomial in the input size, so f(κ) = (κ + 1)^c)" after "polynomial in the input size and k".

### N5: the parameter of the conversions is unchanged, but this is implicit (STRENGTHEN CANDIDATE, non-blocking)
- **Pass**: negative
- **Location**: lines 101–108
- **Evidence present**: The definition requires the new parameter to be at most a function of κ. Both conversions produce an instance with the same k ("an assignment of weight exactly k of the new circuit", "an assignment of weight at most k that satisfies the conjunction"), so the new parameter is k. The text never says "the parameter stays k".
- **Actual label**: PROVEN (pen-and-paper); the label is supported
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: "In both conversions the parameter stays k."

## Weasel words

None in the new passage or the new row, and none elsewhere in the target (F6). The one hit of the extended pattern, "standard" at line 537, is the phrase "Python standard library".

## Scope conflation

- The label of the passage is PROVEN (pen-and-paper) for statements about the reductions of §§1.3 to 6. It is not used to support that the class defined in §1.3 is the W[P] of the literature, which the note still places on [1] and [2] (lines 111 to 112).
- Pen-and-paper versus Lean: the passage and its row are pen-and-paper; the Lean row (line 572) is unchanged and the note says the polynomial bounds are not formalized (line 559).
- Polynomial in the input size versus polynomial in (input size, k): the passage keeps them apart and names the two reductions that need the second form; F2 shows that the separation is correct in both directions.
- N2 and N6: the quantifier "every reduction in this note" is wider than the proof pointer (N2: the Lean `Circuit.reduction`) and than the exception list (N6: the construction of §4); F7(g) rules on N6.

## Lean sorry graph

Not applicable: the passage and the new row make no Lean claim. The Lean files were not rebuilt and not re-hashed in this pass.

## Underclaims

None. The exceptions are stated at the strength the evidence gives (necessary and sufficient, F2).

## Strengthen candidates

N3 (domain of k), N4 (explicit f), N5 (parameter of the conversions). N1, N2 and N6 are CLARIFY items. All are optional for the pinned text, with N6 conditional on the ruling of F7(g).

## Label drift

- Changes from the certified text: the sentence "Every reduction in this note runs in polynomial time." was replaced by a passage with a more exact statement and gained the label PROVEN (pen-and-paper) and a table row. The replaced sentence had no label. The evidence for the new label is F2 to F4 above (hand derivation, plus computation).
- The replaced sentence was inexact for the first conversion with binary k (third report, N2). It was inexact in the same way for §6 (R7 with k = 2^m, F2); the third report's N2 says the old sentence "is exact for every reduction used by (a), (b) and §6", and that remark about §6 is not correct for binary k > n, because §6 has no k > n case. The new passage names both exceptions, so this correction of the third report does not leave any inexact text in the pinned target.
- No label is above its evidence. No label is below its evidence.

## Required before CERTIFIED

Nothing, on the ruling of F7(g). **CERTIFIED for the pinned text 6edf9f68e6d5283092c64847244fb81b2b5136740baf06c4116d35aa0a24b2fe** is final for the bytes with that SHA-256.

Optional edits that close N1, N2 and N6 together (the exact replacement for lines 86 to 91; the author decides):

> Every reduction in §§1.3 to 6 of this note is a fixed-parameter reduction. The first conversion in the next paragraph, which adds k inputs, the construction I(C, k) of §4, whose output has size proportional to k + 1, and the reduction of §6, which applies that construction for every k, run in time polynomial in the input size and k; that is polynomial in the input size if k is written in unary or k is at most the input size. Every other reduction in §§1.3 to 6 runs in time polynomial in the input size. These statements about the reductions are **PROVEN (pen-and-paper)**, each where the reduction is given (§1.3 and §§2 to 6).

and for the Basis cell of line 570: "§1.3 (the two conversions), §2 (the map to D), Lemma 5, the size statement of §4, the proof of Theorem (b), §6" (with the claim cell changed to the same list of exceptions).

The `{{NEEDS_UPDATE}}` paragraph (line 575) is the remaining placeholder. Replacing it changes the file's SHA-256, so the pin above will no longer name the new file. If the author edits the passage for N1, N2 or N6 at the same time, the edited sentences are not covered by this report; the edit changes a few phrases and can be re-checked by diff.

## Computation record (scratch files in the session scratch directory were deleted at the end of the audit)

1. **Hashes.** `shasum -a 256` of the target: `6edf9f68e6d5283092c64847244fb81b2b5136740baf06c4116d35aa0a24b2fe` (equals the expected value); of the certified copy: `b58f871bde846855571b0843bb4840d137c199bfc0585583fb8d2f7b0b34915a` (equals pass 3's pin). `scripts/check_horn_circuit_reduction.py` SHA-256 `0cd1ae34f7dea6d3f148fac200a9247b04c253dd0a6d98f93ec4a42df0b0e608` (equal to the prefix pinned in the earlier reports); it was imported without modification.
2. **Diff.** `diff -u` (no git): 2 hunks, as in F1.
3. **Size of I(C, k) as a function of R = k + 1** (`uv run --no-project python -I`; importing the checker script's `Gadget`): fixed random circuit, n = 4, 8 gates: vertices 134, 270, 406, 542, 678, 814, 950, 1086, 1222, 1358, 1494 for R = 1..11 (constant difference 136). Grid n ∈ {1, 2, 3, 5, 8}, gate counts {1, 3, 6, 12}, R ∈ {1, 2, 4, 8, 16, 32} (120 instances): the maximum of vertices/(R·(n + gates)) is 13.0. This is a measurement of the script's physical realization of §4, not a proof; the proof of the bound is the hand count in F2 (R5).
4. **Threshold circuit size** (recursion over the pairs (i′, j′) reachable from (m, k), two gates each): k = 0: 0 gates; (m = 5, k = 3): 18; (5, 5): 10; (5, 6): 0; (5, 10⁶): 0; (20, 10): 220; (20, 20): 40; (20, 21): 0; (20, 2⁶⁰): 0. Lemma 5's n + 1 thresholds: (n = 8, k = 4): 296; (16, 8): 2192; (32, 16): 16928; (32, 32): 64; over n ∈ {4, 8, 16, 32} and k ∈ {0, 1, n/2, n} the count is at most 2n²k (equality at k = 1 for n = 4, 8, 16, 32) and 0 for k = 0. So the gate count grows with k only for k ≤ n, and a threshold with k > (number of bits) has 0 gates.
5. **Prose scan.** `grep` over the whole target (F6).
6. **Process note.** No bare Python; two scripts under `uv run --no-project python -I` (the size computation and one edit helper for this report), both in the scratch directory and deleted at the end. The size computation imported the checker script, which wrote `scripts/__pycache__/check_horn_circuit_reduction.cpython-313.pyc` (git-ignored); I removed that file, identified by its modification time equal to the script's. Read-only `git status` calls (to see whether the report and the cache file were untracked) and one `git check-ignore`; no other git command, no edit of the target or of any other repository file; the one file written is this report. The report is not committed. The scratch directory file `wp-certified-old.md` is the coordinator's and was left in place.

## What I did not check

- **Text outside the two hunks**: rests on the first three reports.
- **Flum–Grohe [1]**: not read. The definition of fixed-parameter reduction at lines 83 to 86 is the note's own and is audited as stated; I did not compare it with the literature's (which also requires f computable, and which defines a parameterization as a map to the natural numbers, relevant to N3).
- **Lean**: no build and no re-hash.
- **Time on a machine**: the bounds are hand-derived and checked on small instances; no asymptotic measurement.
