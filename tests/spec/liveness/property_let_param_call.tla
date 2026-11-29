---- MODULE property_let_param_call ----
\* So too through a LET's operator of an operator parameter.
VARIABLE x, y
vars == <<x, y>>
x0 == <<x>>
x3(def_arg) == def_arg
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = x)
Spec == Init /\ [][Next]_vars
Prop ==
    LET
        x1(x2(_)) == x2([][x']_x0)
    IN x1(x3)
====
SPECIFICATION Spec
PROPERTY Prop
