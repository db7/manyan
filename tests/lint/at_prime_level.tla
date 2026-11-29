---- MODULE at_prime_level ----
\* @ is of the level of the function it updates: a is an action, so @'
\* primes an action (tlaplus#1153).
VARIABLE v
a[x \in {1}] == v'
op == [a EXCEPT ![1] = @']
====
