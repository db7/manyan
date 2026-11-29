---- MODULE at_bound ----
\* @ cannot be bound, as by a quantifier (tlaplus#1153).
op == \A @ \in {1} : TRUE
====
