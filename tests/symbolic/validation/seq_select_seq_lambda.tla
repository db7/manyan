---- MODULE seq_select_seq_lambda ----
\* ValidationTestSuite: SeqSelectSeq with Lambda, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Sequences
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (SelectSeq(<<"Z">>, \* @type: (Str) => Bool;

    LAMBDA x0 : x0 /= "Z") /= <<"Z">>))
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
