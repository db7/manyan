---- MODULE subset_instance ----
\* ValidationTestSuite: Subset with Instance, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Apalache
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Set(Str);
x0 == {"S"}
INSTANCE Apalache_x2
x3(x4) == 
    LET
        \* @type: (Set(Set(Str)), Str) => Set(Set(Str));
        x5(x7, x8) == x7 \union {x6 \union {x8} : x6 \in x7}
    IN ApaFoldSet(x5, {{}}, x4)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x3(x1) /= {{"Z"}}))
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
