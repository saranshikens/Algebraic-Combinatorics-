#import "../templates/blocks.typ": exercise, solution

#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Let $G$ be a finite graph with vertices $v_1, ..., v_p$. Assume that some power of 
    the probability matrix $M(G)$ defined by (3.1) has positive entries. (It is not hard 
    to see that this is equivalent to $G$ being connected and containing at least one 
    cycle of odd length, but you do not have to show this.)
    Let $d_k$ denote the degree (number of incident edges) of vertex $v_k$. Let
    $D = d_1 + d_2 + ... + d_p = 2q-r,$
    where $G$ has $q$ edges and $r$ loops.
    Start at any vertex of $G$ and do a random walk on the vertices of $G$ as defined 
    in the text. Let $p_k(ell)$ denote the probability of ending up at vertex $v_k$ after $ell$ steps.
    Assuming the Perron-Frobenius theorem, show that
    $lim_(ell -> infinity) p_k(ell) = d_k / D.$
]

#solution[
    Let $M$ denote the probability matrix of the random walk on $G$.
    Let $a_(i j)$ be the number of edges joining distinct vertices $v_i$ and $v_j$, for 
    $i != j$, and let $l_i$ be the number of loops at vertex $v_i$.

    Then
    $ d_i = sum_(j != i) a_(i j) + l_i. $
    Consequently, the transition probabilities are
    $ M_(i j) = cases(
    a_(i j) / d_i, & i != j,
    l_i / d_i, & i = j.
    ) $

    Equivalently, if $bold(1)$ denotes the column vector of all ones, then
    $ M bold(1) = bold(1). $
    Therefore, $1$ is an eigenvalue of $M$.

    We claim that the stationary probability distribution is
    $ bold(pi) = 1/D (d_1, d_2, ..., d_p)^T. $
    In other words,
    $ pi_k = d_k / D. $

    We will verify that
    $ M^T bold(pi) = bold(pi). $
    Consider the $j$-th component of $M^T bold(pi)$:
    $ (M^T bold(pi))_j
    = sum_(i=1)^p M_(i j) pi_i. $
    Substituting $pi_i = d_i/D$, we obtain
    $ (M^T bold(pi))_j
    = sum_(i != j) M_(i j) d_i/D
        + M_(j j) d_j/D. $

    Using the definitions of the transition probabilities,
    $ = sum_(i != j) a_(i j)/d_i * d_i/D
        + l_j/d_j * d_j/D $
    $ = 1/D (sum_(i != j) a_(i j) + l_j). $
    But the degree of vertex $v_j$ is
    $ d_j = sum_(i != j) a_(i j) + l_j. $
    Hence,
    $ (M^T bold(pi))_j = d_j/D = pi_j. $

    Since this holds for every $j$, we conclude that
    $ M^T bold(pi) = bold(pi). $

    Furthermore,
    $ sum_(k=1)^p pi_k
    = 1/D sum_(k=1)^p d_k
    = 1. $

    Therefore, $bold(pi)$ is a probability vector and is stationary under the random walk.

    The Perron-Frobenius theorem states that if $A$ is a nonnegative irreducible square matrix, 
    then its spectral radius $rho$ is a positive eigenvalue, and there exists a strictly positive 
    eigenvector corresponding to $rho$.
    However, for convergence of matrix powers, we need the stronger result for primitive matrices.

    *Perron-Frobenius convergence theorem.*
    Let $A$ be a primitive nonnegative square matrix. This means that there exists a positive integer 
    $m$ such that every entry of $A^m$ is strictly positive.
    Let $rho$ be the spectral radius of $A$. Then:

    1. $rho$ is a simple eigenvalue of $A$.
    2. There exist strictly positive right and left eigenvectors $bold(x)$ and $bold(y)$ such that
    $ A bold(x) = rho bold(x), $
    $ bold(y)^T A = rho bold(y)^T. $

    3. Every other eigenvalue $lambda$ of $A$ satisfies
    $ |lambda| < rho. $

    4. Most importantly, the powers of $A$, after normalization by $rho^n$, converge:
    $ lim_(n -> infinity) A^n / rho^n
        = (bold(x) bold(y)^T)/(bold(y)^T bold(x)). $

    By the assumption in the question, some power of $M$ has strictly positive entries.
    Therefore, $M$ is primitive, and so is $M^T$.
    We already established that
    $ M bold(1) = bold(1). $
    Thus, $1$ is an eigenvalue of $M$.
    Since $M$ is a stochastic matrix, its spectral radius is exactly $1$.
    To see this, observe that
    $ M bold(1) = bold(1) $
    gives $rho(M) >= 1$, while the maximum absolute row sum of $M$ is $1$, giving $rho(M) <= 1$.
    Hence,
    $ rho(M) = 1. $
    The same holds for $M^T$, since a matrix and its transpose have the same eigenvalues.
    We also know that
    $ M^T bold(pi) = bold(pi). $
    Therefore, for $M^T$:
    - The Perron eigenvalue is $rho = 1$.
    - Its right Perron eigenvector is $bold(pi)$.
    - Its left Perron eigenvector is $bold(1)$, since

    $ bold(1)^T M^T
        = (M bold(1))^T
        = bold(1)^T. $

    We can now apply the convergence theorem to $A = M^T$.
    It gives
    $ lim_(ell -> infinity) (M^T)^ell
    = (bold(pi) bold(1)^T) /
        (bold(1)^T bold(pi)). $

    But the entries of $bold(pi)$ sum to one, so
    $ bold(1)^T bold(pi) = 1. $
    Consequently,
    #boxed[$lim_(ell -> infinity) (M^T)^ell = bold(pi) bold(1)^T$]

    Taking the transpose of both sides, we obtain the corresponding limit for $M$:
    #boxed[$lim_(ell -> infinity) M^ell = bold(1) bold(pi)^T$]

    Let $bold(p)(ell)$ denote the column vector containing the probabilities of being at each vertex after $ell$ steps:
    $ bold(p)(ell) =
    (p_1(ell), p_2(ell), ..., p_p(ell))^T. $
    By the definition of the transition probability matrix, the probability distribution evolves according to
    $ bold(p)(ell+1) = M^T bold(p)(ell). $
    Applying this relation repeatedly,
    $ bold(p)(ell) = (M^T)^ell bold(p)(0). $
    Using the matrix limit established in the previous section,
    $ lim_(ell -> infinity) bold(p)(ell)
    = bold(pi) bold(1)^T bold(p)(0). $
    Now, regardless of the starting vertex, the initial probability vector has exactly one entry equal to $1$ and all other entries equal to $0$.
    Therefore,
    $ bold(1)^T bold(p)(0) = 1. $
    It follows that
    $ lim_(ell -> infinity) bold(p)(ell)
    = bold(pi) * 1
    = bold(pi). $
    Thus, the probability distribution converges to the stationary distribution.

    Recall that the $k$-th component of the stationary distribution is
    $ pi_k = d_k/D. $
    Since the probability vector converges to $bold(pi)$, its $k$-th component also converges to $pi_k$.
    Therefore,
    #boxed[$lim_(ell -> infinity) p_k(ell) = d_k/D$]
]


#exercise[
    (a) Let $G$ be a finite graph (allowing loops and multiple edges).
    Suppose that there is some integer $ell > 0$ such that the number
    of walks of length $ell$ from any fixed vertex $u$ to any fixed
    vertex $v$ is independent of $u$ and $v$.
    Show that $G$ has the same number $k$ of edges between any two
    vertices (including $k$ loops at each vertex).

    (b) Let $G$ be a finite graph (allowing loops and multiple edges)
    with the following property. There is some integer $ell > 0$
    such that if we start at any vertex of $G$ and do a random walk
    (in the sense of the text) for $ell$ steps, then we are equally
    likely to be at any vertex.
    In other words, if $G$ has $p$ vertices, the probability that
    the walk ends at vertex $v$ is exactly $1/p$ for any $v$.
    Show that we have the same conclusion as in (a), i.e., $G$ has
    the same number $k$ of edges between any two vertices.
]

#solution[
    == (a)
    Let $A(G)$ be the adjacency matrix of $G$. Given conditions tell us that
    $exists ell$ such that $A(G)^ell = c J$ for some $c$, where $J$ is the 
    matrix with each entry as one. CR factorisation tells us that $A(G)^ell$ can be written as $a a^T$
    for some column vector $a$. Then $A(G)^ell = (a^T a)^(ell-1) A = c J$. So $A(G) = d J$ for some $j$.

    == (b) 
    Let $M$ be the probability matrix. Then given conditions tell us that
    $exists ell$ such that $M^ell = c J$ for some $c$, where $J$ is the 
    matrix with each entry as one. Use the same argument as above.
]


#exercise[
    (a) Let $P(x)$ be a nonzero polynomial with real coefficients. Show that the following two conditions are equivalent.
    - There exists a nonzero polynomial $Q(x)$ with real coefficients such that all coefficients of $P(x)Q(x)$ are nonnegative.
    - There does not exist a real number $a > 0$ such that $P(a) = 0$.

    (b) Let $G$ be a connected finite graph, and let $M$ be the probability matrix defined by (3.1). 
    Show that the following two conditions are equivalent.
    - There exists a probability distribution $P$ on $NN$ (so $P(k)$ is the probability of choosing 
    $k in NN$) such that if we first choose $k$ from the distribution $P$ and then start at any vertex 
    of $G$ and walk exactly $k$ steps according to the random walk described in the text, then we are 
    equally likely to be at any vertex of $G$.
    - The graph $G$ is regular, and no positive real number except $1$ is an eigenvalue of $M$.
]

#solution[
    == (a)
    *($1 arrow.r 2$)*

    Suppose there exists a nonzero polynomial $Q(x)$ such that
    all coefficients of $P(x)Q(x)$ are nonnegative.
    Assume, for contradiction, that there exists a real number
    $a > 0$ such that $P(a) = 0$.
    Then
    $
    (P Q)(a) = P(a)Q(a) = 0.
    $
    Write
    $
    P(x)Q(x) = sum_(j=0)^n c_j x^j,
    $
    where $c_j >= 0$ for every $j$.
    Since $a > 0$, we have $c_j a^j >= 0$ for every $j$.
    Consequently,
    $
    sum_(j=0)^n c_j a^j = 0
    $
    implies that every term must be zero. Hence
    $c_j = 0$ for all $j$.
    Thus $P(x)Q(x)$ is the zero polynomial. However, the
    product of two nonzero polynomials over $RR$ cannot be
    the zero polynomial. This is a contradiction.
    Therefore, $P(x)$ has no positive real roots.

    *($2 arrow.r 1$)*
    Credit:- #link("https://math.stackexchange.com/questions/1547305/property-of-a-polynomial-with-no-positive-real-roots")[Click Here]

    Suppose that $P(x)$ has no positive real roots.
    Let $m$ be the smallest exponent of $x$ having a nonzero
    coefficient in $P(x)$. We can write
    $
    P(x) = x^m R(x),
    $
    where $R(0) != 0$.

    Since $P(x)$ has no positive real roots, neither does
    $R(x)$.

    By continuity and the intermediate value theorem,
    $R(x)$ has a constant sign on $[0, oo)$.
    Replacing $R(x)$ by $-R(x)$ if necessary, we may assume
    that
    $
    R(x) > 0 quad "for all" x >= 0.
    $

    We now use the following lemma.

    *Lemma (Pólya).*
    Let
    $
    f(x) = sum_(j=0)^d f_j x^j
    $
    be a polynomial that is strictly positive on $[0, oo)$.
    Then, for a sufficiently large integer $N$, all the
    coefficients of
    $
    (1+x)^N f(x)
    $
    are strictly positive.

    *Proof of the lemma.*

    Suppose, to the contrary, that there are infinitely many
    pairs of integers $(k_i, N_i)$, with $N_i -> oo$, such
    that the coefficient of $x^(k_i)$ in
    $(1+x)^(N_i) f(x)$ is nonpositive.
    Since
    $
    0 <= k_i <= N_i + d,
    $
    the sequence $k_i/N_i$ is bounded.

    Passing to a subsequence, we may assume that
    $
    lim_(i -> oo) k_i/N_i = alpha
    $
    for some $alpha in [0, 1]$.

    If $alpha = 1$, replace $f(x)$ by its reversal
    $
    tilde(f)(x) = x^d f(1/x)
    = sum_(j=0)^d f_(d-j) x^j.
    $

    The coefficient of $x^(k_i)$ in
    $(1+x)^(N_i) f(x)$ equals the coefficient of
    $x^(N_i+d-k_i)$ in
    $(1+x)^(N_i) tilde(f)(x)$.

    Thus the limiting ratio becomes $1-alpha = 0$.
    Therefore, after this replacement if necessary, we may
    assume that
    $
    0 <= alpha < 1.
    $

    The coefficient of $x^(k_i)$ in
    $(1+x)^(N_i) f(x)$ is
    $
    sum_(j=0)^d f_j binom(N_i, k_i-j).
    $

    Factoring out $binom(N_i, k_i)$, we obtain
    $
    binom(N_i, k_i)
    sum_(j=0)^d f_j
    frac(binom(N_i, k_i-j), binom(N_i, k_i)).
    $

    Since the coefficient is nonpositive and
    $binom(N_i, k_i) > 0$, it follows that
    $
    sum_(j=0)^d f_j
    frac(binom(N_i, k_i-j), binom(N_i, k_i))
    <= 0.
    $

    Here, a binomial coefficient with a negative lower
    index is interpreted as zero.

    For each fixed $j$, we have
    $
    frac(binom(N_i, k_i-j), binom(N_i, k_i))
    =
    frac(
    k_i(k_i-1) dots (k_i-j+1),
    (N_i-k_i+1)(N_i-k_i+2) dots (N_i-k_i+j)
    ).
    $

    Taking the limit as $i -> oo$, we obtain
    $
    lim_(i -> oo)
    frac(binom(N_i, k_i-j), binom(N_i, k_i))
    =
    ( alpha / (1-alpha) )^j.
    $

    For $j=0$, the ratio is identically $1$. For $j > 0$,
    the same limit holds when $alpha = 0$, with the limit
    equal to zero.

    Since the sum contains only finitely many terms, we can
    take the limit term by term:

    $
    lim_(i -> oo)
    sum_(j=0)^d f_j
    frac(binom(N_i, k_i-j), binom(N_i, k_i))
    =
    sum_(j=0)^d f_j
    ( alpha / (1-alpha) )^j.
    $

    By the definition of $f(x)$, the right-hand side is
    $
    f( alpha / (1-alpha) ).
    $

    Since $0 <= alpha < 1$, we have
    $alpha/(1-alpha) >= 0$. By the positivity of $f$,
    $
    f( alpha / (1-alpha) ) > 0.
    $

    This contradicts the fact that every term of the
    sequence of sums is nonpositive.

    Therefore, for sufficiently large $N$, all coefficients
    of $(1+x)^N f(x)$ are strictly positive.

    This proves the lemma.

    #v(0.5em)


    Apply Pólya's lemma to $R(x)$. There exists a sufficiently
    large integer $N$ such that all coefficients of
    $
    (1+x)^N R(x)
    $
    are strictly positive.

    Recall that $P(x) = x^m R(x)$, up to the possible
    change of sign made earlier.

    Choose
    $
    Q(x) =
    cases(
    (1+x)^N, & "if " P(x) = x^m R(x),
    -(1+x)^N, & "if " P(x) = -x^m R(x).
    )
    $

    Then
    $
    P(x)Q(x) = x^m (1+x)^N R(x).
    $

    Since all coefficients of $(1+x)^N R(x)$ are strictly
    positive, and multiplication by $x^m$ merely shifts
    the coefficients, all coefficients of $P(x)Q(x)$
    are nonnegative.

    Furthermore, $Q(x)$ is clearly a nonzero polynomial.

    Thus condition (1) holds.

    == (b) 
    *($1 arrow.r 2$)*

    Assume that there exists a probability distribution $P$ on $NN$ such that choosing 
    a random number of steps according to $P$ results in a uniform distribution over the 
    vertices, regardless of the starting vertex.

    If we start at vertex $v_i$, the probability distribution after exactly $k$ steps is given by the $i$-th row of $M^k$.
    Since the number of steps is chosen according to the probability distribution $P$, the resulting transition matrix is
    $ A = sum_(k=1)^infinity P(k) M^k. $
    By the assumption, regardless of the starting vertex, the probability of ending at each vertex is $1/n$.
    Therefore,
    #boxed[$A = 1/n J$]

    Recall that the stationary distribution of a random walk on an undirected connected graph is
    $ pi_i = d_i / D, $
    where $d_i$ is the degree of vertex $v_i$ and $D$ is the sum of all degrees.
    Writing the stationary distribution as a row vector,
    $ bold(pi)^T M = bold(pi)^T. $
    Consequently,
    $ bold(pi)^T M^k = bold(pi)^T $
    for every positive integer $k$.
    Now,
    $
    bold(pi)^T A
    &= bold(pi)^T sum_(k=1)^infinity P(k) M^k \
    &= sum_(k=1)^infinity P(k) bold(pi)^T M^k \
    &= sum_(k=1)^infinity P(k) bold(pi)^T \
    &= bold(pi)^T sum_(k=1)^infinity P(k) \
    &= bold(pi)^T.
    $

    But we know that $A = J/n$. Therefore,
    $ bold(pi)^T = bold(pi)^T J / n. $
    Since the entries of $bold(pi)$ sum to $1$,
    $ bold(pi)^T J = (1, 1, ..., 1). $
    Hence,
    $ bold(pi)^T = (1/n, 1/n, ..., 1/n). $
    It follows that
    $ d_i / D = 1/n $
    for every vertex $v_i$.
    Therefore,
    $ d_i = D/n $
    for every $i$.
    Thus, all vertices have the same degree, and hence
    #boxed[$G$ is regular]

    Suppose, for contradiction, that $M$ has a positive real eigenvalue $lambda != 1$.
    Let $bold(x) != bold(0)$ be a corresponding eigenvector:
    $ M bold(x) = lambda bold(x). $
    Since $G$ is regular, its stationary distribution is uniform. Thus,
    $ bold(pi)^T = 1/n bold(1)^T, $
    where $bold(1)$ denotes the column vector of all ones.
    Using the stationary distribution property,
    $
    bold(pi)^T M bold(x)
    &= bold(pi)^T bold(x).
    $
    But $M bold(x) = lambda bold(x)$, so
    $ lambda bold(pi)^T bold(x) = bold(pi)^T bold(x). $
    Since $lambda != 1$,
    $ bold(pi)^T bold(x) = 0. $
    Therefore,
    $ bold(1)^T bold(x) = 0. $
    Now define the probability generating function
    $ f(x) = sum_(k=1)^infinity P(k) x^k. $
    Using the definition of $A$ and the eigenvalue equation,
    $
    A bold(x)
    &= sum_(k=1)^infinity P(k) M^k bold(x) \
    &= sum_(k=1)^infinity P(k) lambda^k bold(x) \
    &= f(lambda) bold(x).
    $

    However, since $A = J/n$,
    $
    A bold(x)
    &= 1/n J bold(x) \
    &= 1/n bold(1) (bold(1)^T bold(x)) \
    &= bold(0).
    $

    Consequently,
    $ f(lambda) bold(x) = bold(0). $
    Since $bold(x) != bold(0)$, we must have
    $ f(lambda) = 0. $
    But
    $ f(lambda) = sum_(k=1)^infinity P(k) lambda^k > 0, $
    because $lambda > 0$, $P(k) >= 0$, and at least one $P(k)$ is strictly positive.
    This is a contradiction.
    Therefore, no positive real eigenvalue other than $1$ exists.
    Hence, condition (2) holds.

    == Direction 2: (2) implies (1)

    Now assume that $G$ is regular and that $1$ is its only positive real eigenvalue.
    We need to construct a probability distribution $P$ satisfying condition (1).

    Since $G$ is undirected and regular, the probability matrix $M$ is a real symmetric matrix.
    Therefore, all its eigenvalues are real, and $M$ is diagonalizable.
    Let the distinct eigenvalues of $M$, other than $1$, be
    $ lambda_1, lambda_2, ..., lambda_m. $
    Define the polynomial
    $ h(x) = product_(i=1)^m (x - lambda_i). $
    By our assumption, none of the $lambda_i$ is positive.
    Therefore, $h(x)$ has no positive real roots.

    Recall the result proved in part (a):
    Applying this result to $h(x)$, there exists a nonzero polynomial $q(x)$ such that
    $ h(x) q(x) = sum_(k=0)^r c_k x^k, $
    where
    $ c_k >= 0 $
    for every $k$.
    Since $h(1) != 0$ and $q(x)$ is nonzero, we have
    $ h(1)q(1) = sum_(k=0)^r c_k > 0. $
    Thus, the product has a strictly positive value at $x=1$.
    To ensure that our probability distribution is supported on positive integers, multiply the polynomial by $x$.
    Define
    $ g(x) = x h(x)q(x). $
    Then
    $ g(x) = sum_(k=1)^(r+1) c_(k-1)x^k. $
    All coefficients remain nonnegative, and
    $ g(1) = sum_(k=0)^r c_k > 0. $

    Define
    $ P(k) = cases(
    c_(k-1)/g(1), & 1 <= k <= r+1,
    0, & "otherwise".
    ) $

    Clearly,
    $ P(k) >= 0. $
    Furthermore,
    $
    sum_(k=1)^infinity P(k)
    &= 1/g(1) sum_(k=1)^(r+1) c_(k-1) \
    &= g(1)/g(1) \
    &= 1.
    $
    Thus, $P$ is a valid probability distribution.
    Its probability generating polynomial is
    $ f(x) = sum_(k=1)^infinity P(k)x^k. $
    By construction,
    $ f(x) = g(x)/g(1). $
    In particular,
    $ f(1) = 1. $
    Also, since $g(x)$ contains the factor $h(x)$,
    $ f(lambda_i) = 0 $
    for every eigenvalue $lambda_i != 1$.

    We now show that the constructed probability distribution satisfies the required condition.
    Since $M$ is real symmetric, it has an orthonormal eigenbasis.
    Also, because $G$ is connected and $M$ is stochastic, the eigenvalue $1$ has multiplicity one.
    Since $G$ is regular, its corresponding normalized eigenvector is
    $
    bold(u) = 1/sqrt(n)
    mat(
    1;
    1;
    dots.c;
    1
    ).
    $
    Let the remaining orthonormal eigenvectors be
    $ bold(u)_2, bold(u)_3, ..., bold(u)_n, $
    with corresponding eigenvalues
    $ lambda_2, lambda_3, ..., lambda_n. $
    By the spectral decomposition,
    $
    M
    &= bold(u) bold(u)^T \
    & quad + sum_(i=2)^n lambda_i bold(u)_i bold(u)_i^T.
    $
    Applying the polynomial $f$ to both sides gives

    $
    f(M)
    &= f(1) bold(u) bold(u)^T \
    & quad + sum_(i=2)^n f(lambda_i)
    bold(u)_i bold(u)_i^T.
    $

    But we constructed $f$ such that
    $ f(1) = 1 $
    and
    $ f(lambda_i) = 0 $
    for every $i >= 2$.
    Therefore,
    $ f(M) = bold(u) bold(u)^T. $
    Substituting the value of $bold(u)$,
    $
    f(M)
    &= 1/n
    mat(
    1;
    1;
    dots.c;
    1
    )
    mat(
    1, 1, dots.c, 1
    ) \
    &= 1/n J.
    $

    Hence,
    #boxed[$f(M) = 1/n J$]
    On the other hand, by the definition of $f$,
    $ f(M) = sum_(k=1)^infinity P(k) M^k. $
    Consequently,
    #boxed[$sum_(k=1)^infinity P(k) M^k = 1/n J$]
    This means that if we choose $k$ according to the probability distribution $P$ and then 
    perform exactly $k$ steps of the random walk, the probability of ending at every vertex is $1/n$, regardless of the starting vertex.
    Thus, condition (1) holds.
]


#exercise[
    Fix $0 <= p <= 1$. Start at the vertex $(0, 0, ..., 0)$ of the $n$-cube $C_n$. Walk along 
    the edges of the cube according to the following rule: after each unit of time, either 
    stay where you are with probability $p$ or step to a neighboring vertex randomly (uniformly). 
    Thus, the probability of stepping to a particular neighboring vertex is $(1-p)/n$. Find a 
    formula for the probability $P(ell)$ that after $ell$ units of time you are again at 
    $(0, 0, ..., 0)$. For instance, $P(0) = 1$ and $P(1) = p$. Express your formula as a finite sum.
]

#solution[
    At each unit of time:
    - With probability $p$, we stay at the current vertex.
    - With probability $1-p$, we move to a uniformly chosen neighboring vertex.
    - Each move changes exactly one coordinate by flipping it.

    To return to the origin, each coordinate must be flipped an even number of times.
    Suppose exactly $j$ of the $ell$ steps are actual moves. The remaining $ell-j$ steps are stays.
    The probability of choosing which steps are moves is
    $
    binom(ell, j) (1-p)^j p^(ell-j).
    $

    Conditional on making $j$ moves, each move chooses one of the $n$ coordinates uniformly.
    We know that the number of such sequences is
    $
    1/2^n sum_(r=0)^n binom(n,r) (n-2r)^j.
    $
    Therefore, the conditional probability of returning to the origin after $j$ moves is
    $
    1/(2^n n^j) sum_(r=0)^n binom(n,r) (n-2r)^j.
    $

    Summing over all possible numbers $j$ of actual moves gives
    $
    P(ell) =
    sum_(j=0)^ell
    binom(ell,j) p^(ell-j) (1-p)^j
    1/(2^n n^j)
    sum_(r=0)^n binom(n,r)(n-2r)^j.
    $
    Rearranging the sums, we obtain
    $
    P(ell) =
    1/2^n sum_(r=0)^n binom(n,r)
    sum_(j=0)^ell binom(ell,j)
    p^(ell-j)
    ((1-p)(n-2r)/n)^j.
    $

    Applying the binomial theorem,
    $
    P(ell) =
    1/2^n sum_(r=0)^n binom(n,r)
    (p + ((1-p)(n-2r))/n)^ell.
    $
    Hence, the required formula is
    $
    boxed(
    P(ell) = 1/2^n sum_(r=0)^n binom(n,r)
    (p + (1-p)(n-2r)/n)^ell
    )
    $
]


#exercise[
    This problem is not directly related to the text but is a classic problem with a very clever elegant solution.
    Let $G$ be the graph with vertex set $Z_n$ (the integers modulo $n$), with an edge between $i$ and $i+1$ for 
    all $i in Z_n$. Hence $G$ is just an $n$-cycle.
    Start at vertex $0$ and do a random walk as in the text, so from vertex $i$ walk to $i-1$ or $i+1$ with probability $1/2$ each.
    For each $i in Z_n$, find the probability that vertex $i$ is the last vertex to be visited for the first time. 
    In other words, at the first time we arrive at vertex $i$, we have visited all the other vertices at least once each.
    For instance, $p_0=0$ (if $n>1$), since vertex $0$ is the first vertex to be visited.
]

#solution[
    Remove vertex $i$ temporarily. The remaining graph is a path containing $n-1$ vertices:
    $
    i+1, i+2, ..., i-1
    $
    where indices are taken modulo $n$.
    For vertex $i$ to be the last vertex visited for the first time, the walk must visit every vertex of this path before returning to $i$.
    In particular, it must visit both endpoints $i+1$ and $i-1$ before visiting $i$.
    The walk will reach one of these two endpoints first. Suppose, without loss of generality, that it reaches $i-1$ first.
    We now calculate the probability that, starting from $i-1$, the walk reaches $i+1$ before returning to $i$.

    Number the vertices along the path from $i$ to $i+1$ as
    $
    0, 1, 2, ..., n-1,
    $
    where:
    - Vertex $0$ represents $i$.
    - Vertex $1$ represents $i-1$.
    - Vertex $n-1$ represents $i+1$.
    Let $f(k)$ denote the probability of reaching vertex $n-1$ before vertex $0$, starting from vertex $k$.
    Clearly, the boundary conditions are
    $
    f(0)=0, quad f(n-1)=1.
    $
    For $1 <= k <= n-2$, the random walk moves to either neighboring vertex with probability $1/2$. Hence,
    $
    f(k)=1/2 f(k-1)+1/2 f(k+1).
    $
    Rearranging,
    $
    f(k+1)-f(k)=f(k)-f(k-1).
    $
    Thus, the successive differences are constant. Therefore, $f(k)$ is a linear function of $k$.
    Using the boundary conditions, we get
    $
    f(k)=k/(n-1).
    $

    Starting from vertex $i-1$, we are at position $1$.
    Therefore, the probability of reaching $i+1$ before returning to $i$ is
    $
    f(1)=1/(n-1).
    $
    The same argument applies if the walk reaches $i+1$ first.
    Since one of these two endpoints must be reached first, whichever endpoint is reached first, 
    the probability of reaching the other before returning to $i$ is $1/(n-1)$.
]


#exercise[
    (a) Show that if $u$ and $v$ are two vertices of a connected graph $G$, then we need
    not have $H(u,v) = H(v,u)$, where $H$ denotes access time. What if $G$ is
    also assumed to be regular?

    (b) For each $n >= 1$, what is the maximum possible value of
    $H(u,v)-H(v,u)$ for two vertices $u$, $v$ of a connected simple graph with
    $n$ vertices?
]

#solution[
    == (a)
    A simple example is a *3-regular (cubic) graph on 8 vertices* formed by taking two copies 
    of $K_4 - e$ (a complete graph on 4 vertices with one edge removed) and connecting them with two bridge edges.
    Label the vertices of the two copies as ${a_1, b_1, c_1, d_1}$ and ${a_2, b_2, c_2, d_2}$:
    - *Copy 1:* Add all edges except $(c_1, d_1)$.
    - *Copy 2:* Add all edges except $(c_2, d_2)$.
    - *Connecting edges:* Add $(c_1, c_2)$ and $(d_1, d_2)$.

    Every vertex has degree $3$ (for example, $a_1$ connects to $b_1, c_1, d_1$, and $c_1$ connects 
    to $a_1, b_1, c_2$), so the graph is *3-regular*.

    Let $h_x = H(x, c_1)$ be the expected hitting time from vertex $x$ to $c_1$. By symmetry, 
    $h_(b_1) = h_(a_1)$ and $h_(b_2) = h_(a_2)$. Setting up the first-step equations $h_x = 1 + 1/3 sum_(y ~ x) h_y$:

    + $h_(a_1) = 1 + 1/3 (h_(a_1) + 0 + h_(d_1))$
    + $h_(d_1) = 1 + 1/3 (h_(a_1) + h_(a_1) + h_(d_2))$
    + $h_(c_2) = 1 + 1/3 (0 + h_(a_2) + h_(a_2))$
    + $h_(d_2) = 1 + 1/3 (h_(d_1) + h_(a_2) + h_(a_2))$
    + $h_(a_2) = 1 + 1/3 (h_(a_2) + h_(c_2) + h_(d_2))$

    Solving this system yields:
    - $h_(a_1) = 6$, $h_(d_1) = 9$, $h_(c_2) = 9$, $h_(d_2) = 12$, $h_(a_2) = 12$.

    Thus:
    $ H(a_1, c_1) = 6 $


    Let $g_x = H(x, a_1)$. By symmetry, $g_(d_1) = g_(c_1)$, $g_(d_2) = g_(c_2)$, and $g_(b_2) = g_(a_2)$. The first-step equations are:
    + $g_(b_1) = 1 + 1/3 (0 + g_(c_1) + g_(c_1))$
    + $g_(c_1) = 1 + 1/3 (0 + g_(b_1) + g_(c_2))$
    + $g_(c_2) = 1 + 1/3 (g_(c_1) + g_(a_2) + g_(a_2))$
    + $g_(a_2) = 1 + 1/3 (g_(a_2) + g_(c_2) + g_(c_2))$
    From (4), $g_(a_2) = g_(c_2) + 3/2$. Substituting into (3) gives $g_(c_2) = g_(c_1) + 6$. Substituting both this and (1) into (2):
    $ g_(c_1) = 1 + 1/3 ((1 + 2/3 g_(c_1)) + (g_(c_1) + 6)) = 10/3 + 5/9 g_(c_1) $
    $ 4/9 g_(c_1) = 10/3 ==> g_(c_1) = 7.5 $
    Thus:
    $ H(c_1, a_1) = 7.5 != 6 = H(a_1, c_1) $


== (b)
    Genuinely no idea.
]


#exercise[
    Let $u$ and $v$ be distinct vertices of the
    complete graph $K_n$. Show that
    $ H(u,v) = n-1 $
]

#solution[
    By symmetry of the complete graph $K_n$, let
    $H(i,j) = h$ for all distinct vertices $i,j$.
    $ H(i,j) = 1 + 1/(n-1) sum_(k != i,j) H(k,j) $
    Since $H(j,j) = 0$ and
    $H(k,j) = h$ for every $k != j$, we get
    $ h = 1 + (n-2)/(n-1) h $
    Therefore,
    $ h - (n-2)/(n-1) h = 1 $
    $ h/(n-1) = 1 $
    Hence,
    $ H(u,v) = n-1 $
]


#exercise[
    Let $P_n$ be the graph with vertices
    $v_1, ..., v_n$ and an edge between $v_i$
    and $v_(i+1)$ for all $1 <= i <= n-1$.
    Show that
    $ H(v_1, v_n) = (n-1)^2 $
    What about $H(v_i, v_j)$ for any $i != j$?
    What if we also have an edge between $v_1$
    and $v_n$?
]

#solution[
    == 1. Showing that $H(v_1,v_n) = (n-1)^2$
    Let $h_i = H(v_i,v_n)$.
    Clearly, $h_n = 0$.
    At vertex $v_1$, the walk must move to $v_2$.
    Therefore,
    $ h_1 = 1 + h_2 $
    For $2 <= i <= n-1$, using first-step analysis,
    $ h_i = 1 + 1/2 h_(i-1) + 1/2 h_(i+1) $
    Rearranging,
    $ h_i - h_(i+1) = h_(i-1) - h_i + 2 $
    Since $h_1-h_2=1$, we get
    $ h_i - h_(i+1) = 2i-1 $

    Therefore,
    $ H(v_1,v_n) = h_1-h_n $
    $ = sum_(i=1)^(n-1) (2i-1) $
    $ = (n-1)^2 $

    == 2. Finding $H(v_i,v_j)$ for any $i != j$
    We consider two cases.
    *Case 1: $i < j$*
    Using the same first-step analysis, we obtain
    $ h_k - h_(k+1) = 2k-1 $
    Since $h_j=0$,
    $ H(v_i,v_j) = sum_(k=i)^(j-1) (2k-1) $
    $ = (j-1)^2 - (i-1)^2 $
    $ = (j-i)(i+j-2) $

    *Case 2: $i > j$*
    Similarly, considering the walk from the
    right endpoint, we obtain
    $ H(v_i,v_j) = sum_(k=j+1)^i (2(n-k)+1) $
    $ = (i-j)(2n-i-j) $

    == 3. Adding an edge between $v_1$ and $v_n$
    Now the graph becomes a cycle $C_n$.
    Let $d$ be the number of edges along one
    of the two paths between $v_i$ and $v_j$.
    Let $h_k = H(v_k,v_j)$, where the vertices
    are numbered cyclically starting from $v_j$.
    Clearly,
    $h_0 = 0$ and $h_n = 0$.
    $ h_k = 1 + 1/2 h_(k-1) + 1/2 h_(k+1) $
    Rearranging,
    $ h_(k+1) - h_k = h_k - h_(k-1) - 2 $
    Let
    $ a_k = h_k - h_(k-1) $
    Then,
    $ a_(k+1) = a_k - 2 $
    Therefore,
    $ a_k = a_1 - 2(k-1) $
    Summing the successive differences,
    $ h_k = sum_(r=1)^k a_r $
    $ = sum_(r=1)^k (a_1 - 2(r-1)) $
    $ = k a_1 - k(k-1) $
    Since $h_n=0$,
    $ 0 = n a_1 - n(n-1) $
    Thus,
    $ a_1 = n-1 $
    Substituting,
    $ h_k = k(n-1) - k(k-1) $
    Therefore,
    $ h_k = k(n-k) $
]


#exercise[
    Let $K_(m,n)$ be a complete bipartite graph with vertex
    bipartition $(A_1, A_2)$, where $|A_1| = m$ and
    $|A_2| = n$.
    Find the access time $H(u,v)$ between every pair of
    distinct vertices.
    There are two inequivalent cases: both vertices lie in
    the same partition set, or they lie in different
    partition sets.
]

#solution[
    Define the following four quantities:
    - $a_1 = H(u,v)$ when both $u,v in A_1$.
    - $a_2 = H(u,v)$ when both $u,v in A_2$.
    - $a_3 = H(u,v)$ when $u in A_1$ and $v in A_2$.
    - $a_4 = H(u,v)$ when $u in A_2$ and $v in A_1$.

    The corresponding recurrence relations are:
    $ a_1 = 1 + a_4 $
    $ a_2 = 1 + a_3 $
    $ a_3 = 1 + ((n-1)/n) a_2 $
    $ a_4 = 1 + ((m-1)/m) a_1 $

    After solving these equations, 
    The access times between every pair of distinct
    vertices in $K_(m,n)$ are:
    #align(center)[
    $ a_1 = 2m $
    $ a_2 = 2n $
    $ a_3 = 2n - 1 $
    $ a_4 = 2m - 1 $
    ]
]


#exercise[
    For any three vertices $u, v, w$ of a graph $G$, show that
    $H(u, v) + H(v, w) + H(w, u)= H(u, w) + H(w, v) + H(v, u)$
]

#solution[
    Let $G$ be a finite, connected, undirected graph.
    Let $A$ be its adjacency matrix and $D$ be its diagonal degree matrix.
    The graph Laplacian is defined as
    $ L = D - A $
    Let $d$ denote the degree vector, whose entries are the degrees of the corresponding vertices:
    $ d = (d(v_1),d(v_2),...,d(v_n))^T $
    Also, define the volume of the graph as
    $ "vol"(G) = sum_(x in V(G)) d(x) = 2|E(G)| $

    For a fixed target vertex $v$, define
    $ h_v(x) = H(x,v) $
    By the first-step equation, for $x != v$,
    $ H(x,v) = 1 + 1/d(x) sum_(y ~ x) H(y,v) $
    Multiplying by $d(x)$,
    $ d(x)H(x,v) - sum_(y ~ x) H(y,v) = d(x) $

    At the target vertex $v$, we know that
    $ H(v,v) = 0 $
    Therefore, in matrix form,
    $ L h_v = d - "vol"(G)e_v $
    where $e_v$ is the unit vector corresponding to vertex $v$.

    Since $G$ is connected, the Laplacian $L$ has rank $n-1$.
    Its Moore-Penrose pseudoinverse is denoted by $L^+$.
    We use the properties
    $ L L^+ = L^+ L = I - 1/n J $
    and
    $ L^+ L L^+ = L^+ $
    where $J$ is the all-ones matrix.
    Multiplying the equation
    $ L h_v = d - "vol"(G)e_v $
    by $L^+$ gives
    $ L^+ L h_v = L^+ d - "vol"(G)L^+ e_v $
    Since $L^+L = I - 1/n J$, we obtain
    $ h_v - 1/n J h_v = L^+ d - "vol"(G)L^+ e_v $
    The term $1/n J h_v$ is a constant vector. Hence, for some constant $c_v$,
    $ h_v = L^+ d - "vol"(G)L^+ e_v + c_v 1 $

    Since $H(v,v)=0$, consider the component corresponding to vertex $v$:
    $ 0 = (L^+ d)_v - "vol"(G)(L^+)_(v v) + c_v $
    Therefore,
    $ c_v = -(L^+ d)_v + "vol"(G)(L^+)_(v v) $
    Substituting this into the expression for $h_v$, its component corresponding to vertex $u$ becomes
    $ H(u,v) = (L^+ d)_u - (L^+ d)_v + "vol"(G)((L^+)_(v v) - (L^+)_(u v)) $

    Similarly, interchanging $u$ and $v$,
    $ H(v,u) = (L^+ d)_v - (L^+ d)_u + "vol"(G)((L^+)_(u u) - (L^+)_(v u)) $
    Subtracting,
    $
    H(u,v)-H(v,u)
    = 2(L^+ d)_u - 2(L^+ d)_v
    + "vol"(G)((L^+)_(v v)-(L^+)_(u u))
    $
    Since the graph Laplacian is symmetric, its pseudoinverse is also symmetric:
    $ (L^+)_(u v) = (L^+)_(v u) $
    Thus, the cross terms cancel.
    Rearranging,
    $
    H(u,v)-H(v,u)
    = (2(L^+ d)_u - "vol"(G)(L^+)_(u u))
    - (2(L^+ d)_v - "vol"(G)(L^+)_(v v))
    $

    Define the function
    $ F(x) = 2(L^+ d)_x - "vol"(G)(L^+)_(x x) $
    Therefore,
    $ H(u,v)-H(v,u) = F(u)-F(v) $

    Applying the above result to the three pairs of vertices, we get
    $ H(u,v)-H(v,u) = F(u)-F(v) $
    $ H(v,w)-H(w,v) = F(v)-F(w) $
    $ H(w,u)-H(u,w) = F(w)-F(u) $

    Adding all three equations,
    $
    H(u,v)-H(v,u)
    + H(v,w)-H(w,v)
    + H(w,u)-H(u,w)
    $
    $
    = F(u)-F(v)+F(v)-F(w)+F(w)-F(u)
    $

    All the terms on the right-hand side cancel, giving
    $ H(u,v)-H(v,u)+H(v,w)-H(w,v)+H(w,u)-H(u,w)=0 $
    Rearranging,
    $
    H(u,v)+H(v,w)+H(w,u)
    = H(u,w)+H(w,v)+H(v,u)
    $
]


#exercise[
    Let $k >= 0$ and let $u$ and $v$ be vertices of a graph $G$.
    Define the $k$-th binomial moment $H_k(u,v)$ of the access time as the average value 
    (expectation) of $binom(n,k)$, where $n$ is the number of steps that a random walk starting at $u$ takes to reach $v$ for the first time.
    Thus,
    $ H_k(u,v) = sum_(n>=1) binom(n,k) p_n $
    where $p_n$ is the probability that the random walk starting at $u$ reaches $v$ for the first time in exactly $n$ steps.
    Show that
    $ sum_(k>=0) H_k(u,v)x^k = ( (I_(p-1) - (x+1)M[v])^(-1) T[v])_u $
]

#solution[
    We have
    $ sum_(k>=0) H_k(u,v)x^k $
    Substituting the definition of $H_k(u,v)$,
    $ = sum_(k>=0) sum_(n>=1) binom(n,k) p_n x^k $
    Interchanging the order of summation,
    $ = sum_(n>=1) p_n sum_(k>=0) binom(n,k)x^k $
    By the binomial theorem,
    $ sum_(k=0)^n binom(n,k)x^k = (1+x)^n $
    Therefore,
    $ sum_(k>=0) H_k(u,v)x^k
    = sum_(n>=1) p_n(1+x)^n $

    The probability of reaching $v$ for the first time in exactly $n$ steps is
    $ p_n = (M[v]^(n-1)T[v])_u $
    Substituting this into the previous expression,
    $ sum_(n>=1) p_n(1+x)^n $
    $ = sum_(n>=1) (M[v]^(n-1)T[v])_u (1+x)^n $

    Taking $(1+x)$ outside,
    $ = (1+x) sum_(n>=1) (M[v]^(n-1)T[v])_u (1+x)^(n-1) $
    Putting $j=n-1$,
    $ = (1+x) sum_(j>=0) (M[v]^j T[v])_u (1+x)^j $
    Combining the powers of the matrix,
    $ = (1+x) (sum_(j>=0) ((1+x)M[v])^j T[v])_u $

    Recall the matrix geometric series identity:
    $ I + B + B^2 + B^3 + dots = (I-B)^(-1) $
    Taking
    $ B = (1+x)M[v] $
    we obtain
    $ sum_(j>=0) ((1+x)M[v])^j
    = (I_(p-1)-(1+x)M[v])^(-1) $

    Therefore,
    $ sum_(k>=0) H_k(u,v)x^k $
    $ = (1+x) ((I_(p-1)-(1+x)M[v])^(-1)T[v])_u $
]


#exercise[
    Generalizing Exercise 3.8 above, show that for any two distinct vertices $u,v$ of 
    the complete graph $K_n$, the $k$-th binomial moment of the access time is given by
    $ H_k(u,v) = (n-1)(n-2)^(k-1), quad k >= 1 $
    (When $n=2$ and $k=1$, we should set $0^0=1$.)
]

#solution[
    Since $K_n$ is symmetric, we can assume without loss of generality that the random 
    walk starts at vertex $1$ and reaches vertex $n$ for the first time.

    Let $p_l$ be the probability that a random walk starting at vertex $1$ reaches vertex 
    $n$ for the first time in exactly $l$ steps.
    To calculate $p_l$, we first calculate the probability that the random walk is at a vertex 
    other than $n$ after $l-1$ steps, without having visited $n$.
    The probability of moving from any vertex to another vertex in $K_n$ is $1/(n-1)$.
    Thus, we consider the transition matrix of $K_(n-1)$:
    $ M = 1/(n-1)(J-I) $
    where $J$ is the all-ones matrix of order $n-1$ and $I$ is the identity matrix of order $n-1$.

    We can write $M$ as
    $ M = ((n-2)/(n-1)) J/(n-1) - 1/(n-1)(I-J/(n-1)) $
    Since the two matrices $J/(n-1)$ and $I-J/(n-1)$ are complementary projection matrices, we obtain
    $
    M^l =
    ((n-2)/(n-1))^l J/(n-1)
    +
    (-1/(n-1))^l (I-J/(n-1))
    $
    Now, the probability of reaching vertex $n$ for the first time in exactly $l$ steps is obtained by summing the probabilities of being at each vertex other than $n$ after $l-1$ steps and multiplying by the probability $1/(n-1)$ of moving to vertex $n$.

    Therefore,
    $ p_l = 1/(n-1) sum_(j=1)^(n-1) (M^(l-1))_(1 j) $

    Substituting the expression for $M^(l-1)$,
    $ p_l = 1/(n-1) ((n-2)/(n-1))^(l-1) $

    By definition,
    $ H_k(1,n) = sum_(l>=1) binom(l,k) p_l $
    Substituting the value of $p_l$,
    $ H_k(1,n) = sum_(l>=1) binom(l,k) 1/(n-1) ((n-2)/(n-1))^(l-1) $
    Taking $1/(n-1)$ outside,
    $ = 1/(n-1) sum_(l>=1) binom(l,k) ((n-2)/(n-1))^(l-1) $
    Using the standard binomial series identity,
    $ sum_(l>=k) binom(l,k) x^l = x^k/(1-x)^(k+1) $
    we get
    $ sum_(l>=k) binom(l,k) x^(l-1) = x^(k-1)/(1-x)^(k+1) $
    Putting $x=(n-2)/(n-1)$,
    $
    H_k(1,n)
    = 1/(n-1)
    ((n-2)/(n-1))^(k-1)
    /
    (1-(n-2)/(n-1))^(k+1)
    $

    Simplifying,
    $
    = 1/(n-1)
    ((n-2)/(n-1))^(k-1)
    (n-1)^(k+1)
    $
    Therefore,
    #boxed[$H_k(1,n) = (n-1)(n-2)^(k-1)$]
]