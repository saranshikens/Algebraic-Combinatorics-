#import "../templates/blocks.typ": exercise, solution

#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    (a) Let $P$ be a finite poset and let $f: P arrow P$ be an order-preserving bijection. 
    That is, $f$ is a bijection (one-to-one and onto), and if $x <= y$ in $P$, then $f(x) <= f(y)$.
    Show that $f$ is an automorphism of $P$, i.e., $f^(-1)$ is order-preserving. 
    (Try to use simple algebraic reasoning, though it is not necessary to do so.)

    (b) Show that the result of (a) need not be true if $P$ is infinite.
]

#solution[
    == (a)
    Since $P$ is finite and $f: P arrow P$ is a bijection, $f$ belongs to the finite symmetric group on $P$.
    Therefore, there exists a positive integer $k$ such that
    $ f^k = id_P. $
    It follows that
    $ f^(-1) = f^(k-1). $
    Now, since $f$ is order-preserving, every positive power of $f$ is also order-preserving. 
    Indeed, this follows by induction: if $f^n$ is order-preserving and $x <= y$, then
    $ f^(n+1)(x) = f(f^n(x)) <= f(f^n(y)) = f^(n+1)(y). $
    Thus, $f^(k-1)$ is order-preserving (with the case $k=1$ following from the fact that the identity map is order-preserving).
    Hence, $f^(-1)$ is order-preserving, and consequently $f$ is an automorphism of $P$.

    == (b)
    Let $P = ZZ$ (the set of all integers), and define a partial order $lt.eq_P$ on $P$ as follows:
    - $x lt.eq_P x$ for all $x in ZZ$ (reflexivity).
    - For any two non-negative integers $x, y >= 0$, set $x lt.eq_P y$ if and only if $x lt.eq y$ in the usual order on integers.
    - All negative integers are incomparable to every other element (both to other negative integers and to all non-negative integers).

    Intuitively, $P$ is an infinite chain $0 <_P 1 <_P 2 <_P 3 <_P dots$ alongside an infinite collection of isolated elements $dots, -3, -2, -1$.

    Now define $f: P -> P$ by
    $ f(n) = n + 1 quad "for all" n in ZZ. $

    + *$f$ is a bijection:* It is both one-to-one and onto, with explicit inverse $f^(-1)(n) = n - 1$ for all $n in ZZ$.
    + *$f$ is order-preserving:* Suppose $x lt.eq_P y$ in $P$.
    - If $x = y$, then $f(x) = f(y)$, so $f(x) lt.eq_P f(y)$ by reflexivity.
    - If $x != y$, then by definition of $lt.eq_P$, we must have $0 lt.eq x < y$. 
    Adding $1$ gives $1 lt.eq x + 1 < y + 1$, so $f(x) lt.eq_P f(y)$ since both images are non-negative.
    + *$f^(-1)$ is not order-preserving:* In $P$, we have $0 lt.eq_P 1$, yet
    $ f^(-1)(0) = -1 quad "and" quad f^(-1)(1) = 0. $
    Because $-1$ is negative, it is incomparable to $0$, so $-1$ is not $lt.eq_P$-related to $0$, i.e., $f^(-1)(0)$ is not $lt.eq_P$-related to $f^(-1)(1)$.
    Hence $f$ is an order-preserving bijection that is not an automorphism of $P$.
]


#exercise[
    Let $F(q)$ and $G(q)$ be symmetric unimodal polynomials with nonnegative
    real coefficients. Show that $F(q)G(q)$ is also symmetric (easy) and unimodal
    (harder).
]

#solution[
    Credit: #link("https://math.mit.edu/~rstan/pubs/pubfiles/72.pdf")[Click Here]

    Let
    $
    A(q) = sum_(i=0)^r a_i q^i,
    quad
    B(q) = sum_(j=0)^s b_j q^j.
    $
    Set $r = floor(m/2)$ and $s = floor(n/2)$. Then
    $
    A(q) = sum_(i=0)^r (a_i-a_(i-1))
    (q^i + q^(i+1) + dots + q^(m-i)),
    $
    and
    $
    B(q) = sum_(j=0)^s (b_j-b_(j-1))
    (q^j + q^(j+1) + dots + q^(n-j)).
    $
    Whence,
    $
    A(q) B(q)
    $
    $
    = sum_(i=0)^r sum_(j=0)^s
    (a_i-a_(i-1))(b_j-b_(j-1))
    (q^i + dots + q^(m-i))
    (q^j + dots + q^(n-j)).
    $
    $
    = sum_(i=0)^r sum_(j=0)^s
    (a_i-a_(i-1))(b_j-b_(j-1))
    (q^i + dots + q^(m-i))
    (q^j + dots + q^(n-j)).
    quad quad (5)
    $
    Now the polynomial
    $
    (q^i + dots + q^(m-i))
    (q^j + dots + q^(n-j))
    $
    is immediately seen to be symmetric and unimodal, with center of symmetry at $(m+n)/2$.
    Since
    $
    (a_i-a_(i-1))(b_j-b_(j-1)) >= 0
    $
    for $0 <= i <= r$ and $0 <= j <= s$, it follows from (5) that $A(q)B(q)$ is unimodal (and symmetric, with center of symmetry $(m+n)/2$).
]


#exercise[
    Let $q$ be a prime power, and let $F_q$ denote the finite field with $q$ elements.
    Let $V = V_n(q) = F_q^n$, the $n$-dimensional vector space over $F_q$ of $n$-tuples 
    of elements of $F_q$. Let $B_n(q)$ denote the poset of all subspaces of $V$, ordered by inclusion.
    It's easy to see that $B_n(q)$ is graded of rank $n$, the rank of a subspace of $V$ being its dimension.

    + Show that the number of elements of $B_n(q)$ of rank $k$ is given by the $q$-binomial coefficient
    $
    binom(n,k)_q =
    frac(
        (q^n-1)(q^(n-1)-1) dots (q^(n-k+1)-1),
        (q^k-1)(q^(k-1)-1) dots (q-1)
    ).
    $

    + Show that $B_n(q)$ is rank-symmetric.

    + Show that every element $x in B_n(q)$ covers $[k] = 1+q+q^2+dots+q^(k-1)$ elements and is covered by $[n-k] = 1+q+dots+q^(n-k-1)$ elements.

    + Define operators
    $ U_i: RR B_n(q)_i arrow RR B_n(q)_(i+1) $
    and
    $ D_i: RR B_n(q)_i arrow RR B_n(q)_(i-1) $
    by
    $
    U_i(x) = sum_(y in B_n(q)_(i+1), y>x) y,
    $
    $
    D_i(x) = sum_(z in B_n(q)_(i-1), z<x) z.
    $
    Show that
    $
    D_(i+1) U_i - U_(i-1) D_i
    =
    ( [n-i] - [i] ) I_i.
    $

    + Deduce that $B_n(q)$ is rank-unimodal and Sperner.
]

#solution[
    == (a)
    We need to compute the number of $k$-dimensional subspaces of $FF_q^n$.
    Equivalently, we need to count the number of linearly independent subsets with cardinality $k$.
    First element can be chosen in $q^n-1$ ways, second in $q^n-q$ ways, and so on.
    So we have $(q^n-1)(q^n-q)dots(q^n-q^(n-k+1))$ ways. But each subspace of dimension $k$ has 
    $(q^k-1)(q^k-q)dots(q^n-q^(k-1))$ bases. So we get the number of such subspaces as
    $((q^n-1)(q^n-q)dots(q^n-q^(n-k+1)))/((q^k-1)(q^k-q)dots(q^n-q^(k-1)))$, 
    which simplifies to the given expression.

    == (b)
    We need to show that $B_n(q)$ is rank-symmetric.

    Recall from part (b) that the number of elements of rank $k$ in $B_n(q)$ is

    $
    binom(n,k)_q =
    frac(
    (q^n-1)(q^(n-1)-1) dots (q^(n-k+1)-1),
    (q^k-1)(q^(k-1)-1) dots (q-1)
    ).
    $
    Define
    $
    P_n = product_(i=1)^n (q^i-1).
    $
    Then, by the formula in part (b), we can write
    $
    binom(n,k)_q = frac(P_n, P_k P_(n-k)).
    $
    Similarly,
    $
    binom(n,n-k)_q
    = frac(P_n, P_(n-k) P_k).
    $
    Therefore,
    $
    binom(n,n-k)_q
    = frac(P_n, P_k P_(n-k))
    = binom(n,k)_q.
    $
    Thus, the number of elements of rank $k$ equals the number of elements of rank $n-k$, for every $0 <= k <= n$.
    Hence, $B_n(q)$ is rank-symmetric.


    == (c)
    Suppose $x$ is spanned by $k$ linearly independent vectors. Also note that $x$ has $q^k$ elements. $x$ covers $y$ iff $y$ is 
    obtained after removing the span of a single vector from $x$. That vector can be chosen in $q^k-1$ ways
    (we ignore the zero vector). But observe that $"span"(v) = "span"(a v)$ where $a != 0 in FF_q$. This $a$ 
    can be chosen in $q-1$ ways, so we are overcounting $y$ $(q-1)$ times. Hence get $(q^k-1)/(q-1) = 
    1+q+dots+q^(k-1)$ such elements. Analogous argument for the other part will work. 


    == (d)
    Closely following the proof of Lemma 4.6, we get that $D_(i+1)U_i(x) = [n-i]x+sum_(dim(z) = i, dim(x inter z) = i - 1) z$, 
    and $U_(i-1)D_i(x) = [i]x+sum_(dim(z) = i, dim(x inter z) = i - 1) z$. The result follows.

    == (e)
    $[n-i]-[i]>0 "iff" i<n/2$. Proof of Theorem 4.7 can be repeated almost exactly as written, and it will prove the given assertion.
]


#exercise[
    Let $S_1, S_2, dots, S_k$ be finite sets with
    $|S_1| = |S_2| = dots = |S_k|$.
    Let $P$ be the poset of all sets $T$ contained in some
    $S_i$, ordered by inclusion. In symbols,
    $ P = 2^(S_1) union 2^(S_2) union dots union 2^(S_k), $
    where $2^S$ denotes the set of subsets of $S$.
    Is $P$ always rank-unimodal?
]

#solution[
    See #link("https://math.mit.edu/~rstan/pubs/pubfiles/34.pdf").
    The author, on page 60 gives a simplicial complex with f-vector $f=(1,505,2065,3395,3325,3493)$.
    If we take the facets of this complex as $S_1, S_2,dots$ we get a poset whose rank numbers are exactly the 
    coordinates of the f-vector. Clearly this poset is not rank-unimodal.
]


#exercise[
    Let $P$ be a rank-symmetric, rank-unimodal poset. Show that if $P$ has a symmetric
    chain decomposition, then for any $j>=1$ the largest size of a union of $j$ antichains
    is equal to the largest size of a union of $j$ levels of P.
]

#solution[
    Credit: #link("https://tygerliu.github.io/").

    Let $C_1, C_2, dots, C_N$ be a symmetric chain decomposition, and let $A_1, A_2, dots, A_m$ be all antichains of $P$. Suppose
    $P = P_1 union P_2 union dots union P_n$,
    where $P_(i+1), P_(i+2), dots, P_(i+j)$ are the $j$ levels of largest size.
    Suppose $A$ is a union of $j$ antichains having the largest possible size. We prove that
    $ |P_(i+1) union P_(i+2) union dots union P_(i+j)| = |A|. $
    First, let
    $P^prime = P_(i+1) union P_(i+2) union dots union P_(i+j).$
    Since $P^prime$ is a union of $j$ antichains, we have
    $ |P^prime| <= |A|. $
    Next, we prove that $ |P^prime| >= |A| $.
    Since $C_1, C_2, dots, C_N$ form a partition of $P$, we have
    $ |A| = sum_(k=1)^N |A inter C_k|, $
    and
    $ |P^prime| = sum_(k=1)^N |P^prime inter C_k|. $
    Thus, it suffices to prove that
    $ |A inter C_k| <= |P^prime inter C_k| $
    for every $k = 1, 2, dots, N$.
    Since $A$ is a union of $j$ antichains, by the Pigeonhole Principle, we know that
    $ |A inter C_k| <= j. $
    Also, since $P^prime$ is a union of $j$ levels of $P$, we have
    $ |P^prime inter C_k| <= j. $
    If $ |P^prime inter C_k| = j $, then
    $ |A inter C_k| <= |P^prime inter C_k|. $
    If $ |P^prime inter C_k| < j $, then we claim that $C_k subset.eq P^prime$.
    Indeed, if this is not the case, there exists
    $x in C_k \\ P^prime$. Since $C_k$ is a symmetric chain and $P^prime$ consists of the $j$ largest levels of $P$, 
    the chain $C_k$ must interinter all these $j$ levels. Hence,
    $ |P^prime inter C_k| = j, $
    which is a contradiction.
    Therefore, $C_k subset.eq P^prime$, and consequently,
    $ A inter C_k subset.eq C_k = P^prime inter C_k. $
    Thus,
    $ |A inter C_k| <= |P^prime inter C_k|. $
    Summing over all chains, we obtain
    $ |A| <= |P^prime|. $
    Combining the two inequalities, we conclude that
    $ |A| = |P^prime|. $
]


#exercise[
    (a) Let $P$ be a finite poset whose largest chain has $m$ elements. Show that $P$ is a
    union of $m$ antichains.

    (b) Let $P$ be a finite poset whose largest antichain has $m$ elements.
    Show that $P$ is a union of m chains.
]

#solution[
    ==(a)
    Since a chain contains at most one element from any
    antichain, $X$ cannot be partitioned into fewer than $r$
    antichains. It remains to show that $X$ can be partitioned
    into $r$ antichains.
    Let
    $ X_1 = X. $
    Let $A_1$ be the set of all minimal elements of $X_1$,
    and delete $A_1$ from $X_1$ to obtain $X_2$:
    $ X_2 = X_1 \\ A_1. $
    Next, let $A_2$ be the set of all minimal elements of
    $X_2$, and delete $A_2$ to obtain $X_3$. Continue in this
    way. Thus,
    $ A_i = { "minimal elements of " X_i}, quad
    X_(i+1) = X_i \\ A_i. $
    Since $X$ is finite, there is a first integer $p$ such that
    $ X_p != emptyset quad "and" quad X_(p+1) = emptyset. $
    Then
    $ A_1, A_2, dots, A_p $
    is a partition of $X$.
    Each $A_i$ is an antichain. Indeed, if $a,b in A_i$ and
    $a < b$, then $a$ is not minimal in $X_i$, a
    contradiction.
    It remains to show that $p <= r$. Take an element
    $a_p in A_p$. Since $a_p$ is not minimal in $X_(p-1)$,
    there is an element $a_(p-1) in A_(p-1)$ such that
    $ a_(p-1) < a_p. $
    Similarly, there is an element $a_(p-2) in A_(p-2)$
    such that
    $ a_(p-2) < a_(p-1). $
    Continuing in this way, we obtain
    $ a_1 < a_2 < dots < a_p; quad a_i in A_i. $
    Thus $X$ contains a chain of size $p$. Since $r$ is the
    largest possible size of a chain,
    $ p <= r. $
    On the other hand, if $X$ contains a chain of size $r$,
    then any partition of $X$ into antichains requires at least
    $r$ antichains, because two elements of a chain cannot
    belong to the same antichain. Hence
    $ p >= r. $
    Therefore $p = r$, and $X$ can be partitioned into exactly
    $r$ antichains.

    ==(b)
    Since an antichain contains at most one element from any chain, $X$ cannot be partitioned into fewer 
    than $m$ chains. It remains to show that $X$ can be partitioned into $m$ chains.
    We proceed by induction on $|X|$. The result is trivial when $|X| = 1$. Assume that $|X| > 1$.
    Let $A$ be an antichain of size $m$. We consider two cases.

    *Case 1.* $A$ is neither the set of all maximal elements nor the set of all minimal elements of $X$.
    Define
    $ A^+ = {x in X : a <= x " for some " a in A}, $
    $ A^- = {x in X : x <= a " for some " a in A}. $

    Thus, $A^+$ consists of the elements at or above $A$, while $A^-$ consists of the elements at or below $A$.
    We have
    $ A^+ != X, quad A^- != X, $
    because $A$ is not the set of all minimal or all maximal elements, respectively. Hence
    $ |A^+| < |X|, quad |A^-| < |X|. $
    Moreover,
    $ A^+ inter A^- = A. $
    Indeed, if $x in A^+ inter A^-$, then $a <= x <= b$ for some $a,b in A$. Since $A$ is an antichain, this forces $a = x = b in A$.
    Also,
    $ A^+ union A^- = X. $
    Otherwise, if $x$ belongs to neither $A^+$ nor $A^-$, then $x$ is incomparable with every element of $A$, and $A union 
    {x}$ would be an antichain of size $m+1$, a contradiction.
    The largest antichain in each of $A^+$ and $A^-$ therefore has size $m$. By the induction hypothesis, 
    each can be partitioned into $m$ chains:
    $ A^+ = E_1 union dots union E_m, $
    $ A^- = F_1 union dots union F_m. $
    The elements of $A$ are the maximal elements of $A^-$ and the minimal elements of $A^+$. Hence, after 
    relabelling the chains if necessary, we may join $E_i$ and $F_i$ at their common element of $A$. This 
    gives $m$ chains whose union is $X$.

    *Case 2.* $A$ is the set of all maximal elements or the set of all minimal elements of $X$ (or both).
    Then there are at most two antichains of size $m$: the set of all maximal elements and the set of all minimal 
    elements. Hence we can choose a minimal element $x$ and a maximal element $y$ such that $x <= y$ and 
    such that these two sets are not both of size $m$. If necessary, $x = y$.
    We claim that the largest antichain in
    $ X' = X \\ {x,y} $
    has size $m-1$. Indeed, an antichain in $X'$ together with either $x$ or $y$ cannot have more than 
    $m$ elements. Thus its size is at most $m-1$. On the other hand, deleting at most two elements from 
    an antichain of size $m$ leaves an antichain of size at least $m-1$. Hence the largest antichain in $X'$ has size exactly $m-1$.
    By the induction hypothesis, $X'$ can be partitioned into $m-1$ chains. Since $x <= y$, the set
    $ {x,y} $
    is a chain (with the obvious interpretation when $x = y$). Adding this chain gives a partition of $X$ into $m$ chains.

    Thus $X$ can be partitioned into $m$ chains, and no partition into fewer than $m$ chains is possible.
]
