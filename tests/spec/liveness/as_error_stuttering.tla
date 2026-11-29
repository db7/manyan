---- MODULE as_error_stuttering ----
\* -messagesAsErrors 2259: the warning that a stuttering counterexample
\* may come of no fairness is an exception TLC's liveness checker raises
\* after the counterexample, exiting 1.
\* options: -messagesAsErrors 2259
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x < 3 /\ x' = x + 1
Spec == Init /\ [][Next]_x
Prop == [](x = 1 => <>(x = 9))
====
SPECIFICATION Spec
PROPERTY Prop
CHECK_DEADLOCK FALSE
