---- MODULE as_error_liveness_symmetry ----
\* -messagesAsErrors 2279: symmetry with a temporal property.
\* options: -messagesAsErrors 2279
EXTENDS TLC
CONSTANT S
VARIABLE x
Init == x \in S
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
P == <>TRUE
Perms == Permutations(S)
====
CONSTANT S = {s1, s2}
SPECIFICATION Spec
PROPERTY P
SYMMETRY Perms
