#!/usr/bin/env python3
"""Finite physical-incidence control for the abstract Horn circuit reduction."""

from itertools import combinations, product

P, Q = "p", "q"


class Circuit:
    def __init__(self, n_inputs, gates, output):
        self.n = n_inputs
        self.gates = tuple((op.upper(), a, b) for op, a, b in gates)
        self.output = output
        assert all(op in ("AND", "OR") for op, _, _ in self.gates)
        assert 0 <= output < n_inputs + len(gates)
        for i, (_, a, b) in enumerate(self.gates):
            assert max(a, b) < n_inputs + i

    def min_true_weight(self):
        best = None
        for bits in product((0, 1), repeat=self.n):
            vals = list(bits)
            for op, a, b in self.gates:
                vals.append((vals[a] & vals[b]) if op == "AND" else (vals[a] | vals[b]))
            if vals[self.output]:
                weight = sum(bits)
                best = weight if best is None else min(best, weight)
        return best


class Gadget:
    def __init__(self, circuit, roots):
        self.circuit, self.R = circuit, roots
        self.outer = {}  # name -> P/Q
        self.terminals = []
        self.support = []  # (outer, terminal)
        self.triples = []  # (P outer, Q outer, terminal)
        self.match_owner = {}  # matched terminal -> its owned outer
        self.neighbors = {}  # terminal -> support neighbors
        self.paths = []
        self.roots = []
        self._build()

    def new_outer(self, name, typ):
        assert typ in (P, Q) and name not in self.outer
        self.outer[name] = typ
        return name

    def new_terminal(self, name):
        assert name not in self.terminals
        self.terminals.append(name)
        self.neighbors[name] = []
        return name

    def edge(self, w, z):
        self.support.append((w, z))
        self.neighbors[z].append(w)

    def triple(self, a, b, z):
        if self.outer[a] == Q:
            a, b = b, a
        assert self.outer[a] == P and self.outer[b] == Q and a != b
        self.triples.append((a, b, z))

    @staticmethod
    def _expanded_types(head_types, tail_requests):
        types = list(head_types)
        for _, wanted in tail_requests:
            while types[-1] == wanted:
                types.append(Q if types[-1] == P else P)
            # If the next alternating type is wanted, the loop above has
            # already appended it; otherwise append until it is wanted.
            if types[-1] != wanted:
                types.append(Q if types[-1] == P else P)
            while types[-1] != wanted:
                types.append(Q if types[-1] == P else P)
        return types

    def _path(self, name, head_types, tail_requests):
        types = self._expanded_types(head_types, tail_requests)
        previous = None
        nodes, terms = [], []
        for index, typ in enumerate(types):
            z = self.new_terminal(f"{name}.z{index}")
            w = self.new_outer(f"{name}.w{index}", typ)
            self.edge(w, z)
            if previous is not None:
                self.edge(previous, z)
            self.match_owner[z] = w
            terms.append(z)
            nodes.append(w)
            previous = w
        # Locate tail requests in order among the expanded suffix. Filler
        # nodes are ignored. Repeated requested types get distinct vertices.
        occurrence_map = {}
        cursor = len(head_types)
        for label, typ in tail_requests:
            while types[cursor] != typ:
                cursor += 1
            occurrence_map[label] = nodes[cursor]
            cursor += 1
        record = {
            "name": name,
            "outer": nodes,
            "terminals": terms,
            "heads": terms[: len(head_types)],
        }
        self.paths.append(record)
        return record, occurrence_map

    def _root_path(self, i, labels_and_types):
        root = self.new_outer(f"root{i}", P)
        self.roots.append(root)
        previous = root
        occurrences = {}
        current_type = P
        nodes, terms = [root], []
        for label, wanted in labels_and_types:
            while current_type == wanted:
                filler_type = Q if current_type == P else P
                z = self.new_terminal(f"root{i}.z{len(terms)}")
                filler = self.new_outer(f"root{i}.fill{len(nodes)}", filler_type)
                self.edge(previous, z)
                self.edge(filler, z)
                self.match_owner[z] = filler
                previous, current_type = filler, filler_type
                terms.append(z)
                nodes.append(filler)
            z = self.new_terminal(f"root{i}.z{len(terms)}")
            w = self.new_outer(f"root{i}.copy{len(nodes)}", wanted)
            self.edge(previous, z)
            self.edge(w, z)
            self.match_owner[z] = w
            previous, current_type = w, wanted
            terms.append(z)
            nodes.append(w)
            occurrences[label] = w
        self.paths.append(
            {"name": f"root{i}", "outer": nodes, "terminals": terms, "root": root}
        )
        return occurrences

    def _build(self):
        c, R = self.circuit, self.R
        # Precompute fresh typed occurrences needed by every physical clause.
        root_requests = [[] for _ in range(R)]
        source_requests = {}

        def request(scope, wire, label, typ):
            source_requests.setdefault((scope, wire), []).append((label, typ))

        for i in range(R):
            for j in range(c.n):
                root_requests[i] += [(f"input-head-{j}-p", P), (f"input-head-{j}-q", Q)]
            dual = [("OR" if op == "AND" else "AND", a, b) for op, a, b in c.gates]
            for g, (op, a, b) in enumerate(dual):
                if op == "AND":
                    request(i, a, (i, g, "a"), P)
                    request(i, b, (i, g, "b"), Q)
                else:
                    request(i, a, (i, g, "a"), P)
                    request(i, b, (i, g, "b"), Q)
                    root_requests[i] += [(f"or-{g}-q", Q), (f"or-{g}-p", P)]
            request(i, c.output, (i, "final"), P)
            root_requests[i].append(("final-q", Q))

        # Root paths contain an unmatched root followed by a matched true-copy
        # tail. They have no incoming full triples.
        root_copies = [self._root_path(i, root_requests[i]) for i in range(R)]

        # One global path per input, with R heads followed by all circuit uses.
        inputs = []
        for j in range(c.n):
            reqs = []
            for i in range(R):
                for label, typ in source_requests.get((i, j), []):
                    reqs.append((label, typ))
            heads = [P if i % 2 == 0 else Q for i in range(R)]
            path, occ = self._path(f"input{j}", heads, reqs)
            inputs.append((path, occ))
            for i in range(R):
                self.triple(
                    root_copies[i][f"input-head-{j}-p"],
                    root_copies[i][f"input-head-{j}-q"],
                    path["heads"][i],
                )

        def get_wire(i, wire, label):
            if wire < c.n:
                return inputs[wire][1][label]
            return gate_occ[i, wire][label]

        gate_occ = {}
        for i in range(R):
            dual = [("OR" if op == "AND" else "AND", a, b) for op, a, b in c.gates]
            for g, (op, a, b) in enumerate(dual):
                wire = c.n + g
                tail = source_requests.get((i, wire), [])
                head_types = [P] if op == "AND" else [P, Q]
                path, occ = self._path(f"gate{i}_{g}", head_types, tail)
                gate_occ[i, wire] = occ
                if op == "AND":
                    self.triple(
                        get_wire(i, a, (i, g, "a")),
                        get_wire(i, b, (i, g, "b")),
                        path["heads"][0],
                    )
                else:
                    self.triple(
                        get_wire(i, a, (i, g, "a")),
                        root_copies[i][f"or-{g}-q"],
                        path["heads"][0],
                    )
                    self.triple(
                        get_wire(i, b, (i, g, "b")),
                        root_copies[i][f"or-{g}-p"],
                        path["heads"][1],
                    )

        # Each private dual-circuit output implies its own unmatched terminal.
        self.final_terminals = []
        for i in range(R):
            f = self.new_terminal(f"final{i}")
            self.final_terminals.append(f)
            self.triple(
                get_wire(i, c.output, (i, "final")), root_copies[i]["final-q"], f
            )

    def check_structure(self):
        assert len(set(self.support)) == len(self.support)
        raw_neighbors = {z: [] for z in self.terminals}
        for w, z in self.support:
            raw_neighbors[z].append(w)
        assert raw_neighbors == self.neighbors
        degree = {w: 0 for w in self.outer}
        for w, z in self.support:
            degree[w] += 1
            assert z in self.terminals
        assert max(degree.values(), default=0) <= 2
        assert all(len(ns) <= 2 for ns in self.neighbors.values())
        for path in self.paths:
            assert all(
                self.outer[a] != self.outer[b]
                for a, b in zip(path["outer"], path["outer"][1:])
            )
            if "root" in path:
                assert len(path["terminals"]) == len(path["outer"]) - 1
                for z in path["terminals"]:
                    assert len(self.neighbors[z]) == 2
                assert not any(z in path["terminals"] for _, _, z in self.triples)
            else:
                assert len(path["terminals"]) == len(path["outer"])
                assert len(self.neighbors[path["terminals"][0]]) == 1
                assert all(len(self.neighbors[z]) == 2 for z in path["terminals"][1:])
        path_outers = [w for path in self.paths for w in path["outer"]]
        path_terminals = [z for path in self.paths for z in path["terminals"]]
        assert len(path_outers) == len(set(path_outers)) == len(self.outer)
        assert set(path_outers) == set(self.outer)
        assert len(path_terminals) == len(set(path_terminals))
        assert set(path_terminals) | set(self.final_terminals) == set(self.terminals)
        assert not (set(path_terminals) & set(self.final_terminals))
        expected_support, expected_owner = set(), {}
        for path in self.paths:
            outer, terms = path["outer"], path["terminals"]
            for index, z in enumerate(terms):
                if "root" in path:
                    prev, owner = outer[index], outer[index + 1]
                else:
                    owner = outer[index]
                    prev = outer[index - 1] if index else None
                expected_support.add((owner, z))
                expected_owner[z] = owner
                if prev is not None:
                    expected_support.add((prev, z))
        assert expected_support == set(self.support)
        assert expected_owner == self.match_owner
        # Each support component is its recorded path, with designated roots
        # as the only unmatched outer vertices.
        assert len(self.match_owner) == len(self.terminals) - len(self.final_terminals)
        assert set(self.match_owner.values()) == set(self.outer) - set(self.roots)
        assert all(self.match_owner[z] in self.neighbors[z] for z in self.match_owner)
        triple_by_vertex = {}
        pairs = {frozenset(edge) for edge in self.support}
        for a, b, z in self.triples:
            assert self.outer[a] == P and self.outer[b] == Q and a != b
            for pair in (frozenset((a, b)), frozenset((a, z)), frozenset((b, z))):
                assert pair not in pairs
                pairs.add(pair)
            for v in (a, b, z):
                triple_by_vertex[v] = triple_by_vertex.get(v, 0) + 1
                assert triple_by_vertex[v] == 1
        assert all(
            sum(1 for *_, z in self.triples if z == t) <= 1 for t in self.terminals
        )
        assert {t for *_, t in self.triples} <= set(self.terminals)
        assert all(len(self.neighbors[f]) == 0 for f in self.final_terminals)
        assert self.support_deficiency() == self.R

    def support_deficiency(self):
        nbrs = {w: [] for w in self.outer}
        for w, z in self.support:
            nbrs[w].append(z)
        mate = {}

        def augment(w, seen):
            for z in nbrs[w]:
                if z in seen:
                    continue
                seen.add(z)
                if z not in mate or augment(mate[z], seen):
                    mate[z] = w
                    return True
            return False

        size = sum(augment(w, set()) for w in self.outer)
        return len(self.outer) - size

    def closure_feasible(self, active_roots, defects):
        active_roots, defects = set(active_roots), set(defects)
        fixed_false = set(self.roots) - active_roots
        fixed_false |= {self.match_owner[z] for z in defects if z in self.match_owner}
        rules = []  # (antecedent tuple, consequent outer or None)
        for z, owner in self.match_owner.items():
            if z in defects:
                continue
            # y_z=x_owner; every other support neighbor implies owner.
            for w in self.neighbors[z]:
                if w != owner:
                    rules.append(((w,), owner))
        for a, b, z in self.triples:
            if z in defects:
                continue
            consequent = self.match_owner.get(z)  # unmatched, un-defected => false
            rules.append(((a, b), consequent))
        true = set(active_roots)
        changed = True
        while changed:
            changed = False
            for ants, cons in rules:
                if all(a in true for a in ants):
                    if cons is None or cons in fixed_false:
                        return False
                    if cons not in true:
                        true.add(cons)
                        changed = True
        return True

    def closure_optimum(self):
        best = 0
        for size in range(1, self.R + 1):
            for active in combinations(self.roots, size):
                for dsize in range(min(size - 1, self.R - 1) + 1):
                    for defects in combinations(self.terminals, dsize):
                        if self.closure_feasible(active, defects):
                            best = max(best, size - dsize)
        return best

    def direct_outer_optimum(self):
        # Enumerate all outer assignments; for fixed x, the cheapest feasible
        # terminal vector is exactly the set forced by support/full triples.
        best = 0
        names = tuple(self.outer)
        for bits in product((0, 1), repeat=len(names)):
            x = dict(zip(names, bits))
            forced = {z for w, z in self.support if x[w]}
            forced.update(z for a, b, z in self.triples if x[a] and x[b])
            best = max(best, sum(bits) - len(forced))
        return best


def suite():
    # identity; repeated input; both gate types; and a shared intermediate
    # with a repeated input occurrence.
    return [
        ("identity", Circuit(1, [], 0)),
        ("repeat-and", Circuit(1, [("AND", 0, 0)], 1)),
        ("repeat-or", Circuit(1, [("OR", 0, 0)], 1)),
        ("and", Circuit(2, [("AND", 0, 1)], 2)),
        ("or", Circuit(2, [("OR", 0, 1)], 2)),
        ("shared-repeat", Circuit(2, [("AND", 0, 1), ("OR", 2, 0), ("AND", 2, 3)], 4)),
    ]


def main():
    checked = 0
    controls = []
    closure_cases = 0
    for name, circuit in suite():
        h = circuit.min_true_weight()
        for k in (0, 1, 2):
            R = k + 1
            gadget = Gadget(circuit, R)
            gadget.check_structure()
            actual = gadget.closure_optimum()
            expected = 0 if h is None else max(0, R - h)
            assert actual == expected, (name, k, h, actual, expected)
            checked += 1
            closure_cases += 1
            if len(gadget.outer) <= 21:
                direct = gadget.direct_outer_optimum()
                assert direct == actual, (name, k, direct, actual)
                controls.append((name, k, len(gadget.outer), len(gadget.terminals)))
    print(f"circuit/k cases checked: {checked}")
    print(f"bounded root/defect closure cases: {closure_cases}")
    print(
        f"independent exhaustive outer-assignment controls: {len(controls)} {controls}"
    )
    print(
        "all support-path restrictions, full-triple restrictions, and deficiencies R verified"
    )
    print("all Δ values match max(0, R-h)")
    print("scope: input-fed monotone circuits only; constants and h=∞ are not tested")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("run without python -O: finite checks use assert")
    main()
