---- MODULE property_param_temporal ----
\* A liveness property through a LAMBDA given as an operator argument TLC
\* expands; a parameter of temporal level it cannot handle.
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x < 3 /\ x' = x + 1
Spec == Init /\ [][Next]_x
Ev(P(_)) == P(x = 9)
Al(F) == []F
Prop == Ev(LAMBDA p : <>p) /\ Al(<>(x = 3))
====
SPECIFICATION Spec
PROPERTY Prop
CHECK_DEADLOCK FALSE
