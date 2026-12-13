import LeanReceipts.FoldIns

/-!
# FoldInsProbe - the corridor's independent re-probe of the FoldIns
landing (the SeatsProbe/HabitatProbe precedent): every banked theorem's
axiom profile re-probed OUTSIDE the module, every face's statement
re-checked. NO P=NP OR P!=NP CLAIM ANYWHERE; P VS NP: OPEN.
-/

open Tether

#print axioms Tether.nEff_spec
#print axioms Tether.nEff_den_pos
#print axioms Tether.nEff_eq_k_iff
#print axioms Tether.nEff_lt_k_of_pos
#print axioms Tether.nEff_strict_decreasing
#print axioms Tether.drift_falls_nEff
#print axioms Tether.nEff_max_at_zero
#print axioms Tether.Regime.two_distinct
#print axioms Tether.rho_use_never_refreshes
#print axioms Tether.regime_fixed_use_never_refreshes
#print axioms Tether.regime_fixed_replacement_refreshes
#print axioms Tether.replacement_raises_nEff
#print axioms Tether.vcheckRecon_term_blind
#print axioms Tether.recon_cannot_distinguish
#print axioms Tether.vcheckMirror_shape_blind
#print axioms Tether.mirror_cannot_distinguish
#print axioms Tether.vacuous_passes_everything
#print axioms Tether.vacuous_never_refuses
#print axioms Tether.vacuous_state
#print axioms Tether.trailOf_claim_onTheBooks
#print axioms Tether.onTheBooks_iff
#print axioms Tether.sourceGateB_all_iff
#print axioms Tether.sourceGate_iff
#print axioms Tether.sourceGate_passes
#print axioms Tether.sourceGate_catches
#print axioms Tether.sourceGate_catches_unstamped
#print axioms Tether.sourceGate_catches_off_books
#print axioms Tether.sourceGate_passes_clean
#print axioms Tether.shadowTestB_spec
#print axioms Tether.shadow_pass_witness
#print axioms Tether.shadow_rebuy_flags
#print axioms Tether.shadow_no_gap_flags
#print axioms Tether.guards_do_not_substitute
#print axioms Tether.foldins_row

-- the faces' statements, re-checked
#check @Tether.Rho
#check @Tether.nEffNum
#check @Tether.nEffDen
#check @Tether.nEff
#check @Tether.nEffGt
#check @Tether.nEff_eq_k_iff
#check @Tether.nEff_strict_decreasing
#check @Tether.drift_falls_nEff
#check @Tether.SeatModel
#check @Tether.roomNEff
#check @Tether.rhoAfter
#check @Tether.ReconVerifier
#check @Tether.vcheckRecon
#check @Tether.recon_cannot_distinguish
#check @Tether.ShapeVerifier
#check @Tether.vcheckMirror
#check @Tether.mirror_cannot_distinguish
#check @Tether.VacuousVerifier
#check @Tether.vacuous_state
#check @Tether.GateClaim
#check @Tether.onTheBooks
#check @Tether.sourceGateB
#check @Tether.sourceGate_iff
#check @Tether.sourceGate_catches
#check @Tether.trailOf
#check @Tether.LedgerRow
#check @Tether.rowClosed
#check @Tether.rowLive
#check @Tether.shadowTestB
#check @Tether.shadowTestB_spec
#check @Tether.shadow_rebuy_flags
#check @Tether.guards_do_not_substitute
#check @Tether.foldins_row
