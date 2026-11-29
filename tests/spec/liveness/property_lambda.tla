---- MODULE property_lambda ----
\* So too through a LAMBDA given as an operator argument.
VARIABLE x, y
vars == <<x, y>>
x0 == <<x>>
x1(x2(_)) == x2(FALSE)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = x)
Spec == Init /\ [][Next]_vars
Prop == x1(LAMBDA x3 : [][x']_x0)
====
SPECIFICATION Spec
PROPERTY Prop
