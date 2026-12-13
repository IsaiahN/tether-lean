import LeanReceipts.RouteDiff

/-!
# RouteDiffProbe - the olean probe for RouteDiff (the corridor's
olean-verification pass): the SAME #print axioms faces, run against the
BUILT olean, re-verified at the corridor's standard ([propext,
Quot.sound] or cleaner; 0 sorryAx; 0 NEW Classical.choice).
-/

#print axioms Tether.residualOf_slotRead
#print axioms Tether.slotGap_live_iff
#print axioms Tether.natAbs_sub_live
#print axioms Tether.support_of_residualOf_iff
#print axioms Tether.perceive_slotRead
#print axioms Tether.perceive_support_iff
#print axioms Tether.perceive_refutation_carried
#print axioms Tether.bitPredict_holds
#print axioms Tether.bitPredict_refuted_witness
#print axioms Tether.Route.all_len
#print axioms Tether.Route.exhaustive
#print axioms Tether.Route.transferred_ne_novel
#print axioms Tether.Route.transferred_ne_rebinding
#print axioms Tether.Route.transferred_ne_mechanism
#print axioms Tether.Route.transferred_ne_refuted
#print axioms Tether.Route.novel_ne_transferred
#print axioms Tether.Route.novel_ne_rebinding
#print axioms Tether.Route.novel_ne_mechanism
#print axioms Tether.Route.novel_ne_refuted
#print axioms Tether.Route.rebinding_ne_transferred
#print axioms Tether.Route.rebinding_ne_novel
#print axioms Tether.Route.rebinding_ne_mechanism
#print axioms Tether.Route.rebinding_ne_refuted
#print axioms Tether.Route.mechanism_ne_transferred
#print axioms Tether.Route.mechanism_ne_novel
#print axioms Tether.Route.mechanism_ne_rebinding
#print axioms Tether.Route.mechanism_ne_refuted
#print axioms Tether.refusedTB_iff
#print axioms Tether.route_refuted_iff
#print axioms Tether.route_transferred_iff
#print axioms Tether.route_novel_iff
#print axioms Tether.route_brokenRebinding_iff
#print axioms Tether.route_brokenMechanism_iff
#print axioms Tether.missing_routes_never_refuted
#print axioms Tether.missingFace_of_perceive
#print axioms Tether.route_congr
#print axioms Tether.route_deterministic
#print axioms Tether.mintOwed_iff
#print axioms Tether.perceive_routes_no_mint
#print axioms Tether.route_destinations
#print axioms Tether.rebinding_never_mints
#print axioms Tether.mint_routes_owed
#print axioms Tether.mint_route_gated
#print axioms Tether.mint_route_admission_recorded
#print axioms Tether.refuted_route_records_refusal
#print axioms Tether.refuted_route_standing_falls
#print axioms Tether.refuted_route_no_explanation_channel
#print axioms Tether.refuted_route_pays_same_bargain
#print axioms Tether.refuted_route_ground_records
#print axioms Tether.slotTail_slotRead
#print axioms Tether.bool_eq_false_of_not_eq_true
#print axioms Tether.not_eq_true_of_eq_false
#print axioms Tether.Origin.minted_ne_refused
#print axioms Tether.not_refused_singleton_other
#print axioms Tether.refused_singleton
#print axioms Tether.route_capstone_held_ne
#print axioms Tether.capstone_all_five_routes