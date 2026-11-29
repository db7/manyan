---- MODULE except2_fun_fun ----
\* ValidationTestSuite: Except2Fun with Fun, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((([[x1 \in {[x0 \in {"S"} |-> "S"]} |-> TRUE] EXCEPT ![[x0 \in {"S"} |-> "S"]] = FALSE])[[x0 \in {"S"} |-> "S"]]) = FALSE))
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
