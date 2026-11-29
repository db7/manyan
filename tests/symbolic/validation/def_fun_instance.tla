---- MODULE def_fun_instance ----
\* ValidationTestSuite: DefFun with Instance, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Str;
x0 == "S"
INSTANCE Apalache_x2
\* @type: Set(Str);
x4 == {"Z"}
\* @type: Str -> Str;
x3[arg \in x4] == x1
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x3 /= [x5 \in {"Z"} |-> "Z"]))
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
