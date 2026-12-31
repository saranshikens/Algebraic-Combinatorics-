#import "../templates/blocks.typ": exercise, solution
#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Give an example of a collection $S$ of ideals in a Noetherian ring such that no
    maximal member of $S$ is a maximal ideal.
]

#solution[
    Consider the collection ${I}$, where $I$ is not a maximal ideal.
]


#exercise[
    Show that every proper ideal in a Noetherian
    ring is contained in a maximal ideal.
]

#solution[
    Let $R$ be a Noetherian ring and let $I$
    be a proper ideal of $R$.
    Consider the collection
    $
    C = {
    J : J " is a proper ideal of " R
    " and " I subset.eq J
    }.
    $
    Since $I$ is a proper ideal containing itself,
    we have $I in C$. Thus, $C$ is nonempty.
    Since $R$ is Noetherian, every nonempty
    collection of ideals of $R$ has a maximal
    element with respect to inclusion.
    Therefore, there exists a maximal element
    $M in C$.
    We claim that $M$ is a maximal ideal of $R$.
    Suppose that
    $M subset.eq N subset.eq R,$
    where $N$ is an ideal of $R$.
    If $N = R$, we are done.
    Otherwise, $N$ is a proper ideal of $R$.
    Since $I subset.eq M subset.eq N$, we have
    $N in C$.
    But $M$ is maximal in $C$. Hence,
    $N subset.eq M$ i.e. $N = M$.
    Therefore, $M$ is a maximal ideal of $R$.
]


#exercise[
    (a) Show that $V(Y-X^2) subset.eq A^2(CC)$ is irreducible; in fact,
    $ I(V(Y-X^2)) = (Y-X^2) $.
    (b) Decompose
    $V(Y^4-X^2, Y^4-X^2 Y^2+X Y^2-X^3) subset.eq A^2(CC)$
    into irreducible components.
]

#solution[
    == (a) 
    Consider the ring homomorphism
    $
    phi: CC[X,Y] -> CC[X],
    $
    defined by
    $
    phi(f(X,Y)) = f(X,X^2).
    $
    This homomorphism is surjective, since every polynomial in $CC[X]$
    is the image of itself. Its kernel is
    $
    ker(phi) = (Y-X^2).
    $
    Indeed, by polynomial division with respect to $Y$, every
    $f(X,Y) in CC[X,Y]$ can be written as
    $
    f(X,Y) = q(X,Y)(Y-X^2) + r(X),
    $
    where $r(X)=f(X,X^2)$. Thus $phi(f)=0$ if and only if
    $f$ is divisible by $Y-X^2$.
    By the first isomorphism theorem,
    $
    CC[X,Y]/(Y-X^2) tilde.eq CC[X].
    $
    Since $CC[X]$ is an integral domain, $(Y-X^2)$ is a prime
    ideal. Therefore its zero set $V(Y-X^2)$ is irreducible.
    Furthermore, a polynomial $f(X,Y)$ vanishes at every point
    $(t,t^2)$ of $V(Y-X^2)$ if and only if
    $f(t,t^2)=0$ for every $t in CC$. This means that
    $f(X,X^2)$ is the zero polynomial, so $f in ker(phi)$.
    Consequently,
    $
    I(V(Y-X^2)) = ker(phi) = (Y-X^2).
    $

    == (b) 
    Let
    $
    f = Y^4-X^2
    $
    and
    $
    g = Y^4-X^2 Y^2+X Y^2-X^3.
    $
    Subtracting the first polynomial from the second gives
    $
    g-f = -X^2 Y^2+X Y^2-X^3+X^2
    $
    $
    = X(1-X)(Y^2+X).
    $
    Hence the given algebraic set is
    $
    V(f,g) = V(Y^4-X^2, X(1-X)(Y^2+X)).
    $
    Using the product property of zero sets, we obtain
    $
    V(f,g) =
    V(f,X) union V(f,1-X) union V(f,Y^2+X).
    $
    We examine these three sets separately.
    *Case 1: $X=0$.*
    The equation $Y^4-X^2=0$ becomes $Y^4=0$, so $Y=0$.
    Therefore,
    $
    V(f,X) = {(0,0)}.
    $

    *Case 2: $X=1$.*
    The equation $Y^4-X^2=0$ becomes $Y^4=1$.
    Over $CC$, this gives
    $
    Y in {1,-1,i,-i}.
    $
    Thus,
    $
    V(f,1-X) =
    {(1,1),(1,-1),(1,i),(1,-i)}.
    $

    *Case 3: $Y^2+X=0$.*
    If $Y^2+X=0$, then $X=-Y^2$, and hence
    $
    Y^4-X^2 = Y^4-(-Y^2)^2 = 0.
    $
    Thus the first equation is automatically satisfied, and
    $
    V(f,Y^2+X)=V(Y^2+X).
    $
    Notice that $(1,i)$ and $(1,-i)$ already belong to
    $V(Y^2+X)$, since $i^2=(-i)^2=-1$.
    Combining the three cases, we obtain
    $
    V(f,g) =
    {(0,0)} union {(1,1)} union {(1,-1)}
    union V(Y^2+X).
    $
    Finally, each singleton is irreducible. Also,
    $Y^2+X$ is irreducible in $CC[X,Y]$, since it is a
    degree-one polynomial in $X$. Its principal ideal is prime,
    so $V(Y^2+X)$ is irreducible.
    None of these four components is contained in another.
    Therefore, the irreducible components are
    $
    boxed(
    {(0,0)} union {(1,1)} union {(1,-1)}
    union V(Y^2+X)
    ).
    $
]


#exercise[
    Show that
    $
    F = Y^2 + X^2(X-1)^2 in RR[X,Y]
    $
    is an irreducible polynomial, but $V(F)$ is reducible.
]

#solution[
    Suppose, for a contradiction, that $F$ is reducible in $RR[X,Y]$.
    Since $F$ is monic of degree $2$ in $Y$, any nontrivial
    factorisation must have two factors of degree $1$ in $Y$.
    Moreover, because the leading coefficient is $1$, we may write
    $
    F = (Y+f(X))(Y+g(X)),
    $
    for some $f(X),g(X) in RR[X]$.
    Expanding, we get
    $
    Y^2 + (f(X)+g(X))Y + f(X)g(X)
    = Y^2+X^2(X-1)^2.
    $
    Comparing coefficients gives
    $
    f(X)+g(X)=0
    $
    and
    $
    f(X)g(X)=X^2(X-1)^2.
    $
    Thus $g(X)=-f(X)$, and consequently
    $
    -f(X)^2 = X^2(X-1)^2,
    $
    or equivalently,
    $
    f(X)^2=-X^2(X-1)^2.
    $
    This is impossible. Indeed, for every real number $x$,
    $f(x)^2 >= 0$, whereas
    $-x^2(x-1)^2 < 0$ whenever $x != 0,1$.
    Therefore, no such factorisation exists, and $F$ is irreducible
    in $RR[X,Y]$.
    The zero set is
    $
    V(F) = {(x,y) in RR^2 :
    y^2+x^2(x-1)^2=0}.
    $
    Since both terms are nonnegative for real $x,y$, their sum
    can be zero only if both terms are zero. Hence
    $
    y^2=0
    $
    and
    $
    x^2(x-1)^2=0.
    $
    It follows that $y=0$ and $x=0$ or $x=1$. Therefore,
    $
    V(F) = {(0,0),(1,0)}.
    $
    A set consisting of two distinct points is reducible, since it
    is the union of the two proper algebraic subsets
    $
    {(0,0)} union {(1,0)}.
    $
    Thus $F$ is irreducible in $RR[X,Y]$, but its zero set
    $V(F)$ is reducible.
]


#exercise[
    Let $V,W$ be algebraic sets in $A^n(k)$, with $V subset.eq W$.
    Show that each irreducible component of $V$ is contained in
    some irreducible component of $W$.
]

#solution[
    Write the irreducible decompositions of $V$ and $W$ as
    $
    V = V_1 union V_2 union dots union V_r
    $
    and
    $
    W = W_1 union W_2 union dots union W_s,
    $
    where $V_i$ and $W_j$ are the irreducible components.
    Since $V subset.eq W$, for every $i$ we have
    $
    V_i subset.eq W = union_(j=1)^s W_j.
    $
    Therefore,
    $
    V_i = union_(j=1)^s (V_i inter W_j).
    $
    Each intersection $V_i inter W_j$ is an algebraic set,
    and hence is closed in the Zariski topology.
    Since $V_i$ is irreducible, it cannot be expressed as a finite
    union of proper closed subsets. Thus, at least one of the
    sets $V_i inter W_j$ must equal $V_i$.
    Consequently, for some $j$,
    $
    V_i subset.eq W_j.
    $
    Since this holds for every irreducible component $V_i$ of $V$,
    each irreducible component of $V$ is contained in some
    irreducible component of $W$.
]


#exercise[
    If
    $
    V = V_1 union dots union V_r
    $
    is the decomposition of an algebraic set into irreducible
    components, show that
    $
    V_i not subset.eq union_(j != i) V_j.
    $
]

#solution[
    Suppose, for a contradiction, that
    $
    V_i subset.eq union_(j != i) V_j.
    $
    Then
    $
    V = union_(j=1)^r V_j
    = union_(j != i) V_j.
    $
    Thus, $V$ can be expressed as a union of fewer than $r$
    irreducible algebraic sets.
    This contradicts the fact that
    $V_1, dots, V_r$ are precisely the irreducible components
    of $V$, which form its decomposition into maximal
    irreducible algebraic subsets.
    Therefore,
    $
    V_i not subset.eq union_(j != i) V_j.
    $
]


#exercise[
    Show that $A^n(k)$ is irreducible if $k$ is infinite.
]

#solution[
    We have shown before that if $F in k[X_1, X_2, dots, X_n]$ such that $F(a_1, a_2, dots, a_n) = 0 forall a_1, a_2, dots, a_n in k$
    then $F = 0$. So $I(A^n(k)) = {0}$ which is a prime ideal. Hence $A^n(k)$ is irreducible.
]