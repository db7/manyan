---- MODULE except1_fun_fun ----
\* ValidationTestSuite: Except1Fun with Fun, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((([[x2 \in {TRUE} |-> [x1 \in {"Z"} |-> "Z"]] EXCEPT ![TRUE] = [x0 \in {"S"} |-> "S"]])[TRUE]) /= [x0 \in {"S"} |-> "S"]))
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
