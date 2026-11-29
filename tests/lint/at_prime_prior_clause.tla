---- MODULE at_prime_prior_clause ----
\* The function the second clause updates has the first clause in it,
\* whose key is an action, so @' there primes an action.
VARIABLE v
op == [<<1>> EXCEPT ![v'] = 1, ![1] = @']
====
