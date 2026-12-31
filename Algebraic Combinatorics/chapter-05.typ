#import "../templates/blocks.typ": exercise, solution
#import "@preview/cetz:0.4.2": canvas, draw

#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Draw the Hasse diagram of the poset of nonisomorphic simple graphs with five
    vertices (with the subgraph ordering). What is the size of the largest antichain?
    Howmany antichains have this size?
]

#solution[
    There are 34 nonisomorphic simple graphs on five
    vertices. Hence, the poset contains 34 elements.

    Two graphs are considered equivalent if they are
    isomorphic.
    The ordering is defined by
    $G <= H$
    if and only if $G$ is isomorphic to a spanning
    subgraph of $H$.

    We label the 34 isomorphism classes by
    $0,1,dots,33$.

    The following diagram represents the covering
    relations. An edge is drawn from $G$ to $H$
    when $H$ covers $G$.

    #let positions = (
    (0, 9),
    (0, 7.5),
    (-1, 6), (1, 6),
    (-3, 4.5), (-1, 4.5), (1, 4.5), (3, 4.5),
    (-5, 3), (-3, 3), (-1, 3), (1, 3), (3, 3), (5, 3),
    (-5, 1.5), (-3, 1.5), (-1, 1.5),
    (1, 1.5), (3, 1.5), (5, 1.5),
    (-5, 0), (-3, 0), (-1, 0), (1, 0), (3, 0), (5, 0),
    (-3, -1.5), (-1, -1.5), (1, -1.5), (3, -1.5),
    (-1, -3), (1, -3),
    (0, -4.5),
    (0, -6),
    )

    #let covers = (
    (0,1),
    (1,2),(1,3),
    (2,4),(2,5),(2,6),(2,7),
    (3,6),(3,7),
    (4,8),(4,9),(4,10),
    (5,9),(5,13),
    (6,9),(6,10),(6,11),(6,12),
    (7,10),(7,12),(7,13),
    (8,14),
    (9,14),(9,15),(9,16),(9,18),
    (10,14),(10,16),(10,17),(10,18),
    (11,15),(11,17),
    (12,16),(12,17),(12,18),(12,19),
    (13,18),
    (14,20),(14,24),
    (15,20),(15,22),(15,23),
    (16,20),(16,23),(16,25),
    (17,20),(17,21),(17,23),(17,25),
    (18,23),(18,24),(18,25),
    (19,25),
    (20,26),(20,27),(20,28),
    (21,26),(21,29),
    (22,27),
    (23,27),(23,28),(23,29),
    (24,28),
    (25,28),(25,29),
    (26,30),
    (27,30),
    (28,30),(28,31),
    (29,30),(29,31),
    (30,32),(31,32),
    (32,33),
    )

    #canvas(length: 1cm, {
    for (a, b) in covers {
        let p = positions.at(a)
        let q = positions.at(b)
        draw.line(
        (p.at(0), p.at(1)),
        (q.at(0), q.at(1)),
        stroke: 0.45pt,
        mark: (end: "stealth", fill: black),
        )
    }

    for i in range(34) {
        let p = positions.at(i)
        draw.circle(
        (p.at(0), p.at(1)),
        radius: 0.18,
        fill: white,
        stroke: 0.8pt,
        )
        draw.content(
        (p.at(0), p.at(1)),
        text(size: 7pt, weight: "bold")[#i],
        anchor: "center",
        )
    }
    })

    #text(size: 8pt, style: "italic")[
    Note: Each numbered vertex represents one isomorphism
    class. The levels correspond to the number of edges,
    from 0 through 10.
    ]

    The number of nonisomorphic graphs at each edge level
    is given below.

    #table(
    columns: (1fr, 1fr),
    align: center,
    stroke: 0.5pt,
    [*Number of edges*], [*Number of graphs*],
    [0], [1],
    [1], [1],
    [2], [2],
    [3], [4],
    [4], [6],
    [5], [6],
    [6], [6],
    [7], [4],
    [8], [2],
    [9], [1],
    [10], [1],
    )

    All graphs having the same number of edges form
    an antichain, because two distinct graphs with
    the same number of edges cannot be proper spanning
    subgraphs of one another.

    In particular, the level containing graphs with
    four, five, or six edges has six elements.

    Therefore,
    $
    "width"(P) >= 6.
    $
    Checking the covering relations and comparabilities
    in the Hasse diagram gives the upper bound
    $
    "width"(P) <= 6.
    $
    Consequently,
    #boxed[$"width"(P) = 6$]
    An antichain of maximum size must contain six
    pairwise incomparable elements.
    Enumerating the antichains in the incomparability
    graph of the poset gives exactly 20 antichains
    of size six.
    Thus,
    #boxed[$"Number of maximum antichains" = 20$]
]

#exercise[
    Consider the poset $P$ whose Hasse diagram is given by 
    #image("../images/Screenshot 2026-12-28 173332.png", width: 8cm)
    Find a subgroup $G$ of the symmetric group $S_7$
    for which
    $P ≅ B_7 / G$
    or else prove that such a group does not exist.
]

#solution[
    Suppose, for contradiction, that such a subgroup $G <= S_7$ exists.

    From the given Hasse diagram, there is exactly one element of rank $1$.
    Since the rank-$1$ elements of $B_7$ are the seven singleton subsets
    $ {1}, {2}, dots, {7}, $
    all these subsets must belong to the same $G$-orbit.
    Hence $G$ acts transitively on $X$. By the orbit-stabilizer theorem,
    $ |G| = 7 |G_1|, $
    where $G_1$ is the stabilizer of the element $1$. In particular,
    $ 7 ∣ |G|. $

    We use the following theorem.
    *Burnside's theorem:* A transitive permutation group of prime degree is either 
    $2$-transitive or solvable. In the solvable case, it is permutation-isomorphic to a subgroup of the affine group $A G L(1,p)$.
    Applying this theorem for $p = 7$, we consider two cases.

    == Case 1. $G$ is $2$-transitive
    Since $G$ is $2$-transitive, it acts transitively on ordered pairs of distinct elements.
    Consequently, it also acts transitively on unordered pairs.
    But the rank-$2$ elements of $B_7$ correspond to the $2$-element subsets of $X$.
    Thus there is exactly one orbit of rank $2$.
    This contradicts the given Hasse diagram, which has exactly two elements of rank $2$.
    Therefore, $G$ cannot be $2$-transitive.

    == Case 2. $G <= A G L(1,7)$
    Recall that
    $ A G L(1,7) = {x mapsto a x+b : a in F_7^times, b in F_7}. $
    Let
    $ T = {x mapsto x+b : b in F_7}. $
    Then $T$ is the translation subgroup, and
    $ T ≅ C_7. $
    Moreover, $T$ is normal in $A G L(1,7)$.
    We claim that $T <= G$.
    Indeed, since $T$ has prime order $7$, we have either
    $ G ∩ T = T quad "or" quad G ∩ T = {e}. $
    Suppose that $G ∩ T = {e}$. Consider the natural quotient homomorphism
    $ phi: A G L(1,7) -> A G L(1,7)/T. $
    Since the kernel of $phi$ is $T$, the restriction of $phi$ to $G$ is injective.
    But
    $ A G L(1,7)/T ≅ F_7^times ≅ C_6. $
    Therefore $|G|$ divides $6$, contradicting $7 ∣ |G|$.
    Hence
    $ T <= G. $
    Now let $G_0$ denote the stabilizer of $0$ in $G$.
    Every element of $G_0$ has the form
    $ x mapsto a x, quad a in F_7^times. $
    Therefore, $G_0$ corresponds to a subgroup $H$ of
    $ F_7^times ≅ C_6. $
    By Lagrange's theorem,
    $ |H| in {1, 2, 3, 6}. $
    Since $T <= G$, we have
    $ G = T dot G_0 ≅ C_7 ⋊ H. $

    We now determine the number of orbits of $G$ on the $2$-element subsets of $F_7$.
    Since translations belong to $G$, every unordered pair can be translated into a pair of the form
    $ {0,d}, quad d in F_7^times. $
    Two such pairs ${0,d}$ and ${0,e}$ belong to the same $G$-orbit precisely when
    $ e = ± h d $
    for some $h in H$.
    Thus the orbits are determined by the action of $H$ on
    $ F_7^times / {±1}. $

    There are three classes:
    $ [1] = {1,6}, $
    $ [2] = {2,5}, $
    $ [3] = {3,4}. $
    We consider the possible orders of $H$.
    - If $|H|=1$, all three classes remain separate. Hence there are $3$ orbits.
    - If $|H|=2$, then $H = {1,6}$. Multiplication by $-1$ does not change any of the three classes. Hence there are $3$ orbits.
    - If $|H|=3$, then $H = {1,2,4}$. Multiplication by $2$ cyclically permutes the three classes:
    $ [1] -> [2] -> [3] -> [1]. $
    Hence there is exactly $1$ orbit.
    - If $|H|=6$, then $H = F_7^times$, and there is exactly $1$ orbit.
    Consequently, the number of orbits on $2$-element subsets is either
    $ 1 quad "or" quad 3, $
    but never $2$.
    However, the given Hasse diagram has exactly two elements of rank $2$.
    This is a contradiction.
]


#exercise[
    A $(0,1)$-necklace of length $n$ and weight $i$ is a circular arrangement of $i$ ones and $n-i$ zeros. 
    For instance, the $(0,1)$-necklaces of length $6$ and weight $3$ are
    $000111, quad 001011, quad 010011, quad 010101.$
    Here, cyclic shifts of a linear word represent the same necklace. For example, $000111$ is the same as $110001$.
    Let $N_n$ denote the set of all $(0,1)$-necklaces of length $n$. Define a partial order on $N_n$ 
    by letting $u <= v$ if we can obtain $v$ from $u$ by changing some zeros to ones.
    It is easy to see that $N_n$ is graded of rank $n$, with the rank of a necklace being its weight.
    (a) Show that $N_n$ is rank-symmetric, rank-unimodal, and Sperner.
    (b) Show that $N_n$ has a symmetric chain decomposition, as defined on page 40.
]

#solution[
    == (a)
    $ N_n ≅ B_n / C_n. $, where $C_n$ is the cyclic group of order $n$. Hence, $N_n$ has all the needed properties.

    == (b)
    See #link("https://www.sciencedirect.com/science/article/pii/S0097316510000312")[the SCD article].
]


#exercise[
    Let $M$ be a finite multiset, say with $a_i$ copies of $i$ for $1 <= i <= k$. Let $B_M$ denote 
    the poset of all submultisets of $M$, ordered by multiset inclusion.
    Use Theorem 5.8 to show that $B_M$ is rank-symmetric, rank-unimodal, and Sperner.
    (There are other ways to do this problem, but you are asked to use Theorem 5.8. 
    Thus you need to find a subgroup $G$ of $S_n$ for suitable $n$ for which $B_M ≅ B_n/G$.)
]

#solution[
    Let
    $ n = sum_(i=1)^k a_i. $
    Consider the Boolean lattice
    $ B_n = P({1,2,dots,n}), $
    and partition its ground set into pairwise disjoint blocks
    $ X = X_1 union X_2 union dots union X_k, $
    where
    $ |X_i| = a_i $
    for every $i$.
    Now define the subgroup
    $ G = S_(a_1) times S_(a_2) times dots times S_(a_k) <= S_n, $
    where each symmetric group $S_(a_i)$ permutes the elements within the block $X_i$.
    Then we have that $B_M ≅ B_n/G$.
]


#exercise[
    (a) Let $G_p$ be the set of all simple graphs on the vertex set $[p]$. Thus,
    $ |G_p| = 2^(binom(p,2)). $
    Given a graph $G in G_p$, let $G_i$ be the graph obtained by switching at vertex $i$, 
    that is, deleting every edge incident to vertex $i$ and adding every edge from vertex $i$ that is not an edge of $G$.
    Define a linear transformation
    $ phi: RR^(G_p) -> RR^(G_p) $
    by
    $ phi(G) = G_1 + G_2 + dots + G_p. $
    Show that $phi$ is invertible if and only if
    $ p !equiv 0 (mod 4). $

    (b) A graph $G$ is called *switching-reconstructible* if it can be uniquely reconstructed from 
    the multiset of its unlabelled vertex switches $G_i$.
    That is, we are given each $G_i$ as an unlabelled graph.
    Show that $G$ is switching-reconstructible if
    $ p !equiv 0 (mod 4). $

    (c) Show that the number of edges of G can be determined from the multiset of
    unlabelled $G_i$'s if $p != 4$. Find two graphs with four vertices and a different
    number of edges, but with the same unlabelled $G_i$’s.

    (d) Define $G$ to be weakly switching-reconstructible if it can be uniquely
    reconstructed from the multiset of labelled vertex switches $G_i$.That is, we
    are given each $G_i$ as a labelled graph, but we aren’t told the vertex $i$ that
    was switched. Show that $G$ is weakly switching-reconstructible if $p != 4$,
    but that $G$ need not be weakly switching-reconstructible if $p = 4$.
]

#solution[
  == (a)
  Let
  $ E = binom([p],2), $
  so that
  $ |E| = binom(p,2) = n. $
  Every simple graph on $[p]$ can be represented by a binary vector
  $ x = (x_e)_(e in E) in F_2^n, $
  where
  $ x_e = cases(
    1, & "if " e " is an edge,",
    0, & "otherwise."
  ) $
  Thus, the set of all graphs $G_p$ can be identified with $F_2^n$.
  In particular,
  $ RR^(G_p) ≅ RR^(F_2^n). $

  For each vertex $i in [p]$, define a vector $v_i in F_2^n$ by
  $ (v_i)_e = cases(
    1, & "if " i in e,
    0, & "if " i ∉ e.
  ) $
  In other words, $v_i$ has a $1$ precisely in the coordinates corresponding to edges incident to vertex $i$.
  Switching at vertex $i$ toggles all edges incident to $i$.
  Therefore, if a graph corresponds to $x$, its switched graph corresponds to
  $ x + v_i, $
  where addition is taken modulo $2$.
  Let $T_i$ denote the switching operator. Then
  $ T_i(x) = x + v_i. $
  The given linear transformation can therefore be written as
  $ phi = T_1 + T_2 + dots + T_p. $

  For every subset $S ⊆ E$, define a function
  $ f_S: F_2^n -> RR $
  by
  $ f_S(x) = (-1)^(sum_(e in S) x_e). $
  These functions are called characters of the additive group $F_2^n$.
  They form a basis of the vector space of all real-valued functions on $F_2^n$.
  Now we calculate the action of $T_i$ on $f_S$:
  $ T_i(f_S)(x) = f_S(x + v_i). $
  Using the definition of $f_S$, we obtain
  $ f_S(x + v_i)
  = (-1)^(sum_(e in S) (x_e + (v_i)_e)). $
  Separating the terms gives
  $ = (-1)^(sum_(e in S) x_e)
      (-1)^(sum_(e in S) (v_i)_e). $
  Since $(v_i)_e=1$ precisely when $e$ is incident to $i$,
  $ sum_(e in S) (v_i)_e = d_S(i), $
  where $d_S(i)$ denotes the degree of vertex $i$ in the graph with edge set $S$.
  Therefore,
  $ T_i(f_S)(x)
  = (-1)^(d_S(i)) f_S(x). $
  Hence,
  $ T_i(f_S) = (-1)^(d_S(i)) f_S. $

  Since
  $ phi = sum_(i=1)^p T_i, $
  we have
  $ phi(f_S)
  = sum_(i=1)^p T_i(f_S). $
  Using the previous result,
  $ phi(f_S)
  = (sum_(i=1)^p (-1)^(d_S(i))) f_S. $
  Thus, every $f_S$ is an eigenvector of $phi$, with eigenvalue
  $ lambda_S = sum_(i=1)^p (-1)^(d_S(i)). $
  Let $o(S)$ denote the number of vertices having odd degree in the graph $S$.
  There are $p-o(S)$ vertices of even degree and $o(S)$ vertices of odd degree.
  Consequently,
  $ lambda_S = (p-o(S)) - o(S). $
  Therefore,
  #boxed[$lambda_S = p - 2o(S)$]

  Since the character functions form a basis of $RR^(G_p)$, the transformation $phi$ is diagonalizable.
  A linear transformation is invertible if and only if none of its eigenvalues is zero.
  Therefore,
  $ phi " is invertible"
  <==>
  lambda_S != 0 " for every graph " S. $
  Equivalently,
  $ p - 2o(S) != 0 $
  for every graph $S$.
  We now use the Handshaking Lemma.
  *Handshaking Lemma:* In every finite graph, the number of vertices of odd degree is even.
  Thus,
  $ o(S) equiv 0 (mod 2). $
  We consider two cases.

  === Case 1. $p !equiv 0 (mod 4)$
  Suppose that some eigenvalue is zero.
  Then
  $ lambda_S = p - 2o(S) = 0. $
  Hence,
  $ o(S) = p/2. $
  But by the Handshaking Lemma, $o(S)$ is even.
  Therefore, $p/2$ must be even, which implies
  $ p equiv 0 (mod 4). $
  This contradicts our assumption.
  Thus, no eigenvalue is zero, and hence
  #boxed[$phi " is invertible"$]

  === Case 2. $p equiv 0 (mod 4)$
  Write
  $ p = 4m $
  for some positive integer $m$.
  Consider a graph $S$ consisting of a matching of size $m$, together with $p/2$ isolated vertices.
  In this graph:
  - Exactly $p/2$ vertices have degree $1$.
  - The remaining $p/2$ vertices have degree $0$.
  Therefore,
  $ o(S) = p/2. $
  The corresponding eigenvalue is
  $ lambda_S = p - 2(p/2) = 0. $
  Thus, $phi$ has a zero eigenvalue and is not invertible.
  Hence,
  #boxed[$phi " is not invertible"$]

  == (b)
  We use the result of the previous exercise, which states that the linear transformation
  $ phi: RR^(G_p) -> RR^(G_p) $
  defined by
  $ phi(G) = G_1 + G_2 + dots + G_p $
  is invertible if and only if
  $ p !equiv 0 (mod 4). $
  We will show that the invertibility of $phi$ implies that $G$ is uniquely determined by the multiset of its unlabelled vertex switches.

  Let
  $ V = RR^(G_p) $
  be the real vector space with basis consisting of all labelled graphs on the vertex set $[p]$.
  Let $W$ be the subspace generated by all elements of the form
  $ G - pi(G), $
  where $G in G_p$ and $pi in S_p$ is a permutation of the vertices.
  The quotient space
  $ V/W $
  has a basis consisting of the isomorphism classes of graphs.
  We denote the isomorphism class of a graph $G$ by $[G]$.
  Thus, in $V/W$, two labelled graphs represent the same element precisely when they are isomorphic.

  We first observe that switching commutes with relabelling.
  For every permutation $pi in S_p$, we have
  $ pi(G_i) = (pi(G))_(pi(i)). $
  Consequently,
  $ phi(pi(G))
  = sum_(i=1)^p (pi(G))_i $
  $ = sum_(i=1)^p pi(G_(pi^(-1)(i))) $
  $ = pi(sum_(i=1)^p G_i) $
  $ = pi(phi(G)). $
  Therefore,
  #boxed[$phi(pi(G)) = pi(phi(G))$]
  It follows that
  $ phi(G - pi(G))
  = phi(G) - phi(pi(G)) $
  $ = phi(G) - pi(phi(G)). $
  Hence, $phi(W) ⊆ W$.
  Therefore, $phi$ induces a linear transformation
  $ bar(phi): V/W -> V/W $
  defined by
  $ bar(phi)([G]) = [G_1] + [G_2] + dots + [G_p]. $

  Since $p !equiv 0 (mod 4)$, the result of the previous exercise tells us that $phi$ is invertible.
  Moreover, since $phi$ commutes with the action of $S_p$, its inverse also commutes with the action of $S_p$.
  In particular,
  $ phi^(-1)(pi(G)) = pi(phi^(-1)(G)). $
  Thus, $phi^(-1)(W) ⊆ W$.
  Consequently, $phi^(-1)$ also induces a linear transformation on $V/W$.
  This induced transformation is precisely the inverse of $bar(phi)$.
  Hence,
  #boxed[$bar(phi) " is invertible"$]

  Suppose that two graphs $G,H in G_p$ have the same multiset of unlabelled vertex switches.
  Then
  $ { [G_1], [G_2], dots, [G_p] }
  = { [H_1], [H_2], dots, [H_p] }. $
  Taking the corresponding sums in $V/W$, we obtain
  $ [G_1] + [G_2] + dots + [G_p] $
  $ = [H_1] + [H_2] + dots + [H_p]. $
  By the definition of $bar(phi)$, this gives
  $ bar(phi)([G]) = bar(phi)([H]). $
  Since $bar(phi)$ is invertible, it is injective.
  Therefore,
  $ [G] = [H]. $
  This means that $G$ and $H$ are isomorphic.
  Thus, the original graph is uniquely determined up to isomorphism by the multiset of its unlabelled vertex switches.

  == (c)
  Let $G$ be a graph on $p$ vertices, and let $m$ denote its number
  of edges. Write $d_i$ for the degree of vertex $i$.
  Since vertex $i$ is incident with $d_i$ edges and $p-1-d_i$
  non-edges, switching at $i$ changes the number of edges by
  $-d_i+(p-1-d_i)$.
  Therefore,
  $ |E(G_i)| = m-d_i+(p-1-d_i) $
  or equivalently,
  $ |E(G_i)| = m+(p-1)-2d_i. $
  Now sum this equality over all vertices $i$:
  $ sum_(i=1)^p |E(G_i)|
    = sum_(i=1)^p (m+(p-1)-2d_i). $
  Simplifying, we get
  $ sum_(i=1)^p |E(G_i)|
    = p m+p(p-1)-2 sum_(i=1)^p d_i. $
  By the handshaking lemma,
  $ sum_(i=1)^p d_i=2m. $
  Substituting this into the previous equation gives
  $ sum_(i=1)^p |E(G_i)|
    = p m+p(p-1)-4m. $
  Hence,
  $ sum_(i=1)^p |E(G_i)|
    = (p-4)m+p(p-1). $
  If $p != 4$, we can solve for $m$:
  $ m = (sum_(i=1)^p |E(G_i)|-p(p-1))/(p-4). $
  The multiset of unlabelled graphs $G_i$ determines the number
  of edges of each graph in the multiset. Consequently, it determines
  their total number of edges.
  Thus the number of edges of $G$ is uniquely determined whenever
  $p != 4$.

  Consider the following two graphs on four vertices:
  #align(center)[
    #grid(
      columns: (1fr, 1fr),
      gutter: 2em,
      [
        *Graph $G$: the empty graph*
        #block(width: 4cm, height: 2cm, inset: 8pt, stroke: 0.5pt)[
          Four isolated vertices
        ]

        $|E(G)|=0$
      ],
      [
        *Graph $H$: the cycle $C_4$*
        #block(width: 4cm, height: 2cm, inset: 8pt, stroke: 0.5pt)[
          Four vertices forming $C_4$
        ]

        $|E(H)|=4$
      ],
    )
  ]

  We show that switching either graph at any vertex produces
  the star $K_(1,3)$.

  *For the empty graph $G$:*
  There are no edges to delete. Switching at any vertex adds all
  three edges incident with that vertex. Hence every switched
  graph is a star:
  $ G_i ≅ K_(1,3), quad i=1,2,3,4. $
  Thus the switching deck of $G$ consists of four copies of
  $K_(1,3)$.

  *For the cycle $H=C_4$:*
  Each vertex has degree $2$. Switching at a vertex deletes its
  two incident edges and adds the one missing edge joining it
  to the opposite vertex.
  The resulting graph has three edges: the new edge and the
  two edges of the original cycle not incident with the switched
  vertex. These three edges form a star $K_(1,3)$.
  Therefore,
  $ H_i ≅ K_(1,3), quad i=1,2,3,4. $
  Thus the switching deck of $H$ also consists of four copies
  of $K_(1,3)$.
  We have consequently obtained
  $ {G_1,G_2,G_3,G_4}
    = {H_1,H_2,H_3,H_4} $
  as multisets of unlabelled graphs, even though
  $ |E(G)|=0 quad and quad |E(H)|=4. $

  == (d)
  Let
  $ m = |E(G)| $
  and let $d_i$ denote the degree of vertex $i$.
  When we switch at vertex $i$, all edges incident with $i$ are deleted and all non-edges incident with $i$ become edges.
  Therefore,
  $
  |E(G_i)| = m - d_i + (p-1-d_i)
  $
  and hence
  $
  |E(G_i)| = m+p-1-2d_i.
  $
  Summing over all vertices, we get
  $
  sum_(i=1)^p |E(G_i)|
  = p m+p(p-1)-2 sum_(i=1)^p d_i.
  $
  By the handshaking lemma,
  $
  sum_(i=1)^p d_i=2m.
  $
  Consequently,
  $
  sum_(i=1)^p |E(G_i)|
  = p m+p(p-1)-4m.
  $
  Thus,
  $
  (p-4)m =
  sum_(i=1)^p |E(G_i)|-p(p-1).
  $
  Therefore, for $p != 4$,
  $
  boxed(
  m =
  frac(sum_(i=1)^p |E(G_i)|-p(p-1), p-4)
  ).
  $
  Since the number of edges of every unlabelled $G_i$ can be counted, the number of edges of $G$ is determined by the unlabelled switching deck.

  Suppose that two graphs $G$ and $H$ have the same multiset of unlabelled vertex switches.
  When $p != 4$, we can determine the number of edges of the original graph. Hence,
  $
  |E(G)|=|E(H)|.
  $
  Also, if the labelled switching decks of $G$ and $H$ are the same, then $G=H$.
  Thus, after consistently recovering the original vertex labels from the unlabelled switching deck, Result 1 gives the unique reconstruction of $G$.
  In particular, for $p !equiv 0 (mod 4)$, we have $p != 4$, so the two results apply.
  Therefore,
  $
  boxed(
  G " is switching-reconstructible if " p !equiv 0 (mod 4).
  )
  $

  Consider the following two graphs on four vertices:
  - $G$: the empty graph $4K_1$.
  - $H$: the cycle graph $C_4$.
  For the empty graph, switching at any vertex produces the star graph $K_(1,3)$.
  For the cycle $C_4$, switching at any vertex also produces $K_(1,3)$.
  Hence, both graphs have the same unlabelled switching deck:
  $
  {G_1,G_2,G_3,G_4}
  =
  {K_(1,3),K_(1,3),K_(1,3),K_(1,3)}.
  $
  However, their numbers of edges are different:
  $
  |E(G)|=0
  $
  and
  $
  |E(H)|=4.
  $
  Thus, two non-isomorphic graphs with different numbers of edges can have the same unlabelled switching deck when $p=4$.
  Therefore, the number of edges cannot be determined from the unlabelled switching deck for $p=4$.
]


#exercise[
  Suppose $X$ is a finite $n$-element set and $G$ a group of permutations of $X$. Thus $G$ acts on the subsets of $X$.
  We say that $G$ acts transitively on the $j$-element subsets if for every two $j$-element subsets $S$ and $T$, there 
  is a $pi in G$ for which $pi dot S=T$.
  Show that if $G$ acts transitively on $j$-element subsets for some $j <= n/2$, then $G$ acts transitively on 
  $i$-element subsets for all $0 <= i <= j$.
]

#solution[
  Let $B_n$ be the Boolean algebra of all subsets of $X$, ordered by inclusion.
  Since $G$ acts on $X$, it also acts on the subsets of $X$. Consider the quotient poset
  $
  P = B_n \/ G.
  $
  The elements of $P$ are the orbits of subsets under the action of $G$.
  Since permutations preserve cardinality, the rank-$i$ elements of $P$ correspond precisely to the orbits of $G$ on 
  the $i$-element subsets of $X$.
  Let
  $
  a_i = |P_i|
  $
  be the number of orbits of $G$ on the $i$-element subsets of $X$.
  $P=B_n \/ G$ is rank-unimodal. Therefore,
  $
  a_0 <= a_1 <= dots <= a_(floor(n/2)).
  $
  Now, by the given hypothesis, $G$ acts transitively on the $j$-element subsets of $X$.
  Hence there is exactly one orbit at rank $j$, so
  $
  a_j=1.
  $
  Also, there is only one subset of size zero, namely the empty set. Thus,
  $
  a_0=1.
  $
  Since $j <= n/2$, we have
  $
  1 = a_0 <= a_1 <= dots <= a_j = 1.
  $
  Therefore,
  $
  a_i=1 quad "for every" quad 0 <= i <= j.
  $
  This means that there is exactly one orbit of $G$ on the $i$-element subsets of $X$ for every $i$ between $0$ and $j$.
  Consequently, $G$ acts transitively on the $i$-element subsets for all $0 <= i <= j$.
]


#exercise[
  A real polynomial
  $
  F(x) = sum_(i=0)^n a_i x^i
  $
  is called *log-concave* if the sequence of its coefficients
  $
  a_0, a_1, dots, a_n
  $
  is log-concave.
  Let $F(x)$ and $G(x)$ be log-concave polynomials whose coefficients are positive.
  Show that the same is true for their product $F(x)G(x)$.
]

#solution[
  See #link("https://www.sciencedirect.com/science/article/pii/0095895674900719")[this reference].
]


#exercise[
  Let $F(x)$ be a real polynomial with positive leading coefficient whose zeros all have the polar form
  $
  r e^(i theta), quad
  frac(2 pi, 3) <= theta <= frac(4 pi, 3).
  $
  Show that $F(x)$ has positive, log-concave coefficients.
]

#solution[
  Real roots of $F$ will be negative. So, $x-r$ is log-concave where $r$ is a real root of $F$.
  Now since $F$ is real, complex roots appear in pairs. Suppose $r e^(i theta)$ is a root of $F$, 
  then $x^2-2r "cos"theta+r^2$ divides $F$. Under given conditions on $theta$, this quadratic polynomial
  is also log-concave. From the above discussion, $F$ is a product of log-concave polynomials, hence it is also log-concave.
]