---- MODULE constant_fun_app ----
\* ValidationTestSuite: Constant with FunApp, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
CONSTANT
    \* @type: Str;
    x2
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Str -> Str;
x0 == [v \in {"S"} |-> v]
\* @type: Str;
x1 == x0["S"]
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x2 /= "Z"))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
CONSTANT
    x2 <- x1

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
