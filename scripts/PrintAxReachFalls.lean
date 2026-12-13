import LeanReceipts.ReachFalls

/-!
PrintAxReachFalls - the OLEAN re-import probe (the corridor's byte-level
verification face): every banked theorem of ReachFalls re-audited from the
COMPILED olean, not the source. Expected: [propext] or [propext,
Quot.sound] or axiom-free; 0 sorryAx; 0 new Classical.choice.
-/

#print axioms Tether.refused_entry_iff
#print axioms Tether.refused_appended
#print axioms Tether.refused_here
#print axioms Tether.standing_removed
#print axioms Tether.isRefusedB_iff
#print axioms Tether.isRefusedB_witness_true
#print axioms Tether.isRefusedB_witness_false
#print axioms Tether.mint_refuses_downstream
#print axioms Tether.fall_in_standing_not_closure
#print axioms Tether.refused_persists
#print axioms Tether.refused_persists_ground
#print axioms Tether.nondeletion_reachfall_cohere
#print axioms Tether.fall_independent_of_rightness
#print axioms Tether.reach_falls
