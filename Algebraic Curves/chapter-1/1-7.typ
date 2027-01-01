#import "../templates/blocks.typ": exercise, solution
#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Show that both theorems and all of the corollaries are false if $k$ is not algebraically closed.
]

#solution[
    We take $k=RR$, which is not algebraically closed.

    == 1. Weak Nullstellensatz
    Consider the ideal
    $
    I=(X^2+1) subset.eq RR[X].
    $
    This is a proper ideal, since $X^2+1$ is not a unit.
    However, $X^2+1$ has no real roots. Thus
    $
    V(I)=emptyset.
    $
    Therefore, the Weak Nullstellensatz is false over $RR$.

    == 2. Hilbert's Nullstellensatz
    For the same ideal $I=(X^2+1)$, note that $X^2+1$
    is irreducible in $RR[X]$. Since $RR[X]$ is a PID,
    $I$ is maximal and hence prime. In particular, it is radical.
    Thus
    $
    "Rad"(I)=I.
    $
    But
    $
    I(V(I))=I(emptyset)=RR[X]=(1).
    $
    Consequently,
    $
    I(V(I)) != "Rad"(I).
    $
    Hence Hilbert's Nullstellensatz is false over $RR$.

    == 3. Corollary 1
    The ideal $I=(X^2+1)$ is radical, but
    $
    I(V(I))=(1) != (X^2+1)=I.
    $
    Therefore, the claimed correspondence between radical ideals
    and algebraic sets fails.

    == 4. Corollary 2
    The ideal $I=(X^2+1)$ is prime, but
    $
    V(I)=emptyset.
    $
    The empty set is not irreducible. Thus the claimed
    correspondence between prime ideals and irreducible
    algebraic sets fails.
    Moreover, $I$ is maximal, but its zero set is empty
    rather than a point. Hence the assertion about maximal
    ideals also fails.

    == 5. Corollary 3
    Take
    $
    F=X^2+1 in RR[X].
    $
    This is a nonconstant irreducible polynomial, but
    $
    V(F)=emptyset.
    $
    Furthermore,
    $
    I(V(F))=(1) != (X^2+1).
    $
    Thus the claimed correspondence between irreducible
    polynomials and irreducible hypersurfaces, as well as the
    asserted formula for the vanishing ideal, fails.

    == 6. Corollary 4
    Consider the ideal
    $
    I=(X^2+Y^2) subset.eq RR[X,Y].
    $
    Since a sum of two real squares is zero only when both
    squares are zero, we have
    $
    V(I)={(0,0)}.
    $
    Thus $V(I)$ is finite.
    However, the natural map
    $
    RR[X] -> RR[X,Y]/(X^2+Y^2)
    $
    is injective, because no nonzero polynomial in $X$ alone
    is divisible by $X^2+Y^2$.
    Therefore, $RR[X,Y]/(X^2+Y^2)$ contains a copy of
    $RR[X]$, which is infinite-dimensional as an $RR$-vector
    space.
    Hence
    $
    dim_RR(RR[X,Y]/I)=infinity.
    $
    This disproves the implication that a finite zero set
    necessarily gives a finite-dimensional quotient.
    Thus Corollary 4 is false over $RR$.
]


#exercise[
    (a) Decompose
    $
    V(X^2+Y^2-1,X^2-Z^2-1) subset.eq A^3(CC)
    $
    into irreducible components.
    (b) Let
    $
    V={(t,t^2,t^3) in A^3(CC) : t in CC}.
    $
    Find $I(V)$ and show that $V$ is irreducible.
]

#solution[
    == (a) 
    $
    V(I)
    =V(X^2+Y^2-1,Y-Z)
    union
    V(X^2+Y^2-1,Y+Z).
    $

    == (b) 
    Let
    $
    V={(t,t^2,t^3):t in CC}.
    $

    Consider the ring homomorphism
    $
    phi:CC[X,Y,Z] -> CC[T]
    $
    defined by
    $
    phi(f(X,Y,Z))=f(T,T^2,T^3).
    $

    This homomorphism is surjective, since every polynomial
    in $T$ is the image of a polynomial in $X$.
    We claim that
    $
    ker(phi)=(Y-X^2,Z-X^3).
    $
    Clearly, both $Y-X^2$ and $Z-X^3$ belong to the kernel.
    Conversely, let $f$ belong to the kernel. Modulo the
    ideal $(Y-X^2,Z-X^3)$, we can replace every occurrence
    of $Y$ by $X^2$ and every occurrence of $Z$ by $X^3$.
    Thus there exists a polynomial $p(X)$ such that
    $
    f-p(X) in (Y-X^2,Z-X^3).
    $
    Since $f$ belongs to the kernel, we have
    $
    0=phi(f)=p(T).
    $
    Therefore $p=0$, and hence
    $
    f in (Y-X^2,Z-X^3).
    $
    This proves that
    $
    ker(phi)=(Y-X^2,Z-X^3).
    $
    Now, by the definition of the vanishing ideal,
    $
    I(V)=ker(phi).
    $
    By the first isomorphism theorem,
    $
    CC[X,Y,Z]/I(V) tilde.eq CC[T].
    $
    Since $CC[T]$ is an integral domain, $I(V)$ is a
    prime ideal.
    Hence $V$ is irreducible.
]


#exercise[
    Let $R$ be a UFD.
    (a) Show that a monic polynomial of degree two or three
    in $R[X]$ is irreducible if and only if it has no roots
    in $R$.
    (b) Show that the polynomial $X^2-a in R[X]$ is
    irreducible if and only if $a$ is not a square in $R$.
]

#solution[
    Let $K="Frac"(R)$ be the fraction field of $R$.
    We use Gauss's Lemma: since $R$ is a UFD, a primitive
    polynomial in $R[X]$ is irreducible in $R[X]$ if and
    only if it is irreducible in $K[X]$.

    == (a)
    Let $f in R[X]$ be monic of degree two or three.
    First, suppose that $f$ has a root $a in R$.
    By the factor theorem,
    $
    f(X)=(X-a)g(X)
    $
    for some $g in R[X]$ of positive degree.
    Hence $f$ is reducible.
    Conversely, suppose that $f$ is reducible in $R[X]$.
    Since $f$ is monic, it is primitive. By Gauss's Lemma,
    $f$ is reducible in $K[X]$.
    Since the degree of $f$ is either two or three, any
    nontrivial factorisation in $K[X]$ must have a linear
    factor. Thus
    $
    f(X)=(X-alpha)g(X)
    $
    for some $alpha in K$ and $g in K[X]$.
    Therefore $alpha$ is a root of $f$ in $K$.
    Since $f$ is monic and belongs to $R[X]$, its root
    $alpha$ is integral over $R$.
    Every UFD is integrally closed in its fraction field.
    Consequently, $alpha in R$.
    Thus $f$ has a root in $R$.

    == (b)
    Suppose first that $a$ is a square in $R$.
    Then there exists $b in R$ such that $a=b^2$.
    Consequently,
    $
    X^2-a=X^2-b^2=(X-b)(X+b).
    $
    Thus $X^2-a$ is reducible.
    Conversely, suppose that $a$ is not a square in $R$.
    The polynomial $X^2-a$ is monic and has degree two.
    By part (a), it is irreducible if and only if it has
    no root in $R$.
    If it had a root $b in R$, then
    $
    b^2-a=0,
    $
    so $a=b^2$, contradicting the assumption that $a$
    is not a square.
    Therefore $X^2-a$ has no root in $R$, and hence
    is irreducible.
]


#exercise[
    Show that
    $
    V(Y^2-X(X-1)(X-lambda)) subset.eq A^2(k)
    $
    is an irreducible curve for any algebraically closed field $k$, and any $lambda in k$.
]

#solution[
    Let
    $
    F(X,Y)=Y^2-X(X-1)(X-lambda).
    $
    We first show that $F$ is irreducible in $k[X,Y]$.
    Since $F$ is monic of degree two in $Y$, if it were reducible in $k[X,Y]$, it would have a factorisation
    $
    F(X,Y)=(Y+f(X))(Y+g(X))
    $
    for some $f,g in k[X]$.
    Comparing coefficients of $Y$, we obtain $g=-f$. Comparing constant terms then gives
    $
    f(X)^2=-X(X-1)(X-lambda).
    $
    Thus reducibility would imply that $X(X-1)(X-lambda)$ is a square in $k[X]$.
    We consider three cases.
    - If $lambda != 0$ and $lambda != 1$, the polynomial $X(X-1)(X-lambda)$ has three distinct roots, each of multiplicity 
    one. Hence it cannot be a square in $k[X]$.
    - If $lambda=0$, then
    $
    X(X-1)(X-lambda)=X^2(X-1).
    $
    This is not a square because the factor $X-1$ has multiplicity one.
    - If $lambda=1$, then
    $
    X(X-1)(X-lambda)=X(X-1)^2.
    $
    This is not a square because the factor $X$ has multiplicity one.
    Therefore $F$ is irreducible in $k[X,Y]$ for every $lambda in k$.
    Since $k[X,Y]$ is a unique factorisation domain, every irreducible element is prime. Hence the ideal $(F)$ is prime.
    It follows that
    $
    V(F)=V(Y^2-X(X-1)(X-lambda))
    $
    is irreducible.
    Moreover, it is the zero set of a nonconstant irreducible polynomial in the affine plane, so it is an irreducible curve.
]


#exercise[
    Let
    $
    I=(Y^2-X^2,Y^2+X^2) subset.eq CC[X,Y].
    $
    Find $V(I)$ and $dim_(CC)(CC[X,Y]/I)$.
]

#solution[
    $
    V(I)={(0,0)}.
    $

    We have
    $
    I=(X^2,Y^2).
    $
    In the quotient ring $CC[X,Y]/I$, we therefore have
    $
    bar(X)^2=0 quad "and" quad bar(Y)^2=0.
    $
    Consequently, every monomial containing $X^2$ or $Y^2$ is zero in the quotient. Every residue class
    can thus be expressed as a linear combination of
    $
    1, bar(X), bar(Y), bar(X Y).
    $
    We now show that these elements are linearly independent.
    Suppose
    $
    a+b bar(X)+c bar(Y)+d bar(X Y)=0
    $
    for some $a,b,c,d in CC$. Then
    $
    a+b X+c Y+d X Y in (X^2,Y^2).
    $
    Every polynomial in $(X^2,Y^2)$ is a linear combination of monomials divisible by either $X^2$ or $Y^2$. Since none of the monomials $1,X,Y,X Y$ is divisible by either $X^2$ or $Y^2$, we must have
    $
    a=b=c=d=0.
    $
    Hence the four residue classes are linearly independent and form a basis:
    $
    {1,bar(X),bar(Y),bar(X Y)}.
    $
]


#exercise[
    Let $K$ be any field, $F in K[X]$ a polynomial of degree $n > 0$. Show that the residues
    $
    1, X, dots, X^(n-1)
    $
    form a basis of $K[X]/(F)$ over $K$.
]

#solution[
    == 1. Spanning
    Let $G in K[X]$ be arbitrary. By the polynomial division algorithm, there exist $Q,R in K[X]$ such that
    $
    G = Q F + R,
    $
    where $R=0$ or $deg(R) < n$.
    Passing to the quotient, we get
    $
    overline(G) = overline(R).
    $
    Since $deg(R) < n$, there exist $a_0,a_1,dots,a_(n-1) in K$ such that
    $
    R = a_0 + a_1 X + dots + a_(n-1) X^(n-1).
    $
    Therefore,
    $
    overline(G) =
    a_0 overline(1) + a_1 overline(X) + dots +
    a_(n-1) overline(X)^(n-1).
    $
    Hence the given residue classes span $K[X]/(F)$.

    == 2. Linear independence
    Suppose
    $
    a_0 overline(1) + a_1 overline(X) + dots +
    a_(n-1) overline(X)^(n-1) = overline(0).
    $
    By the definition of the quotient, this means
    $
    a_0 + a_1 X + dots + a_(n-1) X^(n-1) in (F).
    $
    Thus there exists $Q in K[X]$ such that
    $
    a_0 + a_1 X + dots + a_(n-1) X^(n-1) = Q F.
    $
    If $Q != 0$, then
    $
    deg(Q F) = deg(Q) + deg(F) >= n.
    $
    However, the polynomial on the left has degree at most $n-1$, which is a contradiction.
    Therefore $Q=0$, and hence
    $
    a_0 + a_1 X + dots + a_(n-1) X^(n-1) = 0.
    $
    Comparing coefficients, we obtain
    $
    a_0 = a_1 = dots = a_(n-1) = 0.
    $
    Thus the residue classes are linearly independent.
]


#exercise[
    Let $R=k[X_1,dots,X_n]$, where $k$ is algebraically closed, and let $V=V(I)$. Show that 
    there is a natural one-to-one correspondence between algebraic subsets of $V$ and radical 
    ideals in $k[X_1,dots,X_n]/I$, and that irreducible algebraic sets (respectively, points) 
    correspond to prime ideals (respectively, maximal ideals).
]

#solution[
    Define the map
    $
    Phi: {W: W subset.eq V, W " algebraic"} -> 
    {J/I: J/I " is a radical ideal of " R/I}
    $
    by
    $
    Phi(W)=I(W)/I.
    $
    Let $W subset.eq V$ be an algebraic set. Since $I subset.eq I(W)$, the quotient $I(W)/I$ is an ideal of $R/I$.
    Furthermore, $I(W)$ is radical. Hence $I(W)/I$ is radical in $R/I$.
    Conversely, let $J/I$ be a radical ideal of $R/I$, where $J$ is an ideal of $R$ containing $I$.
    By the correspondence theorem for quotient rings, $J$ is radical in $R$. By the Hilbert Nullstellensatz,
    $
    I(V(J))=J.
    $
    Since $I subset.eq J$, we have
    $
    V(J) subset.eq V(I)=V.
    $
    Thus $V(J)$ is an algebraic subset of $V$.
    We now show that the two constructions are inverse to each other.
    For an algebraic subset $W subset.eq V$, the Nullstellensatz gives
    $
    V(I(W))=W.
    $
    Therefore,
    $
    V(I(W)/I)=W,
    $
    where the zero set is taken inside $V$.
    For a radical ideal $J/I$ of $R/I$, we have
    $
    I(V(J))/I=J/I,
    $
    again by the Hilbert Nullstellensatz.
    Hence the maps
    $
    W mapsto I(W)/I
    $
    and
    $
    J/I mapsto V(J)
    $
    are inverse bijections.
    Therefore, there is a natural one-to-one correspondence between algebraic subsets of $V$ and radical ideals of $R/I$.

    Recall that an algebraic set $W$ is irreducible if and only if $I(W)$ is prime in $R$.
    By the correspondence theorem for quotient rings, an ideal $I(W)/I$ is prime in $R/I$ if and only if $I(W)$ is prime in $R$.

    Consequently,
    $
    W " is irreducible"
    ⇔ I(W)/I " is prime in " R/I.
    $
    Thus irreducible algebraic subsets of $V$ correspond precisely to prime ideals of $R/I$.

    Let $P=(a_1,dots,a_n) in V$ be a point.
    Its vanishing ideal is
    $
    I(P)=(X_1-a_1,dots,X_n-a_n).
    $
    This ideal is maximal in $R$, since
    $
    R/I(P) tilde.eq k.
    $
    Since $P in V=V(I)$, we have $I subset.eq I(P)$. By the correspondence theorem, $I(P)/I$ is a maximal ideal of $R/I$.
    Conversely, let $M/I$ be a maximal ideal of $R/I$. Then $M$ is a maximal ideal of $R$.
    By the weak Nullstellensatz, every maximal ideal of $R$ has the form
    $
    M=(X_1-a_1,dots,X_n-a_n)
    $
    for some $a_1,dots,a_n in k$.
    Since $I subset.eq M$, the point $P=(a_1,dots,a_n)$ belongs to $V(I)=V$.
    Thus maximal ideals of $R/I$ correspond precisely to points of $V$.
]


#exercise[
    (a) Let $R$ be a UFD, and let $P=(t)$ be a principal, proper, prime ideal. Show that there is no prime ideal $Q$ such that
    $
    (0) subset.neq Q subset.neq P.
    $

    (b) Let $V=V(F)$ be an irreducible hypersurface in $A^n(k)$. Show that there is no irreducible algebraic set $W$ such that
    $
    V subset.neq W subset.neq A^n(k).
    $
]

#solution[
    == (a)
    Let $R$ be a UFD and let $P=(t)$ be a proper prime ideal.
    Suppose, for a contradiction, that there exists a prime ideal $Q$ satisfying
    $
    (0) subset.neq Q subset.neq P.
    $
    Since $Q != (0)$, choose a nonzero element $a in Q$.
    Since $Q subset.eq P=(t)$, we can write
    $
    a=t b
    $
    for some $b in R$.
    Now $a in Q$ and $Q$ is prime. Since $a=t b$, we must have
    $
    t in Q " or " b in Q.
    $
    If $t in Q$, then
    $
    P=(t) subset.eq Q,
    $
    contradicting $Q subset.neq P$.
    Therefore $b in Q$. In particular, $b in P=(t)$, so there exists $b_1 in R$ such that
    $
    b=t b_1.
    $
    Thus
    $
    a=t^2b_1.
    $
    Repeating this argument, we obtain
    $
    a=t^m b_m
    $
    for every positive integer $m$, where $b_m in R$.
    However, since $R$ is a UFD and $t$ is a nonunit (because $P$ is proper), a nonzero element 
    $a$ cannot be divisible by arbitrarily high powers of $t$.
    This is a contradiction. Hence there is no prime ideal $Q$ such that
    $
    (0) subset.neq Q subset.neq P.
    $

    == (b)
    Let
    $
    V=V(F) subset.eq A^n(k)
    $
    be an irreducible hypersurface.
    Since $V$ is irreducible, its vanishing ideal $I(V)$ is prime. By the Hilbert Nullstellensatz,
    $
    I(V)=sqrt((F)).
    $
    Since $k[X_1,dots,X_n]$ is a UFD, we can factor $F$ into irreducible factors. Since $sqrt((F))$ is prime, all irreducible factors of $F$ must be associates. Thus, for some irreducible polynomial $G$,
    $
    I(V)=(G).
    $
    Suppose that there exists an irreducible algebraic set $W$ such that
    $
    V subset.neq W subset.neq A^n(k).
    $
    Taking vanishing ideals reverses inclusions, so
    $
    (0) subset.neq I(W) subset.neq I(V)=(G).
    $
    Moreover, since $W$ is irreducible, $I(W)$ is a prime ideal.
    But this contradicts part (a), applied to the UFD $k[X_1,dots,X_n]$ and the principal proper prime ideal $(G)$.
    Therefore no such irreducible algebraic set $W$ exists.
    Hence an irreducible hypersurface is a maximal proper irreducible algebraic subset of affine space.
]


#exercise[
    Let
    $
    I=(X^2-Y^3,Y^2-Z^3) subset.eq k[X,Y,Z].
    $
    Define $alpha:k[X,Y,Z] -> k[T]$ by
    $
    alpha(X)=T^9, quad alpha(Y)=T^6, quad alpha(Z)=T^4.
    $
    (a) Show that every element of $k[X,Y,Z]/I$ is the residue of an element $A+X B+Y C+X Y D$, for some $A,B,C,D in k[Z]$.
    (b) If $F=A+X B+Y C+X Y D$, where $A,B,C,D in k[Z]$, and $alpha(F)=0$, compare like powers of $T$ to conclude that $F=0$.
    (c) Show that $ker(alpha)=I$, so $I$ is prime, $V(I)$ is irreducible, and $I(V(I))=I$.
]

#solution[
    == (a) 
    In the quotient $k[X,Y,Z]/I$, we have the relations
    $
    X^2=Y^3, quad Y^2=Z^3.
    $
    Consider any monomial $X^a Y^b Z^c$. Write
    $
    a=2q+epsilon, quad b=2r+delta,
    $
    where $epsilon,delta in {0,1}$.
    Then, modulo $I$,
    $
    X^a Y^b Z^c
    = X^epsilon Y^delta X^(2q)Y^(2r)Z^c.
    $
    Using the defining relations, this becomes
    $
    X^epsilon Y^delta Y^(3q)Z^(3r+c)
    = X^epsilon Y^(delta+3q)Z^(3r+c).
    $
    Now, using $Y^2=Z^3$, we can reduce the exponent of $Y$ modulo $2$.
    Consequently, every monomial is congruent modulo $I$ to one of
    $
    Z^m, quad X Z^m, quad Y Z^m, quad X Y Z^m
    $
    for some nonnegative integer $m$.
    Since every polynomial is a linear combination of monomials, every residue class in $k[X,Y,Z]/I$ has a representative of the form
    $
    boxed(A+X B+Y C+X Y D)
    $
    where $A,B,C,D in k[Z]$.

    == (b) 
    Suppose
    $
    F=A+X B+Y C+X Y D,
    $
    where $A,B,C,D in k[Z]$, and suppose $alpha(F)=0$.
    Write
    $
    A=sum_(j>=0) a_j Z^j,
    $
    $
    B=sum_(j>=0) b_j Z^j,
    $
    $
    C=sum_(j>=0) c_j Z^j,
    $
    $
    D=sum_(j>=0) d_j Z^j.
    $
    Applying $alpha$, we obtain
    $
    0=alpha(F)
    $
    $
    =sum_(j>=0) a_j T^(4j)
    +sum_(j>=0) b_j T^(4j+9)
    $
    $
    quad +sum_(j>=0) c_j T^(4j+6)
    +sum_(j>=0) d_j T^(4j+15).
    $
    The exponents in the four sums are respectively congruent to
    $
    0, quad 1, quad 2, quad 3 mod 4.
    $
    Thus no exponent occurring in one sum can occur in any of the other sums.
    Since $alpha(F)=0$, every coefficient must be zero. Hence
    $
    a_j=b_j=c_j=d_j=0
    $
    for every $j$.
    Therefore
    $
    A=B=C=D=0,
    $
    and consequently
    $
    boxed(F=0).
    $

    == (c) 
    First, we show that $I subset.eq ker(alpha)$.
    Indeed,
    $
    alpha(X^2-Y^3)=T^18-T^18=0,
    $
    and
    $
    alpha(Y^2-Z^3)=T^12-T^12=0.
    $
    Thus
    $
    I subset.eq ker(alpha).
    $
    Conversely, let $F in ker(alpha)$.
    By part (a), there exists a polynomial
    $
    G=A+X B+Y C+X Y D,
    $
    where $A,B,C,D in k[Z]$, such that
    $
    F equiv G mod I.
    $
    Since $I subset.eq ker(alpha)$, we have
    $
    alpha(G)=alpha(F)=0.
    $
    By part (b), $G=0$. Therefore $F in I$.
    Hence
    $
    boxed(ker(alpha)=I).
    $
    By the first isomorphism theorem,
    $
    k[X,Y,Z]/I tilde.eq Im(alpha) subset.eq k[T].
    $
    Since $k[T]$ is an integral domain, its subring $Im(alpha)$ is also an integral domain. Thus $I$ is a prime ideal.
    Finally, assuming that $k$ is algebraically closed, the Hilbert Nullstellensatz gives
    $
    I(V(I))=sqrt(I).
    $
    Since $I$ is prime, it is radical. Therefore
    $
    boxed(I(V(I))=I).
$
]