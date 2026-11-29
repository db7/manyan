---- MODULE lazy_except_successor ----
\* semantics: f[2] is TRUE after Create, so Use reaches pc = 2, where TLC ignores the EXCEPT
\* tlaplus#1515: a variable's lazy function updated by EXCEPT, applied in
\* the next action; the view keeps the EXCEPT from being applied before.
EXTENDS Naturals
VARIABLES pc, f
vars == <<pc, f>>
Init == pc = 0 /\ f = [i \in UNION {1..2} |-> FALSE]
Create == pc = 0 /\ pc' = 1 /\ f' = [f EXCEPT ![2] = TRUE]
Use == pc = 1 /\ f[2] /\ pc' = 2 /\ UNCHANGED f
Stay == pc = 1 /\ UNCHANGED vars
Next == Create \/ Use \/ Stay
Inv == pc # 2
View == <<pc, f[2]>>
====
INIT Init
NEXT Next
VIEW View
INVARIANT Inv
