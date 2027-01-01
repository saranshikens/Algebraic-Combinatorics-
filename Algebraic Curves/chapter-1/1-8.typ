#import "../templates/blocks.typ": exercise, solution
#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    If $S$ is module-finite over $R$, then $S$ is ring-finite over $R$.
]

#solution[
    Since $S$ is module-finite over $R$, there exist finitely many elements
    $v_1,dots,v_n in S$
    such that
    $
    S=R v_1+dots+R v_n.
    $
    We want to show that
    $
    S=R[v_1,dots,v_n].
    $
    Since $R$ is a subring of $S$ and $v_1,dots,v_n in S$, and $S$ is a ring, we have
    $
    R[v_1,dots,v_n] subset.eq S.
    $
    Conversely, let $s in S$ be arbitrary.
    Since $v_1,dots,v_n$ generate $S$ as an $R$-module, there exist $r_1,dots,r_n in R$ such that
    $
    s=r_1v_1+dots+r_n v_n.
    $
    Since $R[v_1,dots,v_n]$ contains $R$ and all the $v_i$, it contains this linear combination. Hence
    $
    s in R[v_1,dots,v_n].
    $
    Therefore,
    $
    S subset.eq R[v_1,dots,v_n].
    $
]


#exercise[
    Show that $S=R[X]$ (the ring of polynomials in one variable) is ring-finite over $R$, but not module-finite.
]

#solution[
    By definition, $R[X]$ is the ring generated over $R$ by the single element $X$.
    That is,
    $
    R[X]=R[X].
    $
    Hence $S$ is ring-finite over $R$.
    Suppose, for a contradiction, that $R[X]$ is module-finite over $R$.
    Then there exist finitely many polynomials
    $
    f_1,dots,f_n in R[X]
    $
    such that
    $
    R[X]=R f_1+dots+R f_n.
    $
    Let
    $
    d=max{deg(f_1),dots,deg(f_n)}.
    $
    Every element of $R f_1+dots+R f_n$ has degree at most $d$, because multiplication by an element of $R$ 
    does not increase the degree in $X$, and addition cannot increase the maximum degree.
    However, $X^(d+1) in R[X]$ has degree $d+1$.
    This is a contradiction to
    $
    R[X]=R f_1+dots+R f_n.
    $
    Therefore, $R[X]$ is not module-finite over $R$.
]


#exercise[
    If $L$ is ring-finite over $K$ ($K,L$ fields), then $L$ is a finitely generated field extension of $K$.
]

#solution[
    Suppose that $L$ is ring-finite over $K$.
    By the definition of ring-finite, there exist finitely many elements
    $
    v_1,dots,v_n in L
    $
    such that
    $
    L=K[v_1,dots,v_n].
    $
    By definition, $K(v_1,dots,v_n)$ is the smallest subfield of $L$ containing $K$ and $v_1,dots,v_n$.
    Since $K[v_1,dots,v_n]$ is contained in $K(v_1,dots,v_n)$, we have
    $
    L=K[v_1,dots,v_n]
    subset.eq K(v_1,dots,v_n).
    $
    On the other hand, $K(v_1,dots,v_n)$ is a subfield of $L$. Hence
    $
    K(v_1,dots,v_n) subset.eq L.
    $
    Combining both inclusions, we obtain
    $
    boxed(L=K(v_1,dots,v_n)).
    $
    Therefore, $L$ is a finitely generated field extension of $K$.
]


#exercise[
    Show that $L=K(X)$ (the field of rational functions in one variable) is a finitely generated 
    field extension of $K$, but $L$ is not ring-finite over $K$.
]

#solution[
    By definition, $K(X)$ is the smallest subfield containing $K$ and the element $X$.
    Thus,
    $
    K(X)=K(X).
    $
    Hence $K(X)$ is generated as a field extension by the single element $X$. Therefore, it is a finitely generated field extension of $K$.

    Suppose, for a contradiction, that $K(X)$ is ring-finite over $K$.
    Then there exist finitely many rational functions
    $
    f_1/g_1,dots,f_n/g_n in K(X)
    $
    such that
    $
    K(X)=K[f_1/g_1,dots,f_n/g_n].
    $
    We may assume that each $g_i$ is nonzero. Let
    $
    b=g_1 g_2 dots g_n in K[X].
    $
    Every element of $K(X)$ is a polynomial in these ring generators with coefficients in $K$.
    Since each generator has denominator dividing $b$, every such polynomial has denominator dividing some power of $b$.
    Consequently, for every $z in K(X)$, there exists a nonnegative integer $m$ such that
    $
    b^m z in K[X].
    $
    Now choose an irreducible polynomial $c in K[X]$ that does not divide $b$. Such a polynomial exists 
    because there are infinitely many irreducible polynomials in $K[X]$, whereas $b$ has only finitely many irreducible factors.
    Take
    $
    z=1/c in K(X).
    $
    By the property above, there must exist some nonnegative integer $m$ such that
    $
    b^m/c in K[X].
    $
    Therefore,
    $
    c | b^m.
    $
    Since $c$ is irreducible and $K[X]$ is a UFD, $c$ is prime. Hence
    $
    c | b.
    $
    This contradicts our choice of $c$.
    Therefore $K(X)$ is not ring-finite over $K$.
]


#exercise[
    Let $R$ be a subring of $S$, and $S$ a subring of $T$.
    (a) If $S=R v_1+dots+R v_n$ and $T=S w_1+dots+S w_m$, show that $T$ is generated as an $R$-module by the elements $v_i w_j$.
    (b) If $S=R[v_1,dots,v_n]$ and $T=S[w_1,dots,w_m]$, show that
    $
    T=R[v_1,dots,v_n,w_1,dots,w_m].
    $
    (c) If $R,S,T$ are fields, and
    $
    S=R(v_1,dots,v_n), quad
    T=S(w_1,dots,w_m),
    $
    show that
    $
    T=R(v_1,dots,v_n,w_1,dots,w_m).
    $
]

#solution[
    == (a) 
    Suppose
    $
    S=R v_1+dots+R v_n
    $
    and
    $
    T=S w_1+dots+S w_m.
    $
    Let $t in T$ be arbitrary.
    Since $T$ is generated as an $S$-module by $w_1,dots,w_m$, we can write
    $
    t=sum_(j=1)^m s_j w_j,
    $
    where $s_j in S$.
    Since $S$ is generated as an $R$-module by $v_1,dots,v_n$, for each $j$ we can write
    $
    s_j=sum_(i=1)^n r_(i j)v_i,
    $
    where $r_(i j) in R$.
    Substituting, we obtain
    $
    t=sum_(j=1)^m sum_(i=1)^n r_(i j)v_i w_j.
    $
    Therefore, the elements $v_i w_j$ generate $T$ as an $R$-module. Hence

    == (b) 
    Suppose
    $
    S=R[v_1,dots,v_n]
    $
    and
    $
    T=S[w_1,dots,w_m].
    $
    Since $T=S[w_1,dots,w_m]$, every element of $T$ is a polynomial in $w_1,dots,w_m$ with coefficients in $S$.
    But every coefficient in $S$ is a polynomial in $v_1,dots,v_n$ with coefficients in $R$.
    Therefore, every element of $T$ is a polynomial in
    $
    v_1,dots,v_n,w_1,dots,w_m
    $
    with coefficients in $R$.

    == (c) 
    Suppose
    $
    S=R(v_1,dots,v_n)
    $
    and
    $
    T=S(w_1,dots,w_m).
    $
    By definition, $T$ is the smallest subfield containing $S$ and $w_1,dots,w_m$.
    Also, $S$ is the smallest subfield containing $R$ and $v_1,dots,v_n$.
    Therefore, $T$ is the smallest subfield containing
    $
    R,v_1,dots,v_n,w_1,dots,w_m.
    $
]