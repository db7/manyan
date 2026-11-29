---- MODULE as_error_state_property ----
\* -messagesAsErrors 2255: a state-level PROPERTY.
\* options: -messagesAsErrors 2255
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
P == x = 0
====
SPECIFICATION Spec
PROPERTY P
