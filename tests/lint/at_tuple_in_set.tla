---- MODULE at_tuple_in_set ----
\* @ is no name a tuple can bind: {<<@>> \in S} is a set of one boolean,
\* not a filter, as {@ \in S} is (tlaplus#1153).
f == <<1>>
op == [f EXCEPT ![1] = {<<@, 1>> \in {<<1>>}} \cup {@ \in {1}}]
====
