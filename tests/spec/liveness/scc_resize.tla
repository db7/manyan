---- MODULE scc_resize ----
\* tlaplus#1523: a cycle of 96 states, whose search grows TLC's table of
\* tableau nodes while it scans a component; <>[](x # 0) is violated.
EXTENDS Naturals
VARIABLE x
vars == <<x>>
Init == x = 0
Next == x' = (x + 1) % 96
Spec == Init /\ [][Next]_vars /\ WF_vars(Next)
Property == <>[](x # 0)
====
SPECIFICATION Spec
PROPERTY Property
CHECK_DEADLOCK FALSE
