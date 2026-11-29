---- MODULE cross2_set_intersect ----
\* ValidationTestSuite: Cross2 with SetIntersect, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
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
Next == (x' = ~x) /\ (y' = ((({"S"} \intersect {"Z"}) \X x0) /= {<<"Z", "Z">>}))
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
