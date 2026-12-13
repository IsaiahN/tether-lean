import LeanReceipts.Habitat

/-!
# HabitatProbe - the independent audit pass over LeanReceipts.Habitat (L3-O2):
every theorem re-probed outside the module; the habitat's types checked.
-/

#print axioms Tether.Cascade.up
#print axioms Tether.Cascade.up_le
#print axioms Tether.Cascade.mono_world
#print axioms Tether.cascade_stop_complete
#print axioms Tether.valence_ext
#print axioms Tether.valence_ext_witness
#print axioms Tether.valence_flips
#print axioms Tether.seat_never_shrinks
#print axioms Tether.seat_route_world_invariant
#print axioms Tether.habitat_record_blind
#print axioms Tether.ddt_not_two
#print axioms Tether.ddt_at_three
#print axioms Tether.ddt_three_steps
#print axioms Tether.stopWorldStop
#print axioms Tether.habitat_inhabited
#print axioms Tether.introduce_strict_grows
#print axioms Tether.exclusion_real
#print axioms Tether.habitat_viable
#print axioms Tether.habitat_row

#check @Tether.Actor
#check @Tether.Condition
#check @Tether.RelKind
#check @Tether.World
#check @Tether.edge
#check @Tether.Cascade
#check @Tether.Hab
#check @Tether.CascadeStop
#check @Tether.Valence
#check @Tether.valence
#check @Tether.HabState
#check @Tether.introWorld
#check @Tether.seatIntroduce
#check @Tether.seatRoute
#check @Tether.HabitatViable

-- The verbatim bank faces, re-checked at the probe:
-- H3's typed face: the residual is an ARGUMENT of the valence function.
#check fun (W : Tether.World) => Tether.valence W
example (W : Tether.World) : Tether.Actor -> Tether.Residual -> Tether.Valence :=
  Tether.valence W
-- H1's never-composed face at the type grade: the enumeration's
-- constructors carry no Term/Bond/Record (the inductive's own signature).
#check @Tether.Cascade.base
#check @Tether.Cascade.step
