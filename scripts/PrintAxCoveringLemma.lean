import LeanReceipts.CoveringLemma

/-!
# The CoveringLemma axiom audit (Q22, the certified norm)

The audit targets: the family-agnostic covering lemma's pieces, the toy
instance's labels/kill/tightness/count, the classification, the lineage bridges,
and the S1₂ feasibility verdict — each at the certified norm (the standard
[propext, Classical.choice, Quot.sound] set at most; the pure structural pieces
are expected to come in leaner). No sorry/admit anywhere.

No P=NP or P!=NP claim. Circle.
-/

#print axioms CoveringLemma.pigeon_finset_family
#print axioms CoveringLemma.minhit
#print axioms CoveringLemma.frac_covering
#print axioms CoveringLemma.minhit_of_frac
#print axioms CoveringLemma.no_correct_all
#print axioms CoveringLemma.no_correct_family
#print axioms CoveringLemma.no_correct_family_finset
#print axioms CoveringLemma.no_correct_s
#print axioms CoveringLemma.plantedCheck_nonempty
#print axioms CoveringLemma.plantedCheck_disj
#print axioms CoveringLemma.classification_main
#print axioms CoveringLemma.classification_covers_presentations
#print axioms CoveringLemma.verdict_locality
#print axioms CoveringLemma.toyZ_label
#print axioms CoveringLemma.gamma_label
#print axioms CoveringLemma.gamma_diff
#print axioms CoveringLemma.toyD_disjoint
#print axioms CoveringLemma.toyCert_self
#print axioms CoveringLemma.toyCert_L0
#print axioms CoveringLemma.toy_instance
#print axioms CoveringLemma.toy_minhit_tight
#print axioms CoveringLemma.toyFam_card
#print axioms CoveringLemma.toy_enumerated_killed
#print axioms CoveringLemma.toy_classification
#print axioms CoveringLemma.toy_plantedCheck
#print axioms CoveringLemma.onehot_specialization
#print axioms CoveringLemma.mass_ineq_specialization
#print axioms CoveringLemma.acc_bounded
#print axioms CoveringLemma.s01_bounded
#print axioms CoveringLemma.s12_staging
#print axioms CoveringLemma.covering_s12_feasible
