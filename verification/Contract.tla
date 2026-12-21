---- MODULE Contract ----
\* sync: e6a2a9fbbaa736a83a66d4e0bccb18853b8150d9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@e6a2a9f
\* anchor accepted: verification/model.k:6@e6a2a9f
\* anchor post: verification/model.k:6@e6a2a9f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5}
Observed == {3,5}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@e6a2a9f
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
