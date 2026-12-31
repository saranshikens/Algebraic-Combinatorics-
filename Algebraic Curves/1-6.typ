#import "../templates/blocks.typ": exercise, solution
#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Let $k=RR$.
    (a) Show that
    $
    I(V(X^2+Y^2+1)) = (1).
    $
    (b) Show that every algebraic subset of $A^2(RR)$ is
    equal to $V(F)$ for some $F in RR[X,Y]$.
]

#solution[
    We use the result that, when $k$ is infinite, the
    irreducible algebraic subsets of $A^2(k)$ are the whole
    space, points, and irreducible plane curves $V(F)$.

    == (a)
    For every $(a,b) in RR^2$, we have
    $
    a^2+b^2+1 > 0.
    $
    Thus the polynomial $X^2+Y^2+1$ has no real zeros, and
    $
    V(X^2+Y^2+1) = emptyset.
    $
    Since every polynomial vanishes vacuously on the empty set,
    $
    I(emptyset) = RR[X,Y].
    $
    Therefore,
    $
    boxed(I(V(X^2+Y^2+1)) = (1)).
    $

    == (b)
    Let $V subset.eq A^2(RR)$ be an algebraic set.
    By the finite irreducible decomposition theorem, we can
    write
    $
    V = V_1 union dots union V_r,
    $
    where each $V_i$ is irreducible.
    By the given classification, every irreducible algebraic
    subset of $A^2(RR)$ is one of the following:
    1. The whole affine plane:
    $
    A^2(RR) = V(0).
    $
    2. A single point:
    for any $(a,b) in RR^2$,
    $
    {(a,b)} = V((X-a)^2+(Y-b)^2).
    $
    This holds because a sum of two real squares is zero
    precisely when both squares are zero.
    3. An irreducible plane curve:
    $
    V_i = V(F_i),
    $
    where $F_i$ is an irreducible polynomial.
    Therefore, for each irreducible component $V_i$, there
    exists a polynomial $G_i in RR[X,Y]$ such that
    $
    V_i = V(G_i).
    $
    It follows that
    $
    V = union_(i=1)^r V(G_i).
    $
    Using the identity
    $
    V(G_1) union dots union V(G_r)
    = V(G_1 dots G_r),
    $
    we obtain
    $
    V = V(G_1 G_2 dots G_r).
    $
    The exceptional cases are also covered separately:
    - If $V=emptyset$, take $F=1$.
    - If $V=A^2(RR)$, take $F=0$.
    Hence every algebraic subset of $A^2(RR)$ is the
    zero set of a single polynomial in $RR[X,Y]$.
]


#exercise[
    (a) Find the irreducible components of
    $
    V(Y^2-X Y-X^2 Y+X^3)
    $
    in $A^2(RR)$, and also in $A^2(CC)$.

    (b) Do the same for
    $
    V(Y^2-X(X^2-1))
    $
    and
    $
    V(X^3+X-X^2Y-Y).
    $
]

#solution[
    == (a) $V(Y^2-X Y-X^2 Y+X^3)$
    $
    V(Y^2-X Y-X^2 Y+X^3)
    =V(Y-X) union V(Y-X^2).
    $

    == (b) First polynomial: $Y^2-X(X^2-1)$
    The polynomial
    $
    F=Y^2-X(X^2-1)
    $
    is irreducible over both $RR$ and $CC$.
    Hence the entire curve is irreducible.

    == (b) Second polynomial: $X^3+X-X^2Y-Y$
    $
    V(X^3+X-X^2Y-Y)=V(X-Y) " over " RR.
    $
    $
    V(X^3+X-X^2Y-Y)
    =V(X-Y) union V(X-i) union V(X+i) " over " CC.
    $
]