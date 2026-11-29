---- MODULE set1_in_def_in_def2 ----
\* ValidationTestSuite: Set1InDef with InDef2, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Set(<<Str, Str>>);
x0 == {<<"S", "S">>}
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ({<<u_0, u_1>> \in x0 : (
    LET
        \* @type: <<Str, Str>>;
        x1 == <<u_0, u_1>>
    IN x1) /= <<"Z", "Z">>} /= {<<"Z", "Z">>}))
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
