---- MODULE as_error_except ----
\* -messagesAsErrors 2144: an EXCEPT of a field the record lacks is an
\* error where it is evaluated.
\* options: -messagesAsErrors 2144
VARIABLE x
Init == x = [a |-> 1]
Next == x' = [x EXCEPT !.b = 2]
====
INIT Init
NEXT Next
