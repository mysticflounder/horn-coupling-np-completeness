#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["python-sat>=1.8", "networkx>=3.2"]
# ///
"""End-to-end finite check of docs/proofs/horn-np-complete-2026-12-18.md.

For every graph G on at most --max-n vertices (networkx graph atlas, one graph per
isomorphism class) and --trials random orientations / slot assignments, the script

  1. builds the Horn-coupling instance of Theorem A (occurrence-simple alternating
     paths) and of Theorem B (three-vertex support paths) from G;
  2. checks the structural restrictions of the theorem on the built instance, from the
     instance itself and not from the construction (path shape, terminal degrees,
     component deficiencies, incidence counts);
  3. computes Delta = |W| - (minimum cover size) from the cover definition with an exact
     MaxSAT solver (RC2), and compares it with alpha(G) found by exhaustive search;
  4. re-solves with extra hard clauses saying that no terminal is paid for the stated
     maximum support matching, and checks that the optimum does not change (restriction R8).

It also checks the path-gain lemma over every subset of paths with 2D+1 outer vertices
(D = 0..7), validates the cover solver against exhaustive search on random small instances,
checks that the no-paid-terminal clauses of restriction 8 are not vacuous, and runs six
negative controls (a repeated slot, a path with one terminal removed, a matching that is
not made of support pairs, a swapped P/Q triple, a repeated arc in Theorem B, a head placed
in a support pair) that must be rejected.

This script does not call the reconstructed replay checkers of the full-evidence corpus,
which test only the normalized objective max_S |S| - |E(G[S])| = alpha(G) and the path-gain
lemma and do not build the instance.

  uv run scripts/check_horn_np_reduction.py [--max-n 7] [--trials 3] [--seed 0]
"""
import argparse
import itertools
import random
import sys
from dataclasses import dataclass, field

import networkx as nx
from pysat.examples.rc2 import RC2
from pysat.formula import WCNF


@dataclass
class Instance:
    P: list = field(default_factory=list)
    Q: list = field(default_factory=list)
    Z: list = field(default_factory=list)
    support: list = field(default_factory=list)   # (outer, terminal)
    triples: list = field(default_factory=list)   # (a in P, b in Q, terminal)
    pairs: list = field(default_factory=list)     # (a in P, b in Q); always empty here
    matching: dict = field(default_factory=dict)  # terminal -> outer owner
    collided: bool = False  # set by the colliding-slot negative control only

    @property
    def W(self):
        return self.P + self.Q

    def edges(self):
        yield from (frozenset(e) for e in self.support)
        yield from (frozenset(t) for t in self.triples)
        yield from (frozenset(p) for p in self.pairs)


# ---------------------------------------------------------------- constructions

def orient(edges, rng):
    return [(u, v) if rng.random() < 0.5 else (v, u) for u, v in edges]


def build_paths(n, edges, rng, collide=False, drop_terminal=False):
    """Theorem A. `collide` reuses one slot for two edges; `drop_terminal` deletes s_{v,0}."""
    arcs = orient(edges, rng)
    deg = [0] * n
    for u, v in edges:
        deg[u] += 1
        deg[v] += 1
    inst = Instance()
    for v in range(n):
        for i in range(2 * deg[v] + 1):
            (inst.P if i % 2 == 0 else inst.Q).append(('w', v, i))
        for i in range(2 * deg[v]):
            if drop_terminal and i == 0:
                continue
            s = ('s', v, i)
            inst.Z.append(s)
            inst.support += [(('w', v, i), s), (('w', v, i + 1), s)]
            inst.matching[s] = ('w', v, i + 1)
    out_arcs = {v: [a for a in arcs if a[0] == v] for v in range(n)}
    in_arcs = {v: [a for a in arcs if a[1] == v] for v in range(n)}
    slot_out, slot_in = {}, {}
    for v in range(n):
        evens = list(range(2, 2 * deg[v] + 1, 2))   # d_v non-root even positions
        odds = list(range(1, 2 * deg[v], 2))        # d_v odd positions
        rng.shuffle(evens)
        rng.shuffle(odds)
        for arc, i in zip(out_arcs[v], evens):
            slot_out[arc] = i
        for arc, i in zip(in_arcs[v], odds):
            slot_in[arc] = i
    if collide:
        vs = [v for v in range(n) if len(out_arcs[v]) >= 2]
        if vs:
            a1, a2 = out_arcs[vs[0]][:2]
            slot_out[a2] = slot_out[a1]
            inst.collided = True
    for k, (u, v) in enumerate(arcs):
        t = ('t', k)
        inst.Z.append(t)
        inst.triples.append((('w', u, slot_out[(u, v)]), ('w', v, slot_in[(u, v)]), t))
    return inst


def build_p3(n, edges, rng, arcs=None):
    """Theorem B: three-vertex support paths a_v - s_v - b_v. `arcs` overrides the random
    orientation (used only by the negative control that repeats an arc)."""
    arcs = orient(edges, rng) if arcs is None else arcs
    inst = Instance()
    for v in range(n):
        inst.P.append(('a', v))
        inst.Q.append(('b', v))
        inst.Z.append(('s', v))
        inst.support += [(('a', v), ('s', v)), (('b', v), ('s', v))]
        inst.matching[('s', v)] = ('a', v)
    for k, (u, v) in enumerate(arcs):
        t = ('t', k)
        inst.Z.append(t)
        inst.triples.append((('a', u), ('b', v), t))
    return inst


# ---------------------------------------------------------------------- solving

def min_cover(inst, extra_hard=()):
    """Exact minimum cover size, or None when the extra hard clauses are unsatisfiable."""
    verts = inst.W + inst.Z
    ids = {v: i + 1 for i, v in enumerate(verts)}
    wcnf = WCNF()
    for e in inst.edges():
        wcnf.append([ids[x] for x in e])
    for v in verts:
        wcnf.append([-ids[v]], weight=1)
    for clause in extra_hard:
        wcnf.append([c(ids) for c in clause])
    with RC2(wcnf) as solver:
        model = solver.compute()
        return None if model is None else solver.cost


def delta(inst, extra_hard=()):
    cost = min_cover(inst, extra_hard)
    return None if cost is None else len(inst.W) - cost


def no_paid_terminal_clauses(inst):
    """Hard clauses: a matched terminal is not selected together with its owner, and an
    unmatched terminal is not selected (the December note's 'paid' terminals)."""
    clauses = []
    for z in inst.Z:
        if z in inst.matching:
            owner = inst.matching[z]
            clauses.append([lambda ids, o=owner: -ids[o], lambda ids, z=z: -ids[z]])
        else:
            clauses.append([lambda ids, z=z: -ids[z]])
    return clauses


def alpha(n, edges):
    best = 0
    masks = [(1 << u) | (1 << v) for u, v in edges]
    for s in range(1 << n):
        if bin(s).count('1') > best and all(s & m != m for m in masks):
            best = bin(s).count('1')
    return best


# --------------------------------------------------------- structural restrictions

def support_graph(inst):
    g = nx.Graph()
    g.add_nodes_from(inst.W + inst.Z)
    g.add_edges_from(inst.support)
    return g


def component_deficiency(g, comp, outer):
    sub = g.subgraph(comp)
    outs = [x for x in comp if x in outer]
    if sub.number_of_edges() == 0:
        return len(outs)
    m = nx.bipartite.hopcroft_karp_matching(sub, top_nodes=outs)
    return len(outs) - len(m) // 2


def is_alternating_path(sub, inst_type):
    nodes = list(sub.nodes)
    if sub.number_of_edges() != len(nodes) - 1 or any(d > 2 for _, d in sub.degree):
        return False
    ends = [x for x in nodes if sub.degree[x] <= 1]
    if len(nodes) == 1:
        return True
    start = ends[0]
    order, prev, cur = [start], None, start
    while True:
        nxt = [y for y in sub.neighbors(cur) if y != prev]
        if not nxt:
            break
        prev, cur = cur, nxt[0]
        order.append(cur)
    outer = [x for x in order if x in inst_type]
    if order[0] not in inst_type or order[-1] not in inst_type:
        return False
    kinds = [inst_type[x] for x in outer]
    return all(a != b for a, b in zip(kinds, kinds[1:]))


def wellformed(inst):
    """Typing, disjointness and matching checks that the restrictions presuppose."""
    bad = []
    P, Q, Z = set(inst.P), set(inst.Q), set(inst.Z)
    if len(P) != len(inst.P) or len(Q) != len(inst.Q) or len(Z) != len(inst.Z) or \
            (P & Q) or (P & Z) or (Q & Z):
        bad.append('W1 sets not disjoint or repeated')
    if any(w not in P | Q or z not in Z for w, z in inst.support):
        bad.append('W2 support pair typing')
    if any(a not in P or b not in Q or z not in Z for a, b, z in inst.triples):
        bad.append('W3 triple typing')
    sup = set(inst.support)
    if any((owner, z) not in sup for z, owner in inst.matching.items()):
        bad.append('W4 matching edge is not a support pair')
    if len(set(inst.matching.values())) != len(inst.matching):
        bad.append('W5 owner repeated')
    in_support = {z for _, z in inst.support}
    if any(z in in_support for _, _, z in inst.triples):
        bad.append('H1 terminal in a support pair and in a triple')
    return bad


def check_restrictions(inst, labels_once, three_vertex=False):
    """Return a list of violated restriction names (empty list means all hold)."""
    bad = wellformed(inst)
    outer = set(inst.W)
    kind = {x: 'P' for x in inst.P} | {x: 'Q' for x in inst.Q}
    g = support_graph(inst)
    comps = [c for c in nx.connected_components(g) if c & outer]
    for c in comps:
        sub = g.subgraph(c)
        if not is_alternating_path(sub, kind):
            bad.append('R1 path shape')
        if three_vertex:
            zs = [x for x in c if x in set(inst.Z)]
            if len(c) != 3 or len(zs) != 1 or sorted(kind.get(x, 'Z') for x in c) != ['P', 'Q', 'Z']:
                bad.append('B1 component is not a P - Z - Q path')
        if component_deficiency(g, c, outer) != 1:
            bad.append('R3 deficiency')
    support_terminals = {z for _, z in inst.support}
    if any(g.degree[z] != 2 for z in support_terminals):
        bad.append('R2 terminal degree')
    if inst.pairs:
        bad.append('R4 outer pair')
    use = {}
    for a, b, z in inst.triples:
        use[z] = use.get(z, 0) + 1
    if any(c != 1 for c in use.values()):
        bad.append('R5 terminal in several triples')
    if labels_once:
        lab = {}
        for a, b, z in inst.triples:
            for x in (a, b):
                lab[x] = lab.get(x, 0) + 1
        if any(c > 1 for c in lab.values()):
            bad.append('R6 label in several triples')
    pr = {}
    for a, b, z in inst.triples:
        pr[(a, b)] = pr.get((a, b), 0) + 1
    if any(c > 1 for c in pr.values()):
        bad.append('R7 pair in several triples')
    total = sum(component_deficiency(g, c, outer) for c in comps)
    nu = len(nx.bipartite.hopcroft_karp_matching(g, top_nodes=inst.W)) // 2 if g.number_of_edges() else 0
    if len(inst.matching) != nu:
        bad.append('R8 specified matching is not maximum')
    if total != len(inst.W) - nu:
        bad.append('R3 total deficiency')
    return sorted(set(bad))


# ------------------------------------------------------------------------ checks

def check_path_lemma(max_d=7):
    """|T| - |N(T)| <= 0 for every proper subset T of a path, and = 1 for the whole path."""
    count = 0
    for d in range(max_d + 1):
        L = 2 * d + 1
        for mask in range(1 << L):
            nbrs = set()
            for j in range(L):
                if mask >> j & 1:
                    if j >= 1:
                        nbrs.add(j - 1)
                    if j <= 2 * d - 1:
                        nbrs.add(j)
            gain = bin(mask).count('1') - len(nbrs)
            if mask == (1 << L) - 1:
                assert gain == 1, (d, mask, gain)
            else:
                assert gain <= 0, (d, mask, gain)
            count += 1
    return count


def random_instance(rng, wmax=3, zmax=4):
    inst = Instance()
    inst.P = [('p', i) for i in range(rng.randint(0, wmax))]
    inst.Q = [('q', i) for i in range(rng.randint(0, wmax))]
    inst.Z = [('z', i) for i in range(rng.randint(0, zmax))]
    for w in inst.W:
        for z in inst.Z:
            if rng.random() < 0.35:
                inst.support.append((w, z))
    for a in inst.P:
        for b in inst.Q:
            if rng.random() < 0.3:
                inst.pairs.append((a, b))
            for z in inst.Z:
                if rng.random() < 0.2:
                    inst.triples.append((a, b, z))
    return inst


def set_maximum_matching(inst):
    g = support_graph(inst)
    inst.matching = {}
    if g.number_of_edges():
        m = nx.bipartite.hopcroft_karp_matching(g, top_nodes=inst.W)
        inst.matching = {z: m[z] for z in inst.Z if z in m}


def paid_clauses_bite(rng, trials=400):
    """Control for restriction 8: on general random instances the 'no paid terminal' clauses
    sometimes raise the minimum cover (so the clauses are not vacuous), and never lower it."""
    differ = 0
    for _ in range(trials):
        inst = random_instance(rng, wmax=4, zmax=5)
        set_maximum_matching(inst)
        free = delta(inst)
        restricted = delta(inst, no_paid_terminal_clauses(inst))
        assert restricted is None or restricted <= free
        differ += restricted != free
    assert differ > 0, 'the no-paid-terminal clauses never changed the optimum'
    return differ


def validate_solver(rng, trials=300):
    """RC2 minimum cover against exhaustive search on random small instances."""
    for _ in range(trials):
        inst = random_instance(rng)
        verts = inst.W + inst.Z
        edges = list(inst.edges())
        best = min(
            (bin(m).count('1') for m in range(1 << len(verts))
             if all(any(m >> verts.index(x) & 1 for x in e) for e in edges)),
            default=None)
        assert min_cover(inst) == best, (inst, best)
    return trials


def run(max_n, trials, seed):
    rng = random.Random(seed)
    stats = dict(graphs=0, instances=0, solves=0)
    for g in nx.graph_atlas_g():
        n = g.number_of_nodes()
        if n == 0 or n > max_n:
            continue
        edges = sorted((min(u, v), max(u, v)) for u, v in g.edges)
        a = alpha(n, edges)
        stats['graphs'] += 1
        for _ in range(trials):
            for name, inst, once, p3 in (
                    ('A', build_paths(n, edges, rng), True, False),
                    ('B', build_p3(n, edges, rng), False, True)):
                m = len(edges)
                if name == 'A':
                    assert (len(inst.W), len(inst.Z), len(inst.support), len(inst.triples)) == \
                        (4 * m + n, 5 * m, 8 * m, m), (name, edges)
                else:
                    assert (len(inst.W), len(inst.Z), len(inst.support), len(inst.triples)) == \
                        (2 * n, n + m, 2 * n, m), (name, edges)
                bad = check_restrictions(inst, once, three_vertex=p3)
                assert not bad, (name, edges, bad)
                d = delta(inst)
                assert d == a, (name, edges, d, a)
                d0 = delta(inst, no_paid_terminal_clauses(inst))
                assert d0 == a, ('R8', name, edges, d0, a)
                stats['instances'] += 1
                stats['solves'] += 2
    return stats


def negative_controls(seed):
    """Each broken construction must be rejected, by a restriction check or by Delta != alpha.
    Returns a dict of how many graphs (with 3..5 vertices and an edge) each control was applied to
    and how many it was rejected on."""
    rng = random.Random(seed)
    tally = {k: [0, 0] for k in ('collide', 'drop_terminal', 'wrong_owners', 'swap_typing',
                                 'parallel_arc_B', 'head_in_support')}
    for g in nx.graph_atlas_g():
        n = g.number_of_nodes()
        if n < 3 or n > 5:
            continue
        edges = sorted((min(u, v), max(u, v)) for u, v in g.edges)
        if not edges:
            continue
        a = alpha(n, edges)

        def record(key, rejected):
            tally[key][0] += 1
            tally[key][1] += bool(rejected)

        # 1. two arcs share one slot: restriction 6 or 7 must fire when a vertex has two out-arcs.
        inst = build_paths(n, edges, rng, collide=True)
        if inst.collided:
            record('collide', any(b[:2] in ('R6', 'R7') for b in check_restrictions(inst, True)))
        # 2. one terminal removed from a path: restrictions pass, Delta must differ from alpha.
        inst = build_paths(n, edges, rng, drop_terminal=True)
        record('drop_terminal', not check_restrictions(inst, True) and delta(inst) != a)
        # 3. a matching whose pairs are not support pairs.
        inst = build_paths(n, edges, rng)
        first = inst.W[0]
        inst.matching = {z: first for z in inst.matching}
        record('wrong_owners', check_restrictions(inst, True))
        # 4. one triple with its P and Q vertices exchanged.
        inst = build_paths(n, edges, rng)
        x, y, z = inst.triples[0]
        inst.triples[0] = (y, x, z)
        record('swap_typing', check_restrictions(inst, True))
        # 5. Theorem B with a repeated arc: the pair {a_u, b_v} then lies in two triples.
        arcs = orient(edges, rng)
        inst = build_p3(n, edges, rng, arcs=arcs + [arcs[0]])
        record('parallel_arc_B', 'R7 pair in several triples' in check_restrictions(inst, False, True))
        # 6. a head terminal also placed in a support pair.
        inst = build_paths(n, edges, rng)
        inst.support.append((inst.W[0], inst.triples[0][2]))
        record('head_in_support', check_restrictions(inst, True))
    for key, (applied, rejected) in tally.items():
        assert applied > 0 and rejected == applied, (key, applied, rejected)
    return tally


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--max-n', type=int, default=7)
    ap.add_argument('--trials', type=int, default=3)
    ap.add_argument('--seed', type=int, default=0)
    args = ap.parse_args()
    rng = random.Random(args.seed)
    print('path-gain lemma, all subsets of paths with 2D+1 outer vertices, D = 0..7:',
          check_path_lemma(), 'subsets')
    print('cover solver vs exhaustive search:', validate_solver(rng), 'random instances')
    print('no-paid-terminal clauses change the optimum on', paid_clauses_bite(rng),
          'of 400 random instances (they are not vacuous)')
    tally = negative_controls(args.seed)
    print('negative controls, rejected/applied:',
          ', '.join(f'{k} {r}/{a}' for k, (a, r) in tally.items()))
    stats = run(args.max_n, args.trials, args.seed)
    print(f'graphs with 1..{args.max_n} vertices: {stats["graphs"]}; instances built and checked '
          f'(Theorems A and B, {args.trials} random orientations each): {stats["instances"]}; '
          f'exact solves: {stats["solves"]}')
    print('PASS')


if __name__ == '__main__':
    sys.exit(main())
