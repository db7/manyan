---- MODULE unchanged_def_fun ----
\* ValidationTestSuite: Unchanged with DefFun, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Set(Str);
x1 == {"Z"}
\* @type: Str -> Str;
x0[arg \in x1] == "S"
Init == (x = TRUE) /\ (y = TRUE)
Next == ((x' = ~x) /\ (y' = x)) /\ (UNCHANGED x0)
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
