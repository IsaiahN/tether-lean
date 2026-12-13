import LeanReceipts.ReachFallsChain

/-!
PrintAxReachFallsChain - the OLEAN re-import probe (the corridor's
byte-level verification face, created at the identifier-rename pass):
every banked theorem of ReachFallsChain re-audited from the COMPILED
olean, not the source, under the renamed identifiers (the module now
imports LeanReceipts.AnchorGround). Expected: [propext] or [propext,
Quot.sound] or axiom-free; 0 sorryAx; 0 new Classical.choice. Results
must match the in-file probes identically.
-/

#print axioms Tether.occurs_trans
#print axioms Tether.occurs_of_atom
#print axioms Tether.refusedDeep_mono
#print axioms Tether.refusedDeep_of_refused
#print axioms Tether.standing_of_standingDeep
#print axioms Tether.refusedDeep_after_refuse_gen
#print axioms Tether.refusedDeep_after_refuse
#print axioms Tether.deep_base_single_step
#print axioms Tether.mint_refuses_deep
#print axioms Tether.deep_depth2_witness
#print axioms Tether.standingDeep_atom
#print axioms Tether.refused_persists_run
#print axioms Tether.refusedDeep_persists_run
#print axioms Tether.refused_persists_groundStep
#print axioms Tether.refusedDeep_persists_ground
#print axioms Tether.refuseEntry_nil_eq
#print axioms Tether.bypassEntry
#print axioms Tether.seam_grades_separate
#print axioms Tether.seam_refusal_reaches_only_the_term
#print axioms Tether.seam_refusal_reaches_only_the_term_deep
#print axioms Tether.seam_bypass_witness
#print axioms Tether.settle_seam_priced
