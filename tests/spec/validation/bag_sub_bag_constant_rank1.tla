---- MODULE bag_sub_bag_constant_rank1 ----
\* ValidationTestSuite: BagSubBag with ConstantRank1, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS Bags
CONSTANT
    x2(_)
VARIABLE
    x,
    y
vars == <<x, y>>
x1(def_arg) == def_arg
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (SubBag(x2([x0 \in {"S"} |-> 1])) /= {[x3 \in {"Z"} |-> 1]}))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
CONSTANT
    x2 <- x1

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
