---- MODULE property_param_lambda ----
\* A liveness property through a LAMBDA given as an operator argument:
\* TLC expands it.
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x < 3 /\ x' = x + 1
Spec == Init /\ [][Next]_x
Ev(P(_)) == P(x = 9)
Prop == Ev(LAMBDA p : <>p)
====
SPECIFICATION Spec
PROPERTY Prop
CHECK_DEADLOCK FALSE
