---- MODULE def_fun_not ----
\* ValidationTestSuite: DefFun with Not, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Set(Bool);
x1 == {TRUE}
\* @type: Bool -> Bool;
x0[arg \in x1] == ~x
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x0 /= [x2 \in {TRUE} |-> TRUE]))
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
