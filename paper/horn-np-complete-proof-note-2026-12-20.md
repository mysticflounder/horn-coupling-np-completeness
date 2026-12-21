# Abstract three-axis Horn coupling is NP-complete on occurrence-simple alternating paths

Adam McKenna, December 2026

**Abstract.** An instance of abstract three-axis Horn coupling consists of three disjoint
vertex sets P, Q and Z and edges of three kinds: support pairs, outer pairs and full
triples. The problem HC asks whether some cover has at most |P ∪ Q| − k vertices. I prove that
HC is NP-complete on instances whose support components are alternating paths, in which every
terminal that lies in a support pair has exactly two support neighbours, every support component
has deficiency one, there are no outer pairs, every terminal of a full triple lies in exactly one
triple, and no outer vertex and no outer pair lies in two full triples (Theorem A, restrictions
1 to 7). The reduction from Independent Set also makes some minimum cover free of paid
terminals (restriction 8), so HC is NP-hard on the instances that satisfy all eight restrictions.
A second reduction gives NP-completeness when every support component is a path with three
vertices (Theorem B). The NP-completeness of Clique is taken from the literature [1]; that of
Independent Set follows from it in §1.

## 0. Target

The restrictions below come from an August 2026 project document that is not published here.
Its list is quoted here.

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

**Formal restatement.** Theorem A in §2 is this statement, with the problem defined in §1 and
the readings below. Read literally, with "component" meaning every connected component of the
graph on W ∪ Z, the statement does not hold for any instance of §3 that comes from a graph with
at least one edge: the terminals that carry the full triples (one for each edge) lie in no
support pair, so they are isolated vertices with no outer vertex (Lemma 3.3(a), (b)), and they
violate restrictions 1 and 3 on that reading, and restriction 2 if "support terminal" also
means every terminal. The construction of §3 follows the construction of the August document.
The note proves the statement under the readings that the instances of §3 satisfy. It does not
claim the literal all-components reading.

- *Support terminal* (restriction 2): a terminal that lies in at least one support pair.
- *Support component* (restrictions 1 and 3): a connected component of the support graph that
  contains an outer vertex. This relaxes the literal reading: the isolated terminals above are
  not counted.
- *Full terminal* (restriction 5): a terminal that lies in at least one full triple. *Outer
  label* (restriction 6): an outer vertex. *Alternating* (restriction 1): along the path the
  outer vertices lie alternately in P and in Q; the end vertices of the path are outer.
- *Paid matching defect* (restriction 8): defined in §1 for a fixed maximum support matching
  M. The August document says "designated" or "natural" matching. The note proves restriction
  8 for one explicit matching M that is computable in polynomial time (§3). That is stronger
  than "for some M".

The readings of "support terminal" and "support component" enlarge the class beyond the literal
one, so the hardness statement proved here is weaker than the literal statement would be; the
literal statement is not proved here. The readings of "alternating" and of restriction 8 do
not enlarge the class.

Theorem B in §2 is a second statement from the same project documents. It replaces
restriction 1 by a stronger one (support components are three-vertex paths), has no
counterpart of restriction 6, and the August document lists restrictions 2 and 3 only through
the three-vertex form. It is not a strengthening of Theorem A: the two classes are
incomparable (Proposition 2.2).

## 1. Definitions

An **instance** is given by pairwise disjoint finite sets P, Q, Z (outer vertices
W = P ∪ Q; terminals Z), a list of edges, and an integer k. Each edge is one of

- a *support pair* {w, z} with w ∈ W, z ∈ Z;
- an *outer pair* {a, b} with a ∈ P, b ∈ Q;
- a *full triple* {a, b, z} with a ∈ P, b ∈ Q, z ∈ Z.

A **cover** is a set C ⊆ P ∪ Q ∪ Z that contains at least one vertex of every edge. Put
Δ = |W| − (the minimum size of a cover). The set W is a cover, because every edge contains an
outer vertex, so Δ ≥ 0; and Δ ≤ |W|, because a cover has at least 0 vertices. The **decision
problem** HC asks whether Δ ≥ k. It is the problem HG of the W[P] proof note [2], §1.1, without
the parameter.

**Remark 1.1 (integer-program form).** Consider the variables x_w for w ∈ W and y_z for
z ∈ Z with values in {0, 1}, one inequality per edge: x_w ≤ y_z for a support pair {w, z},
x_a + x_b ≤ 1 for an outer pair {a, b}, and x_a + x_b ≤ 1 + y_z for a full triple {a, b, z},
and the objective Σ x_w − Σ y_z. Given a 0/1 vector, put C = {w : x_w = 0} ∪ {z : y_z = 1}; this is a one-to-one map from
the 0/1 vectors onto the subsets of W ∪ Z. The inequality of an outer pair {a, b} fails at the
vector when a, b ∉ C and holds when a or b is in C. The inequality of a support pair {w, z}
fails when w, z ∉ C and holds otherwise, and the inequality of a triple {a, b, z} fails when
a, b, z ∉ C and holds otherwise. So when C is a cover the vector satisfies every inequality,
and when C is not a cover the vector violates one. The objective equals |W| − |C|. Hence the
maximum of the objective over the vectors that satisfy every inequality is Δ. This remark is
**PROVEN (pen-and-paper)**; no step below uses it.

**Support graph.** The bipartite graph on W ∪ Z whose edges are the support pairs. A
**component** is a connected component of it that contains an outer vertex. For a component K
let ν(K) be the size of a maximum matching of K; its **deficiency** is |K ∩ W| − ν(K). A
maximum matching of the whole support graph is a **maximum support matching** M.

**Paid terminals.** Fix M. Each M-matched terminal has a unique M-partner, its *owner*. For a
cover C, a terminal z ∈ C is *paid* if z is not matched by M, or if z is matched and its owner
lies in C. This is the definition of [2], §2. Only the definition is used here.

**Independent Set (IS).** Given a finite simple graph G = (V, E) and a nonnegative integer k,
is there a set of k pairwise non-adjacent vertices? Write α(G) for the largest size of such a
set; the answer is yes when α(G) ≥ k. IS is in NP: a set of k vertices is a certificate that
is checked in time polynomial in |V| + |E|. IS is NP-hard by the following argument, which uses
one cited theorem. "NP-complete" has its usual meaning: in NP, and every language in NP reduces
to it by a polynomial-time reduction (reducibility: Karp [1], Definition 3, p. 88;
completeness: Definitions 5 and 6, p. 93). Karp proves that CLIQUE
(input: a graph G and a positive integer k; property: G has a set of k mutually adjacent
nodes) is complete in his sense, that is, in NP and a polynomial-time reduction target of
Satisfiability (Main Theorem, item 3, p. 94). Every language in NP
reduces to Satisfiability (Theorem 2, Cook's theorem, p. 92, as Karp states it), and the
composition of two polynomial-time reductions is a polynomial-time reduction, because the
output of the first has length at most its running time and a polynomial of a polynomial is a
polynomial; so every language in NP reduces to Clique. Karp's graphs are finite, with
arcs {u, v} (Appendix I, p. 103); a loop lies in no set of two or more mutually adjacent nodes,
and k = 1 is decided in polynomial time, so the restriction to simple graphs does not matter.
Every clique of G is an independent set
of the complement graph of G, and every independent set of the complement is a clique of G;
the complement is computed in polynomial time. So Clique reduces to IS with the same k (a positive integer is a nonnegative integer), and IS
is NP-complete. The reduction from Clique to IS is **PROVEN (pen-and-paper)**; the
NP-completeness of Clique is cited from [1] and is used as an input.

## 2. Statements

**Lemma 2.1 (checking the restrictions).** Restrictions 1 to 7 of §0, in the readings of §0,
can be checked in time polynomial in the size of an instance, and HC is in NP.

*Proof.* Compute the connected components of the support graph by breadth-first search and keep
those that contain an outer vertex. For restriction 1, test for each such component K (which
is connected) that every degree is at most 2 and that K has |K| − 1 edges, so that K is a path
(a single vertex if |K| = 1); that the end vertices of the path, which are its vertices of
degree at most 1, are outer; and, walking along the path from one end, that consecutive
outer vertices have different types. If all tests pass, K is a path with outer end vertices
whose outer vertices alternate between P and Q, and if one fails, K is not such a path. Restriction 2 compares the support degree of each terminal that lies in a
support pair with 2. For restriction 3 compute ν(K) of each component K by a maximum
bipartite matching (augmenting paths) and compare |K ∩ W| − ν(K) with 1. Restriction 4 asks that
the edge list contain no outer pair. Restriction 5 counts, for every terminal that lies in a
full triple, the triples that contain it. Restriction 6 counts, for every outer vertex, the
triples that contain it. Restriction 7 counts, for every pair {a, b}, the triples that contain
it. Each step takes polynomial time. For HC ∈ NP: Δ ≤ |W|, since a cover has at least 0
vertices. So for k > |W| the answer is no. For k ≤ |W| a certificate is a set C of at most
|W| − k vertices (for k ≤ 0 the set W), and checking that C meets every edge takes time
linear in the size of the instance. ∎

Restriction 8 refers to minimum covers and is not claimed to be checkable in polynomial time.

*The class of Theorem B (below) is also checkable in polynomial time, so the restricted
problem of Theorem B(a) is in NP.* Compute the components as above. Every component must have
exactly three vertices, one in P, one in Z and one in Q, and the support pairs of the
component must be the two pairs joining the terminal to the two outer vertices. Restrictions
4, 5 and 7 are checked by the counts of Lemma 2.1. Membership in NP follows as for HC, since
a certificate is a cover and the class is checked first.

**Theorem A.** (a) HC restricted to instances that satisfy restrictions 1–7 of §0 is
NP-complete. (b) The reduction of (a) produces instances that also satisfy restriction 8, with
the matching M of §3. Hence HC is NP-hard on the instances satisfying 1–8, and HC is in NP;
NP-completeness on the class 1–8 holds in the promise sense (the class is promised, not
recognized): the reduction maps IS into the class 1–8, and the problem is in NP because HC is.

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

**Proposition 2.2 (the two classes are incomparable).** Neither the class of Theorem A nor the
class of Theorem B contains the other. Take G with two vertices and one edge. The instance of
§3.1 has a component with five vertices, so it is in the class of Theorem A and not in that of
Theorem B. Take G with three vertices u, v, v′ and the arcs u → v, u → v′. The instance of
§3.2 has the outer vertex a_u in two triples, so it is in the class of Theorem B and violates
restriction 6. The proof of these memberships follows Lemma 3.3 (end of §3.3).

## 3. The reductions

Let G = (V, E) be a finite simple graph with n vertices and m edges. Fix an orientation of
every edge once, so that E is a set of arcs e = (u → v). Let D_v be the degree of v. The
instance has threshold k, the Independent Set threshold.

### 3.1 Theorem A

For each v ∈ V take the outer vertices W_v = {w_{v,0}, …, w_{v,2D_v}} with w_{v,i} ∈ P for
even i and w_{v,i} ∈ Q for odd i, and the terminals S_v = {s_{v,0}, …, s_{v,2D_v−1}}. The
support pairs are {w_{v,i}, s_{v,i}} and {w_{v,i+1}, s_{v,i}} for 0 ≤ i < 2D_v. For D_v = 0
the block is the single outer vertex w_{v,0} and has no terminal. The **path of v** is
W_v ∪ S_v.

*Slots.* The path of v has D_v even positions 2, 4, …, 2D_v and D_v odd positions
1, 3, …, 2D_v − 1 (the root position 0 is excluded; the proofs below do not use this). The
number of arcs leaving v and the number of arcs entering v are each at most D_v. Choose an
injective map ρ_out from the arcs leaving v to the even positions, and an injective map ρ_in
from the arcs entering v to the odd positions.

*Full triples.* For each arc e = (u → v) take a new terminal t_e (the *head* of e) and the
full triple {a_e, b_e, t_e}, where a_e = w_{u,ρ_out(e)} ∈ P ∩ W_u and
b_e = w_{v,ρ_in(e)} ∈ Q ∩ W_v.

There are no outer pairs and no other edges. Counts: |W| = Σ_v (2D_v + 1) = 4m + n; the
terminals are the 4m support terminals and the m heads; there are 8m support pairs and m
triples. (Σ_v D_v = 2m; each path has 2D_v + 1 outer vertices, 2D_v support terminals and
4D_v support pairs, and each arc adds one head and one triple.)

*The matching.* M = {{w_{v,i+1}, s_{v,i}}}: each support terminal s_{v,i} is matched to its
neighbour w_{v,i+1}. M is computed directly from the construction.

### 3.2 Theorem B

For each v ∈ V take W_v = {a_v, b_v} with a_v ∈ P, b_v ∈ Q, S_v = {s_v} with s_v ∈ Z, and the
support pairs {a_v, s_v}, {b_v, s_v}. For each arc e = (u → v) take a new terminal t_e (the
head of e) and the triple {a_u, b_v, t_e}; put a_e = a_u and b_e = b_v. There are no outer
pairs. Counts: |W| = 2n; n + m terminals; 2n support pairs; m triples. (Each vertex of G
gives two outer vertices, one terminal and two support pairs, and each arc gives one head and
one triple.) The matching is M = {{a_v, s_v}}.

Both constructions are computed in time polynomial in n + m: the vertex and edge counts above
are linear in n + m, the slot maps are found by listing, for each vertex, its leaving and its
entering arcs and numbering them, and the threshold k is copied. This is **PROVEN
(pen-and-paper)**.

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
roots w_{v,0}; for Theorem B they are the vertices b_v. There is one per v, and the support
deficiency (the number of M-unmatched outer vertices) is n.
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

*Proof of Proposition 2.2.* For G with two vertices u, v and the arc u → v, D_u = D_v = 1, so
the path of u has 3 outer vertices and 2 terminals, five vertices in all (§3.1). By Lemma
3.3(d) the instance satisfies restrictions 1–7, and its component is not a three-vertex path.
For G with the arcs u → v, u → v′, the instance of §3.2 has the triples {a_u, b_v, t_e} and
{a_u, b_{v′}, t_{e′}}, so a_u lies in two triples. By Lemma 3.3(d) it satisfies restrictions 4,
5 and 7 and its components are three-vertex paths, so it is in the class of Theorem B, and it
violates restriction 6. ∎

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

*Theorem A.* Given (G, k), build the instance of §3.1 with threshold k, in time polynomial in
n + m. By Lemma 3.3 it satisfies restrictions 1–7, and these restrictions are checkable in
polynomial time (Lemma 2.1). By Proposition 4.4, Δ = α(G): if α(G) ≥ k then Δ ≥ k, and if
α(G) < k then Δ < k. So the map sends yes-instances of IS to yes-instances of HC and
no-instances to no-instances. IS is NP-complete (§1) and HC is in NP (Lemma 2.1), so HC
restricted to the class 1–7 is NP-complete: this is (a). Lemma 5.1 gives (b): the produced
instances satisfy restriction 8 for the matching M of §3, so IS reduces to HC on the instances
that satisfy 1–8, which is the NP-hardness claimed, and HC is in NP. ∎

*Theorem B.* The same argument with §3.2 in place of §3.1, Lemma 3.3 for B, and Proposition
4.4 and Lemma 5.1 for B. ∎

## 7. Finite check and Lean formalization

**Finite check (EMPIRICALLY VERIFIED).** Scope: every graph with 1 to 7 vertices (1,252
isomorphism classes, networkx graph atlas), 3 random orientations and slot choices each.
The script [`check_horn_np_reduction.py`](../scripts/check_horn_np_reduction.py) builds both
instances (7,512 in total), checks from the built instance the typing and disjointness of
P, Q, Z, that M consists of support pairs with distinct owners and has the size of a maximum
matching, restrictions 1–7 (for Theorem B the three-vertex form with its a, s, b types, and
restrictions 2, 3, 4, 5, 7 as computed), the incidence counts of §3, and that no terminal is
both a support terminal and a head. It computes Δ from the cover definition with an exact
MaxSAT solver (RC2) and compares it with α(G) found by exhaustive search; it then re-solves
with hard clauses that forbid every paid terminal for M and checks that the optimum is
unchanged (restriction 8). It checks Lemma 4.2 on all 43,690 subsets of paths with 2D + 1
outer vertices, D = 0..7, using the script's own path model. Controls: the solver is validated
against exhaustive search on 300 random instances; the paid-terminal clauses change the
optimum on some of 400 random general instances (so restriction 8 is not vacuous); six
deliberately broken constructions are each rejected on every graph where they apply (a
repeated slot, a path with one terminal removed, a matching that is not made of support pairs,
a swapped P/Q triple, a repeated arc in Theorem B, a head placed in a support pair). The path
with one terminal removed is not flagged by the restriction checks (0 of 46 graphs) and is
rejected by Δ ≠ α(G) (46 of 46 graphs with 3 to 5 vertices and at least one edge). The run is
`uv run scripts/check_horn_np_reduction.py --max-n 7`; it prints PASS. This finite check is
evidence for the lemmas and does not enter the proof.

**Lean formalization (PROVEN, Lean, for the finite content).** The Lean 4 modules
[`HornIndepCore`](../lean/ModularSchur/HornIndepCore.lean),
[`HornIndepMatching`](../lean/ModularSchur/HornIndepMatching.lean),
[`HornIndepThreeVertex`](../lean/ModularSchur/HornIndepThreeVertex.lean),
[`HornIndepPaths`](../lean/ModularSchur/HornIndepPaths.lean) and
[`HornIndepAudit`](../lean/ModularSchur/HornIndepAudit.lean) prove, for every finite simple
graph G with an orientation (and, for Theorem A, slot maps; both exist for every G, as
`exists_orientation` and `Paths.exists_slots`): Δ = α(G) for the instances of §3.1 and §3.2, in
the form "every cover T has |W| ≤ |T| + α(G)" and "some cover T has |T| + α(G) = |W|"; for a
natural number k, `Value k` for the instance has the same truth value as "G has an independent
set of k vertices" (one Lean `↔`, `value_iff_exists_indepSet`); restrictions 2, 4, 5 and 7 and
the typing for both constructions, and restriction 6 and the alternation of the sides along a
path for Theorem A only (for Theorem B, restriction 6 need not hold, which is Proposition 2.2 and
is a pen-and-paper statement); restrictions 1 and 3 in
block-local form (neighbour sets, per-block deficiency 1), **not** for connected components;
restriction 8 for the explicit matching of §3, with that matching a maximum support matching;
the cardinalities of §3. The module `HornIndepAudit` prints the axioms of 41 declarations, and
each print line lists only `propext`, `Classical.choice` and `Quot.sound`. The statements above
are those of these 41 declarations and of the declarations that they use, except nine
declarations that no printed declaration uses or that have no print line. Restriction 4
(`outer_eq_empty` in `Blocks`, `Paths` and `ThreeVertex`, each proved by `rfl`) and the
Theorem B counts `ThreeVertex.card_outer` and `ThreeVertex.card_terminals` have no print line
and no printed declaration uses them. The instance-level forms `Paths.restriction_eight`,
`ThreeVertex.restriction_eight`, `Paths.matching_isMaximum` and
`ThreeVertex.matching_isMaximum` apply printed or used declarations to the explicit owner map
and have no print line. For these nine the note makes no statement about axioms; the second
audit pass printed their axioms and found only the three core axioms (see the verification
status below). A record of a build of the five files, with their SHA-256 values and the 41
print lines, is [horn-np-lean-build-2026-12-20.md](horn-np-lean-build-2026-12-20.md);
`lake build` in `lean/` reproduces it. The Lean route differs
from the proofs of §§3 to 5 in four places: Lemmas 4.1 and 4.3 and the independent-set
extraction of Proposition 4.4 are merged into one argument that every cover T has
|W| ≤ |T| + α(G); the other half, a cover T with |T| + α(G) = |W|, is the cover C_I of Lemma 5.1
and not the cover C_X of Lemma 4.1; block gain for Theorem A is proved by an injection; and
restrictions 1 and 3 are local (§3.3). **Not formalized:** the class NP, polynomial size and
time of the maps, the promise reading of Theorem A(b), Karp's theorem, restrictions 1 and 3
for connected components, Remark 1.1, Lemma 2.1, Proposition 2.2, the reduction from Clique
to IS, the literal-reading claim of §0, and Lemma 4.1 in the form Δ = max γ(X). The
NP-completeness conclusions rest on the pen-and-paper proof.

## 8. Scope and context

- The result concerns the abstract incidence class of §1. It makes **no claim** about the
  complete CRT-prefix family, ordinary Modular Schur numbers, or six-colour interval Schur
  colouring.
- Marques-Silva, Ignatiev and Morgado [3] reduce Maximum Independent Set to Horn MaxSAT
  (Reduction 2 of the arXiv version). That result is cited for context and is not used in the
  proofs. This note makes no novelty claim.
- The W[P] proof note [2] treats the same abstract problem with the support deficiency as
  parameter, under different restrictions. This note does not use it and does not change it.

## 9. Status of the claims

Each lemma, proposition and theorem of §§2 to 6 is **PROVEN (pen-and-paper)**. The table lists
them with the one label of each.

| Claim | Label | Basis |
|---|---|---|
| Independent Set is NP-complete: IS in NP, and Clique reduces to IS; every language in NP reduces to Clique by the composition of Karp's reductions | PROVEN (pen-and-paper); the NP-completeness of Clique (Definition 3, Theorem 2, Definitions 5 and 6, Main Theorem item 3) is cited from [1] and is used as an input | §1 |
| W is a cover, Δ ≥ 0 and Δ ≤ |W| | PROVEN (pen-and-paper) | §1 |
| Remark 1.1: integer-program form | PROVEN (pen-and-paper) | §1 |
| Readings of the restrictions (§0); the statement that the construction of §3 follows the August document | bookkeeping: interpretation and provenance of the source list, no mathematical claim | §0 |
| Every instance of §3 built from a graph with at least one edge violates the literal all-components reading of restrictions 1 and 3, and of restriction 2 if "support terminal" means every terminal | PROVEN (pen-and-paper) | Lemma 3.3(a), (b) |
| Lemma 2.1: restrictions 1 to 7 and the class of Theorem B are checkable in polynomial time; HC and the restricted problems of Theorems A and B are in NP | PROVEN (pen-and-paper) | §2 |
| Counts of §3.1 and §3.2; polynomial time of both constructions | PROVEN (pen-and-paper) | §3.1, §3.2 |
| Lemma 3.3: structure of the instances; restrictions 1 to 5, 7 for both and 6 for A | PROVEN (pen-and-paper) | §3.3 |
| Proposition 2.2: the two classes are incomparable | PROVEN (pen-and-paper) | §3.3, from Lemma 3.3 |
| Lemmas 4.1, 4.2, 4.3 and Proposition 4.4: Δ = α(G) | PROVEN (pen-and-paper) | §4 |
| Lemma 5.1: restriction 8 for the matching M | PROVEN (pen-and-paper) | §5 |
| Theorem A (a), with the promise reading of (b) | PROVEN (pen-and-paper), using the NP-completeness of Clique cited from [1] | §6 |
| Theorem B | PROVEN (pen-and-paper), using the NP-completeness of Clique cited from [1] | §6 |
| Finite check of §7 | EMPIRICALLY VERIFIED, scope as stated in §7 | the script of §7 |
| Lean: Δ = α(G) for both constructions; `Value k` for natural k has the truth value of "G has an independent set of k vertices"; existence of orientations and slot maps; restrictions 2, 4, 5, 7 and typing for both constructions, restriction 6 and alternation for A; restrictions 1 and 3 in block-local form; restriction 8 for the explicit M, M maximum; cardinalities | PROVEN (Lean), finite content; core axioms only for the 41 declarations printed by `HornIndepAudit` and the declarations they use; nine declarations (restriction 4 in three modules, the two Theorem B counts, four instance-level forms of restriction 8 and of maximality of M) have no print line, §7 | `HornIndepAudit`, §7 |
| Lean: the class NP, polynomial size and time, promise reading, Karp's theorem, restrictions 1 and 3 for connected components, Remark 1.1, Lemma 2.1, Proposition 2.2, Clique to IS, the literal-reading claim, Lemma 4.1 as Δ = max γ(X) | not formalized | §7 |
| Reduction of Maximum Independent Set to Horn MaxSAT [3], Reduction 2 | PROVEN (cited from [3]); not used in the proofs | §8 |

The overall label of Theorems A and B is PROVEN (pen-and-paper); their one input from the
literature is the NP-completeness of Clique [1].

Verification status. The earlier note of 2026-12-18 on the same results,
[horn-np-complete-2026-12-18.md](horn-np-complete-2026-12-18.md), was audited by two
independent referees and re-checked once. This text is a rewrite of that note. It was audited
on 2026-12-20 by one model agent (not a human referee) in three passes, reported in
[the first](skeptic-horn-np-complete-proof-note-2026-12-20.md),
[the second](skeptic-horn-np-complete-proof-note-2026-12-20-2.md) and
[the third report](skeptic-horn-np-complete-proof-note-2026-12-20-3.md). The first pass
re-derived the lemmas, the propositions and both theorems, found no mathematical defect,
replayed the checker of §7 (PASS) and ran tests of its own on random instances (scope in its
report); it returned NEEDS WORK on seven findings of wording, labels and coverage. The second
pass returned NEEDS WORK on two findings in the Lean paragraph of §7 (nine declarations without
a print line, and the remark on restriction 6 for Theorem B). The third pass certified the text
with SHA-256 `40737ba6fc54ffd75e91967229e741f7193e389dcb9b5c8e95877d17d60ad2c5`, which is this
text with the placeholder paragraph that stood here before the audit put back. Its scope was
the edits made since the second pass and a sweep of the whole text; it rests on the first and
the second pass for §§2 to 6, which did not change after the first pass. The sentence of §7
that the axioms of the nine declarations were printed rests on the second report. No audit pass
ran `lake build`: the second and the third pass compiled the five Lean modules from source with
the `lean` binary of the toolchain and read the 41 print lines. The third report leaves three
points that it marks non-blocking. One is that §1 and §9 count the NP-completeness of Clique
as one input from the literature, while the argument of §1 uses two statements of [1],
Theorem 2 (Cook) and Main Theorem item 3. The other two are the status-table cells
"bookkeeping" and "not formalized", which are not among the five labels, and small points
of wording in the build record.

## References

1. R. M. Karp, *Reducibility among combinatorial problems*, in R. E. Miller and
   J. W. Thatcher (eds.), *Complexity of Computer Computations*, Plenum Press, New York, 1972,
   pp. 85–103. Read in a scanned copy of the paper that carries these page numbers; the
   pages cited are 88 (Definition 3), 92 (Theorem 2), 93 (Definitions 5 and 6), 94 (Main Theorem,
   item 3) and 103 (Appendix I). The editors and the publisher are not on the pages read.
2. A. McKenna, *Abstract three-axis Horn coupling is W[P]-complete in support deficiency*,
   proof note of 2026-12-20, [horn-circuit-proof-note-2026-12-20.md](horn-circuit-proof-note-2026-12-20.md).
3. J. Marques-Silva, A. Ignatiev and A. Morgado, *Horn maximum satisfiability: reductions,
   algorithms and applications*, EPIA 2017, Lecture Notes in Computer Science vol. 10423,
   pp. 681–694, doi:10.1007/978-3-319-65340-2_56; arXiv:1705.05335 (the reduction is cited
   from the arXiv version).
