# Abstract three-axis Horn coupling is NP-complete on occurrence-simple alternating paths

**Status 2026-12-18: PROVEN (pen-and-paper), adversarially audited, conditional on Karp's
theorem (O1 in §9) and on the readings of §0.** Two independent referees audited the first
version and one re-checked the revision; none found a mathematical error, and the wording,
definition and checker defects they reported are fixed. Report:
[skeptic-horn-np-complete-2026-12-18](skeptic-horn-np-complete-2026-12-18.md). Finite check:
EMPIRICALLY VERIFIED (§7; scope stated there). Lean: finite content PROVEN (Lean), the complexity
conclusion not formalized (§9, O12a and O12b).

**Lean (added 2026-12-18; the proofs of §§3–6 are unchanged).** The modules
[`HornIndepCore`](../lean/ModularSchur/HornIndepCore.lean),
[`HornIndepMatching`](../lean/ModularSchur/HornIndepMatching.lean),
[`HornIndepThreeVertex`](../lean/ModularSchur/HornIndepThreeVertex.lean),
[`HornIndepPaths`](../lean/ModularSchur/HornIndepPaths.lean) and
[`HornIndepAudit`](../lean/ModularSchur/HornIndepAudit.lean) prove, for every finite simple graph
`G` with an orientation (and, for Theorem A, slot maps; both exist for every `G`): Δ = α(G) for the
instances of §3.1 and §3.2, in the form "every cover T has |W| ≤ |T| + α(G)" and "some cover T has
|T| + α(G) = |W|"; `Value k` for the instance implies that `G` has an independent set of `k` vertices, and the
converse implication holds (one Lean `↔`, `value_iff_exists_indepSet`); restrictions 2, 4, 5, 6, 7 and the typing; restrictions 1 and 3 in
block-local form (neighbour sets, alternation of the sides along a path, per-block deficiency 1,
**not** for connected components); restriction 8 for the explicit matching of §5, with that matching
a maximum support matching; the cardinalities of §3. All declarations print only `propext`,
`Classical.choice`, `Quot.sound` as axioms (`HornIndepAudit`). The Lean route differs from §4 in
three places (plan:
horn-np-complete-lean-plan-2026-12-18 (project-internal, not published here), §4): Lemmas 4.1
and 4.3 are merged into one lower-bound argument, block gain for Theorem A is an injection, and
restrictions 1 and 3 are local. **Not formalized:** the class NP, polynomial size and time of the
maps, the promise reading of Theorem A(b), Karp's theorem, restrictions 1 and 3 for connected
components. The 110 public declarations of the modules are registered in the source project's proof-blueprint index as
off-spine diagnostics; that index is not part of this repository.

## 0. Target

**Source statement**, quoted from the
occurrence-simple path theorem (project-internal archive, not published here)
(August 2026, §1). The final report (project-internal archive, not published here)
(Theorem 2.1) has a near-identical list: its item 1 omits the word "subdivided" and its lead
sentence differs.

> The three-axis Horn-coupling decision problem is NP-complete even under all of the following restrictions.
>
> 1. The support graph is a disjoint union of alternating subdivided paths.
> 2. Every support terminal has degree exactly two.
> 3. Every support component has matching deficiency one.
> 4. There are no outer `p-q` hard pairs.
> 5. Every full terminal belongs to exactly one full triple.
> 6. Every outer label belongs to at most one full triple.
> 7. Every outer pair occurs in at most one full triple.
> 8. An optimum exists with no paid matching defect.

**Formal restatement.** Theorem A in §2 is this statement with the problem defined in §1 and
the following readings. Read literally, with "component" meaning every connected component of
the graph on W ∪ Z, the source statement is false for the source's own construction: the
terminals that carry the full triples lie in no support pair, so they are isolated vertices
with no outer vertex, and they violate restrictions 1 and 3 on that reading (and restriction
2 if "support terminal" also means every terminal). The note
proves the statement under the readings that the source's construction satisfies. It does not
claim the literal all-components reading.

- *Support terminal* (restriction 2): a terminal that lies in at least one support pair. This
  is the source's own vocabulary ("support-isolated" for the other terminals) and is also the
  reading of the findings note (project-internal, not published here) §2.
- *Support component* (restrictions 1 and 3): a connected component of the support graph that
  contains an outer vertex. This relaxes the literal reading: the isolated terminals above are
  not counted.
- *Full terminal* (restriction 5): a terminal that lies in at least one full triple. *Outer
  label* (restriction 6): an outer vertex. *Alternating* (restriction 1): along the path the
  outer vertices lie alternately in P and in Q; the end vertices of the path are outer.
- *Paid matching defect* (restriction 8): defined in §1 for a fixed maximum support matching
  M, as in the [December note](horn-circuit-proof-note-2026-12-20.md) §2. The source says "designated" or
  "natural" matching. The note proves restriction 8 for one explicit matching M that is
  computable in polynomial time (§3). That is stronger than "for some M".

The readings of "support terminal" and "support component" enlarge the class beyond the literal
one, so the proved hardness statement is weaker than the literal statement would be; the
literal statement is not proved here. The readings of "alternating" and of restriction 8 do not
enlarge the class.

Theorem B in §2 is a second statement from the same archive
(§2 of the hardness theorem (project-internal archive, not published here)).
It replaces restriction 1 by a stronger one (support components are three-vertex paths), has
no counterpart of restriction 6, and the source lists restrictions 2 and 3 only through the
three-vertex form. It is not a strengthening of Theorem A: the two classes are incomparable
(§2).

## 1. Definitions

An **instance** is given by pairwise disjoint finite sets P, Q, Z (outer vertices
W = P ∪ Q; terminals Z), a list of edges, and an integer k. Each edge is one of

- a *support pair* {w, z} with w ∈ W, z ∈ Z;
- an *outer pair* {a, b} with a ∈ P, b ∈ Q;
- a *full triple* {a, b, z} with a ∈ P, b ∈ Q, z ∈ Z.

A **cover** is a set C ⊆ P ∪ Q ∪ Z that contains at least one vertex of every edge.
Put Δ = |W| − (the minimum size of a cover). The **decision problem** HC asks whether Δ ≥ k.
This is the definition of the December note, §1.

*Dictionary to the August formulation* (used only to connect the sources; no step below uses
it). The August documents maximize Σ x_w − Σ y_z over variables with
x_a + x_b ≤ 1, x_w ≤ y_z and x_a + x_b ≤ 1 + y_z, one inequality per edge; the December note
§2 calls an outer vertex outside C omitted and a terminal in C selected, and here x_w = 1 is read as an omitted outer vertex and y_z = 1 as a selected terminal. Given a 0/1 vector, put C = {w : x_w = 0} ∪ {z : y_z = 1}. The inequality of an
outer pair {a, b} fails at the vector when a, b ∉ C and holds when a or b is in C. The
inequality of a support pair {w, z} fails when w, z ∉ C and holds otherwise. The inequality of
a triple {a, b, z} fails when a, b, z ∉ C and holds otherwise. So when C is a cover the vector
satisfies every inequality, and when C is not a cover the vector violates one. The objective
Σ x_w − Σ y_z equals |W| − |C|.

**Support graph.** The bipartite graph on W ∪ Z whose edges are the support pairs. A
**component** is a connected component of it that contains an outer vertex. For a component K
let ν(K) be the size of a maximum matching of K; its **deficiency** is |K ∩ W| − ν(K). A
maximum matching of the whole support graph is a **maximum support matching** M.

**Paid terminals.** Fix M. Each M-matched terminal has a unique M-partner, its *owner*. For a
cover C, a terminal z ∈ C is *paid* if z is not matched by M, or if z is matched and its owner
lies in C. (The December note §2 shows that every cover C has
|W| − |C| = d − (number of M-unmatched outer vertices in C) − (number of paid terminals),
with d the number of M-unmatched outer vertices. Only the definition of "paid" is used here.)

**Independent Set (IS).** Given a finite simple graph G = (V, E) and an integer k, is there a
set of k pairwise non-adjacent vertices? Write α(G) for the largest size of such a set. IS is
NP-complete: Karp, *Reducibility among combinatorial problems*, in Complexity of Computer
Computations, Plenum, 1972, pp. 85–103, proves Clique NP-complete. Every clique of G is an
independent set of the complement graph of G, and every independent set of the complement is a
clique of G; the complement is computed in polynomial time, so Clique reduces to IS. This is a
published theorem used as an input (PROVEN as a published result). The bibliographic data are
those of the standard reference; the paper is not in the local library and was not re-read
for this note.

## 2. Statements

Restrictions 1–7 are checked in polynomial time on a given instance (a path and degree check,
an incidence count, and one maximum matching per component). Restriction 8 refers to minimum
covers and is not claimed to be checkable in polynomial time. The three-vertex form of
Theorem B is likewise checkable in polynomial time.

**Theorem A.** (a) HC restricted to instances that satisfy restrictions 1–7 of §0 is
NP-complete. (b) The reduction of (a) produces instances that also satisfy restriction 8, with
the matching M of §3. Hence HC is NP-hard on the instances satisfying 1–8, and HC is in NP;
NP-completeness on the class 1–8 holds in the promise sense (the class is promised, not
recognized).

In detail, with the readings of §0: (1) every component is a path whose two end vertices are
outer vertices and whose outer vertices alternate between P and Q (a component may be a single
outer vertex); (2) every terminal in a support pair has exactly two support neighbours; (3)
every component has deficiency 1; (4) there are no outer pairs; (5) every terminal in a full
triple lies in exactly one; (6) every outer vertex lies in at most one full triple; (7) every
pair {a, b} lies in at most one full triple; (8) for some maximum support matching M some
minimum cover contains no paid terminal; for the produced instances M is the explicit matching
of §3.

**Theorem B.** (a) HC restricted to instances in which every component is a three-vertex path
a – s – b with a ∈ P, s ∈ Z, b ∈ Q, and which satisfy restrictions 4, 5 and 7, is
NP-complete. (Restrictions 1, 2 and 3 hold for these instances: the component is a path with
outer end vertices alternating P, Q; s has two support neighbours; the component has two outer
vertices and ν = 1.) (b) The reduction produces instances that also satisfy restriction 8 for
the matching M of §3, so the promise reading of Theorem A applies.

**The two classes are incomparable.** Take G with two vertices and one edge. The instance of §3.1 has a component
with five vertices, so it is in the class of Theorem A and not in that of Theorem B. Take G
with three vertices u, v, v′ and the arcs u → v, u → v′. The instance of §3.2 has the outer
vertex a_u in two triples, so it is in the class of Theorem B and violates restriction 6.
(These memberships follow from Lemma 3.3.)

## 3. The reductions

Let G = (V, E) be a finite simple graph with n vertices and m edges. Fix an orientation of
every edge once, so that E is a set of arcs e = (u → v). Let D_v be the degree of v. The
instance has threshold k, the Independent Set threshold. Both constructions are computed in
time polynomial in n + m.

### 3.1 Theorem A

For each v ∈ V take the outer vertices W_v = {w_{v,0}, …, w_{v,2D_v}} with w_{v,i} ∈ P for
even i and w_{v,i} ∈ Q for odd i, and the terminals S_v = {s_{v,0}, …, s_{v,2D_v−1}}. The
support pairs are {w_{v,i}, s_{v,i}} and {w_{v,i+1}, s_{v,i}} for 0 ≤ i < 2D_v. For D_v = 0
the block is the single outer vertex w_{v,0} and has no terminal. The **path of v** is
W_v ∪ S_v.

*Slots.* The path of v has D_v even positions 2, 4, …, 2D_v and D_v odd positions
1, 3, …, 2D_v − 1 (the root position 0 is excluded, as in the source; the proofs below do not
use this). The number of arcs leaving v and the number of arcs entering v are each at most
D_v. Choose an injective map ρ_out from the arcs leaving v to the even positions, and an
injective map ρ_in from the arcs entering v to the odd positions.

*Full triples.* For each arc e = (u → v) take a new terminal t_e (the *head* of e) and the
full triple {a_e, b_e, t_e}, where a_e = w_{u,ρ_out(e)} ∈ P ∩ W_u and
b_e = w_{v,ρ_in(e)} ∈ Q ∩ W_v.

There are no outer pairs and no other edges. Counts: |W| = Σ_v (2D_v + 1) = 4m + n; the
terminals are the 4m support terminals and the m heads; there are 8m support pairs and m
triples.

*The matching.* M = {{w_{v,i+1}, s_{v,i}}}: each support terminal s_{v,i} is matched to its
neighbour w_{v,i+1}. M is computed directly from the construction.

### 3.2 Theorem B

For each v ∈ V take W_v = {a_v, b_v} with a_v ∈ P, b_v ∈ Q, S_v = {s_v} with s_v ∈ Z, and the
support pairs {a_v, s_v}, {b_v, s_v}. For each arc e = (u → v) take a new terminal t_e (the
head of e) and the triple {a_u, b_v, t_e}; put a_e = a_u and b_e = b_v. There are no outer
pairs. Counts: |W| = 2n; n + m terminals; 2n support pairs; m triples. The matching is
M = {{a_v, s_v}}.

### 3.3 Structure shared by both constructions

Call a terminal a *support terminal* if it lies in a support pair and a *head* if it is the
terminal of a triple. The following holds for both constructions.

**Lemma 3.3.**
(a) Every terminal is a support terminal or a head, not both; each head lies in exactly one
triple and in no support pair; the arcs e correspond one-to-one to the heads t_e.
(b) The support graph is the disjoint union of the graphs on W_v ∪ S_v, one component per
v ∈ V, plus the isolated heads. Support pairs {w, z} have w ∈ W_v and z ∈ S_v for one v.
For each arc e = (u → v), a_e ∈ W_u ∩ P and b_e ∈ W_v ∩ Q.
(c) M is a maximum support matching. For Theorem A the M-unmatched outer vertices are the
roots w_{v,0}; for Theorem B they are the vertices b_v. There is one per v, and d = n.
(d) Restrictions 1–5 and 7 hold in both constructions (with 1 replaced by the three-vertex
form for B), and restriction 6 holds for Theorem A.

*Proof.* (a), (b): immediate from §3.1 and §3.2, which introduce each head only in its own
triple and never in a support pair. (c) The edges of M are support pairs, the owners are
distinct, and every support terminal is matched. A matching of the support graph has at most
one edge per support terminal, and the heads have no support edge. So M has the maximum size.
(d) *Theorem A.* (1) The component of v is the path w_{v,0}, s_{v,0}, w_{v,1}, …, s_{v,2D_v−1},
w_{v,2D_v}, with outer end vertices and P, Q alternating along the outer vertices (for
D_v = 0 it is the single outer vertex). The isolated heads are not components in the sense of
§0. (2) Each s_{v,i} has exactly the two support neighbours w_{v,i} and w_{v,i+1}. (3) The
component of v has 2D_v + 1 outer vertices and ν = 2D_v (M has 2D_v edges there, and a
matching has at most one edge per terminal): deficiency 1, also for D_v = 0. (4) There are no
outer pairs. (5) Each head is in exactly one triple and the support terminals are in none. (6)
An outer vertex in a triple is a_e = w_{u,ρ_out(e)} or b_e = w_{v,ρ_in(e)}. An even position of
the path of u is used only as ρ_out of an arc leaving u, an odd position only as ρ_in of an
arc entering u, and both maps are injective. (7) A pair {a, b} in two triples would put a in
two triples, which (6) excludes. *Theorem B.* The component of v is a_v – s_v – b_v with
a_v ∈ P, s_v ∈ Z, b_v ∈ Q; s_v has two support neighbours; the component has two outer
vertices and ν = 1, so deficiency 1; there are no outer pairs; each head is in one triple; a
pair {a_u, b_v} comes from the arc (u → v) alone, since each edge of the simple graph G is
oriented once. ∎

## 4. Value of the instance

For X ⊆ W let N(X) be the set of support terminals adjacent in a support pair to a vertex of
X, let T(X) be the set of heads whose triple has both outer vertices in X, and put
γ(X) = |X| − |N(X)| − |T(X)|.

**Lemma 4.1.** For an instance of §3.1 or §3.2, Δ = max over X ⊆ W of γ(X).

*Proof.* Let C be a cover and X = W ∖ C. A support pair {w, z} with w ∈ X has w ∉ C, so
z ∈ C; hence N(X) ⊆ C. A triple {a, b, t} with a, b ∈ X has t ∈ C; hence T(X) ⊆ C. The sets
N(X) and T(X) are disjoint (Lemma 3.3(a)). Therefore |C| ≥ (|W| − |X|) + |N(X)| + |T(X)|,
that is |W| − |C| ≤ γ(X). Conversely, for any X the set
C_X = (W ∖ X) ∪ N(X) ∪ T(X) is a cover: a support pair {w, z} has w ∈ W ∖ X, or w ∈ X and
z ∈ N(X); a triple has an outer vertex in W ∖ X, or both outer vertices in X and its head in
T(X). Its size is |W| − γ(X). There are no outer pairs. ∎

For X ⊆ W and v ∈ V write X_v = X ∩ W_v and let f(X_v) = |X_v| − |N(X_v)|, where N(X_v) is
the set of terminals of S_v adjacent to X_v. By Lemma 3.3(b), N(X) is the disjoint union of
the sets N(X_v), so

> γ(X) = Σ_v f(X_v) − |T(X)|.  (★)

**Lemma 4.2 (block gain).** In both constructions, for Y ⊆ W_v: f(Y) = 1 if Y = W_v, and
f(Y) ≤ 0 otherwise.

*Proof for Theorem A.* Let D = D_v and Y ⊆ {w_{v,0}, …, w_{v,2D}}. The terminals adjacent to
w_{v,j} are s_{v,j−1} (present when j ≥ 1) and s_{v,j} (present when j ≤ 2D − 1). Decompose Y
into maximal runs of consecutive indices i, …, j (0 ≤ i ≤ j ≤ 2D). Two different runs have no
common adjacent terminal: s_{v,k} is adjacent only to w_{v,k} and w_{v,k+1}, and if two runs
each contained one of these two consecutive vertices, one run would contain w_{v,k} and the
other w_{v,k+1}, so these two vertices would lie in one maximal run. Hence f(Y) is the sum over
runs R of |R| − |N(R)|, where |R| = j − i + 1 and
N(R) = {s_{v,k} : max(i−1, 0) ≤ k ≤ min(j, 2D−1)}. Four cases:

- i ≥ 1 and j ≤ 2D − 1: |N(R)| = j − i + 2 = |R| + 1, gain −1.
- i = 0 and j ≤ 2D − 1: |N(R)| = j + 1 = |R|, gain 0.
- i ≥ 1 and j = 2D: |N(R)| = 2D − i + 1 = |R|, gain 0.
- i = 0 and j = 2D: |N(R)| = 2D = |R| − 1, gain +1 (also for D = 0, where N(R) is empty).

The last case is Y = W_v, a single run. If Y ≠ W_v no run is the whole of W_v, every run has
gain at most 0, and f(Y) ≤ 0 (the empty set has f = 0).

*Proof for Theorem B.* W_v = {a_v, b_v} and N(Y) = {s_v} for Y ≠ ∅. So f(∅) = 0,
f({a_v}) = f({b_v}) = 1 − 1 = 0, and f(W_v) = 2 − 1 = 1. ∎

**Lemma 4.3 (normalization).** For X ⊆ W put U(X) = {v : X_v = W_v} and X′ = the union of the
sets W_v for v ∈ U(X). Then γ(X′) ≥ γ(X).

*Proof.* By (★) and Lemma 4.2, Σ_v f(X_v) ≤ |U(X)|: each v ∈ U(X) contributes 1 and each other
v contributes at most 0. For X′ every X′_v is W_v or empty, so Σ_v f(X′_v) = |U(X)|. Since
X′ ⊆ X, T(X′) ⊆ T(X). Hence γ(X′) = |U(X)| − |T(X′)| ≥ Σ_v f(X_v) − |T(X)| = γ(X). ∎

**Proposition 4.4.** Δ = α(G), in both constructions.

*Proof.* For S ⊆ V let X_S be the union of W_v over v ∈ S. For an arc e = (u → v) we have
a_e ∈ W_u and b_e ∈ W_v (Lemma 3.3(b)) and the sets W_v are pairwise disjoint. If u, v ∈ S
then a_e, b_e ∈ X_S. If u ∉ S then a_e ∉ X_S, and if v ∉ S then b_e ∉ X_S. So t_e ∈ T(X_S) for
the arcs with both ends in S and for no others, and |T(X_S)| = |E(G[S])|, where G[S] is the
subgraph induced on S. By (★) and Lemma 4.2, γ(X_S) = |S| − |E(G[S])|. By Lemmas 4.1 and 4.3,
Δ = max over S ⊆ V of (|S| − |E(G[S])|): every γ(X) is at most γ(X′) = γ(X_{U(X)}), and each
X_S is an admissible X.

For an independent set I the value is |I|, so Δ ≥ α(G). For arbitrary S, choose for every edge
of G[S] one endpoint; the chosen vertices form a set F ⊆ S with |F| ≤ |E(G[S])| that meets
every edge of G[S]. Then S ∖ F is independent, so α(G) ≥ |S| − |E(G[S])|. Hence Δ ≤ α(G). ∎

## 5. Restriction 8

**Lemma 5.1.** For M of §3, in both constructions some minimum cover contains no paid terminal.

*Proof.* Let I be a maximum independent set of G.
*Theorem A.* C_I = (the union of the sets W_v for v ∉ I) ∪ {s_{v,i} : v ∈ I, 0 ≤ i < 2D_v}.
A support pair of a vertex v ∉ I has its outer vertex in C_I; a support pair of v ∈ I has its
terminal in C_I. For an arc e = (u → v) the vertices u and v are not both in I. If u ∉ I then
a_e ∈ W_u ⊆ C_I; if v ∉ I then b_e ∈ W_v ⊆ C_I. So C_I is a cover. Its size is
Σ_{v∉I}(2D_v + 1) + Σ_{v∈I} 2D_v = 4m + n − |I| = |W| − α(G), which is the minimum size by
Proposition 4.4. The terminals in C_I are the s_{v,i} with v ∈ I. Each is matched by M and
its owner w_{v,i+1} lies in W_v with v ∈ I, hence not in C_I; so none is paid. No head is in
C_I, and the heads are the M-unmatched terminals.
*Theorem B.* C_I = {a_v, b_v : v ∉ I} ∪ {s_v : v ∈ I}. Support pairs and triples are met as
above. Its size is 2(n − |I|) + |I| = 2n − |I| = |W| − α(G), minimum by Proposition 4.4. Each
s_v ∈ C_I (v ∈ I) has owner a_v ∉ C_I, so it is not paid, and no head is in C_I. ∎

## 6. Proofs of the theorems

*HC is in NP.* A certificate is a set C of at most |W| − k vertices. Checking that C meets
every edge takes time linear in the size of the instance.

*Theorem A.* Given (G, k), build the instance of §3.1 with threshold k, in time polynomial in
n + m. By Lemma 3.3 it satisfies restrictions 1–7, and these restrictions are checkable in
polynomial time (§2). By Proposition 4.4, Δ = α(G): if α(G) ≥ k then Δ ≥ k, and if α(G) < k
then Δ < k. So the map sends yes-instances of IS to yes-instances of HC and no-instances to
no-instances. IS is NP-complete (§1) and HC is in NP, so HC restricted to the class 1–7 is
NP-complete: this is (a). Lemma 5.1 gives (b). ∎

*Theorem B.* The same argument with §3.2 in place of §3.1, Lemma 3.3 for B, and Proposition
4.4 and Lemma 5.1 for B. ∎

## 7. Computational check

EMPIRICALLY VERIFIED, scope: every graph with 1 to 7 vertices (1,252 isomorphism classes,
networkx graph atlas), 3 random orientations and slot choices each.
[`scripts/check_horn_np_reduction.py`](../scripts/check_horn_np_reduction.py) builds both
instances (7,512 in total), checks from the built instance the typing and disjointness of
P, Q, Z, that M consists of support pairs with distinct owners and has the size of a maximum
matching, restrictions 1–7 (for Theorem B the three-vertex form with its a, s, b types, and
restrictions 2, 3, 4, 5, 7 as computed), the incidence counts of §3, and that no terminal is
both a support terminal and a head. It computes Δ from the cover definition with an exact MaxSAT solver (RC2) and compares
it with α(G) found by exhaustive search; it then re-solves with hard clauses that forbid every
paid terminal for M and checks that the optimum is unchanged (restriction 8). It checks Lemma
4.2 on all 43,690 subsets of paths with 2D + 1 outer vertices, D = 0..7, using the script's own
path model. Controls: the solver is validated against exhaustive search on 300 random
instances; the paid-terminal clauses change the optimum on some of 400 random general
instances (so restriction 8 is not vacuous); six deliberately broken constructions are each
rejected on every graph where they apply (a repeated slot, a path with one terminal removed,
a matching that is not made of support pairs, a swapped P/Q triple, a repeated arc in
Theorem B, a head placed in a support pair). The path with one terminal removed is not flagged
by the restriction checks (0 of 46 graphs) and is rejected by Δ ≠ α(G) (46 of 46). This finite check is evidence for the lemmas and does not enter the
proof.

The reconstructed replay checkers of the
full-evidence corpus (project-internal archive, not published here) test
only the normalized identity max over S of (|S| − |E(G[S])|) = α(G) and the path-gain lemma and
do not build the instance. The original August checker sources are not in the repository.

## 8. Scope and context

- The result concerns the abstract incidence class of §1. It makes **no claim** about the
  complete CRT-prefix family, ordinary Modular Schur, or six-colour interval Schur colouring.
  The findings note (project-internal, not published here) §1 shows that the fixed-six
  interval problem is in P.
- NP-hardness of Horn MaxSAT is known (Jaumard and Simeone, IPL 26 (1987) 1–4, which the
  findings note checked only through its zbMATH review; Marques-Silva, Ignatiev and Morgado,
  EPIA 2017, [arXiv:1705.05335](https://arxiv.org/abs/1705.05335), via Maximum Independent
  Set). The citations and their checking status are recorded in the findings note §5. This note
  makes no novelty claim; whether the restriction list is new is HEURISTIC (findings §5).
- The [December note](horn-circuit-proof-note-2026-12-20.md) proves W[P]-completeness in the support
  deficiency for a different restricted class. This note does not use or change it. The August W[2]-hardness argument is
  not used; findings §3 records its open status.
- In both constructions each vertex of G contributes one component of deficiency 1 and one
  M-unmatched outer vertex, so the total deficiency d equals |V| (Lemma 3.3(c)).

## 9. Completion matrix

| Obligation | Statement | Label | Status | Evidence |
|---|---|---|---|---|
| O1 | IS is NP-complete | PROVEN (published input; bibliographic data not re-read) | ✅ done | Karp 1972 and complement graph, §1 |
| O2 | Readings of the source restrictions (§0) | bookkeeping (interpretation, no mathematical claim) | n/a | §0; both referees compared them with the source |
| O3 | Lemma 3.3: structure and restrictions 1–7 | PROVEN (pen-and-paper), audited | 🟡 partial | §3.3; EMPIRICALLY VERIFIED, 1–7 vertices |
| O4 | Lemma 4.1: Δ = max γ(X) | PROVEN (pen-and-paper), audited | 🟡 partial | §4 |
| O5 | Lemma 4.2: block gain | PROVEN (pen-and-paper), audited | 🟡 partial | §4; EMPIRICALLY VERIFIED on paths with D ≤ 7 |
| O6 | Lemma 4.3 and Proposition 4.4: Δ = α(G) | PROVEN (pen-and-paper), audited | 🟡 partial | §4; EMPIRICALLY VERIFIED, 1–7 vertices |
| O7 | Lemma 5.1: restriction 8 | PROVEN (pen-and-paper), audited | 🟡 partial | §5; EMPIRICALLY VERIFIED, 1–7 vertices |
| O8 | Polynomial size and time of the reductions; HC in NP | PROVEN (pen-and-paper), audited | 🟡 partial | §3, §6 |
| O9 | Theorem A, with the promise reading of (b) | PROVEN (pen-and-paper), audited | 🟡 partial | §6 |
| O10 | Theorem B | PROVEN (pen-and-paper), audited | 🟡 partial | §6 |
| O11 | The two classes are incomparable | PROVEN (pen-and-paper), audited | 🟡 partial | §2, from Lemma 3.3 |
| O12a | Lean: Δ = α(G) for both constructions; restrictions 2, 4, 5, 6, 7 and typing; restrictions 1 and 3 in block-local form; restriction 8 for the explicit M, M maximum; cardinalities; existence of orientations and slot maps | PROVEN (Lean), finite content only | ✅ done | `HornIndep{Core,Matching,ThreeVertex,Paths}.lean`; core axioms only (`HornIndepAudit`); statements checked against this note by an independent reader, no mismatch beyond the local form of restrictions 1, 3 |
| O12b | Lean: class NP, polynomial size and time of the maps, promise reading of A(b), Karp's theorem, restrictions 1 and 3 for connected components | none | ⬜ open | not formalized (Mathlib has no NP or polynomial-time reductions); components stage recorded as L9 in the Lean plan |

Each PROVEN (pen-and-paper) row was read by two independent referees in its first version and
re-checked by one referee in the revised version
([report](skeptic-horn-np-complete-2026-12-18.md)). The overall label of Theorems A and B is
PROVEN (pen-and-paper), conditional on O1, the weakest row: its bibliographic data were not
re-read.

## 10. Conclusion

Under the readings of §0, Theorems A and B are PROVEN on paper, conditional on the published
NP-completeness of Independent Set (O1). Each stated restriction is established by the
construction, and restriction 8 holds in the promise sense of Theorem A(b).
