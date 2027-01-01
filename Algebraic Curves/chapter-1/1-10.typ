#import "../templates/blocks.typ": exercise, solution
#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Let $K$ be a field, and let $F in K[X]$ be an
    irreducible monic polynomial of degree $n > 0$.
    (a) Show that $L = K[X]/(F)$ is a field, and if $x$ is
    the residue of $X$ in $L$, then $F(x)=0$.
    (b) Suppose $L$ is a field extension of $K$, and
    $y in L$ such that $F(y)=0$. Show that the homomorphism
    from $K[X]$ to $L$ that takes $X$ to $y$ induces an
    isomorphism of $K[X]/(F)$ with $K(y)$.
    (c) With $L,y$ as in (b), suppose $G in K[X]$ and
    $G(y)=0$. Show that $F$ divides $G$.
    (d) Show that $F=(X-x)F_1$ for some $F_1 in L[X]$.
]

#solution[
    == (a)
    Since $F$ is irreducible and $K[X]$ is a PID, the ideal
    $(F)$ is maximal. Therefore,
    $ L = K[X]/(F) $
    is a field.
    Let $x = X+(F)$ be the residue class of $X$ in $L$.
    Since $F(X) in (F)$, we have
    $ F(x) = F(X+(F)) = F(X)+(F) = 0. $

    == (b)
    Consider the evaluation homomorphism
    $ phi: K[X] -> L, quad G |-> G(y). $
    Its image is $K[y]$. Since $F(y)=0$, we have
    $ (F) subset.eq ker(phi). $
    By part (c), every polynomial $G in K[X]$ satisfying
    $G(y)=0$ is divisible by $F$. Hence
    $ ker(phi) = (F). $
    By the First Isomorphism Theorem,
    $ K[X]/(F) tilde.eq K[y]. $
    Furthermore, $K[y]$ is a field because it is isomorphic
    to the field $K[X]/(F)$. Therefore,
    $ K[y] = K(y). $
    Consequently,
    $ K[X]/(F) tilde.eq K(y). $

    == (c)
    Suppose $G in K[X]$ and $G(y)=0$.
    By polynomial division, there exist $Q,R in K[X]$
    such that
    $ G = Q F + R, quad deg(R) < deg(F). $
    Evaluating at $y$, we get
    $ 0 = G(y) = Q(y)F(y) + R(y) = R(y). $
    Suppose $R != 0$. Since $F$ is irreducible and
    $deg(R) < deg(F)$, we have
    $ gcd(F,R) = 1. $
    Then there exist $A,B in K[X]$ such
    that
    $ A F + B R = 1. $
    Evaluating at $y$, we obtain
    $ A(y)F(y) + B(y)R(y) = 1. $
    But $F(y)=R(y)=0$, so this gives $0=1$, a
    contradiction.
    Thus $R=0$, and consequently
    $ F | G. $

    == (d)
    From part (a), we know that $F(x)=0$, where $x in L$.
    By the factor theorem, since $F in K[X] subset.eq L[X]$
    and $x$ is a root of $F$, there exists $F_1 in L[X]$
    such that
    $ F = (X-x)F_1. $
]


#exercise[
    Let $K$ be a field and $F in K[X]$. Show that there
    is a field $L$ containing $K$ such that
    $ F = product_(i=1)^n (X-x_i) in L[X]. $
    $L$ is called a splitting field of $F$.
]

#solution[
    We prove the result by induction on the degree of $F$.
    == Base case
    If $deg(F)=0$, then $F$ is a nonzero constant and
    already splits as an empty product of linear factors.
    == Inductive step
    Suppose the result holds for all nonzero polynomials
    of degree less than $n$, and let
    $ F in K[X], quad deg(F)=n > 0. $
    Since $K[X]$ is a UFD, $F$ has an irreducible factor
    $G in K[X]$.
    By part (a) of the previous question, the quotient
    $ K_1 = K[X]/(G) $
    is a field extension of $K$. Let $x_1$ be the residue
    class of $X$ in $K_1$.
    Again by part (a) of the previous question, $G(x_1)=0$. Since $G$ divides $F$,
    we also have
    $ F(x_1)=0. $
    By the factor theorem, there exists $F_1 in K_1[X]$
    such that
    $ F = (X-x_1)F_1. $
    Since $deg(F_1)=n-1$, the induction hypothesis gives
    a field extension $L$ of $K_1$ in which $F_1$ splits
    completely. Thus,
    $ F_1 = (X-x_2) dots (X-x_n) $
    for some $x_2, dots, x_n in L$.
    Since $K subset.eq K_1 subset.eq L$, the field $L$
    also contains $K$. Therefore,
    $ F = (X-x_1)(X-x_2) dots (X-x_n) $
    in $L[X]$.
    Hence, by induction, there exists a field extension
    $L$ of $K$ in which $F$ splits completely. Such a
    field is called a splitting field of $F$.
]


#exercise[
    Suppose $K$ is a field of characteristic zero, and
    $F$ is an irreducible monic polynomial in $K[X]$ of
    degree $n > 0$.
    Let $L$ be a splitting field of $F$, so that
    $ F = product_(i=1)^n (X-x_i), quad x_i in L. $
    Show that the $x_i$ are distinct.
]

#solution[
    Suppose, for contradiction, that the $x_i$ are not
    distinct. Then there exist $i != j$ such that
    $ x_i = x_j = x. $
    Consequently, $(X-x)^2$ divides $F$ in $L[X]$.
    Thus we can write
    $ F = (X-x)^2 H $
    for some $H in L[X]$.
    Taking formal derivatives, we obtain
    $ F' = 2(X-x)H + (X-x)^2 H'. $
    Evaluating at $x$, we get
    $ F'(x) = 0. $
    Now $F$ is irreducible over $K$, and $F(x)=0$.
    By part (c) of the first question, applied to $G=F'$, we conclude
    that
    $ F | F' quad "in" K[X]. $
    However, since $K$ has characteristic zero and $F$
    is nonconstant, $F' != 0$. Moreover,
    $ deg(F') < deg(F). $
    Therefore, $F$ cannot divide $F'$, which is a
    contradiction.
    Hence the roots $x_1, dots, x_n$ are pairwise distinct.
]


#exercise[
    Let $R$ be a domain with quotient field $K$, and let
    $L$ be a finite algebraic extension of $K$.
    (a) For any $v in L$, show that there is a nonzero
    $a in R$ such that $a v$ is integral over $R$.
    (b) Show that there is a basis $v_1, dots, v_n$ for
    $L$ over $K$ (as a vector space) such that each $v_i$
    is integral over $R$.
]

#solution[
    == (a)
    Let $v in L$. Since $L/K$ is algebraic, $v$ satisfies
    a monic polynomial over $K$:
    $ v^n + a_1 v^(n-1) + dots + a_n = 0, $
    where $a_i in K$.
    Since $K$ is the quotient field of $R$, we can write
    $ a_i = r_i/s_i, $
    where $r_i,s_i in R$ and $s_i != 0$.
    Choose a common nonzero denominator $b in R$ such that
    $ b a_i in R quad "for all" i. $
    Multiplying the polynomial equation by $b^n$, we obtain
    $ (b v)^n + (b a_1)(b v)^(n-1)
    + (b^2 a_2)(b v)^(n-2)
    + dots + b^n a_n = 0. $
    Since $b a_i in R$ and $b in R$, all the coefficients
    in this equation belong to $R$. Hence $b v$ is integral
    over $R$.
    Taking $a=b != 0$, we obtain the desired result.

    == (b)
    Since $L/K$ is a finite extension, it has a finite basis
    $ u_1, dots, u_n. $
    By part (a), for each $u_i$, there exists a nonzero
    $a_i in R$ such that $a_i u_i$ is integral over $R$.
    Define
    $ v_i = a_i u_i, quad i=1, dots, n. $
    We show that $v_1, dots, v_n$ form a basis of $L$
    over $K$.
    *Linear independence.*
    Suppose
    $ c_1 v_1 + dots + c_n v_n = 0, $
    where $c_i in K$. Then
    $ (c_1 a_1)u_1 + dots + (c_n a_n)u_n = 0. $
    Since $u_1, dots, u_n$ are linearly independent,
    we have $c_i a_i=0$ for every $i$. Since $a_i != 0$,
    it follows that $c_i=0$ for every $i$.
    *Spanning.*
    Since $a_i != 0$, we have
    $ u_i = a_i^(-1) v_i. $
    Thus every $u_i$ belongs to the $K$-span of
    $v_1, dots, v_n$. Since the $u_i$ span $L$, so do
    the $v_i$.
    Therefore, $v_1, dots, v_n$ form a basis of $L$
    over $K$, and each $v_i$ is integral over $R$.
]