---- MODULE instance_tlc_assert ----
\* ValidationTestSuite: Instance with TlcAssert, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x,
    y
vars == <<x, y>>
INSTANCE TLC_x0
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = Assert(FALSE, "assertion_message"))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
