---- MODULE as_error_constant_invariant ----
\* -messagesAsErrors with spaces, a code of SANY's and one of TLC's: the
\* constant invariant's warning (2149) is the error.
\* options: -messagesAsErrors "4800, 2149 "
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv == TRUE
====
INIT Init
NEXT Next
INVARIANT Inv
