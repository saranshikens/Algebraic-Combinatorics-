#import "../templates/blocks.typ": exercise, solution

#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    *(a)* Start with $n$ coins heads up. Choose a coin at random (each equally likely) 
    and turn it over. Do this a total of $ell$ times. What is the probability that all 
    coins will have heads up? (Don't solve this from scratch; rather use some previous results.)

    *(b)* Same as (a), except now compute the probability that all coins have tails up.

    *(c)* Same as (a), but now we turn over two coins at a time.
]

#solution[
We represent each configuration of coins by a vertex of $ZZ_2^n$, where heads is represented by $0$ and tails by $1$.
The initial configuration is therefore the zero vertex
$u = (0, 0, dots, 0).$
Let $C_n$ denote the $n$-cube and let $A$ be its adjacency matrix.
By Corollary 2.4 of Stanley's Chapter 2, the eigenvalues of $A$ are
$lambda_i = n - 2i, quad 0 <= i <= n,$
with multiplicity $binom(n, i)$.
We use Corollary 2.5, particularly equations (2.9) and (2.10), to count walks in the $n$-cube.

=== (a) Probability that all coins show heads

We need to count the number of walks of length $ell$ that start and end at the zero vertex.
By Corollary 2.5, equation (2.10), the number of such closed walks is
$ (A^ell)_(u u) = 1/(2^n) sum_(i=0)^n binom(n,i) (n-2i)^ell. $
At each step, one of the $n$ coins is chosen. Thus, the total number of possible sequences of $ell$ flips is $n^ell$.
Therefore, the required probability is
$ P_a = (A^ell)_(u u) / n^ell $
Hence,
$ boxed(P_a = 1/(2^n n^ell) sum_(i=0)^n binom(n,i)(n-2i)^ell) $

=== (b) Probability that all coins show tails

We now need to count the number of walks of length $ell$ from
$u = (0,0,dots,0)$
to
$v = (1,1,dots,1).$
These vertices differ in all $n$ coordinates. Hence, their Hamming distance is $n$.
Using Corollary 2.5, equation (2.9), we obtain
$ (A^ell)_(u v) = 1/(2^n) sum_(i=0)^n sum_(j=0)^n (-1)^j binom(n,j) binom(0,i-j) (n-2i)^ell. $
Observe that
$ binom(0,i-j) = cases(1, & i=j, 0, & i != j). $
Thus, the double summation reduces to
$ (A^ell)_(u v) = 1/(2^n) sum_(i=0)^n (-1)^i binom(n,i)(n-2i)^ell. $
Since there are $n^ell$ possible sequences of flips, the required probability is
$ P_b = (A^ell)_(u v) / n^ell. $
Hence,
$ boxed(P_b = 1/(2^n n^ell) sum_(i=0)^n (-1)^i binom(n,i)(n-2i)^ell) $

=== (c) Probability when two coins are flipped simultaneously

When two distinct coins are flipped simultaneously, the configuration changes in exactly two coordinates.
We construct a new graph on the same vertex set $ZZ_2^n$, where two vertices are adjacent if and only if they differ in exactly two coordinates.
Let $B$ denote the adjacency matrix of this new graph.
Recall that $A^2$ counts walks of length two in the original $n$-cube.

There are two possibilities:
- A walk of length two can return to its starting vertex. There are exactly $n$ such walks, corresponding to flipping a coin and then flipping it back.
- If two vertices differ in exactly two coordinates, there are exactly two walks of length two connecting them, corresponding to the two possible orders of flipping those coordinates.

Consequently,
$ A^2 = n I + 2B. $

Since $B$ is a polynomial in $A$, it has the same eigenvectors as $A$.
The eigenvalues of $A$ are
$ lambda_i = n-2i, $
with multiplicity $binom(n,i)$.

Therefore, the corresponding eigenvalues of $B$ are
$ mu_i = (lambda_i^2-n)/2. $

Substituting the value of $lambda_i$, we get
$ mu_i = ((n-2i)^2-n)/2. $

We need the number of closed walks of length $ell$ beginning and ending at the zero vertex.
Substituting the eigenvalues of $B$,
$ (B^ell)_(u u) = 1/(2^n) sum_(i=0)^n binom(n,i) (((n-2i)^2-n)/2)^ell. $
At each step, we choose two distinct coins out of $n$ coins.
Hence, the number of possible choices at each step is
$ binom(n,2). $

The total number of possible sequences of $ell$ moves is therefore
$ binom(n,2)^ell. $
Thus, the required probability is
$ P_c = (B^ell)_(u u) / binom(n,2)^ell. $
Therefore,
$ boxed(P_c = 1/(2^n binom(n,2)^ell) sum_(i=0)^n binom(n,i) (((n-2i)^2-n)/2)^ell) $
]


#exercise[
    *(a)* For $k <= n/2$, let $C_(n,k)$ be the subgraph of the cube $C_n$ spanned by all 
    vertices of $C_n$ with $k-1$ or $k$ $1$'s (so the edges of $C_n$ consist of all edges 
    of $C_n$ that connect two vertices of $C_(n,k)$; there are a total of $k binom(n,k)$ edges).
    Show that the characteristic polynomial of $A = A(C_(n,k))$ is given by
    $ 
    det(A-x I) = plus.minus x^(binom(n,k)-binom(n,k-1))
    product_(i=1)^k
    (x^2-i(n-2k+i+1))^(binom(n,k-i)-binom(n,k-i-1)),
    $
    where we set
    $ binom(n,-1)=0. $

    *(b)* Find the number of closed walks in $C_(n,k)$ of length $ell$ beginning and ending
    with a fixed vertex v.
]

#solution[
=== (a)
We prove the result using incidence matrices and the eigenvalues of the up and down operators on the Boolean lattice.
The main observation is that $C_(n,k)$ is a bipartite graph whose two vertex classes consist of subsets of $[n]={1,2,...,n}$ of sizes $k-1$ and $k$, respectively.

Identify each vertex of the $n$-dimensional cube with a subset of $[n]$.
The vertices of $C_(n,k)$ are therefore
$
V_(k-1) union V_k,
$
where
$
V_r = {S subset.eq [n] : |S|=r}.
$
Two vertices are adjacent precisely when one subset is contained in the other.

Define the incidence matrix $B$, whose rows are indexed by $(k-1)$-subsets and whose columns are indexed by $k$-subsets, by
$
B_(S,T) =
cases(
  1, & "if" S subset T,
  0, & "otherwise".
)
$

Since the graph is bipartite, its adjacency matrix is
$
A = mat(
  0, B;
  B^T, 0
).
$

Consequently,
$
A-x I = mat(
  -x I, B;
  B^T, -x I
).
$

Using the block determinant identity, initially for $x != 0$ and then by polynomial identity, we obtain
$
det(A-x I)
= (-1)^(binom(n,k)+binom(n,k-1))
x^(binom(n,k)-binom(n,k-1))
det(x^2 I-B B^T).
$
Thus, it suffices to determine the eigenvalues of $B B^T$.

Let $W_r$ denote the vector space of real-valued functions on the $r$-subsets of $[n]$.
Define the up operator
$
U_r: W_r -> W_(r+1)
$
by
$
(U_r f)(T)
=
sum_(S subset T, |S|=r) f(S).
$

Similarly, define the down operator
$
D_r: W_r -> W_(r-1)
$
by
$
(D_r f)(S)
=
sum_(T supset.eq S, |T|=r) f(T).
$
Notice that
$
D_(r+1)=U_r^T.
$

By the definition of the incidence matrix,
$
B=D_k, quad B^T=U_(k-1).
$

Hence,
$
B B^T=D_k U_(k-1).
$

From Lemma 4.6, 
$
D_(r+1)U_r-U_(r-1)D_r=(n-2r)I.
$ <lemma-4-6>

Define the subspace
$
H_j=ker D_j subset.eq W_j.
$
Since $D_j=U_(j-1)^T$, we have
$
dim H_j
=dim W_j-op("rank")(U_(j-1)).
$
For $j<=n/2$, the up operator $U_(j-1)$ is injective. Therefore,
$
dim H_j=binom(n,j)-binom(n,j-1).
$
Here, as in the question, we take
$
binom(n,-1)=0.
$

We now derive the eigenvalue formula.
Let $h in H_j$, so that
$
D_j h=0.
$

Repeated application of identity (1) gives
$
D_(j+s) U_(j+s-1) dots U_j h
=
s(n-2j-s+1)
U_(j+s-2) dots U_j h.
$

Equivalently, writing $U^s h$ for the successive application of the up operators, we obtain
$
D U^s h
=
s(n-2j-s+1)U^(s-1)h.
$

Now take $r=k-1$, and consider the vector
$
v=U^(k-1-j)h in W_(k-1).
$
Applying $B B^T=D_k U_(k-1)$, we obtain
$
B B^T v=D U^(k-j)h.
$

Using the preceding identity with $s=k-j$, we get
$
B B^T v
=
(k-j)(n-2j-(k-j)+1)
U^(k-1-j)h.
$

Simplifying,
$
B B^T v
=
(k-j)(n-k-j+1)v.
$

Thus, the corresponding eigenvalue is
$
lambda_j=(k-j)(n-k-j+1).
$

Putting $i=k-j$, we get
$
boxed(lambda_i=i(n-2k+i+1)).
$
Its multiplicity, using the dimension of $H_j$, is
$
boxed(
m_i=binom(n,k-i)-binom(n,k-i-1)
).
$
As $i$ runs from $1$ to $k$, these give all the eigenvalues of $B B^T$.
Indeed, their multiplicities sum to
$
sum_(i=1)^k
(
binom(n,k-i)-binom(n,k-i-1)
)
=binom(n,k-1),
$
which is exactly the dimension of $B B^T$.

From the eigenvalues and their multiplicities, we obtain
$
det(x^2 I-B B^T)
=
product_(i=1)^k
(x^2-i(n-2k+i+1))^(
binom(n,k-i)-binom(n,k-i-1)
).
$

Substituting this into the block determinant expression gives
$
det(A-x I)
=
plus.minus x^(binom(n,k)-binom(n,k-1))
product_(i=1)^k
(x^2-i(n-2k+i+1))^(
binom(n,k-i)-binom(n,k-i-1)
).
$

=== (b)
We determine the number of closed walks using the eigenvalues of the adjacency matrix obtained in the previous problem.
Since $C_(n,k)$ is a bipartite graph, a closed walk of odd length is impossible.

Let $ell=2m$, where $m>=1$.
Recall that the adjacency matrix of $C_(n,k)$ is
$
A=mat(
  0, B;
  B^T, 0
),
$
where $B$ is the incidence matrix between $(k-1)$-subsets and $k$-subsets of $[n]$.

We have
$
A^2=mat(
  B B^T, 0;
  0, B^T B
).
$
Consequently,
$
A^(2m)=mat(
  (B B^T)^m, 0;
  0, (B^T B)^m
).
$

Recall that the number of closed walks of length $2m$ beginning and ending at a vertex $v$ 
is precisely the diagonal entry
$
(A^(2m))_(v,v).
$

The graph is symmetric under permutations of the elements of $[n]$. Hence, all vertices 
within the same vertex class have the same number of closed walks of a given length.
Let
$
N_(k-1)=binom(n,k-1),
quad
N_k=binom(n,k).
$

If $v$ belongs to the $(k-1)$-subset class, the number of closed walks is
$
W_(2m)(v)
=
frac(op("tr")((B B^T)^m), binom(n,k-1)).
$

Similarly, if $v$ belongs to the $k$-subset class, the number is
$
W_(2m)(v)
=
frac(op("tr")((B^T B)^m), binom(n,k)).
$

Using the identity
$
op("tr")((B B^T)^m)=op("tr")((B^T B)^m),
$
we can express both answers in terms of the eigenvalues of $B B^T$.

From the previous problem, the eigenvalues of $B B^T$ are
$
lambda_i=i(n-2k+i+1),
quad 1<=i<=k,
$
with multiplicities
$
m_i=
binom(n,k-i)-binom(n,k-i-1).
$

Therefore,
$
op("tr")((B B^T)^m)
=
sum_(i=1)^k m_i lambda_i^m.
$

Substituting the expressions for the eigenvalues and their multiplicities gives
$
op("tr")((B B^T)^m)
=
sum_(i=1)^k
(
  binom(n,k-i)-binom(n,k-i-1)
)
(i(n-2k+i+1))^m.
$

Combining the above results, we obtain the following two cases.

=== Case 1: $v$ corresponds to a $(k-1)$-subset
The number of closed walks of length $2m$ beginning and ending at $v$ is
$
boxed(
W_(2m)(v)
=
frac(1, binom(n,k-1))
sum_(i=1)^k
(
  binom(n,k-i)-binom(n,k-i-1)
)
(i(n-2k+i+1))^m
).
$

=== Case 2: $v$ corresponds to a $k$-subset
The number of closed walks of length $2m$ beginning and ending at $v$ is
$
boxed(
W_(2m)(v)
=
frac(1, binom(n,k))
sum_(i=1)^k
(
  binom(n,k-i)-binom(n,k-i-1)
)
(i(n-2k+i+1))^m
).
$
]


#exercise[
    Let $n = 2k + 1$. Show that the
    graphs $C_(n,k+1)$ of Problem 2 above have a Hamiltonian cycle, i.e., a closed path
    that contains every vertex exactly once. A closed path in a graph G is a closed
    walk that does not repeat any vertices except at the last step.
]

#solution[
    See #link("https://arxiv.org/pdf/1404.4442")[Click here]
]


#exercise[
    Let $G$ be the graph with vertex set $ZZ_2^n$ (the same as the $n$-cube) and with 
    edge set defined as follows: $u$ and $v$ are adjacent if they differ in exactly 
    two coordinates (i.e., if $omega(u,v)=2$). What are the eigenvalues of $G$?
]

#solution[
    See part (c) of the first question.
]


#exercise[
    This problem is devoted to the graph $ZZ_n$ with vertex set $ZZ_n$ (the cyclic group
    of order $n$, with elements $0,1,dots,n-1$ under the operation of addition modulo $n$)
    and with edges consisting of all pairs $ {i,i+1} $ (with $i+1$ computed in $ZZ_n$, so $(n-1)+1=0$).
    The graph $ZZ_n$ is called an $n$-cycle. We will develop properties of its adjacency 
    matrix analogously to what was done for the $n$-cube $C_n$. It will be necessary to 
    work over the complex numbers $CC$.
    Recall that there are exactly $n$ complex numbers $z$ (called $n$th roots of unity) satisfying $z^n=1$. They are given by
    $ zeta_0=1, zeta_1=zeta, zeta_2,dots,zeta_(n-1), $
    where
    $ zeta=e^(2 pi i/n). $

    == (a)
    Draw the graphs $ZZ_3$, $ZZ_4$, and $ZZ_5$.

    == (b)
    Let $V$ be the complex vector space of all functions
    $ f: ZZ_n -> CC. $
    What is the dimension of $V$?

    == (c)
    If $k in ZZ$, then note that $zeta^k$ depends only on the value of $k$ modulo $n$.
    Hence if $u in ZZ_n$, then we can define $zeta^u$ by regarding $u$ as an ordinary integer, and the usual laws of exponents such as
    $ zeta^(u+v)=zeta^u zeta^v $
    (where $u,v in ZZ_n$) still hold.
    For $u in ZZ_n$, define $chi_u in V$ by
    $ chi_u(v)=zeta^(u v). $
    Let
    $ B={chi_u:u in ZZ_n}. $
    Show that $B$ is a basis for $V$.

    == (d)
    Given $S subset.eq ZZ_n$ and $f in V$, define $T f in V$ by
    $ (T f)(v)=sum_(w in S) f(v+w). $
    Show that the eigenvectors of $T$ are the functions $chi_u$, with corresponding eigenvalue
    $ lambda_u=sum_(w in S) zeta^(u w). $

    == (e)
    Let
    $ S={1,n-1} subset.eq ZZ_n. $
    Define $f_u in V$ by
    $ f_u(v)=delta_(u v). $
    Let
    $ F={f_u:u in ZZ_n}. $
    It is clear that $F$ is a basis for $V$ (just as for $C_n$).
    Show that the matrix of $T$ with respect to the basis $F$ is just $A(ZZ_n)$, the adjacency matrix of $ZZ_n$.

    == (f)
    Show that the eigenvalues of $A(ZZ_n)$ are the numbers
    $ 2 cos(2 pi j/n), quad 0 <= j <= n-1. $
    What are the corresponding eigenvectors?

    == (g)
    How many closed walks in $ZZ_n$ are of length $ell$ and start at $0$?
    Give the answers in the cases $n=4$ and $n=6$ without using trigonometric functions, complex exponentials, etc.

    == (h)
    Let $ZZ_n^(2)$ be the graph with vertex set $ZZ_n$ and edges ${i,j}$ for
    $ j-i=1 quad "or" quad j-i=2 $
    (modulo $n$).
    How many closed walks in $ZZ_n^(2)$ are of length $ell$ and start at $0$?
    Try to express your answer in terms of trigonometric functions, and not involving complex numbers.
]

#solution[
    == (a) Draw the graphs $ZZ_3$, $ZZ_4$, and $ZZ_5$
    The graph $ZZ_n$ has vertex set $ZZ_n$ and edges connecting consecutive vertices modulo $n$.
    The edge sets are
    $ E(ZZ_3) = {{0,1},{1,2},{2,0}}, $
    $ E(ZZ_4) = {{0,1},{1,2},{2,3},{3,0}}, $
    $ E(ZZ_5) = {{0,1},{1,2},{2,3},{3,4},{4,0}}. $
    These graphs are respectively a triangle, a square, and a pentagon.

    == (b) Dimension of V
    Let
    $ V = {f: ZZ_n -> CC}. $
    Every function in $V$ is determined by its values at the $n$ elements of $ZZ_n$:
    $ f(0), f(1), dots, f(n-1). $
    Thus, $V$ is isomorphic to $CC^n$.
    Consequently,
    $ boxed(dim_(CC) V = n). $

    == (c) Show that B is a basis for V
    We are given
    $ chi_u(v) = zeta^(u v), $
    where $zeta = e^(2 pi i/n)$.

    We need to show that
    $ B = {chi_u : u in ZZ_n} $
    is a basis for $V$.

    Since $dim V=n$, it is sufficient to prove that the $n$ functions are linearly independent.
    Suppose
    $ sum_(u=0)^(n-1) a_u chi_u(v) = 0 $
    for every $v in ZZ_n$.

    Substituting the definition of $chi_u$, we obtain
    $ sum_(u=0)^(n-1) a_u zeta^(u v) = 0. $
    Multiply both sides by $zeta^(-k v)$ and sum over all $v$:
    $ sum_(v=0)^(n-1) sum_(u=0)^(n-1) a_u zeta^((u-k) v) = 0. $
    Interchanging the summations gives
    $ sum_(u=0)^(n-1) a_u sum_(v=0)^(n-1) zeta^((u-k) v) = 0. $

    We use the roots-of-unity identity
    $ sum_(v=0)^(n-1) zeta^(m v) = cases(n, & m equiv 0 mod n, 0, & m not equiv 0 mod n). $
    Only the term $u=k$ survives. Hence,
    $ n a_k = 0. $

    Therefore, $a_k=0$ for every $k$.
    Thus, the functions are linearly independent. Since there are $n$ such functions and $dim V=n$, we conclude that
    $ boxed(B = {chi_u : u in ZZ_n} " is a basis for " V). $

    == (d) Show that the eigenvectors are chi_u
    Let $S subset.eq ZZ_n$ and define the linear operator $T:V -> V$ by
    $ (T f)(v) = sum_(w in S) f(v+w). $
    We need to show that $chi_u$ is an eigenvector of $T$ with eigenvalue
    $ lambda_u = sum_(w in S) zeta^(u w). $

    By definition,
    $ (T chi_u)(v) = sum_(w in S) chi_u(v+w). $
    Using the definition of $chi_u$,
    $ = sum_(w in S) zeta^(u (v+w)). $

    Applying the laws of exponents,
    $ = sum_(w in S) zeta^(u v) zeta^(u w). $
    Taking the term independent of $w$ outside the summation,
    $ = zeta^(u v) sum_(w in S) zeta^(u w). $
    Since $zeta^(u v)=chi_u(v)$, we obtain
    $ (T chi_u)(v) = (sum_(w in S) zeta^(u w)) chi_u(v). $

    Therefore,
    $ boxed(T chi_u = lambda_u chi_u), $
    where
    $ boxed(lambda_u = sum_(w in S) zeta^(u w)). $
    Hence, the functions $chi_u$ are eigenvectors of $T$.

    == (e) Show that the matrix of T is the adjacency matrix of ZZ_n
    Let
    $ S = {1,n-1}. $
    Then
    $ (T f)(v) = f(v+1)+f(v-1). $
    Define
    $ f_u(v) = delta_(u v), $
    where
    $ delta_(u v) = cases(1, & u=v, 0, & u != v). $

    The set
    $ F = {f_u : u in ZZ_n} $
    is the standard basis of $V$.
    Applying $T$ to a basis vector gives
    $ (T f_u)(v) = f_u(v+1)+f_u(v-1). $

    Using the definition of the Kronecker delta,
    $ (T f_u)(v) = delta_(u,v+1)+delta_(u,v-1). $
    This is equal to $1$ precisely when $u$ and $v$ are adjacent in the cycle graph, and $0$ otherwise.
    Thus, the coefficient of $f_v$ in $T f_u$ is exactly the corresponding adjacency matrix entry.

    Therefore,
    $ boxed([T]_F = A(ZZ_n)). $

    == (f) Find the eigenvalues and corresponding eigenvectors
    From part (d), the eigenvalues are
    $ lambda_u = sum_(w in S) zeta^(u w). $
    Here, $S={1,n-1}$, so
    $ lambda_u = zeta^u + zeta^(u(n-1)). $
    Since $zeta^n=1$,
    $ zeta^(u(n-1)) = zeta^(-u). $
    Therefore,
    $ lambda_u = zeta^u+zeta^(-u). $
    Using $zeta=e^(2 pi i/n)$,
    $ lambda_u = e^(2 pi i u/n)+e^(-2 pi i u/n). $
    By Euler's identity,
    $ e^(i x)+e^(-i x)=2 cos(x). $
    Hence, the eigenvalues are
    $ boxed(lambda_u = 2 cos(2 pi u/n), quad 0 <= u <= n-1). $

    The corresponding eigenvectors are the functions
    $ boxed(chi_u(v)=e^(2 pi i u v/n)). $
    In column-vector form with respect to the standard basis $F$, these eigenvectors are
    $ chi_u = mat(1, zeta^u, zeta^(2u), dots, zeta^((n-1)u)). $
    Some eigenvalues may repeat, but the corresponding eigenvectors remain linearly independent.

    == (g) Number of closed walks of length ell starting at 0
    The number of closed walks of length $ell$ starting at a vertex $v$ is
    $ (A^ell)_(v v). $
    Since the cycle graph is vertex-transitive, all diagonal entries of $A^ell$ are equal.
    Recall that the trace of a matrix is the sum of its eigenvalues, counted with multiplicity. Therefore,
    $ op("tr")(A^ell) = sum_(j=0)^(n-1) lambda_j^ell. $

    Since there are $n$ equal diagonal entries,
    $ (A^ell)_(00) = 1/n sum_(j=0)^(n-1) lambda_j^ell. $
    Substituting the eigenvalues from part (f),
    $ boxed(N_ell = 1/n sum_(j=0)^(n-1) (2 cos(2 pi j/n))^ell). $

    === Case 1: n = 4
    The adjacency matrix is
    $ A(ZZ_4) = mat(
    0, 1, 0, 1;
    1, 0, 1, 0;
    0, 1, 0, 1;
    1, 0, 1, 0
    ). $
    Its eigenvalues are
    $ 2, 0, -2, 0. $
    Thus, for positive $ell$,
    $ N_ell = 1/4 (2^ell+(-2)^ell). $
    Therefore,
    $ boxed(N_ell = cases(2^(ell-1), & ell " even", 0, & ell " odd")). $

    === Case 2: n = 6
    The eigenvalues are
    $ 2, 1, -1, -2, -1, 1. $
    Hence,
    $ N_ell = 1/6 (2^ell+1^ell+(-1)^ell+(-2)^ell+(-1)^ell+1^ell). $
    For positive $ell$, simplifying gives
    $ boxed(N_ell = cases((2^ell+2)/3, & ell " even", 0, & ell " odd")). $

    == (h) Number of closed walks in ZZ_n^(2)
    The graph $ZZ_n^(2)$ has vertex set $ZZ_n$, with edges connecting vertices at cyclic distance one or two.
    For $n >= 5$, its connection set is
    $ S = {1,2,n-2,n-1}. $
    Its adjacency operator is
    $ (T f)(v) = f(v+1)+f(v-1)+f(v+2)+f(v-2). $
    From part (d), the eigenvalues are
    $ lambda_j = zeta^j+zeta^(-j)+zeta^(2j)+zeta^(-2j). $
    Using Euler's identity,
    $ lambda_j = 2 cos(2 pi j/n)+2 cos(4 pi j/n). $
    Since the graph is vertex-transitive, the number of closed walks of length $ell$ starting at $0$ is the trace of $T^ell$ divided by $n$.
    Therefore,
    $ boxed(
    N_ell = 1/n sum_(j=0)^(n-1)
    (2 cos(2 pi j/n)+2 cos(4 pi j/n))^ell
    ). $
    This is the required expression involving trigonometric functions and not involving complex numbers.
]


#exercise[
    Let $tilde(C)_n$ be the graph obtained from the $n$-cube graph $C_n$ by adding an 
    edge between every vertex $v$ and its antipode (the vertex which differs from $v$ 
    in all $n$ coordinates).
    Find the number of closed walks in $tilde(C)_n$ of length $ell$ which begin (and hence end) at the origin $0=(0,0,dots,0)$.
]

#solution[
    Let $A$ be the adjacency matrix of the $n$-cube $C_n$, and let $P$ be the permutation matrix corresponding to the antipodal map.
    The adjacency matrix of the new graph is
    $ tilde(A) = A+P. $
    The antipodal map sends
    $ v=(v_1,v_2,dots,v_n) $
    to
    $ bar(v)=(1-v_1,1-v_2,dots,1-v_n). $
    Applying the antipodal map twice returns the original vertex. Therefore,
    $ P^2=I. $
    Also, $ A P=P A. $

    Recall that the eigenvectors of the adjacency matrix $A$ of the $n$-cube are the characters
    $ chi_u(v)=(-1)^(u dot v), $
    where $u,v in ZZ_2^n$ and the dot product is computed modulo $2$.
    If $u$ has Hamming weight $k$, then the corresponding eigenvalue of $A$ is
    $ lambda_k=n-2k. $
    Now consider the action of $P$ on $chi_u$:
    $ (P chi_u)(v)=chi_u(bar(v)). $
    Since $bar(v)=v+(1,1,dots,1)$ in $ZZ_2^n$,
    $ (P chi_u)(v)=(-1)^(u dot (v+1)). $
    Using the properties of the dot product,
    $ =(-1)^(u dot v)(-1)^(u dot 1). $
    Since $u dot 1$ is equal to the Hamming weight of $u$ modulo $2$, we obtain
    $ (P chi_u)(v)=(-1)^k chi_u(v). $
    Thus, the eigenvalue of $P$ corresponding to $chi_u$ is
    $ (-1)^k. $

    Since
    $ tilde(A)=A+P, $
    and both matrices have the same eigenvectors, their corresponding eigenvalues can be added.
    Therefore,
    $ tilde(lambda)_k=lambda_k+(-1)^k. $
    Substituting $lambda_k=n-2k$, we get
    $ tilde(lambda)_k=n-2k+(-1)^k. $
    Hence, the eigenvalues of $tilde(A)$ are
    $ boxed(tilde(lambda)_k=n-2k+(-1)^k, quad 0<=k<=n), $
    with multiplicity
    $ boxed(binom(n,k)). $

    The number of closed walks of length $ell$ beginning and ending at the origin is
    $ (tilde(A)^ell)_(00). $
    Since the graph is vertex-transitive, all diagonal entries of $tilde(A)^ell$ are equal.
    Therefore,
    $ (tilde(A)^ell)_(00) = 1/(2^n) op("tr")(tilde(A)^ell). $
    The trace is the sum of the eigenvalues raised to the power $ell$, counted with their multiplicities.
    Hence,
    $ (tilde(A)^ell)_(00) = 1/(2^n) sum_(k=0)^n binom(n,k) tilde(lambda)_k^ell. $
    Substituting the eigenvalues obtained above,
    $ boxed(
    N_ell =
    1/(2^n) sum_(k=0)^n
    binom(n,k)(n-2k+(-1)^k)^ell
    ). $
]