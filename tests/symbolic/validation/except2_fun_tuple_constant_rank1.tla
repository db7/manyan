---- MODULE except2_fun_tuple_constant_rank1 ----
\* ValidationTestSuite: Except2FunTuple with ConstantRank1, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Str;
x2 == (
    LET
        \* @type: <<Str, Str>>;
        x0 == <<"S", "S">>
    IN x0)[1]
\* @type: Str;
x3 == (
    LET
        \* @type: <<Str, Str>>;
        x0 == <<"S", "S">>
    IN x0)[2]
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((([[x1 \in {
    LET
        \* @type: <<Str, Str>>;
        x0 == <<"S", "S">>
    IN x0} |-> TRUE] EXCEPT ![x2, x3] = FALSE])[
    LET
        \* @type: <<Str, Str>>;
        x0 == <<"S", "S">>
    IN x0]) = FALSE))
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
