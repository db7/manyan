---- MODULE def1_recursive_record ----
\* ValidationTestSuite: Def1Recursive with Record, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: (Bool) => [field0 : Str];
x0(def_arg) == [field0 |-> "S"]
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ([field0 |-> "S"] /= [field0 |-> "Z"]))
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
