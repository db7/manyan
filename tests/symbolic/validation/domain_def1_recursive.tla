---- MODULE domain_def1_recursive ----
\* ValidationTestSuite: Domain with Def1Recursive, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: (Bool) => (Str -> Str);
x1(def_arg) == [x0 \in {"S"} |-> "S"]
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((DOMAIN x1(FALSE)) /= {"Z"}))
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
