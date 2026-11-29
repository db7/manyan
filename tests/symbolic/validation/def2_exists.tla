---- MODULE def2_exists ----
\* ValidationTestSuite: Def2 with Exists, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: (Bool) => Bool;
x3(def_arg) == def_arg
\* @type: ((Bool) => Bool) => Bool;
x2(def_arg(_)) == def_arg(
    \E x0 \in 
        LET
            \* @type: Set(Str);
            x1 == {"S"}
        IN x1 : TRUE)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = x2(x3))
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
