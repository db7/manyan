---- MODULE bag_bag_sub_bag_set_to_bag ----
\* ValidationTestSuite: BagBagSub with BagSetToBag, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Bags
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((SetToBag({"S"}) (-) [x0 \in {"Z"} |-> 1]) /= [x1 \in {"Z"} |-> 1]))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
