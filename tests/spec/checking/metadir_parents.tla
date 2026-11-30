---- MODULE metadir_parents ----
\* options: -metadir meta/a/b
\* -metadir makes the directories it names that do not exist, as TLC does
EXTENDS Naturals
VARIABLE x, y
Init == x = 0 /\ y \in {0, 1}
Next == \/ x < 4 /\ x' = x + 1 /\ UNCHANGED y
        \/ y' = 1 - y /\ UNCHANGED x
Inv == x + y < 5
====
INIT Init
NEXT Next
INVARIANT Inv
