---- MODULE bag_bag_of_all_prime ----
\* ValidationTestSuite: BagBagOfAll with Prime, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Bags
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
x1(u) == u
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (BagOfAll(x1, [x0 \in {"S"} |-> 1]') /= [x2 \in {"Z"} |-> 1]))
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
