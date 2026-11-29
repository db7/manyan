---- MODULE as_error_symmetry ----
\* -messagesAsErrors 2300: a symmetry set of one element.
\* options: -messagesAsErrors 2300
EXTENDS TLC
CONSTANT S
VARIABLE x
Init == x \in S
Next == UNCHANGED x
Perms == Permutations(S)
====
CONSTANT S = {s1}
INIT Init
NEXT Next
SYMMETRY Perms
