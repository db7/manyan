SPDX-FileCopyrightText: Copyright (c) 2022 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
SPDX-License-Identifier: MIT

Permission is hereby granted, free of charge, to any person obtaining a
copy of this software and associated documentation files (the "Software"),
to deal in the Software without restriction, including without limitation
the rights to use, copy, modify, merge, publish, distribute, sublicense,
and/or sell copies of the Software, and to permit persons to whom the
Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
DEALINGS IN THE SOFTWARE.

---- MODULE symmetry_symm1_i_pos_p_neg_v ----
\* ValidationTestSuite: SYMMETRY Permutations(U), where U is a symmetrical set of model values; invariant Positive, property Negative, with a VIEW, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156

EXTENDS TLC, Naturals, FiniteSets

CONSTANT
    M0,
    M1,
    M2,
    M3,
    Iterations

VARIABLE
    left,
    right,
    iteration,
    count

Messages == { M0, M1, M2, M3 }

vars == <<left, right, iteration, count>>

Init ==
    /\ left = Messages
    /\ right = {}
    /\ count = 0
    /\ iteration = 0

Send == \E message \in left :
    /\ left' = left \ { message }
    /\ right' = right \union { message }
    /\ count' = count + 1
    /\ UNCHANGED iteration

Iteration ==
    /\ iteration < Iterations
    /\ left = {}
    /\ iteration' = iteration + 1
    /\ left' = right
    /\ right' = {}
    /\ UNCHANGED count

Next == Send \/ Iteration

Spec == Init /\ [][Next]_vars

----

InvPos == (left \union right) = Messages
InvNeg == right \subseteq left
PropPos == [](~ENABLED Next => (iteration = Iterations /\ left = {}))
PropNeg == [][left' \subseteq left]_left

MessagesSymm1 == Permutations(Messages)
MessagesSymm2 == Permutations({M0, M1}) \union Permutations({M2, M3})
IterationsDef == 2
ViewDef == <<left, right, iteration>>

====
CONSTANT
    M0 = M0
    M1 = M1
    M2 = M2
    M3 = M3

    Iterations <- IterationsDef

SPECIFICATION
    Spec

CHECK_DEADLOCK TRUE
VIEW ViewDef
INVARIANT InvPos
PROPERTY PropNeg

SYMMETRY MessagesSymm1
