---- MODULE bag_sub_bag_instance ----
\* ValidationTestSuite: BagSubBag with Instance, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS Bags
VARIABLE
    x,
    y
vars == <<x, y>>
x1 == [x0 \in {"S"} |-> 1]
INSTANCE TLC_x3
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (SubBag(x2) /= {[x4 \in {"Z"} |-> 1]}))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
