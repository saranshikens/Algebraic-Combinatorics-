#import "../templates/blocks.typ": exercise, solution
#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Let $R$ be a subring of $S$, and let $S$ be a subring of a domain $T$.
    If $S$ is integral over $R$ and $T$ is integral over $S$, show
    that $T$ is integral over $R$.
]

#solution[
    Let $z in T$ be arbitrary. Since $T$ is integral over $S$,
    there exist $a_1, dots, a_n in S$ such that
    $ z^n + a_1 z^(n-1) + dots + a_n = 0. $
    Since $S$ is integral over $R$, each $a_i$ is integral over
    $R$. By Proposition 3, $R[a_i]$ is module-finite over $R$
    for every $i$. By transitivity of module-finiteness, the ring
    $ B = R[a_1, dots, a_n] $
    is module-finite over $R$.
    The displayed equation shows that $z$ is integral over $B$.
    Thus, $B[z]$ is module-finite over $B$.
    Consequently, by transitivity of module-finiteness,
    $ A = B[z] = R[a_1, dots, a_n, z] $
    is module-finite over $R$.
    Now $A$ is a subring of $T$ containing $R[z]$. Hence, $z$ is integral over $R$.
    Since $z in T$ was arbitrary, $T$ is integral over $R$.
]


#exercise[
    Suppose that $S$ is a domain and is ring-finite over $R$.
    Show that $S$ is module-finite over $R$ if and only if
    $S$ is integral over $R$.
]

#solution[
    == (=>) Suppose $S$ is module-finite over $R$.
    By 3rd property of the main proposition, every element of $S$ is integral over $R$.
    Hence, $S$ is integral over $R$.

    == (<=) Suppose $S$ is integral over $R$.
    Since $S$ is ring-finite over $R$, there exist
    $v_1, dots, v_n in S$ such that
    $ S = R[v_1, dots, v_n]. $
    Since $S$ is integral over $R$, each $v_i$ is integral
    over $R$. In particular, each $v_i$ is integral over
    every intermediate ring containing $R$.
    Consider the chain
    $ R subset.eq R[v_1] subset.eq R[v_1, v_2]
    subset.eq dots subset.eq R[v_1, dots, v_n] = S. $
    By 3rd property of the main proposition, each extension
    $ R[v_1, dots, v_(i-1)]
    subset.eq R[v_1, dots, v_i] $
    is module-finite, since $v_i$ is integral over
    $R[v_1, dots, v_(i-1)]$.
    By transitivity of module-finiteness, $S$ is
    module-finite over $R$.
]


#exercise[
    Let $L$ be a field and $k$ an algebraically closed subfield of $L$.
    (a) Show that any element of $L$ that is algebraic over $k$
    is already in $k$.
    (b) Show that an algebraically closed field has no
    module-finite field extensions except itself.
]

#solution[
    == (a)
    Let $alpha in L$ be algebraic over $k$. Then there exists
    a nonzero polynomial $f(X) in k[X]$ such that
    $ f(alpha) = 0. $
    Since $k$ is algebraically closed, $f$ splits into linear
    factors over $k$. Thus
    $ f(X) = c(X-a_1) dots (X-a_n), $
    where $c in k \\ {0}$ and $a_1, dots, a_n in k$.
    Substituting $alpha$, we obtain
    $ c(alpha-a_1) dots (alpha-a_n) = 0. $
    Since $L$ is a field, it is an integral domain. Therefore,
    $alpha-a_i=0$ for some $i$. Hence $alpha=a_i in k$.
    Thus every element of $L$ that is algebraic over $k$
    already belongs to $k$.

    == (b)
    Let $L$ be a module-finite field extension of the
    algebraically closed field $k$.
    By the 3rd property, every element of $L$ is integral over
    $k$. In particular, every element of $L$ is algebraic
    over $k$.
    By part (a), every element of $L$ belongs to $k$.
    Therefore, $L subset.eq k$.
    Since $k subset.eq L$, we conclude that
    $ L = k. $
    Hence an algebraically closed field has no nontrivial
    module-finite field extensions.
]


#exercise[
    Let $K$ be a field and $L = K(X)$, the field of rational
    functions in one variable over $K$.
    (a) Show that any element of $L$ that is integral over
    $K[X]$ is already in $K[X]$.
    (b) Show that there is no nonzero element $F in K[X]$
    such that for every $z in L$, $F^n z$ is integral over
    $K[X]$ for some $n > 0$.
]

#solution[
    == (a)
    Let $z in K(X)$ be integral over $K[X]$. Write
    $ z = F/G, $
    where $F,G in K[X]$ are relatively prime and $G != 0$.
    Since $z$ is integral over $K[X]$, there exist
    $a_1, dots, a_n in K[X]$ such that
    $ z^n + a_1 z^(n-1) + dots + a_n = 0. $
    Substituting $z = F/G$ and multiplying by $G^n$, we get
    $ F^n + a_1 F^(n-1) G + dots + a_n G^n = 0. $
    Rearranging, we obtain
    $ F^n = -G(a_1 F^(n-1) + dots + a_n G^(n-1)). $
    Thus $G$ divides $F^n$.
    Since $F$ and $G$ are relatively prime, there exist
    $A,B in K[X]$ such that
    $ A F + B G = 1. $
    Raising this equality to the power $n$, we see that
    $G$ divides $1$, since $G$ divides $F^n$.
    Hence $G$ is a unit in $K[X]$.
    Therefore $z = F/G in K[X]$.

    == (b)
    Suppose, for contradiction, that there exists a nonzero
    $F in K[X]$ such that for every $z in K(X)$, there
    exists an integer $n > 0$ for which $F^n z$ is
    integral over $K[X]$.
    Since $K[X]$ has infinitely many nonassociate irreducible
    polynomials, we can choose an irreducible polynomial
    $p in K[X]$ such that
    $ p ∤ F. $
    Take $z = 1/p$. By our assumption, there exists
    $n > 0$ such that
    $ F^n/p $
    is integral over $K[X]$.
    By part (a), this implies that
    $ F^n/p in K[X]. $
    Consequently, $p$ divides $F^n$. Since $p$ is irreducible
    in the UFD $K[X]$, it is prime. Therefore $p$ divides
    $F$, contradicting our choice of $p$.
    Hence there is no such nonzero $F in K[X]$.
]


#exercise[
    Let $K$ be a subfield of a field $L$.
    (a) Show that the set of elements of $L$ that are
    algebraic over $K$ is a subfield of $L$ containing $K$.
    (b) Suppose $L$ is module-finite over $K$, and
    $K subset.eq R subset.eq L$. Show that $R$ is a field.
]

#solution[
    == (a)
    Let
    $ A = {alpha in L : alpha "is algebraic over" K}. $
    First, every element of $K$ is algebraic over $K$, since
    each $a in K$ satisfies $X-a=0$. Thus $K subset.eq A$.
    Let $u in A$ with $u != 0$. Choose a monic polynomial
    of minimal degree satisfied by $u$:
    $ u^n + a_1 u^(n-1) + dots + a_n = 0, $
    where $a_i in K$.
    Dividing the equation by $u$ and rearranging, we get
    $ u^(-1) = -a_n^(-1)
    (u^(n-1) + a_1 u^(n-2) + dots + a_(n-1)). $
    Thus $u^(-1) in K[u]$. Since $K[u]$ is module-finite
    over $K$, Proposition 3 implies that $u^(-1)$ is
    algebraic over $K$.
    Therefore $u^(-1) in A$.
    Hence $A$ is a subfield of $L$ containing $K$.

    == (b)
    Suppose $L$ is module-finite over $K$, and
    $ K subset.eq R subset.eq L. $
    By the 3rd property, every element of $L$ is integral
    over $K$. In particular, every $r in R$ is integral
    over $K$.
    Let $r in R$ be nonzero. Choose a monic polynomial
    of minimal degree satisfied by $r$:
    $ r^n + a_1 r^(n-1) + dots + a_n = 0, $
    where $a_i in K$.
    As in part (a), $a_n != 0$.
    Dividing the equation by $r$ and rearranging, we obtain
    $ r^(-1) = -a_n^(-1)
    (r^(n-1) + a_1 r^(n-2) + dots + a_(n-1)). $
    Since $K subset.eq R$ and $r in R$, the right-hand
    side belongs to $R$. Hence $r^(-1) in R$.
    Thus every nonzero element of $R$ has its inverse
    in $R$. Therefore $R$ is a field.
]