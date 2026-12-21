# Build record: the Lean files of the NP-completeness note, 2026-12-20

Command: `lake-build` in `lean/` of the staged public checkout of `horn-coupling-np-completeness`
(public `main` `681ef69`; toolchain `leanprover/lean4:v4.37.0`, Mathlib at the revision pinned in `lean/lakefile.toml`).
Result: `Build completed successfully (18467 jobs)`, exit status 0. No `sorry` and no warning text in the log.

SHA-256 of the five modules built (the files of the NP-completeness note):

- `f6e063ebbda1271eb83aa1d4520a22d177b343dad62f4c70aacab9ad781e5541` `ModularSchur/HornIndepCore.lean`
- `c9b4e817131cff93c3df02042abb5bbe231a69fd175f47d07fca46c1c3b09575` `ModularSchur/HornIndepMatching.lean`
- `e3118025d29c93e8a6751451d8cbad941d09543af9337fdde7e6e7ec91a2ca19` `ModularSchur/HornIndepThreeVertex.lean`
- `4fca83cb4cdc157a31a1465500677bcbf745c182429dc75dbc9874d863c079e0` `ModularSchur/HornIndepPaths.lean`
- `161d39566fdba6215e9af54e8238f5d3c4e5a7965edad7d99143e877f2816544` `ModularSchur/HornIndepAudit.lean`

The module `HornIndepAudit` printed 41 axiom lines. Each lists exactly `propext`, `Classical.choice`, `Quot.sound`:

1. line 46: `ModularSchur.HornIndep.Blocks.lower`
2. line 47: `ModularSchur.HornIndep.Blocks.upper`
3. line 48: `ModularSchur.HornIndep.Blocks.value_iff`
4. line 49: `ModularSchur.HornIndep.Blocks.value_iff_exists_indepSet`
5. line 50: `ModularSchur.HornIndep.Blocks.Owners.isMaximumMatching`
6. line 51: `ModularSchur.HornIndep.Blocks.Owners.restriction_eight_exists`
7. line 52: `ModularSchur.HornIndep.exists_orientation`
8. line 54: `ModularSchur.HornIndep.Paths.delta_eq`
9. line 55: `ModularSchur.HornIndep.Paths.value_iff_exists_indepSet`
10. line 56: `ModularSchur.HornIndep.Paths.wellTyped`
11. line 57: `ModularSchur.HornIndep.Paths.mem_support`
12. line 58: `ModularSchur.HornIndep.Paths.side_alternates`
13. line 59: `ModularSchur.HornIndep.Paths.support_degree_two`
14. line 60: `ModularSchur.HornIndep.Paths.head_in_one_triple`
15. line 61: `ModularSchur.HornIndep.Paths.outer_in_one_triple`
16. line 62: `ModularSchur.HornIndep.Paths.pair_in_one_triple`
17. line 63: `ModularSchur.HornIndep.Paths.restriction_eight_exists`
18. line 64: `ModularSchur.HornIndep.Paths.block_deficiency`
19. line 65: `ModularSchur.HornIndep.Paths.card_roots`
20. line 66: `ModularSchur.HornIndep.Paths.mem_roots`
21. line 67: `ModularSchur.HornIndep.Paths.card_outer`
22. line 68: `ModularSchur.HornIndep.Paths.card_sup`
23. line 69: `ModularSchur.HornIndep.Paths.card_support`
24. line 70: `ModularSchur.HornIndep.Paths.card_triple`
25. line 71: `ModularSchur.HornIndep.Paths.card_arcs`
26. line 72: `ModularSchur.HornIndep.Paths.exists_slots`
27. line 74: `ModularSchur.HornIndep.ThreeVertex.delta_eq`
28. line 75: `ModularSchur.HornIndep.ThreeVertex.value_iff_exists_indepSet`
29. line 76: `ModularSchur.HornIndep.ThreeVertex.wellTyped`
30. line 77: `ModularSchur.HornIndep.ThreeVertex.mem_support`
31. line 78: `ModularSchur.HornIndep.ThreeVertex.support_degree_two`
32. line 79: `ModularSchur.HornIndep.ThreeVertex.head_in_one_triple`
33. line 80: `ModularSchur.HornIndep.ThreeVertex.pair_in_one_triple`
34. line 81: `ModularSchur.HornIndep.ThreeVertex.restriction_eight_exists`
35. line 82: `ModularSchur.HornIndep.ThreeVertex.block_deficiency`
36. line 83: `ModularSchur.HornIndep.ThreeVertex.card_roots`
37. line 84: `ModularSchur.HornIndep.ThreeVertex.mem_roots`
38. line 85: `ModularSchur.HornIndep.ThreeVertex.card_support`
39. line 86: `ModularSchur.HornIndep.ThreeVertex.card_triple`
40. line 88: `ModularSchur.HornIndep.Audit.paths_one_vertex`
41. line 89: `ModularSchur.HornIndep.Audit.threeVertex_one_vertex`

This record was made from the log of the run. In that run the five HornIndep modules were replayed from the
build cache of 2026-12-19 (the cache trace matches the sources), not recompiled. The pass-2 audit report of the
note recompiled the five modules from source with the toolchain's `lean`: all five exit 0 without warnings, and
the 41 axiom lines are the same. The log of the run is in `lean/.lake/lake-build-logs/` of the checkout
(git-ignored). `lake build` in `lean/` of the public repository reproduces the record.
