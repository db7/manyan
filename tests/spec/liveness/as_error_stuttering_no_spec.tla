---- MODULE as_error_stuttering_no_spec ----
\* -messagesAsErrors 2257: so too of the warning that there is no
\* SPECIFICATION.
\* options: -messagesAsErrors 2257
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x < 3 /\ x' = x + 1
Prop == []<>(x = 9)
====
INIT Init
NEXT Next
PROPERTY Prop
CHECK_DEADLOCK FALSE
