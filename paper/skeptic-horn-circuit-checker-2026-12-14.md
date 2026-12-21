# Math skeptic audit of the finite Horn circuit checker

- **Target** [Finite checker](../scripts/check_horn_circuit_reduction.py) and its use as evidence for the abstract circuit reduction (project-internal, not published here)
- **Date** 2026-12-14
- **Verdict** CERTIFIED for the stated finite scope
- **Claims audited** 4

## Summary

**EMPIRICALLY VERIFIED.** The final checker runs six input-fed circuits at each k in {0,1,2}. All 18 physical instances meet the stated restrictions and have the predicted gain. Six cases also use exhaustive outer-assignment enumeration. An independent direct cover replay agreed on all 18 of the checker’s graphs, comprising 1,182 vertices and 1,197 raw edges. The general W[P] result rests on the audited pen-and-paper proof. [Suite and output](../scripts/check_horn_circuit_reduction.py#L371) · Proof (project-internal, not published here)

## Findings

### F1. The structure check tests the physical incidences

- **Location and quote** Line 409, “all support-path restrictions, full-triple restrictions, and deficiencies R verified”. [Output](../scripts/check_horn_circuit_reduction.py#L409)
- **Label and verdict** EMPIRICALLY VERIFIED, OK for the 18 generated graphs.
- **Reason** The checker rebuilds the support adjacency used by closure from the raw support edges. It reconstructs all paths from their recorded order, tests disjointness and alternating outer types, and compares reconstructed support edges and owners to the actual ones. It checks all three unordered pairs in every triple against support pairs and earlier triple pairs. The support and triple degree checks together bound total degree by three. A separate augmenting-path calculation gives the support deficiency. I independently counted raw incidences in all 18 graphs and tested five corruptions. The checker rejected a corrupt adjacency index, a same-type consecutive pair of outer vertices, a wrong owner, a triple repeating a support pair, and a duplicate support edge. [Structure checks](../scripts/check_horn_circuit_reduction.py#L229)

### F2. Bounded enumeration checks the exact gain

- **Location and quote** Line 411, “all Δ values match max(0, R-h)”. [Output](../scripts/check_horn_circuit_reduction.py#L411)
- **Label and verdict** EMPIRICALLY VERIFIED, OK for the 18 generated graphs.
- **Reason** With a fixed set of omitted roots and paid terminals, a paid matched terminal has selected terminal bit one and omitted-owner bit zero. An unpaid matched terminal has its bit equal to its owner’s bit. Thus each uncovered requirement either forces the owner’s omission or contradicts the fixed values. The closure enumerates every positive-gain possibility, since a candidate with s omitted roots needs fewer than s payments to improve on the all-outer cover. The source circuit weight is computed by evaluating all input assignments. For an independent comparison I optimized the raw edges using one hard positive clause per edge and unit-weight penalties for choosing vertices. For each optimal assignment I verified all raw edges and checked its cost. All 18 raw optimum values agreed with the closure calculation. [Source weight](../scripts/check_horn_circuit_reduction.py#L19) · [Closure](../scripts/check_horn_circuit_reduction.py#L318)

### F3. The exhaustive controls are independent of the Horn closure

- **Location and quote** Lines 359–360, “Enumerate all outer assignments; for fixed x, the cheapest feasible terminal vector is exactly the set forced by support/full triples.” [Direct evaluator](../scripts/check_horn_circuit_reduction.py#L358)
- **Label and verdict** EMPIRICALLY VERIFIED, OK for the six listed cases.
- **Reason** Each enumerated assignment determines which support edges and full triples force a terminal. Taking exactly those terminals minimizes the terminal cost for that assignment. The direct evaluator uses raw edges and no owner map. The six controls cover the identity at k = 0 and 1, and repeated AND, repeated OR, binary AND and binary OR at k = 0. Together they enumerate 500,224 outer assignments. [Control selection](../scripts/check_horn_circuit_reduction.py#L399)

### F4. Replay retains the finite scope and rejects disabled checks

- **Location and quote** Line 412, “scope: input-fed monotone circuits only; constants and h=∞ are not tested”. [Scope output](../scripts/check_horn_circuit_reduction.py#L412) · [Replay entry point](../scripts/check_horn_circuit_reduction.py#L415)
- **Label and verdict** EMPIRICALLY VERIFIED, OK.
- **Reason** The shipped suite consists of the six stated circuits and three values of k each, including repeated arguments and a shared intermediate. The prose proof covers constants, unsatisfiable circuits and the exact-weight source conversion. Replay needs only the standard library. I replayed the final formatted checker with assertions enabled and confirmed it returns exit code 1 under `python -O`. The replayed checker has SHA-256 `0cd1ae34f7dea6d3f148fac200a9247b04c253dd0a6d98f93ec4a42df0b0e608`.

```sh
uv run --no-cache --no-project python -B scripts/check_horn_circuit_reduction.py
```

## Independent probes of the proof

**EMPIRICALLY VERIFIED.** A separate constructor built 192 physical reductions from the prose. These included all direct input and constant outputs with up to two inputs and all allowed k, plus 172 deterministic circuit samples with up to five inputs, seven gates and k ≤ 3. The sample has 25,626 vertices and 26,042 edges. I checked the raw pair and triple incidences, the degree bound, and the root count. I encoded minimum cover directly by one hard positive clause per edge and one unit-weight soft negative clause per vertex. RC2's optimum agreed with the expected gain computed by exhaustively evaluating the Boolean circuit in every case. Direct cover enumeration agreed on the four smallest controls. The raw cover calculation did not use matching slack or forced omission propagation. Construction and gain (project-internal, not published here)

**EMPIRICALLY VERIFIED.** In a separate test of the membership argument, literal cover enumeration agreed with the cancellation identity for every cover and with omission propagation for every allowance set on 200 deterministic abstract instances with at most two vertices on each of P, Q and Z. These instances included outer pairs. I also compared exact-weight satisfiability to the threshold replacement on all truth tables of three inputs, testing 8,192 truth-table, weight, and assignment triples and checking the agreement on assignments of size at most k. These are finite probes of the two preliminary reductions. Membership and monotone source (project-internal, not published here)
