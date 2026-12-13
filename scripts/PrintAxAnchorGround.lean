import LeanReceipts.AnchorGround

/-!
PrintAxAnchorGround - the OLEAN re-import probe (the corridor's byte-level
verification face, created at the identifier-rename pass): every banked
theorem of AnchorGround re-audited from the COMPILED olean, not the source,
under the renamed identifiers (Anchor / AnchorAns / Anchor2 / anchorOf2 /
FrameTM / FrameCfg). Expected: [propext] or [propext, Quot.sound] or
axiom-free; 0 sorryAx; 0 new Classical.choice. Results must match the
in-file probes identically.
-/

#print axioms Tether.AnchorAns.three_distinct
#print axioms Tether.AnchorAns.exhaustive
#print axioms Tether.anchorOf2_true
#print axioms Tether.anchorOf2_false
#print axioms Tether.step_none
#print axioms Tether.step_some
#print axioms Tether.stepP_none
#print axioms Tether.stepP_some
#print axioms Tether.stepQuery_yes
#print axioms Tether.stepQuery_no
#print axioms Tether.stepQuery_refuse
#print axioms Tether.stepPQuery_yes
#print axioms Tether.stepPQuery_no
#print axioms Tether.stepPQuery_refuse
#print axioms Tether.step_eq_of_ne_qQuery
#print axioms Tether.runFrom_eq_of_forall_ne_qQuery
#print axioms Tether.step_query_unchanged
#print axioms Tether.step_refuse_routes
#print axioms Tether.stepP_refuse_undefined
#print axioms Tether.stepP_none_iff
#print axioms Tether.stepP_agrees_on_two
#print axioms Tether.step_two_never_refuse
#print axioms Tether.groundStep_preserves
#print axioms Tether.groundStep_len
#print axioms Tether.groundStep_refused_of_ne_yes
