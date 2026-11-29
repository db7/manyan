---- MODULE constant_def_fun ----
\* ValidationTestSuite: Constant with DefFun, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
CONSTANT
    \* @type: Str -> Str;
    x3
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
\* @type: Str -> Str;
x2 == x0
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x3 /= [x4 \in {"Z"} |-> "Z"]))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
CONSTANT
    x3 <- x2

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
