#import "../templates/blocks.typ": exercise, solution, theorem, lemma, definition, proof, remark

#exercise[
    Find a combinatorial proof of Corollary 1.6, i.e., show that the
    number of closed walks of length $ell$ in $K_p$ from some vertex
    to itself is given by

    $
    a_ell = 1/p ((p-1)^ell + (p-1)(-1)^ell).
    $
]

#solution[
    Let $a_ell$ denote the number of walks of length $ell$ from a
    fixed vertex to itself, and let $b_ell$ denote the number of
    walks of length $ell$ between two fixed distinct vertices
    of $K_p$.

    Since every vertex of $K_p$ is adjacent to the other $p-1$
    vertices, a closed walk of length $ell$ can be obtained by
    first choosing one of the $p-1$ possible vertices to visit
    and then taking a walk of length $ell-1$ back to the
    starting vertex. Hence,

    $
    a_ell = (p-1)b_(ell-1).
    $

    Similarly, to construct a walk of length $ell$ between two
    fixed distinct vertices, consider the vertex visited just
    before the final vertex.

    There are two possibilities:
    - The walk reaches the starting vertex at this stage. This
    contributes $a_(ell-1)$ walks.
    - The walk reaches one of the remaining $p-2$ vertices.
    This contributes $(p-2)b_(ell-1)$ walks.

    Thus,

    $
    b_ell = a_(ell-1) + (p-2)b_(ell-1).
    $

    The initial conditions are

    $
    a_0 = 1, quad b_0 = 0,
    $
    and consequently,
    $
    a_1 = 0, quad b_1 = 1.
    $

    Solving these recurrence relations using characteristic equations gives us the needed result.
]


#exercise[
    Suppose that the graph $G$ has 15 vertices and that the
    number of closed walks of length $ell$ in $G$ is

    $
    8^ell + 2 dot 3^ell + 3 dot (-1)^ell
    + (-6)^ell + 5
    $

    for all $ell >= 1$. Let $G'$ be the graph obtained from
    $G$ by adding a loop at each vertex (in addition to
    whatever loops are already there). How many closed walks
    of length $ell$ are there in $G'$?

    (Use linear algebraic techniques. You can also try to
    solve the problem purely by combinatorial reasoning.)
]

#solution[

    Let $A(G)$ and $A(G')$ denote the adjacency matrices of $G$
    and $G'$, respectively. Since a loop is added at every
    vertex, we have

    $
    A(G') = A(G) + I.
    $

    Since $ A(G') = A(G) + I$, every eigenvalue of $A(G)$ is increased
    by $1$, with its multiplicity unchanged. Thus, the
    eigenvalues of $A(G')$ are

    $
    9, 4, 4, 0, 0, 0, -5,
    2, 2, 2, 2, 2, 1, 1, 1.
    $

    Hence, the number of closed walks of length
    $ell$ in $G'$ is

    $
    bold(9^ell + 2 dot 4^ell + (-5)^ell + 5 dot 2^ell + 3).
    $
]


#exercise[
    A bipartite graph $G$ with vertex bipartition $(A,B)$
    is a graph whose vertex set is the disjoint union
    $A union B$, such that every edge of $G$ is incident
    to one vertex in $A$ and one vertex in $B$.

    Show by a walk-counting argument that the nonzero
    eigenvalues of $G$ come in pairs $plus lambda$ and
    $-lambda$.
]

#solution[
    Let $A(G)$ be the adjacency matrix of $G$, and let
    $lambda_1, ..., lambda_n$ be its eigenvalues, counted
    with multiplicity.

    Since $G$ is bipartite, every closed walk in $G$ must
    have even length. Consequently, for every positive
    integer $k$, the number of closed walks of length
    $2k+1$ is zero. Thus,

    $
    op("tr")(A(G)^(2k+1)) = 0.
    $

    Using the fact that the trace of a matrix equals the
    sum of its eigenvalues, we obtain

    $
    lambda_1^(2k+1) + ... + lambda_n^(2k+1) = 0.
    $

    Since the adjacency matrix is real and symmetric,
    all its eigenvalues are real.

    Now discard the zero eigenvalues and consider the
    remaining nonzero eigenvalues. We have

    $
    lambda_1^(2k+1) + ... + lambda_r^(2k+1) = 0
    $

    for every positive integer $k$, where
    $lambda_1, ..., lambda_r$ denote the nonzero
    eigenvalues, counted with multiplicity.

    Equivalently,

    $
    lambda_1^(2k+1) + ... + lambda_r^(2k+1)
    =
    (-lambda_1)^(2k+1) + ... + (-lambda_r)^(2k+1).
    $

    Applying Lemma 1.7 to the two collections of nonzero
    complex numbers

    $
    lambda_1, ..., lambda_r
    $

    and

    $
    -lambda_1, ..., -lambda_r,
    $

    we conclude that these two collections are equal
    as multisets, up to a permutation.

    Therefore, whenever $lambda$ is a nonzero eigenvalue
    of $G$ with multiplicity $m$, $-lambda$ is also an
    eigenvalue with the same multiplicity $m$.

    Hence, the nonzero eigenvalues of a bipartite graph
    come in pairs $plus lambda$ and $-lambda$.
]


#exercise[
    Let $r,s >= 1$. The complete bipartite graph $K_(r,s)$
    has vertices $u_1,u_2,...,u_r,v_1,v_2,...,v_s$,
    with one edge between each $u_i$ and $v_j$ (so $"rs"$
    edges in all).

    + By purely combinatorial reasoning, compute the number
    of closed walks of length $ell$ in $K_(r,s)$.
    + Deduce from (a) the eigenvalues of $K_(r,s)$.
]

#solution[
    * (a) Counting closed walks.*

    Since $K_(r,s)$ is bipartite, every closed walk must
    have even length. Therefore, if $ell$ is odd, the
    number of closed walks is zero.

    Now suppose $ell = 2k$ for some positive integer $k$.

    Consider closed walks of length $2k$ starting at a
    fixed vertex $u_1$. Such a walk has the form

    $
    u_1, v_(j_1), u_(i_1), v_(j_2),
    u_(i_2), ..., v_(j_k), u_1.
    $

    There are $s$ choices for each of the $k$ vertices
    belonging to the $V$-part, and $r$ choices for each
    of the $k-1$ intermediate vertices belonging to the
    $U$-part.

    Thus, the number of such walks starting at $u_1$ is

    $
    s^k r^(k-1).
    $

    Since there are $r$ possible starting vertices in
    the $U$-part, the total number of closed walks starting
    in the $U$-part is

    $
    r dot s^k r^(k-1) = ("rs")^k.
    $

    Similarly, the number of closed walks starting in
    the $V$-part is

    $
    s dot r^k s^(k-1) = ("rs")^k.
    $

    Hence, the total number of closed walks of length
    $2k$ is

    $
    2("rs")^k.
    $

    Combining both cases, the number of closed walks of
    length $ell$ in $K_(r,s)$ is

    cases(
    0 & "if " ell " is odd",
    2("rs")^(ell/2) & "if " ell " is even",
    )

    * (b) Determining the eigenvalues.*

    Let $lambda_1,...,lambda_(r+s)$ be the eigenvalues
    of the adjacency matrix of $K_(r,s)$, counted with
    multiplicity.

    Recall that the number of closed walks of length
    $ell$ is given by

    $
    op("tr")(A^ell) = sum_(i=1)^(r+s) lambda_i^ell.
    $

    From part (a), we know that

    $
    sum_(i=1)^(r+s) lambda_i^ell
    =
    cases(
    0 & "if " ell " is odd",
    2("rs")^(ell/2) & "if " ell " is even",
    )
    $

    Applying Lemma 1.7 to the nonzero numbers
    $lambda_i^2$ and the collection consisting of
    two copies of $"rs"$, we conclude that exactly two
    eigenvalues have square $"rs"$, and all remaining
    eigenvalues are zero.

    Thus, the two nonzero eigenvalues are either
    $plus sqrt("rs")$ and $-sqrt("rs")$ or both have the
    same sign. However, since the sum of the eigenvalues
    is $op("tr")(A)=0$, they must have opposite signs.

    Consequently, the eigenvalues of $K_(r,s)$ are

    $
    sqrt("rs"), -sqrt("rs"),
    underbrace(0 dots 0)_(r+s-2).
    $
]


#exercise[
    Let $H_n$ be the complete bipartite graph $K_(n,n)$
    with $n$ vertex-disjoint edges removed. Thus $H_n$
    has $2n$ vertices and $n(n-1)$ edges, each of degree
    $n-1$.

    Show that the eigenvalues of $H_n$ are
    $plus (n-1)$ and $-(n-1)$ (once each), and
    $plus 1$ and $-1$ ($n-1$ times each)
]

#solution[
    Let $A(H_n)$ be the adjacency matrix of $H_n$. Since $H_n$
    is bipartite, its adjacency matrix can be written in
    block form as

    $
    A(H_n) = mat(0, J-I_n; J-I_n, 0),
    $

    where $J$ is the $n times n$ all-ones matrix.

    Squaring the adjacency matrix, we obtain

    $
    A^2
    = mat((n-2)J+I, 0; 0, (n-2)J+I).
    $

    Recall that the eigenvalues of the all-ones matrix
    $J$ are $n$ with multiplicity $1$ and $0$ with
    multiplicity $n-1$.

    Consequently, the eigenvalues of $(n-2)J+I$ are

    $
    (n-2)n+1 = (n-1)^2
    $

    with multiplicity $1$, and

    $
    1
    $

    with multiplicity $n-1$.

    Since this block occurs twice, the eigenvalues of
    $A^2$ are $(n-1)^2$ with multiplicity $2$ and
    $1$ with multiplicity $2n-2$.

    Thus, the eigenvalues of $A$ must belong to

    $
    plus (n-1), -(n-1), plus 1, -1.
    $

    Finally, since $H_n$ is bipartite, its nonzero
    eigenvalues occur in pairs $lambda$ and $-lambda$
    with equal multiplicities.

    Hence, the eigenvalues of $H_n$ are

    $
    cases(
        n-1 & "multiplicity " 1,
        -(n-1) & "multiplicity " 1,
        1 & "multiplicity " n-1,
        -1 & "multiplicity " n-1
    )
    $
]


#exercise[
    Let $n >= 1$. The complete $p$-partite graph $K_(n,p)$
    has vertex set

    $
    V = V_1 union V_2 union ... union V_p,
    $

    where each $|V_i| = n$, and there is an edge between
    every element of $V_i$ and every element of $V_j$
    whenever $i != j$. If $u,v in V_i$, then there is
    no edge between them.

    Thus, $K_(1,p)$ is the complete graph $K_p$, and
    $K_(n,2)$ is the complete bipartite graph $K_(n,n)$.

    + Use Corollary 1.6 to find the number of closed walks
    of length $ell$ in $K_(n,p)$.
    + Deduce from (a) the eigenvalues of $K_(n,p)$.
]

#solution[
    * (a) Counting closed walks.*

    We interpret each $V_i$ as a block corresponding to
    a vertex of the complete graph $K_p$.

    Consider a closed walk of length $ell$ in $K_(n,p)$
    starting at a fixed vertex $u in V_1$.

    The sequence of blocks visited by this walk gives
    a closed walk of length $ell$ in $K_p$ starting
    and ending at the vertex corresponding to $V_1$.

    By Corollary 1.6, the number of such block sequences is

    $
    1/p ((p-1)^ell + (p-1)(-1)^ell).
    $

    For each of the $ell-1$ intermediate positions in
    the walk, there are $n$ choices of an actual vertex
    in the corresponding block. The final vertex is
    already fixed to be $u$.

    Hence, the number of closed walks of length $ell$
    starting at a fixed vertex is

    $
    n^(ell-1) 1/p ((p-1)^ell + (p-1)(-1)^ell).
    $

    Since there are $n p$ possible starting vertices,
    the total number of closed walks of length $ell$ is

    $
    bold(
    n^ell ((p-1)^ell + (p-1)(-1)^ell)
    ).
    $

    * (b) Determining the eigenvalues.*
    Applying Lemma 1.7, we conclude that the nonzero
    eigenvalues, counted with multiplicity, are

    $
    n(p-1) quad "and" quad -n,
    $

    with multiplicities $1$ and $p-1$, respectively.

    Since the graph has $n p$ vertices, the remaining
    $n p-p$ eigenvalues are zero.
]


#exercise[
    Let $G$ be any finite simple graph, with eigenvalues
    $lambda_1,...,lambda_p$. Let $G^(n)$ be the graph
    obtained from $G$ by replacing each vertex $v$ of $G$
    with a set $V_v$ of $n$ vertices, such that if $u v$
    is an edge of $G$, then there is an edge from every
    vertex of $V_u$ to every vertex of $V_v$ (and no
    other edges).

    For instance, $K_p^(n) = K_(n,p)$.

    Find the eigenvalues of $G^(n)$ in terms of
    $lambda_1,...,lambda_p$.
]

#solution[
    Let $A(G)$ be the adjacency matrix of $G$, and let
    $A(G')$ be the adjacency matrix of $G^(n)$.

    We first count the closed walks of length $ell$ in
    $G^(n)$.

    Consider a closed walk of length $ell$ in $G$:

    $
    v_0, v_1, ..., v_(ell-1), v_ell = v_0.
    $

    For each such walk, there are $n$ choices for the
    initial vertex in $V_(v_0)$ and $n$ choices for
    each of the $ell-1$ intermediate vertices in their
    respective blocks. The final vertex is forced to
    be the initial vertex.

    Hence,

    $
    op("tr")((A')^ell) = n^ell op("tr")(A^ell).
    $

    Therefore, the eigenvalues of $G^(n)$ are

    $
    n lambda_1,...,n lambda_p,
    underbrace(0 dots 0)_(p(n-1))
    .
    $
]


#exercise[
Let $G$ be a finite graph on $p$ vertices. Let $G'$ be the graph
obtained from $G$ by placing a new edge $e_v$ incident to each
vertex $v$, with the other vertex of $e_v$ being a new vertex
$v'$. Thus, $G'$ has $p$ new edges and $p$ new vertices. The
new vertices all have degree one.

By combinatorial or algebraic reasoning, show that if $G$ has
eigenvalues $lambda_i$, then $G'$ has eigenvalues

$ mu_i^+ = (lambda_i plus.minus sqrt(lambda_i^2 + 4)) / 2 $
]

#solution[
Let $lambda$ be an eigenvalue of $G$ corresponding to the
eigenvector $v$. Thus,

$ A(G) v = lambda v. $

Since $G'$ is obtained by adding a new pendant vertex to each
vertex of $G$, its adjacency matrix can be written in block form as

$ A(G') = mat(
  A(G), I;
  I, 0
), $

where $I$ denotes the $p times p$ identity matrix.

Consider an eigenvector of $A(G')$ of the form

$ (v, x), $

where $x$ is a nonzero vector. Let $mu$ be the corresponding
eigenvalue. Then,

$ A(G') mat(v; x) = mu mat(v; x). $

Using the block representation, we obtain

$ mat(
  A(G), I;
  I, 0
) mat(v; x)
= mu mat(v; x). $

Equating the two block components gives

$ A(G)v + x = mu v, $

$ v = mu x. $

Substituting $v = mu x$ into the first equation, we get

$ mu A(G)x + x = mu^2 x. $

Since $A(G)v = lambda v$ and $v = mu x$, we have

$ A(G)x = lambda x. $

Therefore,

$ mu lambda x + x = mu^2 x. $

As $x$ is nonzero, we obtain

$ mu^2 - lambda mu - 1 = 0. $

Solving this quadratic equation in $mu$, we get

$ mu = (lambda +- sqrt(lambda^2 + 4)) / 2. $

Hence, for every eigenvalue $lambda_i$ of $G$, the corresponding
eigenvalues of $G'$ are

$ mu_i^+ = (lambda_i minus.plus sqrt(lambda_i^2 + 4)) / 2 $.
]


#exercise[
Let $G$ be a finite graph with vertices
$v_1, dots, v_p$ and eigenvalues
$lambda_1, dots, lambda_p$.

We know that for any $i,j$, there are real numbers
$c_1(i,j), dots, c_p(i,j)$ such that, for all
$ell >= 1$,

$ (A(G)^ell)_(i j)
  = sum_(k=1)^p c_k(i,j) lambda_k^ell. $

(a) Show that $c_k(i,i) >= 0$.

(b) Show that if $i != j$, then we can have
$c_k(i,j) < 0$. (The simplest possible example will work.)
]

#solution[
    == (a)

    Since $A(G)$ is a real symmetric matrix, it is
    orthogonally diagonalizable. Therefore, there exists
    an orthogonal matrix $U$ such that

    $ U^(-1) A(G) U
    = op("diag")(lambda_1, dots, lambda_p). $

    Raising both sides to the power $ell$, we obtain

    $ U^(-1) A(G)^ell U
    = op("diag")(lambda_1^ell, dots, lambda_p^ell). $

    Hence,

    $ A(G)^ell
    = U dot op("diag")(lambda_1^ell, dots, lambda_p^ell)
        dot U^(-1). $

    Since $U$ is orthogonal, $U^(-1) = U^t$.
    Taking the $(i,j)$-th entry of both sides gives

    $ (A(G)^ell)_(i j)
    = sum_(k=1)^p u_(i k) u_(j k) lambda_k^ell. $

    Thus, using Lemma 1.7

    $ c_k(i,j) = u_(i k) u_(j k). $

    Putting $i=j$, we get

    $ c_k(i,i) = u_(i k)^2 >= 0. $


    == (b)

    Consider the graph $G = K_2$, consisting of two
    vertices joined by a single edge.

    Its adjacency matrix is

    $ A(G) = mat(0, 1; 1, 0). $

    The eigenvalues are $lambda_1 = 1$ and
    $lambda_2 = -1$.

    An orthogonal matrix of corresponding normalized
    eigenvectors is

    $ U = 1/sqrt(2) mat(1, 1; 1, -1). $

    For $i=1$ and $j=2$, we obtain

    $ c_1(1,2) = 1/2 $

    and

    $ c_2(1,2) = -1/2. $

    In particular,

    $ c_2(1,2) = -1/2 < 0. $

    Thus, the coefficient can be negative when $i != j$.
    This proves part (b).
]


#exercise[
    Let $G$ be a finite graph with eigenvalues
    $lambda_1, dots, lambda_p$. Let $G^star$ be the graph
    with the same vertex set as $G$ and with $eta(u,v)$
    edges between vertices $u$ and $v$ (including $u=v$),
    where $eta(u,v)$ is the number of walks in $G$ of
    length two from $u$ to $v$.

    Find the eigenvalues of $G^star$ in terms of those
    of $G$.
]

#solution[
    By definition, the number of walks of length two
    from vertex $u$ to vertex $v$ is given by

    $ (A(G)^2)_(u v). $

    Since $G^star$ has exactly this number of edges
    between $u$ and $v$, we have

    $ A(G^star) = A(G)^2. $

    Hence, the eigenvalues of $G^star$ are

    $ lambda_1^2, lambda_2^2, dots, lambda_p^2. $
]


#exercise[
    Let $K_n^o$ denote the complete graph with $n$ vertices,
    with one loop at each vertex. Thus,
    $A(K_n^o)=J_n$, the $n times n$ all-ones matrix.

    Let $K_n^o-K_m^o$ denote $K_n^o$ with the edges of
    $K_m^o$ removed, where $m$ vertices are chosen and all
    edges between these vertices, including loops, are removed.

    Find the number $C(ell)$ of closed walks in
    $K_21^o-K_18^o$ of length $ell >= 1$.
]

#solution[
    Let $G=K_21^o-K_18^o$.

    Ordering the vertices so that the first 18 vertices
    are those whose internal edges have been removed, we
    can write the adjacency matrix as

    $ A(G) = mat(
    0_(18 times 18), J_(18 times 3);
    J_(3 times 18), J_(3 times 3)
    ). $

    First, consider vectors of the form

    $ x = (x_1, dots, x_18, 0, 0, 0)^t, $

    where

    $ sum_(i=1)^18 x_i = 0. $

    Clearly, $A(G)x=0$. Thus, we obtain 17 linearly
    independent eigenvectors corresponding to eigenvalue
    zero.

    Similarly, consider vectors of the form

    $ y = (0, dots, 0, y_1, y_2, y_3)^t, $

    where

    $ y_1+y_2+y_3=0. $

    These give 2 more linearly independent eigenvectors
    corresponding to eigenvalue zero.

    Hence, zero is an eigenvalue with multiplicity at
    least $17+2=19$.

    Now, suppose the remaining two eigenvectors are of the form

    $ x = (a, dots, a)_18,
        (b, b, b)_3)^t. $

    Let $lambda$ be the corresponding eigenvalue. Then
    the eigenvalue equation gives

    $ 3b = lambda a, $

    $ 18a+3b = lambda b. $

    Thus, the remaining two eigenvalues are $9$ and $-6$.

    Consequently, the eigenvalues of $A(G)$ are

    $ 9, -6, 0, dots, 0. $

    Therefore,

    $ C(ell)=9^ell+(-6)^ell. $
]


#exercise[
(a) Let $G$ be a finite graph, and let $Delta$ be
the maximum degree of any vertex of $G$. Let
$lambda_1$ be the largest eigenvalue of the adjacency
matrix $A(G)$. Show that

$ lambda_1 <= Delta. $

(b) Suppose that $G$ is simple (no loops or multiple
edges) and has a total of $q$ edges. Show that

$ lambda_1 <= sqrt(2q). $
]

#solution[
    == (a)

    Let $v$ be an eigenvector corresponding to the largest
    eigenvalue $lambda_1$. Thus,

    $ A(G)v = lambda_1 v. $

    Without loss of generality, suppose that $v_1$ is
    the largest component in absolute value. Since
    $A(G)$ is a symmetric nonnegative matrix, we may
    choose $v$ to be nonnegative. Hence, $v_1 > 0$.

    From the first row of the eigenvalue equation, we get

    $ lambda_1 v_1 = sum_(j "adjacent to " 1) v_j. $

    Since $v_1$ is the largest component,

    $ lambda_1 v_1
    <= d(v_1) v_1
    <= Delta v_1. $

    Dividing by $v_1 > 0$, we obtain

    $ lambda_1 <= Delta. $

    == (b)

    Since $G$ is simple and has $q$ edges, the sum of
    the squares of all entries of its adjacency matrix, 
    using Handshaking Lemma is

    $ sum_(i,j) A_(i j)^2 = 2q. $

    By the spectral theorem, we have

    $ sum_(i=1)^p lambda_i^2
    = op("tr")(A(G)^2)
    = 2q. $

    In particular,

    $ lambda_1^2
    <= sum_(i=1)^p lambda_i^2
    = 2q. $

    Therefore,

    $ lambda_1 <= sqrt(2q). $
]


#exercise[
    Let $G$ be a finite simple graph with at least two vertices. 
    Suppose that for some $ell >= 1$, the number of walks of
    length $ell$ between any two vertices $u,v$ (including $u=v$)
    is odd. Show that there is a nonempty subset $S$ of the vertices 
    such that $S$ has an even number of elements and such that every 
    vertex $v$ of $G$ is adjacent to an even number of vertices in $S$. 
    (In a simple graph, no vertex is adjacent to itself.)
]

#solution[
    We work over $cal(F)_2$. Let $A$ be the adjacency matrix
    of $G$. By the given hypothesis,

    $ A^ell = J, $

    where $J$ is the all-ones matrix.

    Since $n >= 2$, $J$ is singular. Therefore,

    $ op("det")(A)^ell = op("det")(A^ell) = op("det")(J) = 0, $

    which implies that $op("det")(A) = 0$. Hence, there exists a
    nonzero vector $s in cal(F)_2^n$ such that

    $ A s = 0. $

    Let $S = {v_i : s_i = 1}$. Since $s != 0$, the set $S$
    is nonempty. Moreover, $A s = 0$ implies that every vertex
    of $G$ is adjacent to an even number of vertices in $S$.

    It remains to show that $|S|$ is even. In other words,
    $ J s = 0 $. Since $ A s = 0, A^ell s = 0$. Hence $|S|$ is even.
]