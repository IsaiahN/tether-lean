import LeanReceipts.S12Covering

/-!
# The S12Covering axiom audit (Q44, the certified norm)

The audit targets on the certified norm: the mask-encoding layer, the
bounded-premise mechanism's theory + soundness, the covering derivation, and
the gate-cleared theorem — each at the standard [propext, Classical.choice,
Quot.sound] set at most; the pure structural pieces are expected to come in
leaner. No sorry/admit anywhere.

No P=NP or P!=NP claim. Circle.
-/

#print axioms S12Covering.aformB_sound
#print axioms S12Covering.covStepDeriv
#print axioms S12Covering.covBase
#print axioms S12Covering.covBInd
#print axioms S12Covering.covTree
#print axioms S12Covering.covSkeleton
#print axioms S12Covering.bitSet_iff_prem
#print axioms S12Covering.toyMaskD
#print axioms S12Covering.toyWitMaskD
#print axioms S12Covering.toyMaskOfD
#print axioms S12Covering.toyFresh
#print axioms S12Covering.toyMeet
#print axioms S12Covering.meetSet_card
#print axioms S12Covering.meetSet_disj
#print axioms S12Covering.unionMeets_card
#print axioms S12Covering.pChain_sat
#print axioms S12Covering.covPremUnsat
#print axioms S12Covering.covPremSatNoBudget
#print axioms S12Covering.cov_s12_gate
