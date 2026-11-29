---- MODULE as_error_subscript ----
\* -messagesAsErrors 2140: the warning that [][Next]_x leaves out y is an
\* error as TLC starts, even with -nowarning.
\* options: -nowarning -messagesAsErrors 2140
VARIABLES x, y
Init == x = 0 /\ y = 0
Next == x' = 1 /\ UNCHANGED y
Spec == Init /\ [][Next]_x
====
SPECIFICATION Spec
