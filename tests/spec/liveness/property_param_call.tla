---- MODULE property_param_call ----
\* A PROPERTY [][A]_v through a call of an operator parameter: TLC
\* expands it, naming the action property by the parameter (#41).
VARIABLE x, y
vars == <<x, y>>
x0 == <<x>>
x2(def_arg) == def_arg
x1(def_arg(_)) == def_arg([][x']_x0)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = x)
Spec == Init /\ [][Next]_vars
Prop == x1(x2)
====
SPECIFICATION Spec
PROPERTY Prop
