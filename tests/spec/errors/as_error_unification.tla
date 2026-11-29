---- MODULE as_error_unification ----
\* -messagesAsErrors 4800: SANY's warning that two extended modules define
\* F alike is an error, the parse failing once the modules are processed.
\* options: -messagesAsErrors 4800
EXTENDS as_error_a, as_error_b
VARIABLE x
Init == x = 0
Next == UNCHANGED x
====
INIT Init
NEXT Next
