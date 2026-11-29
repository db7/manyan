---- MODULE lazy_except_property ----
\* semantics: F[2] is TRUE, so F[2] ~> FALSE is violated, where TLC ignores the EXCEPT
\* tlaplus#1515: an EXCEPT on a lazy function, applied in a temporal property.
EXTENDS Naturals
VARIABLE pc
F == [[i \in Nat |-> FALSE] EXCEPT ![2] = TRUE]
Init == pc = 0
Next == UNCHANGED pc
Spec == Init /\ [][Next]_pc
Prop == F[2] ~> FALSE
====
SPECIFICATION Spec
PROPERTY Prop
