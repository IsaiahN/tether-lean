import LeanReceipts.Interpretation

/-!
# InterpretationProbe - L3-O6's audit probe: the OLEAN-verified face

The audit run against the BUILT olean (not the source): every banked
theorem's axiom profile must be [propext, Quot.sound] or cleaner -
0 sorryAx, 0 NEW Classical.choice. Any drift between the source audit and
this probe is a landing failure.
-/

#print axioms Tether.subst_ctx
#print axioms Tether.subst_nothing_lost
#print axioms Tether.subst_nothing_lost_r
#print axioms Tether.subst_nothing_lost_neg
#print axioms Tether.ctx_nonvacuous
#print axioms Tether.pequiv_of_ident
#print axioms Tether.pequiv_symm
#print axioms Tether.ident_symm
#print axioms Tether.senses_apart
#print axioms Tether.subst_fails_under_pequiv
#print axioms Tether.pequiv_sense_symmetric
#print axioms Tether.bond_count_invariant
#print axioms Tether.price_invariant
#print axioms Tether.mint_predicate_untouched
#print axioms Tether.core_invariant_row
#print axioms Tether.econ_not_from_gram
#print axioms Tether.gram_not_from_econ
#print axioms Tether.economy_bits_only
#print axioms Tether.faces_untied_row
#print axioms Tether.capstone_in_closure
#print axioms Tether.capstone_row
