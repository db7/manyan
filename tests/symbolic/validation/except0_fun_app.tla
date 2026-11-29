---- MODULE except0_fun_app ----
\* ValidationTestSuite: Except0 with FunApp, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: (Str -> Str) -> (Str -> Str);
x1 == [v \in {[x0 \in {"S"} |-> "S"]} |-> v]
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((([x1[[x0 \in {"S"} |-> "S"]] EXCEPT ![
    CHOOSE x2 \in DOMAIN (x1[[x0 \in {"S"} |-> "S"]]) : TRUE] = "Z"])[
    CHOOSE x2 \in DOMAIN (x1[[x0 \in {"S"} |-> "S"]]) : TRUE]) = "Z"))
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
