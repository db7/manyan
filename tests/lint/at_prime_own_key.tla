---- MODULE at_prime_own_key ----
\* A clause's own path is not of the function it updates: @' stays an
\* action, though the key is one.
VARIABLE v
op == [<<1>> EXCEPT ![v'] = @']
====
