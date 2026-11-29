---- MODULE bag_bag_union_set_intersect ----
\* ValidationTestSuite: BagBagUnion with SetIntersect, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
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
Next == (x' = ~x) /\ (y' = (BagUnion({[x0 \in {"S"} |-> 1]} \intersect {[x1 \in {"Z"} |-> 1]}) /= [x2 \in {"Z"} |-> 1]))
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
