---- MODULE bag_of_all ----
\* BagOfAll of a symbolic bag: the copies of the elements F maps alike
\* add up, so the even ones are 2 + 1 copies once x is 2 or 4.
EXTENDS Bags, Integers
VARIABLES
    \* @type: Int;
    x
Init == x \in 1..3
Next == x' \in 1..3
B == [e \in 1..4 |-> IF e = x THEN 2 ELSE 1]
Parity == BagOfAll(LAMBDA e : e % 2, B)
Small == Parity[0] < 3 /\ DOMAIN Parity = {0, 1}
====
INIT Init
NEXT Next
INVARIANT Small
