---- MODULE def2_prime ----
\* ValidationTestSuite: Def2 with Prime, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: (Bool) => Bool;
x1(def_arg) == def_arg
\* @type: ((Bool) => Bool) => Bool;
x0(def_arg(_)) == def_arg(x')
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = x0(x1))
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
