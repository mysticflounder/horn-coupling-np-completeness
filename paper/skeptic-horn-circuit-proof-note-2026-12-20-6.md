# Math Skeptic Audit (sixth, scoped pass): the nonnegative-k change in §6 of the W[P] Horn proof note

**Target**: [horn-circuit-proof-note-2026-12-20.md](horn-circuit-proof-note-2026-12-20.md) (594 lines; working tree equals commit `ec73d25a0`)
**Target SHA-256 (verified with `shasum -a 256` before reading and again at the end, and pinned)**: `9077191ca745a09b8fe07fdad5acb28513bfc580d3dcc586b349e956645c6007`
**Text certified in pass 5**: SHA-256 `49efe110c281b41268df0d2fad85ff0d30f539ab4e7f584264f74436266bdcfd`, reconstructed with `git show 09f8dd1ad:docs/proofs/horn-circuit-proof-note-2026-12-20.md` (re-hashed: equal)
**Committed final text of pass 5**: SHA-256 `341c0d9ea855270a2525d57b0017bf356b4cacd021165b50b5b55006e1081cce` (commit `b34886dca`, re-hashed)
**Earlier reports**: [first](skeptic-horn-circuit-proof-note-2026-12-20.md), [second](skeptic-horn-circuit-proof-note-2026-12-20-2.md), [third](skeptic-horn-circuit-proof-note-2026-12-20-3.md), [fourth](skeptic-horn-circuit-proof-note-2026-12-20-4.md), [fifth](skeptic-horn-circuit-proof-note-2026-12-20-5.md) (none modified by this pass)
**Date**: 2026-12-20
**Verdict**: **CERTIFIED for the pinned text SHA-256 9077191ca745a09b8fe07fdad5acb28513bfc580d3dcc586b349e956645c6007 (`9077191c…`), with the closing `{{NEEDS_UPDATE}}` "Verification status" paragraph unchanged (a placeholder, not audited).**
**Blocking findings**: 0. Non-blocking: 1 CLARIFY (N2, the Basis cell of the §6 row, unchanged from the second report's ruling), 1 STRENGTHEN CANDIDATE (N1, the empty-AND convention) and the still-open optional points of earlier reports (N3).
**Claims audited**: 4 ledger entries of changed text (3 confirmed at the stated label, 1 to clarify (C4, N2, non-blocking); 0 downgraded, 0 upgraded, 0 to restate; 1 strengthen candidate (N1, attached to C2)); the re-check of the fifth report's N1 (resolved); 35 constructed instances for k = 0, 1, 2, 3 (all agree with the Proposition).

## Scope

- **Covered.** The one changed word in §6 (line 516) and everything that the word touches: §6 for k = 0 (including m = 0 and an empty E_ℓ), its consistency with the definition of WCS (§1.3, line 81), the construction I(C, k) of §4 (k ≥ 0, R = k + 1, d = k + 1), Lemma 5 and the Proposition of §5; the support of the sentence about W[2]-completeness by [4]; every other use of k in §§1.3 to 6 and in the §8 table; the banned-word and weasel-word scan over the whole target.
- **Not audited.** The closing "Verification status" paragraph (line 577), which is the `{{NEEDS_UPDATE}}` placeholder again. All other text is byte-identical to the text certified in the fifth report and rests on the first five reports. No Lean build; Flum–Grohe [1] not read.

## Diff

1. **Against the committed final text of pass 5** (`git diff b34886dca ec73d25a0 -- docs/proofs/horn-circuit-proof-note-2026-12-20.md`, read-only): two hunks.
   - Line 516 (§6): "and an integer k." becomes "and a nonnegative integer k."
   - The "Verification status" paragraph (the 22-line audit-history text of commit `b34886dca`) is replaced by the five-line `{{NEEDS_UPDATE}}` placeholder (`git diff --numstat`: 6 lines added, 23 removed, which is these two changes).
2. **Against the pass-5 certified text** (`git diff 09f8dd1ad ec73d25a0 -- …`; the blob at `09f8dd1ad` hashes to `49efe110…`): **one hunk, one line**, the §6 change above. The placeholder paragraph of the target is therefore byte-identical to the one the fifth report certified around, and the only difference from the certified text is the one word.
3. The working-tree file equals `ec73d25a0` (`git diff ec73d25a0 -- …` is empty).

This is what the coordinator described: exactly the one §6 word, plus the status paragraph back to the placeholder.

## Summary

The change is correct and complete. §6 now says "a nonnegative integer k", which agrees with line 81 (WCS), with "Let k ≥ 0 and R = k + 1" in §4 (line 301) and with the proof of the Proposition, which never uses a bound on k. For k = 0 (R = 1, d = 1) the two implications of §6 hold in every case, including m = 0 (the empty AND, the circuit C is the constant 1, h(C) = 0, Δ = 1) and an empty E_ℓ (C is false everywhere, h(C) = ∞, Δ = 0 and no hitting set exists). I checked this by hand and on 35 instances built by an independent re-implementation of §4 that supports constants, for k = 0, 1, 2 (and 3 for n = 0), with an exhaustive control on 18 of them: all agree with Δ = max(0, R − h(C)). The citation of [4] supports the sentence as written: the sentence cites W[2]-completeness as a cited fact, claims only that the construction reduces Hitting Set to HG with parameter d = k + 1, and says nothing about membership or about k = 0 in the source. No "an integer k" remains in §§1.3 to 6 or in the §8 table (the remaining "integer" occurrences are g, j and the nonnegative k of line 81 and line 516). No banned or weasel word occurs. The one open point that touches §6 is a pre-existing convention gap that k = 0 makes visible but does not create (N1: the empty AND).

## Claim ledger (changed text; line numbers refer to the pinned target)

| ID | Location | Claim | Stated label | Supported label | Verdict |
|----|----------|-------|--------------|-----------------|---------|
| C1 | 516 | Hitting Set instances are given by sets E₁, …, E_m ⊆ {1, …, n} and "a nonnegative integer k" | definition | n/a (definition); consequences checked in F2 to F4 | OK |
| C2 | 520–522 | If a hitting set of size at most k exists, then h(C) ≤ k and Δ ≥ 1; if Δ ≥ 1, then h(C) ≤ k by the Proposition of §5 and a hitting set of size at most k exists, for every k ≥ 0 | PROVEN (pen-and-paper), by lines 524–525 | PROVEN (pen-and-paper) | OK; N1 (empty-AND convention, unchanged) |
| C3 | 522–525 | "So the construction also reduces that problem to HG with parameter d = k + 1"; the reduction is PROVEN (pen-and-paper), the W[2]-completeness of Hitting Set is cited from [4] | PROVEN (pen-and-paper) for the reduction; cited for the completeness | the same | OK |
| C4 | 570 | The §8 row "§6: Hitting Set reduces to HG with d = k + 1": one label, text agrees with §6 | PROVEN (pen-and-paper) for the reduction; cited | the same | CLARIFY (non-blocking; N2, the Basis cell, unchanged) |

## Findings

### F1: the diff is exactly the one word and the placeholder paragraph
- **Pass**: negative
- **Location**: whole file
- **Evidence present**: see "Diff". Hashes: target `9077191c…` (working tree and `git show ec73d25a0:…`), `b34886dca` text `341c0d9e…`, `09f8dd1ad` text `49efe110…`. The diff against the pass-5 certified text has one hunk with one changed line (516). The status paragraph is the placeholder (the same five lines that the target had before `b34886dca`), and it is not audited here.
- **Actual label**: n/a
- **Verdict**: **OK**

### F2: §6 at k = 0 is consistent with §1.3, §4, Lemma 5 and the Proposition of §5
- **Pass**: negative, then positive
- **Location**: lines 514–525; line 81; line 301; lines 404–502 (the Proposition and its proof; the constants in §4.2 are at lines 365–367)
- **Quote**: "If a hitting set of size at most k exists, then h(C) ≤ k and Δ ≥ 1; if Δ ≥ 1, then h(C) ≤ k by the Proposition of §5 and a hitting set of size at most k exists." (lines 520–522)
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**:
  - **Consistency of the domains.** Line 81 defines WCS with "a nonnegative integer k"; §4 starts "Let k ≥ 0 and R = k + 1" (line 301), so I(C, 0) is defined and has R = 1 and d = 1; §6 now has k ≥ 0, the same range. The remark of §6 uses Lemma 5 only for "the long ANDs and ORs are split into binary gates as in Lemma 5", not its hypothesis 0 ≤ k ≤ n, which belongs to Theorem (b) (a WCS question with n inputs) and is not part of §6. The Proposition of §5 is stated for I(C, k) with every k ≥ 0 and its proof uses R ≥ 1 only (R = 1 is handled where the proof says "When R = 1 the only initial owner is the last", line 452), and never k ≤ n.
  - **The two implications for k = 0 (R = 1).** For the circuit C of §6, if an assignment makes C true, the set of inputs set to 1 meets every E_ℓ, and if that set meets every E_ℓ the assignment makes C true; so h(C) is the least size of a hitting set, or ∞ if some E_ℓ is empty (the OR of no inputs is 0). A hitting set of size at most 0 is the empty set, which meets every E_ℓ only if there is none: it is a hitting set if m = 0, and it is not one if m ≥ 1. So a hitting set of size at most 0 exists if m = 0 and does not exist if m ≥ 1. For m = 0, C is the empty AND, which is true on every assignment, h(C) = 0 ≤ k and, by the Proposition, Δ = max(0, 1 − 0) = 1 ≥ 1. Conversely Δ ≥ 1 gives max(0, 1 − h(C)) ≥ 1, so h(C) ≤ 0, so h(C) = 0 and the least hitting set has size 0. If m ≥ 1 and every E_ℓ is non-empty, no hitting set of size 0 exists, h(C) ≥ 1, and Δ = max(0, 1 − h(C)) = 0, so both sides of each implication are false. If some E_ℓ is empty, h(C) = ∞, Δ = 0 ("Δ = 0 when h(C) = ∞", line 404), and no hitting set exists at all.
  - **m = 0 and the circuit.** Here C has no gate and is the constant 1; its dual B is the constant 0. §4.2 handles this case: "A constant gate 0 has a rootless path φ^i with one initial node and no full triple, whose tail supplies its uses", and the final terminal f_i reads the output signal from that path. I traced the lower bound of the Proposition with S = ∅ (a satisfying set of size h(C) = 0): the roots and the root paths are omitted, the φ^i path has nothing omitted and no selected terminal, every f_i is unselected, so there are no payments and the gain is R. The upper bound Δ ≤ d = R is Lemma 1.
  - **An empty E_ℓ.** Then C contains the constant 0 (the empty OR) and B contains a constant 1 gate, which §4.2 says "reads true occurrences of ρ_i directly and has no path". The upper bound of the Proposition turns a cover of positive gain into a satisfying set S of C (its claim for the constant 1, "the occurrences are true occurrences of ρ_i", is at line 427), and no satisfying set exists when C is unsatisfiable; so h(C) = ∞ gives Δ = 0, as line 404 states.
  - **Computation.** I wrote an independent implementation of §4.1 to §4.2 that supports constants (the checker script's `Gadget` does not; its §7 text says so), populated the checker's closure oracle with it, and compared with Δ = max(0, R − h(C)) (35 instances, details in the computation record): identity, AND, OR for k = 0, 1, 2; C = constant 1 (the case m = 0) for n = 0 and n = 2 and k = 0 to 3 (n = 0) or 0 to 2 (n = 2); C = constant 0 (empty E_ℓ) likewise; AND(x₀, constant 0), OR(x₀, constant 1), AND(x₀, constant 1) for k = 0, 1, 2; the Hitting Set circuit for E₁ = {x₀}, E₂ = {x₀, x₁}, k = 0, 1, 2. Every instance has support deficiency exactly R (asserted), and 18 of them (all instances with at most 20 outer vertices) were also checked by exhaustive enumeration of outer assignments, which agreed with the closure oracle. All 35 agree with the Proposition. This is EMPIRICALLY VERIFIED on these instances only; it supports the hand derivation and does not replace it.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK** (C1, C2)

### F3: the citation of [4] for W[2]-completeness supports the sentence as written
- **Pass**: negative
- **Location**: lines 522–525; the Basis cell of the §6 row (line 570)
- **Quote**: "Hitting Set is W[2]-complete when parameterized by the solution size [4, p. 55:4]. So the construction also reduces that problem to HG with parameter d = k + 1. This remark is **PROVEN (pen-and-paper)** for the reduction; the W[2]-completeness of Hitting Set is cited from [4]."
- **Stated label**: PROVEN (pen-and-paper) for the reduction; cited for the completeness
- **Evidence present**: The library copy of [4] (corpus `ikkps23-fair-hitting-set-mfcs2023`, chunk PG6SDB, the passage "Hitting Set in Parameterized Complexity") reads: "Hitting Set is known to be W[2]-complete parameterized by the solution size in general." It states no range for k and makes no separate statement about k = 0. The sentence of the note:
  - claims W[2]-completeness of Hitting Set parameterized by the solution size, which is what the passage says, and labels it "cited from [4]", not proved;
  - claims, as a proved remark, only that the construction reduces Hitting Set (with k ≥ 0) to HG with parameter d = k + 1, which is F2 together with the parameter bound d = k + 1 and the cost of §1.3;
  - claims nothing about membership of HG, about W[2]-hardness of HG, or about k = 0 in the source. Nothing in §1.2 or §5 depends on it (the W[P]-hardness of HG comes from Theorem (b), via WCS).
  The coordinator asked whether the source still supports the sentence now that k may be 0. The source's statement is about the problem in general, and the instances that k = 0 and m = 0 or an empty E_ℓ add are decided in polynomial time (a yes-instance for m = 0 with k = 0, a no-instance for m ≥ 1 with k = 0, and a no-instance for every k if some E_ℓ is empty), so a W[2]-hardness or W[2]-membership statement for the source's instances carries over to the note's slightly larger class, in both directions. This does not need to be said in the note, because the note claims nothing that depends on it.
- **Actual label**: PROVEN (pen-and-paper) for the reduction; cited for [4]'s statement
- **Verdict**: **OK** (C3)

### F4: every other use of k in §§1.3 to 6 and in the §8 table
- **Pass**: negative
- **Location**: whole target
- **Evidence present**: Search of the target for "integer", "negative", "nonnegative", "k ≥ 0", "0 ≤ k", "k < 0", "k ≤ n", "k > n" and every "k" in the §8 table, all hits read. Occurrences of "integer": line 40 (g, HG), line 81 (nonnegative k, WCS), line 189 (g, Lemma 3), line 260 (j ≥ 0, the threshold circuits), line 516 (nonnegative k, §6). No "an integer k" remains. Uses of k: the conversions of §1.3 and Lemma 5, the proof of Theorem (b) and §4 all take k ≥ 0 (fifth report, F4, unchanged); §6 is now in line with them. The §8 table has no range of k to update: its rows say "d = k + 1" (the §6 row), "k = 0, 1, 2" (the finite controls) and the exception list of the §1.3 row; none of them says "integer k". The passage of §1.3 says "the reduction of §6, which applies that construction for every k" (lines 88–89), which is now literally true for the Hitting Set instances of §6.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **OK**

### F5: labels, the §8 row, and the banned and weasel words
- **Pass**: negative
- **Location**: line 516; §6; §8 table; whole target
- **Evidence present**:
  - **Labels.** §6 carries one label ("PROVEN (pen-and-paper)" for the reduction, line 524), and the §8 row for §6 carries the same label plus "the W[2]-completeness of Hitting Set is cited from [4]". The change adds no claim and removes none, and no stronger or weaker label is introduced.
  - **Banned and weasel words.** Case-insensitive search of the whole target for: equivalent, equivalence, logically the same, iff, if and only if, exactly when, precisely when, ⇔, ⟺, clearly, obvious(ly), trivial(ly), it follows, one can show, can show, without loss, WLOG, similarly, should, likely, presumably, naturally, simply, easily, immediate, straightforward, routine, well-known, evidently, of course, essentially, merely, seems, appears to, we believe, clear, surely, note that, standard, readily, just. The only hit is "standard" in "Python standard library" (line 539). Line 516 contains none of them. Markers: one `{{NEEDS_UPDATE}}` (line 577), the placeholder, not audited; no other marker.
- **Verdict**: **OK** (C4)

## Non-blocking observations

### N1: the empty AND (m = 0) has no stated convention in §6; k = 0 makes the case visible (STRENGTHEN CANDIDATE, non-blocking; the second report's N2 (iii), unchanged)
- **Pass**: negative
- **Location**: lines 517–519
- **Quote**: "an empty OR is the constant 0, and the long ANDs and ORs are split into binary gates as in Lemma 5"
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: §6 states the convention for the empty OR and not for the empty AND, which arises for m = 0 (and, as a one-argument AND or OR, for m = 1 or |E_ℓ| = 1). The statement "h(C) is the least size of a hitting set" for m = 0 (the empty set is the least hitting set, so h(C) = 0) uses that the empty AND is the constant 1; for k = 0 the question is exactly whether m = 0, so the convention matters there, but it matters equally for every k ≥ 0 and the case existed before this change. The universal convention (an empty conjunction is true) is the one that makes the statement true, I used it in F2, and the constructed instances for C = constant 1 agree with it. The label is supported.
- **Ruling against the blocking criteria (a wrong or missing label, a missing proof step, a false stated fact).** It is not a missing proof step: the proofs of §4 and §5 treat a constant circuit (the constant 1 and the constant 0 appear in §4.2), the identification of h(C) with the least hitting set holds under the universal convention, and what is unstated is the value of a degenerate case of the circuit's definition. It is not a false fact and not a missing label. The second report ruled the same point (its N2 (iii)) non-blocking, and the change under audit adds no case: "an integer k" already admitted k = 0 and m = 0 (and m = 0 arises for every k ≥ 1 as well); the change removes only k < 0.
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: **STRENGTHEN CANDIDATE** (non-blocking)
- **Path forward**: "an empty OR is the constant 0, an empty AND is the constant 1, and a one-argument AND or OR is its argument".

### N2: the Basis cell of the §6 row names §5 and Lemma 5 and not §4 or §6 (CLARIFY, non-blocking; the second report ruled it acceptable, unchanged)
- **Pass**: negative
- **Location**: line 570
- **Evidence present**: The argument of §6 uses the Proposition of §5 (which is stated for I(C, k) of §4) and cites Lemma 5 only for splitting long gates. The cell names the two places the argument cites. It does not name §4, which defines I(C, k) and states its size, or §6 itself, which contains the argument. The label and the claim are unaffected, and the cell names every place the argument cites; this is the point the second report (line 104) ruled "acceptable, with the omission of §4 as a non-blocking wording point". I rule it the same way: a citation that is incomplete, not a label above its evidence.
- **Verdict**: **CLARIFY** (non-blocking)
- **Path forward**: "§4, §5 and Lemma 5".

### N3: open optional points of the earlier reports (STRENGTHEN CANDIDATE, non-blocking, none touched by this change)
- The fifth report's N2 (the step from "polynomial in the input size and k" to f(κ)·poly and f itself), N3 (the parameter of the two conversions stays k), N4 (restate k ≥ 0 where used: "If 0 ≤ k ≤ n" in the proof of Theorem (b); the two fixed WCS instances of Theorem (a)) and the third report's N3 (what the composition sentence leaves implicit). None is affected by the §6 word, and none changes a label.

## Disposition of the fifth report's non-blocking points

| Fifth report | Revision | Re-check |
|---|---|---|
| N1 (CLARIFY): §6 says "an integer k" | line 516 now says "a nonnegative integer k" | resolved: OK (F2, F4) |
| N2 (explicit f), N3 (parameter of the conversions), N4 (restating k ≥ 0) | not changed | open, optional (N3 above) |

## Weasel words

See F5. None of the banned words occurs; none of the weasel words occurs in a proof context. The one extra hit, "standard" at line 539, is "Python standard library".

## Scope conflation

- The EMPIRICALLY VERIFIED instances of F2 are a control of the Proposition at k = 0 to 3 for small circuits with constants; the note's label for the reduction (PROVEN (pen-and-paper)) rests on the proof, and the finite controls of §7 keep their own label and scope (six input-fed circuits, k = 0, 1, 2; no constants).
- Cited versus proved: the W[2]-completeness of Hitting Set is cited from [4] and is not used to support any proved sentence of the note; the reduction is proved.
- Lean versus pen-and-paper: unchanged; the change touches no Lean statement.

## Lean sorry graph

Not applicable: the change makes no Lean claim. No Lean build; no Lean file was touched in this revision.

## Underclaims

None.

## Strengthen candidates

N1 (empty-AND convention), N3 (open optional points). N2 is a CLARIFY. All are optional for the pinned text.

## Label drift

- Changes from the text certified in the fifth report: one word in §6 (line 516). No label was strengthened or weakened; the §6 remark and its §8 row keep PROVEN (pen-and-paper) for the reduction and "cited" for the completeness.
- The status paragraph is the placeholder again; the committed text of `b34886dca` that replaced it is not part of the pinned text.
- No label is above its evidence. No label is below its evidence.

## Required before CERTIFIED

Nothing. **CERTIFIED for the pinned text SHA-256 9077191ca745a09b8fe07fdad5acb28513bfc580d3dcc586b349e956645c6007 (`9077191c…`), with the closing `{{NEEDS_UPDATE}}` paragraph unchanged**, is final for the bytes with that SHA-256. Replacing the placeholder changes the SHA-256, so the pin will no longer name the new file; the replacement wording is not covered by this report.

## Computation record (my scratch files in the session scratch directory were deleted at the end of the audit)

1. **Hashes.** Target (working tree) and `git show ec73d25a0:…`: `9077191ca745a09b8fe07fdad5acb28513bfc580d3dcc586b349e956645c6007`; `git show b34886dca:…`: `341c0d9e…`; `git show 09f8dd1ad:…`: `49efe110…`. Re-hashed at the end of the audit: unchanged. The checker script `scripts/check_horn_circuit_reduction.py`, SHA-256 prefix `0cd1ae34f7dea6d3…`, unchanged since the earlier reports.
2. **Diffs.** `git diff b34886dca ec73d25a0 -- …` (two hunks: line 516 and the status paragraph) and `git diff 09f8dd1ad ec73d25a0 -- …` (one hunk: line 516). Both read-only.
3. **Independent construction with constants** (`uv run --no-project python -B -I`, no bytecode written): a re-implementation of §4.1 and §4.2 (paths with alternating owner types, root paths with true occurrences on demand, input paths with R initial nodes and the triples τ_{j,i}, gate paths for AND and OR, the constant-0 path φ^i, the constant-1 gate reading true occurrences, the final terminals f_i). The resulting incidence data were loaded into the checker's `Gadget` methods `support_deficiency()`, `closure_optimum()` and `direct_outer_optimum()`. 35 instances: identity, AND, OR (n = 1, 2) at k = 0, 1, 2; the constant 1 with n = 0 (k = 0 to 3) and n = 2 (k = 0 to 2); the constant 0 with n = 0 (k = 0 to 3) and n = 2 (k = 0 to 2); AND(x₀, constant 0), OR(x₀, constant 1), AND(x₀, constant 1) at k = 0, 1, 2; the Hitting Set circuit AND(x₀, OR(x₀, x₁)) at k = 0, 1, 2. All 35 have support deficiency exactly R and closure optimum equal to max(0, R − h(C)); the 18 instances with at most 20 outer vertices were also checked by exhaustive enumeration, which agreed. One choice of mine that the note does not fix: in the instances with C = constant 0 the output of B is the constant 1, which §4.2 gives no path ("reads true occurrences of ρ_i directly"), so the sentence "If the output of B is an input or a constant, the output signal is read from that path" does not by itself say where f_i reads it; my builder reads it from a true occurrence of ρ_i (typed P) paired with another true occurrence (typed Q), which is the reading that the constant-1 gate sentence gives. The result does not depend on which typed occurrences are used, and this does not affect a label. The two oracles are the checker's; the re-implementation is mine, and on the three constant-free circuits it gives the values max(0, R − h) that the checker's own suite asserts for the same circuits at k = 0, 1, 2. Instance sizes: 4 to 68 outer vertices. Running time under 4 seconds each.
4. **Library lookup** for [4]: a search of the library corpus `ikkps23-fair-hitting-set-mfcs2023` and a full-text read of chunk `PG6SDB` (F3).
5. **Prose scan and use of k.** `grep` over the whole target (F4, F5).
6. **Process note.** No bare Python; four scripts, all run with `uv run --no-project python -B -I` (one construction script for item 3 and the helper scripts that edited this report), all in the scratch directory and all deleted at the end. Read-only git calls only (`git show`, `git diff`, `git log`, `git status`). No edit of the target or of any repository file other than this report; the one file written is this report. The report is not committed. The earlier reports were not modified. The coordinator's scratch directory files were left in place.

## What I did not check

- **Text outside the one changed word**: rests on the first five reports. The placeholder paragraph is not audited.
- **Flum–Grohe [1]** and the full text of [4] beyond the cited passage: not read. [4]'s own definition of Hitting Set (the range of k) was not located in the library excerpts; F3 shows that the note's sentence does not depend on it.
- **Lean**: no build.
- **Machine time**: the bounds are hand-derived; no asymptotic measurement.
