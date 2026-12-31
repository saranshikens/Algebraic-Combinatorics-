#import "../templates/blocks.typ": exercise, solution
#let Rad(x) = $op("Rad")(#x)$
#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Let $V$, $W$ be algebraic sets in $A^n(k)$. Show that $V=W$ if and only if $I(V) = I(W)$.
]

#solution[
    If $V=W$, then obviously $I(V)=I(W)$.
    If $I(V)=I(W)$, then $V(I(V)) = V(I(W))$. $V(I(V)) = V " and " V(I(W)) = W$, so $V=W$.
]


#exercise[
    Let $V$ be an algebraic set in $A^n(k)$, and let
    $P in A^n(k)$ be a point not in $V$.
    (a) Show that there is a polynomial
    $F in k[X_1, ..., X_n]$ such that
    $F(Q) = 0$ for all $Q in V$, but $F(P) = 1$.

    (b) Let $P_1, ..., P_r$ be distinct points in
    $A^n(k)$, none of which belongs to an algebraic
    set $V$. Show that there are polynomials
    $F_1, ..., F_r in I(V)$ such that
    $F_i(P_j) = 0 quad "if" quad i != j,$
    and
    $F_i(P_i) = 1.$

    (c) With $P_1, ..., P_r$ and $V$ as in (b),
    and $a_(i j) in k$ for $1 <= i,j <= r$,
    show that there are $G_1, ..., G_r in I(V)$
    such that
    $G_i(P_j) = a_(i j) quad "for all" quad i,j.$
]

#solution[
    == (a)
    Since $P ∉ V$ and $V$ is an algebraic set,
    we have
    $ I(V union {P}) subset.neq I(V). $
    Hence, there exists a polynomial
    $G in I(V) \\ I(V union {P}).$
    Since $G in I(V)$, we have
    $G(Q) = 0 quad "for all" quad Q in V.$
    On the other hand, since
    $G ∉ I(V union {P})$, it follows that
    $G(P) != 0.$
    Define
    $F = G / G(P).$
    Then, for every $Q in V$,
    $F(Q) = G(Q) / G(P) = 0,$
    and
    $F(P) = G(P) / G(P) = 1.$
    Thus, the required polynomial exists.

    == (b)
    For each $i in {1, ..., r}$, define
    $W_i = V union {P_1, ..., P_(i-1),
    P_(i+1), ..., P_r}.$
    Since the points $P_1, ..., P_r$ are distinct
    and none belongs to $V$, we have
    $P_i ∉ W_i.$
    Applying part (a) to $W_i$ and $P_i$,
    there exists a polynomial $F_i$ such that
    $F_i(Q) = 0 quad "for all" quad Q in W_i,$
    and
    $F_i(P_i) = 1.$
    In particular, since $V subset.eq W_i$,
    we obtain
    $F_i in I(V).$
    Furthermore, for every $j != i$, we have
    $P_j in W_i$, and consequently,
    $F_i(P_j) = 0.$
    Therefore, the polynomials
    $F_1, ..., F_r in I(V)$ satisfy
    $F_i(P_j) = cases(
    1, & "if" i = j,
    0, & "if" i != j.
    )$
    This proves (b).

    == (c)
    By part (b), there exist polynomials
    $F_1, ..., F_r in I(V)$ satisfying
    $F_j(P_k) = cases(
    1, & "if" j = k,
    0, & "if" j != k.
    )$
    For each $i in {1, ..., r}$, define
    $G_i = sum_(j=1)^r a_(i j) F_j.$
    Since $I(V)$ is an ideal and each
    $F_j in I(V)$, we have
    $G_i in I(V).$
    Now, evaluating $G_i$ at $P_k$, we obtain
    $
    G_i(P_k)
    = sum_(j=1)^r a_(i j) F_j(P_k)
    = sum_(j=1)^r a_(i j) delta_(j k)
    = a_(i k).
    $
    Thus,
    $G_i(P_k) = a_(i k) quad
    "for all" quad 1 <= i,k <= r.$
    Hence, the required polynomials
    $G_1, ..., G_r in I(V)$ exist.
]


#exercise[
    Let $I$ be an ideal in a ring $R$. If
    $a^n in I$ and $b^m in I$, show that
    $(a+b)^(n+m) in I.$
    Show that $Rad(I)$ is an ideal, in fact a
    radical ideal. Show that any prime ideal is
    radical.
]

#solution[
    == (a)
    By the binomial theorem, we have
    $
    (a+b)^(n+m)
    = sum_(i=0)^(n+m)
    binom(n+m,i) a^i b^(n+m-i).
    $
    We consider two cases.
    *Case 1:* $i >= n$.
    In this case, $a^i = a^n a^(i-n)$.
    Since $a^n in I$ and $I$ is an ideal, we get
    $
    binom(n+m,i) a^i b^(n+m-i) in I.
    $
    *Case 2:* $i < n$.
    In this case, $n+m-i > m$, so
    $b^(n+m-i) = b^m b^(n-i).$
    Since $b^m in I$ and $I$ is an ideal, we again
    obtain
    $
    binom(n+m,i) a^i b^(n+m-i) in I.
    $
    Thus, every term in the binomial expansion
    belongs to $I$. Since $I$ is closed under
    addition, it follows that
    $
    boxed((a+b)^(n+m) in I).
    $

    == (b)
    Recall that
    $
    Rad(I) = {
    x in R : x^n in I
    " for some " n >= 1
    }.
    $
    We first show that $Rad(I)$ is an ideal.
    *Nonemptiness:* Since $0 in I$, we have
    $0 in Rad(I)$.
    *Closure under subtraction:*
    Let $a,b in Rad(I)$. Then there exist positive
    integers $n,m$ such that
    $a^n in I quad "and" quad b^m in I.$
    Since $I$ is an ideal, $(-b)^m in I$.
    Applying part (a) to $a$ and $-b$, we obtain
    $(a-b)^(n+m) in I.$
    Hence,
    $a-b in Rad(I).$
    *Absorption:*
    Let $a in Rad(I)$ and $r in R$. Then there
    exists a positive integer $n$ such that
    $a^n in I.$
    Now,
    $(r a)^n = r^n a^n in I,$
    since $I$ is an ideal. Therefore,
    $r a in Rad(I).$
    Thus, $Rad(I)$ is an ideal of $R$.
    We now show that it is a radical ideal.
    By definition,
    $Rad(I) subset.eq Rad(Rad(I)).$
    Conversely, let
    $x in Rad(Rad(I)).$
    Then there exists a positive integer $n_1$
    such that
    $x^(n_1) in Rad(I).$
    By the definition of $Rad(I)$, there exists
    a positive integer $n_2$ such that
    $(x^(n_1))^(n_2) in I.$
    Consequently,
    $x^(n_1 n_2) in I.$
    This implies that
    $x in Rad(I).$
    Therefore,
    $Rad(Rad(I)) subset.eq Rad(I).$
    Combining both inclusions, we obtain
    $
    boxed(Rad(Rad(I)) = Rad(I)).
    $
    Hence, $Rad(I)$ is a radical ideal.

    == (c)
    Let $P$ be a prime ideal of $R$.
    We want to show that $P$ is radical.
    Suppose that $x^n in P$ for some positive
    integer $n$. We prove that $x in P$ by
    induction on $n$.
    *Base case:* If $n=1$, then $x in P$
    immediately.
    *Inductive step:* Suppose the statement holds
    for $n-1$. Now assume that
    $x^n in P.$
    Since
    $x^n = x · x^(n-1),$
    and $P$ is prime, we have either
    $x in P quad "or" quad x^(n-1) in P.$
    In the first case, we are done.
    In the second case, by the induction
    hypothesis, we also obtain $x in P$.
    Thus, in either case, $x in P$.
    By induction, we conclude that
    $
    x^n in P => x in P
    $
    for every positive integer $n$.
    Hence,
    $
    Rad(P) subset.eq P.
    $
    The reverse inclusion $P subset.eq Rad(P)$
    is immediate, since $x in P$ implies
    $x^1 in P$.
    Therefore,
    $
    boxed(Rad(P) = P).
    $
    Thus, every prime ideal is a radical ideal.
]


#exercise[
    Show that $I = (X^2 + 1) subset.eq
    RR[X]$ is a radical (even a prime) ideal,
    but $I$ is not the ideal of any set in
    $A^1(RR)$.
]

#solution[
    Since $X^2+1$ has no real roots, it is
    irreducible in $RR[X]$.
    Since $RR[X]$ is a principal ideal domain,
    every irreducible element generates a maximal
    ideal. Therefore,
    $I = (X^2+1)$
    is a maximal ideal, and hence a prime ideal.
    Since every prime ideal is radical, we obtain
    $boxed(Rad(I) = I).$
    We now show that $I$ is not the ideal of
    any algebraic set in $A^1(RR)$.
    Suppose, for a contradiction, that there exists
    an algebraic set $V subset.eq A^1(RR)$
    such that
    $I = I(V).$
    Since $X^2+1 in I(V)$, we have
    $a^2+1=0 quad "for every" quad a in V.$
    But $a^2+1 > 0$ for every $a in RR$.
    Therefore, $V$ must be empty.
    However, the ideal of the empty set is the
    whole polynomial ring:
    $I(V) = I(emptyset) = RR[X].$
    This contradicts the assumption that
    $I(V) = (X^2+1) != RR[X].$
    Hence, $I$ is not the ideal of any algebraic
    set in $A^1(RR)$.
]


#exercise[
    Show that for any ideal $I$ in
    $k[X_1, ..., X_n]$,
    $
    V(I) = V(Rad(I)),
    $
    and
    $
    Rad(I) subset.eq I(V(I)).
    $
]

#solution[
    We first prove that
    $V(I) = V(Rad(I)).$
    Since
    $I subset.eq Rad(I),$
    we immediately obtain
    $
    V(Rad(I)) subset.eq V(I).
    $
    For the reverse inclusion, let
    $P in V(I)$.
    Let $g in Rad(I)$. By the definition
    of the radical, there exists a positive
    integer $m$ such that
    $g^m in I.$
    Since $P in V(I)$, we have
    $g^m(P) = 0.$
    Therefore,
    $g(P)^m = 0.$
    Since $k$ is a field, it follows that
    $g(P) = 0.$
    Thus, $g(P)=0$ for every $g in Rad(I)$,
    and consequently,
    $P in V(Rad(I)).$
    Hence,
    $
    V(I) subset.eq V(Rad(I)).
    $
    Combining both inclusions, we obtain
    $
    boxed(V(I) = V(Rad(I))).
    $
    We now prove that
    $Rad(I) subset.eq I(V(I)).$
    Let $f in Rad(I)$. Then there exists
    a positive integer $m$ such that
    $f^m in I.$
    For every $P in V(I)$, we have
    $f^m(P) = 0.$
    Consequently,
    $f(P)^m = 0.$
    Since $k$ is a field, we get
    $f(P) = 0.$
    Thus, $f$ vanishes at every point of
    $V(I)$, which means that
    $f in I(V(I)).$
    Therefore,
    $
    boxed(Rad(I) subset.eq I(V(I))).
    $
]


#exercise[
    Show that
    $
    I = (X_1-a_1, ..., X_n-a_n)
    subset.eq k[X_1, ..., X_n]
    $
    is a maximal ideal, and that the natural
    homomorphism from $k$ to
    $k[X_1, ..., X_n]/I$ is an isomorphism.
]

#solution[
    Consider the evaluation homomorphism
    $
    phi: k[X_1, ..., X_n] -> k
    $
    defined by
    $
    phi(f) = f(a_1, ..., a_n).
    $
    We first show that $phi$ is surjective.
    For every $c in k$, we have
    $phi(c) = c.$
    Hence, $phi$ is surjective.
    We next show that $ker(phi) = I$.
    Since
    $phi(X_i-a_i) = a_i-a_i = 0$
    for every $i=1, ..., n$, we have
    $I subset.eq ker(phi).$
    Conversely, let $f in ker(phi)$. Then
    $f(a_1, ..., a_n) = 0.$
    We have showed previously that there
    exist polynomials $g_1, ..., g_n$ in
    $k[X_1, ..., X_n]$ such that
    $
    f(X_1, ..., X_n) - f(a_1, ..., a_n)
    = sum_(i=1)^n (X_i-a_i)g_i.
    $
    Since $f(a_1, ..., a_n)=0$, this becomes
    $
    f = sum_(i=1)^n (X_i-a_i)g_i.
    $
    Therefore, $f in I$, and hence
    $ker(phi) subset.eq I.$
    Combining both inclusions, we obtain
    $
    boxed(ker(phi) = I).
    $
    By the First Isomorphism Theorem,
    $
    k[X_1, ..., X_n]/I tilde.eq k.
    $
    Since $k$ is a field, the quotient
    $k[X_1, ..., X_n]/I$ is also a field.
    Consequently, $I$ is a maximal ideal.
    Finally, consider the natural homomorphism
    $
    iota: k -> k[X_1, ..., X_n]/I
    $
    defined by
    $
    iota(c) = c+I.
    $
    Under the above isomorphism, this map
    corresponds to the identity map on $k$.
    Hence, it is an isomorphism.
    Thus, we have proved both assertions.
]

