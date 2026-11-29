---- MODULE at_field ----
\* @ cannot select a record's field (tlaplus#1153).
r == [a |-> 1]
op == r.@
====
