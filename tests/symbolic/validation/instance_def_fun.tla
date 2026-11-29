---- MODULE instance_def_fun ----
\* ValidationTestSuite: Instance with DefFun, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
INSTANCE Apalache_x2
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x0 /= [x3 \in {"Z"} |-> "Z"]))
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
