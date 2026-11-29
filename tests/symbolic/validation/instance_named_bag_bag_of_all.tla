---- MODULE instance_named_bag_bag_of_all ----
\* ValidationTestSuite: InstanceNamed with BagBagOfAll, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
x3 == INSTANCE Apalache_x2
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x3!BagOfAll(x3!x1, [x0 \in {"S"} |-> 1]) /= [x4 \in {"Z"} |-> 1]))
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
