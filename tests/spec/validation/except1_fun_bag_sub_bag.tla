---- MODULE except1_fun_bag_sub_bag ----
\* ValidationTestSuite: Except1Fun with BagSubBag, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS Bags
VARIABLE
    x,
    y
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((([[x2 \in {TRUE} |-> {[x1 \in {"Z"} |-> 1]}] EXCEPT ![TRUE] = SubBag([x0 \in {"S"} |-> 1])])[TRUE]) /= SubBag([x0 \in {"S"} |-> 1])))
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
