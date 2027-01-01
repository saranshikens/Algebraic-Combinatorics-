#import "../templates/blocks.typ": exercise, solution
#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Show that the algebraic subsets of $AA^1(k)$ are
    just the finite subsets, together with $AA^1(k)$ itself.
]

#solution[
    Let $S subset.eq k[X]$ be any collection of polynomials.

    We prove both directions.
    == 1. Every algebraic subset is finite or the entire space
    Suppose first that every polynomial in $S$ is zero.
    Then every element of $k$ is a common zero of
    all polynomials in $S$. Therefore,
    $
    V(S) = A^1(k).
    $
    Now suppose that $S$ contains a nonzero polynomial.
    Choose a nonzero polynomial $F in S$.
    Since $k$ is a field, a nonzero polynomial in one
    variable has only finitely many roots. Hence $V(F)$
    is finite.
    But
    $
    V(S) = inter_(G in S) V(G)
    subset.eq V(F).
    $
    Therefore, $V(S)$ is finite.
    Thus every algebraic subset of $A^1(k)$ is either
    finite or the entire space.

    == 2. Every finite subset and the entire space are algebraic
    Let $T subset.eq k$ be a finite subset.
    If
    $
    T = {a_1,...,a_m},
    $
    consider the polynomial
    $
    F(X) = product_(i=1)^m (X-a_i).
    $
    Its zero set is precisely
    $
    V(F) = {a_1,...,a_m} = T.
    $
    For the empty set, take $F(X)=1$, since
    $
    V(1) = emptyset.
    $
    Also,
    $
    A^1(k) = V({0}).
    $
    Therefore, every finite subset and the entire
    space are algebraic.
]


#exercise[
    If $k$ is a finite field, show that every subset
    of $A^n(k)$ is algebraic.
]

#solution[
    Let $k$ be a finite field with $q$ elements, and
    let $S subset.eq A^n(k)$.
    Suppose that
    $
    S = {a_1, a_2, ..., a_m},
    $
    where each point is of the form
    $
    a_i = (a_(i 1), a_(i 2), ..., a_(i n)).
    $
    Recall that for every $t in k$,
    $
    t^(q-1) =
    cases(
    0 & "if " t = 0,
    1 & "if " t != 0.
    )
    $
    For each point $a_i in S$, define
    $
    delta_i(X_1,...,X_n)
    =
    product_(j=1)^n
    (1-(X_j-a_(i j))^(q-1)).
    $
    For any point $x=(x_1,...,x_n) in k^n$,
    we have
    $
    delta_i(x) =
    cases(
    1 & "if " x = a_i,
    0 & "if " x != a_i.
    )
    $
    Now consider the polynomial
    $
    F(X_1,...,X_n)
    =
    product_(i=1)^m
    (1-delta_i(X_1,...,X_n)).
    $
    If $x in S$, then $x=a_i$ for some $i$.
    Hence $delta_i(x)=1$, and consequently
    $
    F(x)=0.
    $
    On the other hand, if $x ∉ S$, then
    $delta_i(x)=0$ for every $i$. Therefore,
    $
    F(x)=product_(i=1)^m 1 = 1 != 0.
    $
    Thus, the zero set of $F$ is precisely $S$:
    $
    V(F)=S.
    $
    Hence every subset of $A^n(k)$ is algebraic.
]


#exercise[
    Give an example of a countable collection of algebraic
    sets whose union is not algebraic.
]

#solution[
    Let $k = QQ$ and $n = 1$.
    For each positive integer $i$, define
    $
    V_i = {i} = V(X-i).
    $
    Since $X-i in QQ[X]$, each $V_i$ is an algebraic
    subset of $A^1(QQ)$.
    Now consider the countable union
    $
    V = union_(i=1)^infinity V_i
    = {1, 2, 3, ...}.
    $
    This set is infinite, but it is not equal to
    $A^1(QQ)$, since, for example, $1/2 ∉ V$.

    We showed previously that the only algebraic subsets
    of $A^1(QQ)$ are finite subsets and the entire
    affine line.

    Hence $V$ is not algebraic.
]


#exercise[
    Show that the following are algebraic sets:
    (a) $ {(t,t^2,t^3) in A^3(k) | t in k} $;
    (b) $ {(cos(t),sin(t)) in A^2(RR) | t in RR} $;
    (c) The set of points in $A^2(RR)$ whose polar
    coordinates $(r,theta)$ satisfy $r=sin(theta)$.
]

#solution[
== (a)
$
C = V(X^2-Y, X^3-Z)
$

== (b) 
$
C=V(X^2+Y^2-1)
$

== (c) 
$
C=V(X^2+Y^2-Y)
$

Hence all three sets are algebraic.
]


#exercise[
    Suppose $C$ is an affine plane curve, and $L$ is
    a line in $A^2(k)$, with $L ⊄ C$.
    Suppose
    $
    C=V(F), quad F in k[X,Y],
    $
    where $F$ is a polynomial of degree $n$.
    Show that $L inter C$ is a finite set of
    no more than $n$ points.
]

#solution[
    Suppose
    $
    L=V(Y-(a X+b)).
    $
    A point $(x,y)$ belongs to $L inter C$
    precisely when
    $
    y=a x+b
    $
    and
    $
    F(x,y)=0.
    $
    Substituting $y=a x+b$, we obtain
    $
    L inter C
    =
    {(x,a x+b) | F(x,a x+b)=0}.
    $
    Now consider the polynomial
    $
    G(X)=F(X,a X+b) in k[X].
    $
    Since substituting a linear polynomial into a
    polynomial of degree $n$ cannot increase its degree,
    $
    deg(G) <= n.
    $
    Furthermore, $G$ is not the zero polynomial.
    Otherwise, $F(X,a X+b)$ would vanish identically,
    which would imply $L subset C$, contrary to
    our assumption.
    A nonzero polynomial of degree at most $n$ over
    a field has at most $n$ distinct roots.
    Therefore, $L inter C$ contains at most
    $n$ points.
]


#exercise[
    Show that each of the following sets is not algebraic:
    (a) ${(x, y) in A^2(RR) | y = "sin"x}$
    (b) ${(z, w) in A^2(CC) | |z^2|+|w^2|=1} $
    (c) ${("cos"t, "sin"t, t) in A^3(RR) | t in RR}$
]

#solution[
    == (a)
    Let ${(x, y) in A^2(RR) | y = "sin"x} = V(S)$ for some $S subset RR[X, Y]$.
    Let $F in S$. Then $F(x, "sin"x) = 0 forall x in RR$. Fix some $x_0 in RR$. Then
    $F(x_0+2 pi n, sin(x_0)) = 0 forall n in ZZ$. Define $G(X) = F(x_0+2 pi X, sin(x_0))$. 
    Then $G(X)$ has infinitely many roots (all integers are roots of $G$), but since $G in R[X]$
    it has finitely many roots. Hence the given set is not algebraic.

    == (b)
    Let ${(z, w) in A^2(CC) | |z^2|+|w^2|=1} = V(S)$ for some $S subset CC[X, Y]$.
    Let $F in S$. Fix some $w_0 in CC$ such that $|w_0| != 1$. Let $G(X) = F(X, w_0)$.
    Then $G$ has infinitely many roots, namely all $X in CC$ such that $|X| = sqrt{1-|w_0|^2}$.
    Hence the given set is not algebraic.

    == (c)
    Let ${("cos"t, "sin"t, t) in A^3(RR) | t in RR} = V(S)$ for some $S subset RR[X, Y, Z]$.
    Let $F in S$. Fix some $t_0 in R$. Let $G(X) = F("cos"(t_0+2 pi X), "sin"(t_0+2 pi X), t_0)$.
    Then $G(n) = 0$ for all integers $n$. So G has infinitely many roots.
    Hence the given set is not algebraic.
]


#exercise[
    Let $F$ be a nonconstant polynomial in $k[X_1, dots, X_n]$, where $k$ is algebraically closed.
    Show that:
    + $A^n(k) \\ V(F)$ is infinite if $n >= 1$.
    + $V(F)$ is infinite if $n >= 2$.
    Conclude that the complement of any proper algebraic set is infinite.
]

#solution[
    Write $F = sum_(i=0)^m F_i X^i$, then since F is not constant, there exist $(a_1, a_2, .., a_{n-1})$ 
    such that $F_m(a_1, a_2, .., a_{n-1}) != 0$. Let $G(X) = F(a_1, a_2, ..., a_{n-1}, X)$. Then the leading 
    coefficient of $G$ is non zero, so $G$ is not constant. $G$ has atmost $m$ roots, so there are infinitely
    many $b$ for which $G(b) != 0$. So ${(a_1, a_2, ..., b) | G(b) !=0 }$ is infinite and lies in complement of $V(F)$. 
    Hence complement of $V(F)$ is infinite. 

    Write
    $
    F = sum_(i=0)^m F_i(X_1, dots, X_(n-1)) X_n^i,
    $
    where $F_m != 0$ and $m >= 1$.
    Since $k$ is algebraically closed, it is infinite. Hence, there exist
    $a_1, dots, a_(n-2) in k$ such that
    $
    F_m(a_1, dots, a_(n-2), X_(n-1))
    $
    is a nonzero polynomial in $X_(n-1)$.
    Define
    $
    P(X_(n-1), X_n) =
    F(a_1, dots, a_(n-2), X_(n-1), X_n).
    $
    Write
    $
    P(X_(n-1), X_n) =
    sum_(i=0)^m P_i(X_(n-1)) X_n^i.
    $
    In particular, $P_m != 0$. Since a nonzero polynomial in one variable has only finitely many roots, there are infinitely many $t in k$ such that
    $
    P_m(t) != 0.
    $
    For each such $t$, consider
    $
    G_t(X_n) = P(t, X_n).
    $
    Since $P_m(t) != 0$, $G_t$ is a nonconstant polynomial. As $k$ is algebraically closed, $G_t$ has a root $b_t in k$.
    Thus,
    $
    G_t(b_t) = 0,
    $
    which implies
    $
    F(a_1, dots, a_(n-2), t, b_t) = 0.
    $
    Since there are infinitely many distinct choices of $t$, the corresponding points are distinct. Therefore,
    $
    V(F) " is infinite."
    $

    Let $V(S)$ be an algebraic set in $A^n(k)$. Let $F in S$. Then $A^n(k)\\V(F) subset A^n(k)\\V(S)$. 
    $A^n(k)\\V(F)$ is infinite, so $A^n(k)\\V(S)$ is also infinite. 
]


#exercise[
    Let $V subset.eq A^n(k)$ and $W subset.eq A^m(k)$ be algebraic sets. Show that
    $
    V times W = {
        (a_1, dots, a_n, b_1, dots, b_m)
        | (a_1, dots, a_n) in V,
        (b_1, dots, b_m) in W
    }
    $
    is an algebraic set in $A^(n+m)(k)$. It is called the product of $V$ and $W$.
]

#solution[
    Since $V$ and $W$ are algebraic sets, there exist polynomials
    $
    F_1, F_2, dots, F_r in k[X_1, X_2, dots, X_n]
    $
    and
    $
    G_1, G_2, dots, G_s in
    k[X_1, X_2, dots, X_m]
    $
    such that
    $
    V = V(F_1, F_2, dots, F_r)
    $
    and
    $
    W = V(G_1, G_2, dots, G_s).
    $
    Interpret each $F_i$ as a polynomial in
    $k[X_1, dots, X_(n+m)]$ and each $G_j$ as a polynomial in the same ring, using the variables $X_(n+1), dots, X_(n+m)$ for the latter.
    Consider the collection of polynomials
    $
    H = {F_1, dots, F_r, G_1, dots, G_s}.
    $
    We claim that
    $
    V times W = V(H).
    $
    Indeed, let
    $
    (a_1, dots, a_n, b_1, dots, b_m)
    in A^(n+m)(k).
    $
    Then,
    $
    & (a_1, dots, a_n, b_1, dots, b_m) in V(H) \
    & quad ⇔ F_i(a_1, dots, a_n) = 0
    quad forall i \
    & quad and G_j(b_1, dots, b_m) = 0
    quad forall j \
    & quad ⇔ (a_1, dots, a_n) in V \
    & quad and (b_1, dots, b_m) in W \
    & quad ⇔ (a_1, dots, a_n, b_1, dots, b_m)
    in V times W.
    $
    Therefore,
    $
    V times W = V(H).
    $
    Since $H$ is a collection of polynomials in
    $k[X_1, dots, X_(n+m)]$, its zero set is algebraic.
    Hence, $V times W$ is an algebraic set in
    $A^(n+m)(k)$.
]