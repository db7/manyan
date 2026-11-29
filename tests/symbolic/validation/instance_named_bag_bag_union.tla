---- MODULE instance_named_bag_bag_union ----
\* ValidationTestSuite: InstanceNamed with BagBagUnion, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
x2 == INSTANCE Apalache_x1
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x2!BagUnion({[x0 \in {"S"} |-> 1]}) /= [x3 \in {"Z"} |-> 1]))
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
