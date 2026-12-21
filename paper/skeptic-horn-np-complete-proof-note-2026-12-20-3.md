# Math Skeptic Audit (pass 3): NP-completeness of abstract Horn coupling, proof-note rewrite

**Target**: [horn-np-complete-proof-note-2026-12-20.md](horn-np-complete-proof-note-2026-12-20.md)
**Date**: 2026-12-20
**Verdict**: CERTIFIED for SHA-256 `40737ba6fc54ffd75e91967229e741f7193e389dcb9b5c8e95877d17d60ad2c5` (commit `5f784ff22`), with the closing `{{NEEDS_UPDATE}} Verification status` paragraph (lines 476 to 479) unchanged. The paragraph itself was not audited, by instruction. Every other byte of the text was audited across passes 1 to 3; the certification does not carry over to a text whose bytes outside that paragraph differ.
**Criterion used**: the coordinator's pass-3 rule: a finding blocks only if a label is wrong or missing, a proof step is missing, or a stated fact is false. No finding meets it. Three items (F12, F13, F14) remain as non-blocking CLARIFY. The original task brief of this audit said "CERTIFIED only if every finding is OK"; under that stricter rule these three would keep the verdict at NEEDS WORK. The skill's own rule is about labels ("no label above its evidence, none below it, no hedge on a fully supported claim"), and none of the three is a label above or below its evidence. I follow the coordinator's pass-3 rule and say so here.
**Claims audited**: 12 (8 confirmed, 0 downgraded, 0 upgraded, 0 to restate, 4 to clarify, all non-blocking, 0 strengthen candidates)
**Verdict applies to**: the SHA above, checked with `shasum -a 256` before and after the audit.
**Pass-2 report**: [skeptic-horn-np-complete-proof-note-2026-12-20-2.md](skeptic-horn-np-complete-proof-note-2026-12-20-2.md), SHA-256 `adc1350fad566dc555b133a9152b50e33c5dbbc5f96c5536668669c2e2f1df45` (audited text `22c46225…`, commit `77b74c26f`).
**Lean**: no `lake` and no `lake-build` was run; neither worktree was written to. The five modules were recompiled again from source with the toolchain's `lean` binary in a scratch directory (see "What was run").

Other pins: build record `docs/audits/horn-np-lean-build-2026-12-20.md` `3ee29187b5af26694fb1e07d91b936592c87030d8401f11dad352d745807aa12` (edited in `5f784ff22`); checker `scripts/check_horn_np_reduction.py` `293136d97c2eccf640f7ba273c927743ad6691de3c5158ad2876fce02a7c3fb0` (unchanged); Lean files `HornIndep{Core,Matching,ThreeVertex,Paths,Audit}.lean` unchanged since commit `d1d8e2bd1` (digests unchanged from pass 2: Core `f6e063eb…5541`, Matching `c9b4e817…9575`, ThreeVertex `e3118025…ca19`, Paths `4fca83cb…79e0`, Audit `161d3956…6544`).

## Summary

**What stands.** `git diff 77b74c26f 5f784ff22` for the note and the build record has hunks only in §1 (the Karp text), §7 (the "46" clause and the Lean paragraph), the §9 rows 1 and 15, reference [1], and the closing paragraph of the build record. No hunk touches §§2 to 6 (lemmas, proofs and theorem statements), so the pass-1 and pass-2 mathematical checks of those sections stand as they were. The §1 hunk adds a reason (composition of reductions) inside the PROVEN (pen-and-paper) derivation that Independent Set is NP-hard; I checked it (F11). Both blocking findings of pass 2 are resolved: the nine-declaration exception in §7 is true (re-derived in this pass), and the parenthesis on restriction 6 is correct and now marked as a pen-and-paper statement. F8, F9 and F11 are resolved.

**Largest overclaim risk.** None remaining. The sentence "the second audit pass printed their axioms and found only the three core axioms" is true, and is stated in the pass-2 report; it points forward to a status paragraph that does not exist yet (F13).

**Largest underclaim.** None of substance.

**Recommendation.** F13 and F14 are cosmetic; note that any edit to the text outside the closing paragraph changes the SHA, so taking them means a short scoped re-check (a diff of a few words). When the status paragraph is written, have it name the pass-2 report (path and SHA above) as the source of the nine-declaration statement.

## Diff since pass 2 (read in full)

| Hunk | Lines (revised) | Addresses |
|---|---|---|
| §1: reducibility (Definition 3, p. 88) and completeness (Definitions 5 and 6, p. 93) split; "Definition 5" removed from the Main Theorem pinpoint; reason that reductions compose | 107–116 | F11 |
| §7: "(46 of 46 graphs with 3 to 5 vertices and at least one edge)" | 392–393 | F8 |
| §7 Lean paragraph: restriction-6 parenthesis; "except nine declarations …"; the nine named; link to the build record and the `lake build` sentence | 408–426 | F10, F6, F9 |
| §9 row 1: "Definitions 5 and 6"; row 15: core axioms only for the 41 and what they use, nine named | 455, 469 | F11, F6 |
| Reference [1]: "93 (Definitions 5 and 6)" | 483–487 | F11 |
| Build record: replayed from the 2026-12-19 cache, pass-2 recompile, location of the log | lines 59–63 of the record | F9 |

## Claim ledger (pass-3 scope)

| ID | Location | Claim | Stated label | Supported label | Verdict |
|----|----------|-------|--------------|-----------------|---------|
| C1 | 107–116, 455, 486 | Karp chain: reducibility Def. 3 (p. 88); completeness Defs. 5 and 6 (p. 93); Clique complete, Main Theorem item 3 (p. 94); Cook Theorem 2 (p. 92); composition of reductions, with its reason | cited input; PROVEN (pen-and-paper) for the derivation | same | OK |
| C2 | 392–393 | Drop-terminal control: 0 of 46 flagged by the restrictions, 46 of 46 rejected by Δ ≠ α(G), the 46 graphs having 3 to 5 vertices and an edge | EMPIRICALLY VERIFIED | EMPIRICALLY VERIFIED, scope now stated (4 + 11 + 34 graphs, minus 3 edgeless, is 46) | OK |
| C3 | 402–412 | The statements Lean proves, including "(for Theorem B, restriction 6 need not hold, which is Proposition 2.2 and is a pen-and-paper statement)" | PROVEN (Lean); the parenthesis is marked as a pen-and-paper statement | PROVEN (Lean) for the list; PROVEN (pen-and-paper) for the parenthesis, as marked | OK |
| C4 | 413–422, 469 | The statements are those of the 41 printed declarations and what they use, except nine named declarations (restriction 4 in `Blocks`, `Paths`, `ThreeVertex`; `ThreeVertex.card_outer`, `ThreeVertex.card_terminals`; `Paths.restriction_eight`, `ThreeVertex.restriction_eight`, `Paths.matching_isMaximum`, `ThreeVertex.matching_isMaximum`) | PROVEN (Lean); core axioms only for the 41 and what they use | true: re-derived (see "What was run") | OK |
| C5 | 422–424 | "the second audit pass printed their axioms and found only the three core axioms" | statement about an audit | true; stated in the pass-2 report; reproduced in this pass | OK |
| C6 | 424–426 | Link to the build record; "`lake build` in `lean/` reproduces it" | bookkeeping | link resolves; the build command is the one in the logged runs; not run here | CLARIFY, non-blocking (F13) |
| C7 | 455, 469 | §9 rows 1 and 15: one label each | PROVEN (pen-and-paper); PROVEN (Lean) | as stated; each row has one label | OK |
| C8 | 483–487 | Reference [1] pages | bibliographic | pages 88, 92, 93, 94, 103: viewed in the scan in passes 1 and 2 | OK |
| C9 | build record, closing paragraph | Replayed from the 2026-12-19 cache; the pass-2 recompile gave the same 41 lines; the log is in `.lake/lake-build-logs/` | bookkeeping | consistent with the saved logs and with my pass-2 work | CLARIFY, non-blocking (F13) |
| C10 | rest of the note | unchanged since pass 2 | as in the pass-2 ledger | no hunk outside the table above | OK |
| C11 | 458, 470; §0 52–59 | §9 cells "bookkeeping" and "not formalized" | bookkeeping; scope statement | allowed by the project rule for a record without a mathematical claim; the "not formalized" items are labelled in their own rows | CLARIFY, non-blocking (F12) |
| C12 | 106–107, 473 | "uses one cited theorem"; "their one input from the literature is the NP-completeness of Clique [1]" | cited input | the cited statements are two, Theorem 2 (p. 92) and Main Theorem item 3 (p. 94); the note names their bundle "the NP-completeness of Clique" as the single input (lines 122–123, 473; row 455 lists the components) | CLARIFY, non-blocking (F14) |

## Findings

### F6: Lean paragraph coverage (pass 1 and pass 2) — resolved
- **Pass**: negative
- **Location**: lines 413–423, 469
- **Quote**: "The statements above are those of these 41 declarations and of the declarations that they use, except nine declarations that no printed declaration uses or that have no print line. Restriction 4 (`outer_eq_empty` in `Blocks`, `Paths` and `ThreeVertex`, each proved by `rfl`) and the Theorem B counts `ThreeVertex.card_outer` and `ThreeVertex.card_terminals` have no print line and no printed declaration uses them. The instance-level forms `Paths.restriction_eight`, `ThreeVertex.restriction_eight`, `Paths.matching_isMaximum` and `ThreeVertex.matching_isMaximum` apply printed or used declarations to the explicit owner map and have no print line. For these nine the note makes no statement about axioms; the second audit pass printed their axioms and found only the three core axioms (see the verification status below)."
- **Stated label**: PROVEN (Lean), finite content
- **Evidence present**: `HornIndepAudit.lean` (41 print lines); the build record; the pass-2 report
- **Actual label**: PROVEN (Lean), as stated
- **Verdict**: OK
- **Reason**: each clause was checked against freshly compiled modules:
  - The three `outer_eq_empty` theorems are `:= rfl` (source lines `HornIndepCore.lean` 223, `HornIndepPaths.lean` 173, `HornIndepThreeVertex.lean` 110).
  - None of the nine is in the dependency closure of the 41 printed declarations, and no printed declaration reaches any of them (computed).
  - The four instance-level forms are one-line applications of `Blocks.Owners.restriction_eight` (in the closure, used by the printed `restriction_eight_exists`) and `Blocks.Owners.isMaximumMatching` (printed): the proof terms of the four mention those constants (checked).
  - `#print axioms` on each of the nine lists only `propext`, `Classical.choice`, `Quot.sound`.
  - The disjunction "that no printed declaration uses or that have no print line" holds for every one of the nine (all nine have no print line and none is used).
  - The table row at line 469 says the same: core axioms only for the 41 and what they use; nine named, with no print line. The paragraph and the row agree on the count and on the content of the nine (3 + 2 + 4).
  - No other sentence of §7 or §9 claims that the print record covers the nine: lines 413–414 and 469 are the only places that speak of axioms (swept).
- **Path forward**: none.

### F10: parenthesis on restriction 6 (pass 2) — resolved
- **Pass**: negative
- **Location**: lines 408–410
- **Quote**: "and restriction 6 and the alternation of the sides along a path for Theorem A only (for Theorem B, restriction 6 need not hold, which is Proposition 2.2 and is a pen-and-paper statement)"
- **Stated label**: PROVEN (Lean) for the Theorem A items; PROVEN (pen-and-paper) for the parenthesis
- **Evidence present**: Proposition 2.2's second example (arcs u → v, u → v′, which puts a_u in two triples); Lean has `outer_in_one_triple` and `side_alternates` for `Paths` only
- **Actual label**: as stated
- **Verdict**: OK
- **Reason**: "need not hold" is true (a graph with a vertex of out-degree two gives a violation; a graph with one edge does not), the parenthesis is no longer a universal, and it is marked as pen-and-paper.
- **Path forward**: none.

### F8, F9, F11 (pass 2) — resolved
- **F8** (lines 392–393): "46 of 46 graphs with 3 to 5 vertices and at least one edge". The checker's `negative_controls` loops over `nx.graph_atlas_g()` with 3 to 5 vertices and at least one edge: 4 + 11 + 34 − 3 = 46. OK.
- **F9** (lines 424–426; build record): the link `../audits/horn-np-lean-build-2026-12-20.md` resolves (all 9 relative links of the note resolve). The record's new sentences match the logs: in both saved logs of the public checkout no HornIndep module is "Built", and `HornIndepAudit` appears as "Replayed"; the oleans are dated 2026-12-19 01:39, before the runs. The sentence on the pass-2 recompile matches what I did (five modules from the source files with the toolchain's `lean`, all exit 0 with no warnings, same 41 lines). OK, with the cosmetic notes in F13.
- **F11** (lines 107–116, 455, 486): Definition 3 (p. 88) is reducibility; Definitions 5 and 6 are both on p. 93 (viewed in pass 2); Main Theorem item 3 on p. 94; Theorem 2 (Cook) on p. 92. The composition reason is correct: if f runs in time p and g in time q, the output of f has length at most p(n), and g∘f runs in time at most p(n) + q(p(n)); Karp's Remark on p. 88 gives the length bound. OK.

### F12: cells in §9 outside the five labels (pass 2) — unchanged, non-blocking
- **Location**: lines 458, 470; §0 lines 52–59
- **Quote**: "bookkeeping: interpretation and provenance of the source list, no mathematical claim" and "not formalized"
- **Verdict**: CLARIFY, non-blocking (as in pass 2). The project rule defines bookkeeping; the "not formalized" row states an absence whose items are labelled in their own rows. No change needed.

### F13: three cosmetic notes (new, non-blocking)
- **Pass**: positive
- **Location**: lines 422–426; the closing paragraph of the build record
- **Quote**: "(see the verification status below)"; "`lake build` in `lean/` reproduces it"; "The log of the run is in `lean/.lake/lake-build-logs/` of the checkout (untracked)."
- **Stated label**: bookkeeping
- **Verdict**: CLARIFY, non-blocking
- **Reason**: (1) the forward reference resolves only once the placeholder paragraph is replaced; until then the note says "has not been audited" a few lines below a sentence about an audit pass. The coordinator knows this. For traceability the new status paragraph should name the pass-2 report (path and SHA `adc1350f…`) as the source of the nine-declaration statement. (2) In the note, `lean/` is ambiguous between the private repository (many other modules) and the public one; the record says "of the public repository". (3) In the record, `.lake/` is git-ignored rather than untracked; and only `HornIndepAudit` shows as "Replayed" in the logs because the other four modules have no messages to replay (none is "Built"). None affects a label or a fact that the note relies on.
- **Path forward**: optional wording changes.

### F14: "one cited theorem" after the Karp chain gained Cook's theorem (new, non-blocking)
- **Pass**: negative
- **Location**: lines 106–107 and 473; the chain at lines 107–116; row 455
- **Quote**: "IS is NP-hard by the following argument, which uses one cited theorem." and "their one input from the literature is the NP-completeness of Clique [1]."
- **Stated label**: cited input (PROVEN (pen-and-paper) for the derivation)
- **Evidence present**: the chain cites Theorem 2 (Cook, p. 92) and Main Theorem item 3 (p. 94), plus Definitions 3, 5, 6; row 455 lists "Definition 3, Theorem 2, Definitions 5 and 6, Main Theorem item 3"
- **Actual label**: cited input, as stated
- **Verdict**: CLARIFY, non-blocking
- **Reason**: the sweep for this pattern found it. Counted literally, two statements of [1] are cited, not one; the count was accurate before the pass-1 fix (then only the Main Theorem was cited) and stayed after Cook's theorem was added. I do not treat it as a false stated fact: in the note's own terms the single input is the named result "the NP-completeness of Clique" (the abstract, lines 122–123, line 473 and rows 466–467 all say so), and row 455 lists its components. It differs from pass-2 F10 in that F10 was a universal about a mathematical property (restriction 6 for Theorem B) that is false on one reading and that sat inside a sentence of Lean-proved statements, so a label was mixed; here no mathematical claim and no label depends on the count, both statements carry the same label (cited input), and every reading of "one" leaves the PROVEN-with-cited-input label of rows 455, 466 and 467 correct. If the coordinator reads "one cited theorem" as a literal count, the repair is a few words and changes the SHA.
- **Path forward**: "which uses one cited result, the NP-completeness of Clique (Theorem 2 and Main Theorem item 3 of [1])".

## Weasel words

Whitespace-normalised scan of the target (placeholder paragraph excluded) and a word scan of the build record, whole words. The project rule's banned phrases (the family of words for sameness of two statements, the prose abbreviation of the biconditional, the phrases that state a biconditional in words) and the two reserved premise phrases: none occurs in the target or in the record; this report avoids them too. The skill's weasel list: none occurs in the target. Near-synonym hits, all as in pass 2: "The same argument" (line 370, Theorem B proof, names the lemmas to substitute), "immediate" (line 248, with its reason in the sentence), "natural" (lines 52, 406, 469: a quoted word of the source and "natural number"). The new text has none.

## Scope conflation

None. The Lean row has one label and names the nine declarations outside the print record; the pen-and-paper remark in the Lean sentence is marked as such; the cited inputs stay marked as cited.

## Lean sorry graph

Empty. The five files contain none of `sorry`, `admit`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `axiom`, `opaque` (textual scan in pass 2; the files are unchanged). Fresh compile in this pass: all five exit 0, no warning text, 41 axiom lines each listing only `propext`, `Classical.choice`, `Quot.sound`. The nine declarations of F6 list only those three (printed in this pass).

## Underclaims, strengthen candidates, label drift

None. The new §9 Lean row keeps one label (PROVEN (Lean)) and narrows the axiom statement to what the record shows; the Karp rows keep PROVEN (pen-and-paper) with the cited input marked.

## Required before CERTIFIED

None. Conditions on what follows (not on this verdict): the closing paragraph is replaced after this certification, so the SHA of the final file will differ from `40737ba6…`. The text outside that paragraph should be checked byte-identical to the certified text (a diff that touches only lines 476 to 479); the new paragraph should say that the audit passes 1 to 3 covered the text outside it, name the pass-2 report for the nine-declaration statement, and claim no more than that.

## What was run

All read-only on both worktrees; scratch directory deleted at the end.

- **Pins.** `shasum -a 256`: target `40737ba6…ad2c5`; build record `3ee29187…aa12`; pass-2 report unchanged `adc1350f…1df45`; the five Lean files and the checker unchanged.
- **Diff.** `git diff 77b74c26f 5f784ff22 -- <note> <build record>` read in full; the revised §1, §7 and §9 read in context.
- **Links.** All 9 relative links of the note resolve (checked by program).
- **Lean, no `lake`.** Recompiled the five modules in dependency order with the toolchain's `lean` (v4.37.0, `-R lean -o <scratch>`; `LEAN_PATH` = scratch first, then the public checkout's package build directories): all exit 0, no warnings; the `HornIndepAudit` output has 41 records, each `[propext, Classical.choice, Quot.sound]`. A meta-program over the compiled modules: none of the nine named declarations is in the closure of the 41; none of the 41 reaches any of the nine; `Blocks.Owners.restriction_eight` and `Blocks.Owners.isMaximumMatching` are in the closure; each of the four instance-level forms mentions its generic constant; `#print axioms` on the nine: core axioms only. Not covered: the 18467-job library build, the `TauHorn*` modules, the Mathlib oleans, and the sentence "`lake build` in `lean/` reproduces it" (not run).
- **Logs.** Read the saved lake logs of the public checkout (`.lake/lake-build-logs/47678-…log`, `74264-…log`): `HornIndepAudit` "Replayed", no HornIndep module "Built"; `.lake/` is git-ignored; olean timestamp 2026-12-19 01:39.
- **Scans.** Banned and weasel words as above; sweep of the note for "axiom", "print", "41", "nine", "Definition", "one cited", "one input", "single".
- **Not re-run.** The pass-1 and pass-2 code tests (Δ = α(G), counts, restriction 8, the Theorem B class check): no hunk touches the mathematics. The project checker: unchanged script, and the only §7 change is the "46" clause. The Karp pages were not re-viewed in this pass; pages 88 to 94 were viewed in pass 2.
