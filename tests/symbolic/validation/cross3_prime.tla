---- MODULE cross3_prime ----
\* ValidationTestSuite: Cross3 with Prime, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Set(Str);
x0 == {"S"}
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (({"S"}' \X x0 \X x0) /= {<<"Z", "Z", "Z">>}))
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
