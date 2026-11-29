---- MODULE lazy_except_enabled ----
\* semantics: F[2] is TRUE, so the action is enabled, where TLC ignores the EXCEPT
\* tlaplus#1515: an EXCEPT on a lazy function, applied under ENABLED.
EXTENDS Naturals
VARIABLE pc
F == [[i \in Nat |-> FALSE] EXCEPT ![2] = TRUE]
Init == pc = 0
Next == UNCHANGED pc
Inv == ~ENABLED (F[2] /\ pc' = 1)
====
INIT Init
NEXT Next
INVARIANT Inv
