#import "../templates/blocks.typ": exercise, solution
#let boxed(..args) = box(stroke: 0.6pt, inset: 3pt)[#args.pos().join[, ]]

#exercise[
    Let $I$ be an ideal in a ring $R$, and let
    $pi: R -> R\/I$ be the natural homomorphism.

    (a) Show that for every ideal $J$ of $R\/I$,
    $pi^(-1)(J)$ is an ideal of $R$ containing
    $I$, and for every ideal $J$ of $R$ containing
    $I$, $pi(J)$ is an ideal of $R\/I$.

    This sets up a natural one-to-one
    correspondence between the ideals of $R\/I$
    and the ideals of $R$ that contain $I$.

    (b) Show that $J$ is a radical ideal if and
    only if $J$ is radical. Similarly for prime
    and maximal ideals.

    (c) Show that $J$ is finitely generated if
    $J$ is. Conclude that $R\/I$ is Noetherian
    if $R$ is Noetherian. Any ring of the form
    $k[X_1, ..., X_n]\/I$ is Noetherian.
]


#solution[
== (a) Correspondence of ideals
Let $J$ be an ideal of $R\/I$.
We first show that $pi^(-1)(J)$ is an ideal
of $R$.
Since $pi$ is a ring homomorphism, if
$a,b in pi^(-1)(J)$, then
$pi(a-b) = pi(a)-pi(b) in J.$
Also, for every $r in R$,
$pi(r a) = pi(r)pi(a) in J.$
Hence, $pi^(-1)(J)$ is an ideal of $R$.
Furthermore, since $pi(I) = {0}$ and
$0 in J$, we have
$I subset.eq pi^(-1)(J).$
Conversely, let $J$ be an ideal of $R$
containing $I$.
We show that $pi(J)$ is an ideal of $R\/I$.
If $a,b in J$, then
$pi(a)-pi(b) = pi(a-b) in pi(J).$
For any $r+I in R\/I$ and $a in J$,
$ (r+I)pi(a) = pi(r a) in pi(J), $
since $J$ is an ideal of $R$.
Thus, $pi(J)$ is an ideal of $R\/I$.
We now show that these two operations are
inverses of each other.
For an ideal $J$ of $R\/I$, surjectivity
of $pi$ gives
$boxed(pi(pi^(-1)(J)) = J).$
For an ideal $J$ of $R$ containing $I$,
we have
$
pi^(-1)(pi(J))
= J + ker(pi)
= J + I
= J.
$
Therefore,
$boxed(pi^(-1)(pi(J)) = J).$
Hence, we obtain a one-to-one correspondence
$
{
"ideals of " R\/I
}
<-> {
"ideals of " R " containing " I
}.
$

== (b) 
Let $J$ be an ideal of $R\/I$, and put
$tilde(J) = pi^(-1)(J).$
== Radical
Suppose first that $J$ is radical.
Let $a in R$ such that $a^n in tilde(J)$.
Then
$pi(a^n) = pi(a)^n in J.$
Since $J$ is radical, we obtain
$pi(a) in J.$
Thus, $a in tilde(J)$, proving that
$tilde(J)$ is radical.
Conversely, suppose that $tilde(J)$
is radical.
Let $x in R\/I$ such that $x^n in J$.
Since $pi$ is surjective, there exists
$a in R$ such that
$x = pi(a).$
Then
$pi(a^n) = x^n in J.$
Therefore, $a^n in tilde(J)$.
Since $tilde(J)$ is radical, we obtain
$a in tilde(J).$
Consequently, $x = pi(a) in J$.
Thus, $J$ is radical.
== Prime
Suppose that $J$ is prime.
Let $a,b in R$ such that
$a b in tilde(J).$
Then
$pi(a)pi(b) = pi(a b) in J.$
Since $J$ is prime, either
$pi(a) in J quad "or" quad pi(b) in J.$
Hence,
$a in tilde(J) quad "or" quad b in tilde(J).$
Therefore, $tilde(J)$ is prime.
Conversely, suppose that $tilde(J)$ is
prime.
Let $x,y in R\/I$ such that
$x y in J.$
By surjectivity of $pi$, choose $a,b in R$
such that
$x = pi(a), quad y = pi(b).$
Then
$pi(a b) = x y in J.$
Thus, $a b in tilde(J)$.
Since $tilde(J)$ is prime, either
$a in tilde(J) quad "or" quad b in tilde(J).$
Consequently,
$x in J quad "or" quad y in J.$
Thus, $J$ is prime.
== Maximal
Recall that an ideal is maximal if and only
if its quotient ring is a field.
By the First Isomorphism Theorem,
$
(R\/I)\/J tilde.eq R\/tilde(J).
$
Therefore,
$
J " is maximal in " R\/I
<=> (R\/I)\/J " is a field"
$
$
<=> R\/tilde(J) " is a field"
$
$
<=> tilde(J) " is maximal in " R.
$
Hence,
$
boxed(
J " is maximal"
<=> tilde(J) " is maximal"
).
$

== (c) 
Suppose that $J$ is a finitely generated
ideal of $R$, say
$J = (a_1, ..., a_n).$
Since $pi$ is a ring homomorphism, we have
$
pi(J) = (pi(a_1), ..., pi(a_n)).
$
Therefore, $pi(J)$ is finitely generated.
Now suppose that $R$ is Noetherian.
Let $J$ be any ideal of $R\/I$.
By part (a), its inverse image
$tilde(J) = pi^(-1)(J)$
is an ideal of $R$ containing $I$.
Since $R$ is Noetherian, every ideal of $R$
is finitely generated. Thus, there exist
$a_1, ..., a_n in R$ such that
$tilde(J) = (a_1, ..., a_n).$
Applying $pi$, we obtain
$
J = pi(tilde(J))
  = (pi(a_1), ..., pi(a_n)).
$
Hence, every ideal of $R\/I$ is finitely
generated.
Finally, by the Hilbert Basis Theorem,
the polynomial ring
$k[X_1, ..., X_n]$
is Noetherian.
Since every quotient of a Noetherian ring
is Noetherian, we conclude that
$
boxed(
k[X_1, ..., X_n]\/I
" is Noetherian."
)
$
]