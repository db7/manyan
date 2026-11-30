---- MODULE pretty_quote ----
\* TLC's pretty printer cannot parse a string with \" in it, and prints a
\* value holding one on one line (ToJson's output); other escapes it parses.
EXTENDS TLC
B == "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
C == "ccccccccccccccccccccccccccccccccccccccccccc"
ASSUME PrintT(<<"q\"", B, C>>)
ASSUME PrintT(<<"s\\", B, C>>)
ASSUME PrintT(<<"n\n", B, C>>)
ASSUME PrintT([k |-> "r\"", l |-> B, m |-> C])
ASSUME PrintT({"s\"", B, C})
ASSUME PrintT(<<<<"t\"">>, B, C>>)
====
