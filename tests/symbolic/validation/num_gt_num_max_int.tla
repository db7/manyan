---- MODULE num_gt_num_max_int ----
\* ValidationTestSuite: NumGt with NumMaxInt, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Naturals
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (2147483647 > 1))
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
