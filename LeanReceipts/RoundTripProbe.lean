import LeanReceipts.RoundTrip

/-!
# RoundTripProbe - L3-O9 + L3-O8's audit probe: the OLEAN-verified face

The audit run against the BUILT olean (not the source): every banked
theorem's axiom profile must be [propext, Quot.sound] or cleaner -
0 sorryAx, 0 NEW Classical.choice. Any drift between the source audit and
this probe is a landing failure.
-/

#print axioms Tether.galois_unit
#print axioms Tether.galois_counit
#print axioms Tether.roundTrip_lands_below
#print axioms Tether.rt_nonneg
#print axioms Tether.rt_strict_of_collapse
#print axioms Tether.half_double_adj
#print axioms Tether.trip_unit
#print axioms Tether.trip_rt
#print axioms Tether.trip_rt_low_bit
#print axioms Tether.trip_rt_strict_witness
#print axioms Tether.generator_crosses_up
#print axioms Tether.headStart_descends
#print axioms Tether.instance_dies_at_membrane
#print axioms Tether.replay_never_crosses
#print axioms Tether.crossUp_iff_generator
#print axioms Tether.crossDown_iff_headStart
#print axioms Tether.membrane_direction_row
#print axioms Tether.use_never_refreshes
#print axioms Tether.import_never_manufactures
#print axioms Tether.indep_ledger_never_manufactures
#print axioms Tether.replacement_refreshes
#print axioms Tether.debit_not_summed
#print axioms Tether.debited_generator_carries
#print axioms Tether.debit_buys_no_passage
#print axioms Tether.debit_does_not_block_reach
#print axioms Tether.rt_entry_persists
#print axioms Tether.nonvacuity_capstone_row
