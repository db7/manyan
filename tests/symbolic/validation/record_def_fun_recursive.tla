---- MODULE record_def_fun_recursive ----
\* ValidationTestSuite: Record with DefFunRecursive, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Set(Bool);
x1 == BOOLEAN
\* @type: Bool -> Str;
x0[arg \in x1] == "S"
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ([field0 |-> x0] /= [field0 |-> [x2 \in {TRUE} |-> "Z"]]))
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
