---- MODULE fun_app_cross3 ----
\* ValidationTestSuite: FunApp with Cross3, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Set(Str);
x0 == {"S"}
\* @type: Set(Str);
x1 == {"S"}
\* @type: Set(<<Str, Str, Str>>) -> Set(<<Str, Str, Str>>);
x3 == [v \in {
    LET
        \* @type: Set(<<Str, Str, Str>>);
        x2 == x0 \X x1 \X x1
    IN x2} |-> v]
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((x3[
    LET
        \* @type: Set(<<Str, Str, Str>>);
        x2 == x0 \X x1 \X x1
    IN x2]) /= {<<"Z", "Z", "Z">>}))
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
