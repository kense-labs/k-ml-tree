---- MODULE Contract ----
\* sync: 4fba8b0d2152bed1f18cec580baa7223c6cd4af8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4fba8b0
\* anchor accepted: verification/model.k:5@4fba8b0
\* anchor post: verification/model.k:5@4fba8b0
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,12}
Observed == {8,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4fba8b0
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
