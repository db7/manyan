---- MODULE def1_not ----
\* ValidationTestSuite: Def1 with Not, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: (Bool) => Bool;
x0(def_arg) == def_arg
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ~x)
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
