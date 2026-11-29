---- MODULE record_def2 ----
\* ValidationTestSuite: Record with Def2, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: (Str) => Str;
x1(def_arg) == def_arg
\* @type: ((Str) => Str) => Str;
x0(def_arg(_)) == def_arg("S")
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ([field0 |-> x0(x1)] /= [field0 |-> "Z"]))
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
