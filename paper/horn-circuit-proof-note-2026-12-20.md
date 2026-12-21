# Abstract three-axis Horn coupling is W[P]-complete in support deficiency

Adam McKenna, December 2026

**Abstract.** An instance of abstract three-axis Horn coupling consists of three
disjoint vertex sets P, Q and Z and edges of three kinds: support pairs, outer
pairs and full triples. A cover saves g outer vertices when it has at most |P ∪ Q| − g
vertices. I prove that deciding whether some cover saves at least g, parameterized by
the support deficiency d (the number of outer vertices that a maximum matching of the
support pairs leaves uncovered; the number is the same for every maximum matching), is
W[P]-complete. Membership in W[P] is proved by a cost identity for covers and a bounded
closure computation. Hardness is proved by a reduction from weighted circuit
satisfiability through a monotone at-most-k problem. It holds already for
g = 1 on instances without outer pairs whose support components are paths with
alternating outer types, whose full triples are pairwise disjoint, and in which every vertex
lies in at most three edges. Both parts use the definition of W[P] as the class of
problems fixed-parameter reducible to weighted circuit satisfiability, which I take from
the literature.

## 1. Problem and result

### 1.1 The problem

An instance consists of pairwise disjoint finite sets P, Q and Z and a list of edges.
The elements of P and Q are *outer vertices* of type P and of type Q, and the elements
of Z are *terminals*. Write W = P ∪ Q. An edge is one of the following, where
w ∈ W, a ∈ P, b ∈ Q and z ∈ Z.

- A *support pair* {w, z}.
- An *outer pair* {a, b}.
- A *full triple* {a, b, z}.

A *cover* is a set C ⊆ W ∪ Z that contains at least one vertex of every edge. The set
W is a cover, because every edge contains an outer vertex. The *gain* of a cover C is
|W| − |C|, and Δ denotes the largest gain of a cover, so Δ ≥ 0.

The *support graph* is the bipartite graph with vertex set W ∪ Z whose edges are the
support pairs. Let ν be the size of a maximum matching of the support graph and
d = |W| − ν. The number d is the *support deficiency* of the instance. The
parameterized problem **HG** is: given an instance and an integer g, decide whether
Δ ≥ g; the parameter is d.

### 1.2 Result

**Theorem.**

(a) HG is in W[P].

(b) HG is W[P]-hard. Hardness holds already for the fixed question Δ ≥ 1 on
instances that satisfy all of the following restrictions.

1. There are no outer pairs.
2. Every component of the support graph with more than one vertex is a path, and the
   outer vertices of that path alternate between type P and type Q along it.
3. Every vertex lies in at most one full triple, so distinct full triples are
   disjoint, and no pair of vertices lies in two different edges.
4. Every vertex lies in at most three edges.

Hence HG is W[P]-complete, and it remains W[P]-complete on the instances of (b). In
both parts, W[P] is the class defined in §1.3 by fixed-parameter reducibility to
weighted circuit satisfiability; I take this definition from the literature.

The instances of (b) are not restricted further. A terminal can lie in support pairs
and in a full triple. A path can have equally many outer vertices and terminals, and a
terminal can be isolated in the support graph. The proof in §4 builds exactly such
instances.

The problem was extracted from a study of modular Schur numbers. The abstract problem
above contains no arithmetic, and this note makes no claim about the instances that the
arithmetic of that study produces. A separate note in the same repository
[3] proves NP-completeness for the same abstract problem under different restrictions.
The proofs below do not use it.

### 1.3 The hardness source

A Boolean circuit is a directed acyclic graph whose nodes are the inputs, the
constants 0 and 1, and gates AND, OR and NOT, with one designated output node; a node can
feed any number of gates. The circuit is true on an assignment when its output node
evaluates to 1. The
*weight* of an input assignment is the number of inputs that are 1. The problem
**WCS** is: given a Boolean circuit F with n inputs and a nonnegative integer k, decide whether
some assignment of weight exactly k makes F true; the parameter is k. The class W[P] is
the class of parameterized problems that are fixed-parameter reducible to WCS. A
fixed-parameter reduction maps an instance with parameter κ to an instance whose
parameter is at most a function of κ, in time f(κ) times a polynomial in the input
size. Every reduction in §§1.3 to 6 of this note is a fixed-parameter reduction. The first
conversion in the next paragraph, which adds k inputs, the construction I(C, k) of §4, whose
output has size proportional to k + 1, and the reduction of §6, which applies that
construction for every k, run in time polynomial in the input size and k; that is polynomial
in the input size if k is written in unary or k is at most the input size. Every other
reduction in §§1.3 to 6 runs in time polynomial in the input size. These statements about the
reductions are **PROVEN (pen-and-paper)**, each where the reduction is given (§1.3 and §§2 to
6). Fixed-parameter reductions compose: the
parameter bounds compose, and so do the running times.

Haak, Meier, Prakash and Rao B. V. [2, p. 40:2] write that W[P] is "the class of problems
that are fpt-reducible to a weighted circuit satisfiability question", and refer
to the book of Flum and Grohe [1] for characterisations of the classes of the
W-hierarchy. On p. 40:7 they say that W[1] and W[P] were
originally defined via special types of circuit satisfiability, citing that
book. Neither passage states a weight convention, and I did not re-read [1]. The two
conventions (weight exactly k, weight at most k) reduce to each other, which is
**PROVEN (pen-and-paper)** as follows. From at most k to exactly k, add k inputs that no
gate reads: an assignment of weight w ≤ k that satisfies F extends, by setting k − w of
the added inputs to 1, to an assignment of weight exactly k that satisfies the new
circuit, and an assignment of weight exactly k of the new circuit has weight at most k on
the inputs of F. From exactly k to at most k, conjoin the threshold circuit "at least k
inputs are 1" of Lemma 5 to F: an assignment of weight at most k that satisfies the
conjunction has weight at least k, so exactly k, and satisfies F; an assignment of
weight exactly k that satisfies F satisfies the conjunction. With W[P] defined as the class of
problems fixed-parameter reducible to WCS, WCS is W[P]-hard, and part (b) follows by
reducing WCS to HG; part (a) is a fixed-parameter reduction of HG to WCS. Both parts
therefore hold for W[P] as defined here. That this class is the W[P] of the literature
rests on [1] and [2].

## 2. Membership in W[P]

Fix an instance and a maximum matching M of the support graph. M is found in polynomial
time by augmenting paths. For a terminal z matched by M, the outer vertex matched to
it is its *owner* o(z). The d outer vertices that M does not cover are the *roots*.
Every outer vertex is a root or the owner of exactly one terminal.

For a cover C, an outer vertex is *omitted* if it is not in C. A terminal z ∈ C is
*paid* if z is not matched or if its owner o(z) lies in C. Terminals not in C are
never paid. A selected terminal whose owner is omitted is *unpaid*.

**Lemma 1 (cost identity).** For every cover C, the gain of C is
d − |C ∩ roots| − (number of paid terminals).

*Proof.* The gain is |W| − |C ∩ W| − |C ∩ Z|, which is the number of omitted outer
vertices minus the number of selected terminals. Split the vertices into the matched
pairs {o(z), z}, the unmatched terminals and the roots.

- A matched pair {o(z), z} is a support pair, so C contains o(z) or z. The pair
  contributes (1 if o(z) is omitted, else 0) − (1 if z ∈ C, else 0). The possible
  states are: o(z) omitted and z ∈ C, with contribution 0; o(z) ∈ C and z ∉ C, with
  contribution 0; o(z) ∈ C and z ∈ C, with contribution −1. The last state is
  exactly the case that z is paid.
- An unmatched selected terminal contributes −1 and is paid. An unmatched terminal
  outside C contributes 0.
- A root contributes 1 if omitted and 0 if selected.

The sum is d − |C ∩ roots| − (number of paid terminals). ∎

Consequently Δ ≤ d, and the all-outer cover W has gain 0.

For a set A of roots and terminals (the *allowances*), a cover C *respects* A if every
selected root and every paid terminal of C lies in A. For a vertex set X ⊆ W, call
a terminal z *required by X* if X contains the outer vertex of a support pair {w, z}, or
X contains both outer vertices of a full triple {a, b, z}.

For A, let X(A) be the smallest set of outer vertices that contains every root
outside A and satisfies the following closure condition: if z is a matched terminal,
z is required by X(A) and z ∉ A, then o(z) ∈ X(A). The set X(A) is obtained by
adding outer vertices one at a time until no addition applies, and the result does
not depend on the order. Say that A is *rejected* if one of the following occurs.

- An outer pair has both of its vertices in X(A).
- Some terminal z ∉ A that is required by X(A) is not matched.

**Lemma 2 (closure).**

(1) If a cover C respects A, then C ∩ X(A) = ∅ and A is not rejected.

(2) If A is not rejected, the set C* consisting of all outer vertices outside X(A)
and all terminals required by X(A) is a cover that respects A.

*Proof.* (1) I show by induction over the closure that every vertex added to X(A) is
omitted. The roots outside A are omitted, because the selected roots of C lie in A. Let
X' be the set built so far, all of whose vertices are omitted, and let z ∉ A be a
matched terminal required by X'. Some edge that contains z, a support pair {w, z} with
w ∈ X' or a full triple {a, b, z} with a, b ∈ X', has all of its outer vertices
omitted, so z ∈ C. Since z ∉ A and C respects A, z is not paid, and z is matched, so
o(z) is omitted. This completes the induction, and C ∩ X(A) = ∅. If an outer pair had both
vertices in X(A), C would miss that edge. If a terminal z ∉ A that is required by X(A)
were not matched, then, since all outer vertices of X(A) are omitted, an edge that
contains z would have all of its outer vertices omitted, so z ∈ C; z is unmatched, so z
would be paid, contradicting that C respects A. Hence A is not rejected.

(2) Every outer pair has a vertex outside X(A), which lies in C*. A support pair
{w, z} has w ∈ C* if w ∉ X(A), and otherwise z is required, so z ∈ C*. A full triple
{a, b, z} has an outer vertex in C* unless a, b ∈ X(A), and in that case z is
required, so z ∈ C*. Thus C* is a cover. The selected roots of C* are roots not in
X(A), and every root outside A is in X(A), so they lie in A. Let z ∈ C* be a
terminal that is not in A. It is required by X(A); it is matched because A is not
rejected; and o(z) ∈ X(A) by the closure condition, so o(z) ∉ C* and z is not paid.
Hence every paid terminal of C* lies in A. ∎

**Lemma 3.** Let g be an integer.

- If Δ ≥ g, there is a set A of roots and terminals with |A| ≤ d − g that is not
  rejected.
- If a set A with |A| ≤ d − g is not rejected, then Δ ≥ g.

*Proof.* Suppose Δ ≥ g, and let C be a cover of gain at least g. Let A consist of the
selected roots and the paid terminals of C. Then C respects A, A is not rejected by
Lemma 2(1), and |A| = d − (gain of C) ≤ d − g by Lemma 1. Conversely, if A is not
rejected, then C* of Lemma 2(2) respects A, so by Lemma 1 its gain is at least
d − |A| ≥ g. ∎

**Lemma 4 (monotonicity).** If A ⊆ A' and A is not rejected, then A' is not
rejected.

*Proof.* By Lemma 2(2) a cover C* respecting A exists, and it respects A'. By Lemma
2(1), A' is not rejected. ∎

**Proof of Theorem (a).** Let an instance and g be given. If g ≤ 0, the answer is yes,
because W has gain 0, and I output a fixed yes-instance of WCS. If g > d, the answer is
no, because Δ ≤ d, and I output a fixed no-instance. Let 1 ≤ g ≤ d and N = d + |Z|. I
build in polynomial time a Boolean circuit D with N inputs a_u, one for each root and
terminal u, which outputs 1 on a when the set A = {u : a_u = 1} is not rejected and 0
when it is rejected.

The circuit D computes, for each outer vertex w, a bit X_w for membership in the
current omitted set. Initially X_w = 1 if w is a root and a_w = 0, and X_w = 0 otherwise. One round
sets, for every terminal z, the bit req_z = (OR over support pairs {w, z} of X_w) OR
(OR over full triples {a, b, z} of X_a AND X_b), and then sets X_w to 1 for the owner
w = o(z) of every matched terminal z when req_z AND NOT a_z holds. Every vertex that a round
adds lies in X(A), by induction on the rounds, because the round applies the closure
condition to a subset of X(A). Each round before stabilization adds an outer vertex, so
after |W| rounds the bits are stable. The stable set contains the roots outside A and is
closed under the closure condition, so it contains X(A), the smallest such set; with
the first fact it equals X(A). One further evaluation computes the rejection flag: the OR of X_a AND X_b over
outer pairs {a, b}, and of req_z AND NOT a_z over unmatched terminals z. The
output of D is the negation of this flag. The ORs and ANDs above have unbounded fan-in and are split into
binary gates, so the size of D is polynomial in the size of the instance.

Suppose Δ ≥ g. By Lemma 3 some set A with |A| ≤ d − g is not rejected. Since d − g ≤ N,
I can enlarge A to a set of exactly d − g inputs, and by Lemma 4 the enlarged set is not
rejected. So D has a satisfying assignment of weight exactly d − g. Conversely, if D has
a satisfying assignment of weight d − g, the corresponding set A is not rejected and
|A| = d − g, so Δ ≥ g by Lemma 3. Thus (instance, g) is mapped to the WCS instance
(D, d − g), and the answers agree in both directions. The new parameter d − g is at most
d, and the map runs in polynomial time. This is a fixed-parameter reduction, so HG is in
W[P]. ∎

## 3. A monotone source problem

A *monotone circuit* is a Boolean circuit without NOT gates. For a monotone circuit C
with n inputs let h(C) be the least weight of an assignment that makes C true, and
h(C) = ∞ if there is none.

**Lemma 5.** Let F be a Boolean circuit with n inputs and let 0 ≤ k ≤ n. One can
compute in polynomial time a monotone circuit C with n inputs, with fan-in at most 2
at every gate, such that:

- If F is true on some assignment of weight exactly k, then h(C) ≤ k.
- If h(C) ≤ k, then F is true on some assignment of weight exactly k.

*Proof.* Push the negations to the inputs. Keep a positive copy and a negative copy of
every gate of F. The negative copy of an AND gate is an OR gate over the
negative copies of its arguments, and the negative copy of an OR gate is an AND gate
over them. The positive copy of a NOT gate is the negative copy of its argument, and its
negative copy is the positive copy of its argument. The negative copy of a constant is the
opposite constant, the positive copy of an input x_i is x_i, and its negative copy is the
literal ¬x_i. The output of F' is the positive copy of the output of F. This doubles the
size, keeps shared subcircuits shared, and yields a circuit F' with gates AND and OR over
the literals x_i and ¬x_i and the constants.

For bits u_1, …, u_m and an integer j ≥ 0, let T(j; u_1…u_i) be the circuit for "at
least j of u_1, …, u_i are 1": it is the constant 1 for j = 0, the constant 0 for
j > i, and for 1 ≤ j ≤ i it is T(j; u_1…u_{i−1}) OR (u_i AND T(j−1; u_1…u_{i−1})). This
is monotone. It is correct by induction on i. If u_i = 0, the first i bits contain at least j ones if the
first i − 1 bits contain at least j ones, and not otherwise, which is the value of
T(j; u_1…u_{i−1}). If u_i = 1, the number of ones among the first i bits is one more than
among the first i − 1, so the first i bits contain at least j ones if the first i − 1 contain
at least j − 1 ones, and not otherwise; the disjunct T(j; u_1…u_{i−1}) adds nothing,
because at least j ones among the first i − 1 bits imply at least j − 1. Built as a circuit with one
gate for each pair (i', j') that it needs and shared between all uses, it has O(mk) gates
for j ≤ k.

Let F'' be F' with every literal ¬x_i replaced by T(k; x_1…x_{i−1}x_{i+1}…x_n), the
threshold "at least k of the other inputs are 1". Let C = F'' AND T(k; x_1…x_n). Then C
is monotone, uses O(n²k) gates besides the size of F', and long ANDs and ORs are
split into binary gates.

Let x be an assignment of weight exactly k. If x_i = 0, the other inputs have weight k, so
the threshold that replaces ¬x_i is true, and ¬x_i is true. If x_i = 1, the other inputs
have weight k − 1, so the threshold is false, and ¬x_i is false. So F''(x) = F'(x) = F(x).
Also T(k; x_1…x_n) is true on x. Hence if F is true on an assignment x of weight k, C is
true on x and h(C) ≤ k. Conversely, if C is true on an
assignment x of weight at most k, then T(k; x_1…x_n) is true, so x has weight exactly
k, and therefore F(x) = F''(x) = 1. ∎

**The dual circuit.** For a monotone circuit C with n inputs let B be the circuit
with the same wiring in which every AND gate is replaced by an OR gate and conversely,
and the constants 0 and 1 are exchanged. Then B is monotone and B(b) = 1 − C(NOT b)
for every b ∈ {0,1}ⁿ, where NOT b flips every bit (De Morgan's laws, applied gate by
gate). For a set S of inputs let b^S be the assignment with b_j = 0 for j ∈ S and
b_j = 1 for j ∉ S, and call S *satisfying* when C is true on the assignment that sets the
inputs of S to 1 and the others to 0. Then NOT b^S is that assignment, so

> B(b^S) = 0 if S is satisfying, and B(b^S) = 1 if S is not satisfying.

Thus b_j = 1 means that input j is *not bought* for C, and B outputs 1 when the bought
inputs fail to satisfy C. The value h(C) is the least size of a satisfying set.

## 4. The construction

Let C be a monotone circuit with binary gates, constants allowed, n inputs, and let
B be its dual. Let k ≥ 0 and R = k + 1. I build an instance I(C, k) with d = R.
Every vertex named below as new is a distinct vertex that occurs nowhere else.

### 4.1 Paths, forcing and occurrences

A *node* consists of a terminal z and an outer vertex v, called its owner, joined by the
support pair {v, z}. A *path* is built from an optional outer *root* r followed by
nodes (z₁, v₁), (z₂, v₂), …, with the support pairs {r, z₁} (if there is a root),
{v_{i−1}, z_i} for i ≥ 2, and {v_i, z_i}. These are the only support pairs at the
vertices of a path, so the path is a component of the support graph. Its vertices
in order are r, z₁, v₁, z₂, v₂, …. The outer vertices along the path alternate between
types P and Q. A rooted path starts with a root of type P. The first owner of a
rootless path has type P. The matching of a path pairs z_i with v_i.

A path with a root has one more outer vertex than terminals, and a path without a
root has equally many, so the matching of a path saturates its outer vertices except
for a root. In the instance below the support graph is the disjoint union of these paths
and isolated terminals, and the union of these matchings is a maximum matching M (a
path with 2m + 1 vertices has no matching of more than m edges, and a path with 2m
vertices none of more than m edges). Its roots are the roots of the rooted paths.

For a cover C and a path, a *payment* on the path is a paid terminal of C on it
(in the sense of §2 for M).

**Forcing.** Let C be a cover and π a path without a payment. If an outer vertex u of
π is omitted, then every outer vertex after u on π is omitted. Likewise, if some
full triple {a, b, z} with z on π has a, b omitted, then the owner of z and every outer
vertex after it on π is omitted.

*Proof.* If u is omitted, the next terminal z on π has the support pair {u, z}, so
z ∈ C. Since z is matched and not paid, its owner is omitted. Induction along π gives
the first statement. For the second, a, b omitted gives z ∈ C, z is unpaid, so the
owner of z is omitted, and the first statement applies. ∎

**Occurrences and uses.** The *tail* of a path is a sequence of nodes appended after
its initial nodes. Their owners supply *occurrences* of the signal that the path carries.
Whenever a full triple needs an outer vertex of type P (or Q) that reads this signal, I
append to the tail one node whose owner has that type, and use this owner, the
*occurrence*, as the outer vertex of the triple. Because the owner types alternate along
the path, the next owner may have the other type. In that case I first append a *spare*
node, whose owner is used by no triple, so that the next owner has the requested type.
Hence at most two nodes are appended per use. Each occurrence lies in exactly one
full triple. A full triple takes one outer vertex of type P and one of type Q, and I fix
which of its two readings gets which type. If a gate reads one signal twice, it
gets two different occurrences. Only owners of tail nodes are used as outer vertices of
full triples.

### 4.2 The components

- **Root paths.** For each copy i ∈ {1, …, R}, a rooted path ρ_i whose root r_i has type
  P and whose tail supplies *true occurrences*, requested wherever the construction
  below needs a true occurrence of copy i. The roots r₁, …, r_R are the only roots
  of the instance, so d = R.
- **Input paths.** For each input j of C, a rootless path ι_j with R initial nodes
  (z_{j,1}, v_{j,1}), …, (z_{j,R}, v_{j,R}), followed by a tail that supplies all uses of
  the input signal b_j of B in all copies. For each i, a full triple τ_{j,i} =
  {a, b, z_{j,i}}, where a and b are two true occurrences of ρ_i, one of each type.
- **Gate paths.** For each copy i and each gate s of B with arguments s₁ and s₂, a
  rootless path γ_s^i, with its tail supplying all uses of the output of s in copy i. If
  s is an AND gate, it has one initial node (z, v) and a full triple {a, b, z},
  where a and b are occurrences of the signals of s₁ and s₂, one of each type. If s
  is an OR gate, it has two initial nodes (z₁, v₁), (z₂, v₂), a full triple
  {a₁, b₁, z₁} with an occurrence of the signal of s₁ and a true occurrence of ρ_i, and
  a full triple {a₂, b₂, z₂} with an occurrence of the signal of s₂ and a true
  occurrence of ρ_i. A constant gate 1 reads true occurrences of ρ_i directly and has no
  path. A constant gate 0 has a rootless path φ^i with one initial node and no full
  triple, whose tail supplies its uses.
- **Final terminals.** For each copy i, a new terminal f_i, which lies in no support pair,
  and a full triple {a, b, f_i} with an occurrence of the output signal of B in copy i and
  a true occurrence of ρ_i. If the output of B is an input or a constant, the output
  signal is read from that path.

There are no other edges, and in particular no outer pairs. Each occurrence is used
once. For each full triple, its two outer vertices lie on paths other than
the path of its terminal: the arguments of a gate precede the gate in the circuit, the
true occurrences lie on ρ_i, and f_i lies on no path. So no support pair
lies inside a full triple.

**Size and restrictions.** The instance has O(R · (n + size of C)) vertices and edges,
because each input path has R initial nodes and each use costs at most two tail nodes.
Restriction 1 holds. Restriction 2 holds: the support graph is a disjoint union of
paths with alternating outer types and isolated terminals. Restriction 3 holds: each
terminal is in at most one full triple (at its own terminal), each occurrence in at most
one, so distinct triples are disjoint; a pair inside a triple is not a support pair and
lies in no other triple. Restriction 4 holds: an outer vertex lies in at most two support
pairs and one full triple, and a terminal in at most two support pairs and one full
triple. The matching M described in §4.1 is maximum and the support deficiency is
d = R.

### 4.3 Reader's guide

This subsection explains the design; the proofs of §5 do not use it. An omitted outer
vertex stands for the value 1. On a path without a payment, one omitted outer vertex
omits everything after it. The root r_i of copy i is omitted at no cost, which makes the true
occurrences of copy i omitted. Each triple τ_{j,i} then omits the owner of z_{j,i}, so the
tail of ι_j is omitted unless a payment on ι_j breaks the chain; such a payment is the
purchase of input j. A gate path omits its tail when an AND gate has both arguments
omitted, or when an OR gate has one argument omitted. The triple at f_i forces a payment
at f_i, which is unmatched, when the output signal is omitted. So a copy can keep its root
omitted without a private payment only if the bought inputs satisfy C.

## 5. Exact gain

**Proposition.** The instance I(C, k) has Δ = max(0, R − h(C)), where Δ = 0 when
h(C) = ∞.

*Proof.* The all-outer cover has gain 0, so Δ ≥ 0.

**Upper bound.** Let C₀ be a cover of positive gain. By Lemma 1 its gain is x − t,
where x is the number of omitted roots and t is the number of paid terminals, since the
number of roots is d = R. So t < x ≤ R. Call a terminal *private to copy i* if it lies
on ρ_i or on a gate path or constant path of copy i, or is f_i. Every terminal not
on an input path is private to exactly one copy. Let t_shared be the number of
payments on input paths and t_i the number of payments private to copy i. Then
t = t_shared + t₁ + … + t_R. The number of copies i with t_i > 0 is at most
t − t_shared ≤ t < x. Since there is one root per copy, some omitted root r_i belongs to
a copy i with t_i = 0.

Let S be the set of inputs j such that ι_j has a payment. Then |S| ≤ t_shared ≤ t.
In copy i the path ρ_i has no payment and r_i is omitted, so by forcing all outer
vertices of ρ_i are omitted, in particular all true occurrences. For an input j ∉ S,
the triple τ_{j,i} has both outer vertices omitted and ι_j has no payment, so by forcing
every outer vertex of the tail of ι_j is omitted.

Claim: for every node s of B with value 1 on b^S, every occurrence that supplies a use of s in
copy i is omitted. This is proved by induction over B. For an input b_j with value 1, j ∉ S,
and the tail of ι_j is omitted. For the constant 1 the occurrences are true occurrences of
ρ_i. A constant 0 has value 0. Let s be an AND gate of value 1. Both arguments have
value 1, so the two occurrences in its full triple are omitted by induction, and by
forcing on γ_s^i (no payment, since t_i = 0) its whole tail is omitted. Let s be an OR gate
of value 1. Then an argument s_m has value 1, so the occurrence read at the triple of
the initial terminal z_m and the true occurrence are omitted, forcing omits the
owner of z_m and every outer vertex after it on γ_s^i, which contains the whole tail.

If the output of B had value 1 on b^S, the full triple at f_i would have both outer
vertices omitted, so f_i ∈ C₀. The terminal f_i is not matched, so it would be a
payment private to copy i, contradicting t_i = 0. So B(b^S) = 0, and by §3 the set S is
satisfying. Hence h(C) ≤ |S| ≤ t, and the gain x − t is at most R − h(C). In particular
no cover of positive gain exists when h(C) = ∞ or h(C) ≥ R.

**Lower bound.** Let S be a satisfying set of size h(C) < ∞. For each node s of B let
val(s) be its value on b^S (so val is 1 for the inputs outside S). The value of the output
is 0. I define a cover C_S by saying which outer vertices are omitted and which
terminals are selected.

- Every root and every vertex of every root path ρ_i is omitted, and every terminal of
  every ρ_i is selected.
- On the path of an input j ∉ S, every outer vertex is omitted and every terminal is
  selected.
- On the path of an input j ∈ S, every initial terminal is selected. The initial owners
  v_{j,1}, …, v_{j,R−1} are omitted. The last initial owner v_{j,R} and every outer vertex of
  the tail are selected, and every tail terminal is not selected. (When R = 1 the only
  initial owner is the last.)
- On a gate path γ_s^i, a terminal is selected if its owner is omitted and not selected
  otherwise. The tail owners (and spare owners) are omitted if val(s) = 1 and selected
  otherwise. For an AND gate, the owner of the initial node is omitted if val(s) = 1 and
  selected otherwise. For an OR gate with arguments s₁ and s₂, the first owner is
  omitted if val(s₁) = 1 and selected otherwise, and the second owner is omitted if
  val(s₁) = 1 or val(s₂) = 1, that is, if val(s) = 1, and selected otherwise.
- On a path φ^i of a constant 0, nothing is omitted and no terminal is selected.
- Each f_i is not selected.

*C_S is a cover.* There are no outer pairs. A support pair {u, z} with u omitted needs
z selected, and a pair {u, z} with u selected is covered. I check the support pairs path
by path.

- Root paths and paths of inputs j ∉ S: every outer vertex is omitted and every
  terminal is selected.
- Gate paths and φ^i: a terminal is selected when its owner is omitted, which covers the
  pairs {v, z} of a node. For a pair {u, z} with u the owner before z, the
  omission pattern of the owners along the path is non-decreasing: for an AND gate the
  initial owner and all tail owners are omitted if val(s) = 1 and selected otherwise, and
  for an OR gate the owners are omitted or selected according to val(s₁), val(s), val(s),
  …, where val(s₁) ≤ val(s). So
  if u is omitted, the owner of z is omitted and z is selected. On φ^i nothing is omitted.
- Path of an input j ∈ S: all initial terminals are selected, so every pair {u, z} with z
  initial is covered. The first tail terminal and all later ones are preceded by selected
  outer vertices (v_{j,R} and the selected tail), so those pairs are covered.

Next, the full triples.

- τ_{j,i} = {a, b, z_{j,i}}: z_{j,i} is an initial terminal of ι_j, and every initial
  terminal is selected, both for j ∈ S and for j ∉ S.
- A gate triple {a, b, z}: an outer vertex that reads the signal of a node s' is omitted
  if val(s') = 1 and selected otherwise, and true occurrences are omitted. For an AND gate s, if both
  occurrences are omitted then val(s₁) = val(s₂) = 1, so val(s) = 1, the owner of z is
  omitted and z is selected. For an OR gate, the triple at z_m (m = 1, 2) has an omitted
  occurrence of s_m only if val(s_m) = 1, and then the owner of z_m is omitted, because
  the owner of z₁ is omitted when val(s₁) = 1 and the owner of z₂ when val(s₁) = 1 or
  val(s₂) = 1; so z_m is selected.
- The triple {a, b, f_i}: the occurrence of the output signal is not omitted, because
  the output has value 0, so the triple contains a selected outer vertex.

*Gain.* All R roots are omitted. A selected terminal is paid only if its owner is selected
or if it is unmatched. Selected terminals on root paths and on paths of inputs outside S
have omitted owners. On a gate path, terminals are selected only with an omitted owner.
On the path of an input j ∈ S, the initial terminals z_{j,1}, …, z_{j,R−1} have
omitted owners, and z_{j,R} has the selected owner v_{j,R}, so it is the only payment on the path;
the tail has no selected terminal. Each f_i is not selected. Hence there are exactly
|S| payments, and by Lemma 1 the gain of C_S is R − |S| = R − h(C).

Together with Δ ≥ 0, this gives Δ = max(0, R − h(C)). ∎

**Proof of Theorem (b).** Let (F, k) be an instance of WCS with n inputs. If k > n,
no assignment has weight exactly k, and I output the fixed instance with one support pair
{w, z}, d = 0 and g = 1; it has Δ = 0. If k ≤ n, let C be the monotone circuit of
Lemma 5 and I(C, k) the instance of §4, with g = 1 and R = k + 1. Both are computed
in polynomial time, and the parameter d = k + 1. If F is true on some assignment of
weight k, then h(C) ≤ k and Δ = R − h(C) ≥ 1. Conversely, if Δ ≥ 1, the Proposition
gives h(C) ≤ R − 1 = k, so F is true on some assignment of weight k, by Lemma 5. The
instances satisfy restrictions 1 to 4 of §1.2, as verified in §4.2 (the fixed instance for k > n has one support pair and satisfies all four). So WCS reduces to HG by a fixed-parameter
reduction, which proves hardness; together with (a) this proves completeness. ∎

## 6. A special case: Hitting Set

Let a Hitting Set instance be given by sets E₁, …, E_m ⊆ {1, …, n} and a nonnegative integer k.
Let C be the monotone circuit that is the AND over ℓ of the OR over j ∈ E_ℓ of the
input j; an empty OR is the constant 0, and the long ANDs and ORs are split into binary
gates as in Lemma 5. Then h(C) is the least size of a hitting set, or
∞ if some E_ℓ is empty. The instance I(C, k) of §4 has d = k + 1. If a hitting set of size at most k
exists, then h(C) ≤ k and Δ ≥ 1; if Δ ≥ 1, then h(C) ≤ k by the Proposition of §5 and a
hitting set of size at most k exists. Hitting Set is W[2]-complete when parameterized by
the solution size [4, p. 55:4]. So the construction also reduces that problem to HG with
parameter d = k + 1. This remark is **PROVEN (pen-and-paper)** for the reduction; the
W[2]-completeness of Hitting Set is cited from [4].

## 7. Finite controls and formal verification

**Finite controls (EMPIRICALLY VERIFIED).** The script
[`check_horn_circuit_reduction.py`](../scripts/check_horn_circuit_reduction.py)
constructs the paths and full triples of §4 for six input-fed monotone circuits and
k = 0, 1, 2, that is, 18 instances; the circuits include shared and repeated inputs. It
verifies the incidence restrictions (paths with alternating outer types, disjoint full
triples, degree at most three) and the support deficiency, solves each instance by a root/defect closure in the style of §2 (it enumerates sets of
omitted roots and sets of paid terminals), compares the result with max(0, R − h(C)),
and cross-checks six instances by enumerating all outer assignments (500,224 in total,
the sum of 2^m over the printed counts m = 9, 17, 15, 13, 18, 16 of outer vertices). The
suite contains no constants and no unsatisfiable circuit, so it does not test h(C) = ∞.
The script uses only the Python standard library and is run as
`uv run python scripts/check_horn_circuit_reduction.py`. An independent audit of this script
and its output is [reported separately](skeptic-horn-circuit-checker-2026-12-14.md).

**Lean formalization (PROVEN, Lean).** The Lean 4 file
[`TauHornFormal.lean`](../lean/ModularSchur/TauHornFormal.lean) proves the finite
matching-cost identity, the bounded omission propagation and a saving criterion in both
directions for abstract Horn rows. A *saving* of g means a cover C with |C| + g ≤ |W|.
The file [`TauHornReduction.lean`](../lean/ModularSchur/TauHornReduction.lean)
treats a finite monotone circuit, a finite set R of private copies and a construction in
which a signal can be read an unrestricted number of times. For every g > 0 it proves two
implications (`Circuit.saving`): if an input set S satisfies the circuit and
|S| + g ≤ |R|, then a cover C of the Horn rows with |C| + g ≤ |W| exists; and if such a
cover exists, then such an input set exists. The case |R| = k + 1 and g = 1 is
`Circuit.reduction`. The theorems use only the axioms `propext`, `Classical.choice` and
`Quot.sound`; this is measured by
[`TauHornAudit.lean`](../lean/ModularSchur/TauHornAudit.lean).

The Lean instance is not the path construction of §4. In it an outer pair can lie in
two different full triples, and the outer vertex of a gate can occur in the rows of several gates
that read it, so restriction 3 fails for some of its instances. Not formalized in Lean
are the path and degree restrictions of §4, the reduction of §3, the circuit form of §2, the
polynomial bounds on size and time, and the complexity classification. Membership
in W[P] and the W[P]-hardness rest on the pen-and-paper proof.

## 8. Status of the claims

| Claim | Label | Basis |
|---|---|---|
| Theorem (a): HG is in W[P], with W[P] as defined in §1.3 | PROVEN (pen-and-paper) | Lemmas 1 to 4 and the circuit D of §2 |
| Theorem (b): HG is W[P]-hard, with W[P] as defined in §1.3, already for g = 1 under restrictions 1 to 4 | PROVEN (pen-and-paper) | Lemma 5, §4, the Proposition of §5 |
| §6: Hitting Set reduces to HG with d = k + 1 | PROVEN (pen-and-paper) for the reduction; the W[2]-completeness of Hitting Set is cited from [4] | §5 and Lemma 5 |
| §1.3: the weight-exactly-k and weight-at-most-k versions of WCS reduce to each other | PROVEN (pen-and-paper) | §1.3 and Lemma 5 |
| §1.3: every reduction in §§1.3 to 6 is a fixed-parameter reduction; the first conversion, the construction I(C, k) of §4 and the reduction of §6 run in time polynomial in the input size and k, every other reduction in §§1.3 to 6 in time polynomial in the input size | PROVEN (pen-and-paper) | §1.3 (the two conversions), §2 (the map to D), Lemma 5, the size statement of §4, the proof of Theorem (b), §6 |
| Finite controls of §7: six input-fed circuits, k = 0, 1, 2 | EMPIRICALLY VERIFIED, scope as stated in §7 | the script of §7 |
| The matching-cost identity, omission propagation, saving criterion and the unrestricted fan-out circuit reduction of §7 | PROVEN (Lean), core axioms only | `TauHornFormal.lean`, `TauHornReduction.lean`, `TauHornAudit.lean` |
| Instances produced by modular Schur arithmetic | no claim | not addressed |

Verification status. This note is a rewrite of the working document
`horn-circuit-2026-12-14.md` (project-internal, not published here). It was audited on 2026-12-20 in
six passes ([first](skeptic-horn-circuit-proof-note-2026-12-20.md),
[second](skeptic-horn-circuit-proof-note-2026-12-20-2.md),
[third](skeptic-horn-circuit-proof-note-2026-12-20-3.md),
[fourth](skeptic-horn-circuit-proof-note-2026-12-20-4.md),
[fifth](skeptic-horn-circuit-proof-note-2026-12-20-5.md),
[sixth](skeptic-horn-circuit-proof-note-2026-12-20-6.md)). The first pass re-derived the
lemmas, the Proposition and Theorem (a) and (b) and found no mathematical defect; its
findings and those of the second pass concerned wording and labels and were addressed
in the note. The third pass certified the text with SHA-256
`b58f871bde846855571b0843bb4840d137c199bfc0585583fb8d2f7b0b34915a`. The fourth and the
fifth pass were scoped to the passage of §1.3 on running times, which was rewritten after the
third pass, and to the status-table row and the definition of WCS (a nonnegative integer k)
that changed with it. The fourth pass certified the text with SHA-256
`6edf9f68e6d5283092c64847244fb81b2b5136740baf06c4116d35aa0a24b2fe`; its observations led
to the wording of that passage. The fifth pass certified the text with SHA-256
`49efe110c281b41268df0d2fad85ff0d30f539ab4e7f584264f74436266bdcfd`, with the non-blocking
observation that §6 still spoke of an integer k for Hitting Set. The sixth pass was scoped to
the one word that §6 changed for this (a nonnegative integer k) and the statements that depend
on it; it certified the text with SHA-256
`9077191ca745a09b8fe07fdad5acb28513bfc580d3dcc586b349e956645c6007` and leaves two points that
it marks non-blocking: §6 states the empty OR as the constant 0 and does not state the empty
AND (the constant 1, which arises when the Hitting Set instance has no sets), and the basis
cell of the §6 row of the status table in §8 omits §4 and §6. The present text differs from
that text only in this paragraph. The audits compared the description of the
Lean files and of the checker with their sources, and they ran no Lean build; the axiom
statement of §7 rests on `TauHornAudit.lean`. The earlier audits of the working document
(2026-12-14 and 2026-12-19) do not cover this text.

## References

1. J. Flum and M. Grohe, *Parameterized Complexity Theory*, Springer, 2006. Cited as
   referred to in [2]; not re-read.
2. A. Haak, A. Meier, O. Prakash and R. Rao B. V., *Parameterised Counting in Logspace*,
   STACS 2021, LIPIcs vol. 187, article 40; cited at pp. 40:2 and 40:7.
   <https://drops.dagstuhl.de/storage/00lipics/lipics-vol187-stacs2021/LIPIcs.STACS.2021.40/LIPIcs.STACS.2021.40.pdf>
3. A. McKenna, *Abstract three-axis Horn coupling is NP-complete on occurrence-simple
   alternating paths*, note of 2026-12-18, [horn-np-complete-2026-12-18.md](horn-np-complete-2026-12-18.md).
4. T. Inamdar, L. Kanesh, M. Kundu, N. Purohit and S. Saurabh, *Fixed-Parameter Algorithms
   for Fair Hitting Set Problems*, MFCS 2023, LIPIcs vol. 272, article 55, p. 55:4.
   <https://drops.dagstuhl.de/storage/00lipics/lipics-vol272-mfcs2023/LIPIcs.MFCS.2023.55/LIPIcs.MFCS.2023.55.pdf>
