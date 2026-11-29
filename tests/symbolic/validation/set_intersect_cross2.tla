---- MODULE set_intersect_cross2 ----
\* ValidationTestSuite: SetIntersect with Cross2, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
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
\* @type: Set(Str);
x1 == {"S"}
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (((x0 \X x1) \intersect {<<"Z", "Z">>}) /= {<<"Z", "Z">>}))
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
