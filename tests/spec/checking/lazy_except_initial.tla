---- MODULE lazy_except_initial ----
\* semantics: F[{1}] is TRUE, so pc = 0 is initial and A violates Inv, where TLC ignores the EXCEPT
\* tlaplus#1515: an EXCEPT on a lazy function, applied in the initial predicate.
VARIABLE pc
F == [[i \in SUBSET {1, 2} |-> FALSE] EXCEPT ![{1}] = TRUE]
Init == (F[{1}] /\ pc = 0) \/ pc = 1
A == pc = 0 /\ pc' = 2
B == pc = 1 /\ UNCHANGED pc
Next == A \/ B
Inv == pc # 2
====
INIT Init
NEXT Next
INVARIANT Inv
