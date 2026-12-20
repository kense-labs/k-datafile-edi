---- MODULE Contract ----
\* sync: 7357c3e6a9459a83c0b85d81d4d70cd45fb9b541
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7357c3e
\* anchor accepted: verification/model.k:5@7357c3e
\* anchor post: verification/model.k:5@7357c3e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,10,11,13,15}
Observed == {1,2,3,4,10,11,13,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7357c3e
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
