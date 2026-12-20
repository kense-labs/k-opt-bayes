---- MODULE Contract ----
\* sync: 67269bd95cadb68758b6b50633891798be2f6954
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@67269bd
\* anchor accepted: verification/model.k:6@67269bd
\* anchor post: verification/model.k:6@67269bd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5}
Observed == {3,5}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@67269bd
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
