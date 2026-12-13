import LeanReceipts.TetherCore
import LeanReceipts.AnchorGround
import LeanReceipts.RoleSeparation
import LeanReceipts.CompositionRow

/-!
# ReachFalls - THE REACH-FALLS FACE (Run 1299's named next move, BUILD 3)
(the corridor's Lean lane; this module is NEW, built beside the banked
TetherCore / AnchorGround / RoleSeparation / CompositionRow /
NegActionsFace landings - nothing outside it is edited)

THE ONE QUESTION (the orchestrator's fire, carried verbatim): CAN THE
REACH-FALLS FACE BE DERIVED IN LEAN AT THE CORRIDOR'S STANDARD - the
theorem: the REFUSAL of a claim REMOVES THE STANDING of the claim's
downstream compositions [what the refusal removes the standing of: the
claim's compositions' reach - DERIVED from the append-only transition + the
closure's structure, NOT STIPULATED - the reach-falls theorem's derivation
face: the reach's fall follows from the record's non-deletion + the
refusal's append + the closure's composition rules]?

MODE: grounded (the kernel settles every instance below; the module is a
PROTOCOL object, never a complexity claim).

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build -
no lean/lake worker running (0 of the 4-lean cap); the five banked
modules' OLEANs fresh on disk (TetherCore 996,640 B - Run 1297's stamped
bytes, AnchorGround 485,392 B, RoleSeparation 575,616 B, CompositionRow
66,696 B, NegActionsFace 75,184 B). The reach's existing faces searched in
the built modules: TetherCore's `isRefusedEntry` (the entry-grade standing
face, whose docstring itself prices T2.9 as MID and NOT built),
`refuseEntry`/`non_deletion` (the append-only transition), `compose_inside`
and `closure_wall` (the closure's composition rules), `held_then_refused`
and `never_held_distinct` (the never-held vs held-and-given-up
distinguishability); CompositionRow's refuse-route row (provenance
persists, the refusal recorded, the rightness face externally stated);
RoleSeparation's `verdict_record_blind` (the kernel never reads the
record); AnchorGround's `groundStep_preserves` (non-deletion under BOTH
anchor routes). The Formula's reach face, verbatim (THE_FORMULA, "The
record and the reach"): "a term is reachable if it is derivable under
everything currently held, so what happens to terms built on a refuted one
follows from derivation rather than being stipulated, and a refused term
cannot cycle back without new growth"; Fig 6 :42-46 "What is recorded only
grows. What is reachable is derived, and it can fall. A refutation adds a
term that refuses; it removes nothing, and the reach falls because
something was added rather than because anything was deleted."; Fig 5
:52-55 "What it removes is not a term but a term's standing to be composed
over. Nothing leaves the library. What falls is the reach."; step 8 "the
REACH is different - larger by what was accepted and composable, smaller
by what a refusal removed the standing of". THE GAP: nothing in the built
modules DERIVES the reach's fall - every piece above is banked, the
composition of them into the fall is this build.

THE PRE-REGISTRATION (C2, frozen before the build):
- THE DERIVATION FACE STATED FIRST: the reach-falls theorem's fall follows
  from the BUILT structures, never an axiom - [the append-only transition:
  `refuseEntry` appends the refusal entry, and `non_deletion` keeps every
  old entry, so the record GROWS by one and DELETES nothing] + [the
  Mint's standing guard: the record-grade Mint of a composition over an
  operand requires the operand NOT to be refused in the record; the
  appended refusal of the claim is exactly a refusal of the claim's term]
  + [the closure's structure: `InClosure` reads ONLY the Library, so the
  closure's face is record-blind - the closure conjunct of the
  composition's reach face is UNCHANGED by the route, and the fall lives
  entirely in the standing conjunct]. The fall's CAUSE is the ADDITION
  (the record grows by one); nothing is deleted anywhere.
- THE COMPATIBILITY FACE (RF-F2) built beside: non-deletion AND
  reach-falls COHERE as one conjunction - after the refuse route every old
  entry remains, the record is longer, the refused term is STILL IN the
  record (held-and-given-up, never deleted), AND its standing has fallen.
  The two quantities of Fig 6 :43 - one monotone, one not - as built
  points.
- THE STABILITY FACE: the fall cannot cycle back - the refusal persists
  under both record transitions and under ANY anchor route
  (`groundStep_preserves` composed): "a term cannot cycle in and out,
  because the refusal never leaves the record" (Fig 6 :44-46).

THE FALSIFIERS, ARMED:
- RF-F1: the reach-falls stipulated - REFUSED BY CONSTRUCTION: no
  assumption, no axiom, no hypothesis about the claim's rightness or the
  ground's correctness enters any theorem; every proof is list membership
  plus the banked faces, and every banked theorem is probed by `#print
  axioms` at the end of this file. Hypothesis-free-ness IS the derivation
  face: the fall holds for every record, every claim, every operand.
- RF-F2: the reach-falls contradicting non-deletion - REFUSED BY BUILD:
  `nondeletion_reachfall_cohere` proves the two faces COEXIST as one
  conjunction; `fall_in_standing_not_closure` locates the fall entirely in
  the standing conjunct while the closure conjunct is unchanged - nothing
  is deleted in either quantity.
- RF-F3: a nuance dropped - carried: (i) NOTHING IS EVER DELETED (the term
  remains in the record while refused: the compatibility theorem's
  conjuncts, TetherCore's `held_then_refused` face generalized to the
  route); (ii) the reach falls because something was ADDED (the growth
  face is a conjunct of the theorem, the cause named); (iii) the closure
  is record-blind and monotone - the fall is in the standing face, NEVER
  in the closure (`fall_in_standing_not_closure`); (iv) no cycling back
  (`refused_persists`, `refused_persists_ground`); (v) rightness stays
  EXTERNAL (`fall_independent_of_rightness`: the fall and the kernel's
  verdict are separate faces, Fig 10 :65-66 composed with T2.9); (vi)
  never-held vs held-and-given-up stays distinguishable (the compatibility
  theorem's term-remains conjunct); (vii) the Mint's refusal face applies
  to the OPERAND composed over (`mint_refuses_downstream`), never silently
  to the composed term's own guards.

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the fall is built at the SINGLE COMPOSITION STEP grade
(the direct composition over the refused term; the deep sub-term
enumeration and the run-level fold are priced follow-ons, never silently
assumed); the closure stays the atoms-over-Library closure (DB2's
settle-seam - "a settled molecule becomes an atom for whatever composes
over it" - still parked at Layer 2); the record enters the Mint ONLY
through the standing guard (the three guards and the bargain reuse
TetherCore's model untouched); the kernel's rightness is NOT certified
for ANY kernel model (RoleSeparation's scope line, carried); which ground
the anchor instantiates stays outside by construction (Run 1296 GAP 5's
remainder).
[Run 1343: These are the arrangement's proof that it has an outside. - the kernel-unreachable faces are not defects but the arrangement's own law: no seat checks itself; the boundary drawn as types.]

BUILD-TIME DECISIONS NAMED (each reversible):
- RF-D1: the standing face lives at the TERM grade (`Refused r t`: a
  refusal entry bearing t's term is in the record), composed with
  TetherCore's entry-grade `isRefusedEntry` by a definitional iff
  (`refused_entry_iff`) - one face, two grades, never two quantities.
- RF-D2: the downstream composition is taken at the DIRECT composition
  grade - d's term IS `Term.bonded b e.term y` (the record-grade
  composition step, the closure's own `compose_inside` shape). The deep
  sub-term enumeration (every composition THROUGH the refused term at any
  depth) prices as a follow-on; the direct grade is where the fall is
  derived, and the derivation face does not depend on the enumeration.
- RF-D3: the record enters the Mint ONLY through the standing guard
  (`mintOKr` = the built Mint predicate + the operand's standing); the
  Library and the three guards are untouched, so the closure stays
  record-blind by construction (RF-D3 is why `fall_in_standing_not_closure`
  is a theorem and not a convention).
- RF-D4: the stability face is built at the single-step grade and the
  anchor-route grade; the run-level fold (a List Entry of ground steps) is
  priced, not built - the single-step persistence is what the fold would
  compose over, named so it cannot be silently assumed.
- RF-D5: `Standing r t` is the refusal's removal face ONLY (`¬ Refused r
  t`); the admission face ("nothing composes over what was never admitted
  as a part", Fig 12 :106) stays at DB2's settle-seam pricing - never
  silently merged into the standing.
-/

namespace Tether

/-! ## The record-grade refusal and standing faces (RF-D1) -/

/-- The record-grade refusal face: the term `t` is REFUSED in record `r`
iff a refusal entry bearing `t` as its term is in the record. TetherCore's
entry-grade `isRefusedEntry` at the term grade - one face, two grades
(RF-D1). -/
def Refused (r : Record) (t : TSig) : Prop :=
  ∃ e' ∈ r, e'.origin = Origin.refused ∧ e'.term = t

/-- The composition-with-TetherCore face (RF-D1): the entry-grade
`isRefusedEntry` and the term-grade `Refused` are the SAME face by
definitional composition. -/
theorem refused_entry_iff (r : Record) (e : Entry) :
    isRefusedEntry r e ↔ Refused r e.term := by
  constructor
  · rintro ⟨e', he', ho, ht⟩
    exact ⟨e', he', ho, ht⟩
  · rintro ⟨e', he', ho, ht⟩
    exact ⟨e', he', ho, ht⟩

/-- The standing to be composed over (Fig 5 :54: "What it removes is not a
term but a term's standing to be composed over"): the term's standing in
record `r` is exactly its NOT being refused there. RF-D5: this is the
refusal's REMOVAL face only - the admission face stays at DB2's
settle-seam pricing, never silently merged. -/
def Standing (r : Record) (t : TSig) : Prop := ¬ Refused r t

/-! ## The refuse route's addition face (the fall's CAUSE) -/

/-- THE ADDITION FACE (the derivation's cause, named): at the refuse route
the refusal entry is ADDED and the record GROWS by one. "The reach falls
because something was added rather than because anything was deleted"
(Fig 6 :42-43) - the addition is a built conjunct, never a gloss. -/
theorem refused_appended (r : Record) (e : Entry) :
    refusedOf e ∈ refuseEntry r e ∧ (refuseEntry r e).length = r.length + 1 := by
  refine ⟨?_, refuse_len r e⟩
  simp [refuseEntry, refusedOf]

/-- THE REFUSAL RECORDED AT THE TERM GRADE: the appended refusal entry
bears the claim's own term with the refused origin, so the claim's term IS
refused in the refuse-route output - assembled from the addition face's
membership plus two definitional equalities (the stamp and the term are
the entry's own), never an axiom (RF-F1). -/
theorem refused_here (r : Record) (e : Entry) :
    Refused (refuseEntry r e) e.term :=
  ⟨refusedOf e, (refused_appended r e).1, rfl, rfl⟩

/-- THE STANDING FACE (T2.9's first half): appending the refusal of the
claim REMOVES the claim's standing to be composed over. DERIVED: the
standing is `¬ Refused`, and the appended refusal entry bears the claim's
own term with the refused origin - list membership under the append, never
an axiom (RF-F1). -/
theorem standing_removed (r : Record) (e : Entry) :
    ¬ Standing (refuseEntry r e) e.term :=
  fun h => h (refused_here r e)

/-- The record-grade refusal checker: an EXACT Bool face over the built
grammar's entries (RoleSeparation's decidable Entry equality composed with
the append-only record; "Never let a filter hand you a verdict" - this is
the lineage check, not the ground's). -/
def isRefusedB (r : Record) (e : Entry) : Bool :=
  r.any fun e' => decide (e'.origin = Origin.refused) && decide (e'.term = e.term)

theorem isRefusedB_iff (r : Record) (e : Entry) :
    isRefusedB r e = true ↔ isRefusedEntry r e := by
  simp only [isRefusedB, List.any_eq_true, isRefusedEntry, Bool.and_eq_true,
    decide_eq_true_eq]

theorem isRefusedB_witness_true :
    isRefusedB [⟨⟨.st, Term.astate StateKind.space⟩, .refused, 1⟩]
      ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩ = true := by
  decide

theorem isRefusedB_witness_false :
    isRefusedB [⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩]
      ⟨⟨.st, Term.astate StateKind.time⟩, .minted, 0⟩ = false := by
  decide

/-! ## The Mint's refusal face on the downstream compositions (RF-D3) -/

/-- The record-grade Mint for a composition over the operand `x`: the
BUILT Mint predicate (the three guards AND the bargain, TetherCore's
model, untouched) plus THE STANDING GUARD - the operand composed over must
not be refused in the record (Fig 5 :54-55; RF-D3: the record enters ONLY
here). -/
def mintOKr (r : Record) (M : MintModel) (cur : Currencies) (x : TSig)
    (d : TSig) : Prop :=
  mintOK M cur d ∧ ¬ Refused r x

/-- THE MINT'S REFUSAL FACE ON THE DOWNSTREAM COMPOSITION (T2.9's second
half): after the refuse route, the Mint refuses EVERY composition over the
refused claim - the standing guard fails because the appended refusal
bears the claim's term. DERIVED from the addition face, never stipulated
(the hypothesis list is empty: the fall holds for every record, every
claim, every bond, every other operand - RF-F1). -/
theorem mint_refuses_downstream (r : Record) (e : Entry) (M : MintModel)
    (cur : Currencies) (b : Bond) (y : Term (Kd.other e.term.1)) :
    ¬ mintOKr (refuseEntry r e) M cur e.term
      (⟨Kd.other e.term.1, Term.bonded b e.term.2 y⟩ : TSig) :=
  fun h => h.2 (refused_here r e)

/-! ## The reach step at the closure grade: where the fall lives (RF-F2, RF-F3) -/

/-- The composition's reach face at the record grade: the bonded
arrangement is inside the closure (the built `compose_inside`'s shape) AND
the operand composed over carries standing (the record's face). Two
conjuncts, two quantities (Fig 6 :43). -/
def ReachStep (r : Record) (G : Library) (e : Entry) (b : Bond)
    (y : Term (Kd.other e.term.1)) : Prop :=
  InClosure G (Kd.other e.term.1) (Term.bonded b e.term.2 y) ∧ ¬ Refused r e.term

/-- THE FALL'S LOCATION (RF-F2 and RF-F3's (iii) as a built point): after
the refuse route the CLOSURE conjunct is UNCHANGED (the wall is
record-blind: `InClosure` reads only the Library, and the refuse route
touches only the record) while the standing conjunct has FALLEN - so the
reach's fall lives ENTIRELY in the standing face, derived from the
appended refusal, never from a deletion and never from the closure. Fig 6
:43 verbatim: "the closure and the reach are two quantities: one monotone,
one not." -/
theorem fall_in_standing_not_closure (r : Record) (G : Library) (e : Entry)
    (b : Bond) (y : Term (Kd.other e.term.1))
    (hc : InClosure G (Kd.other e.term.1) (Term.bonded b e.term.2 y)) :
    InClosure G (Kd.other e.term.1) (Term.bonded b e.term.2 y)
      ∧ ¬ ReachStep (refuseEntry r e) G e b y :=
  ⟨hc, fun h => h.2 (refused_here r e)⟩

/-! ## The stability face: no cycling back (RF-F3's (iv)) -/

/-- THE FALL IS STABLE under both record transitions: once the term is
refused, both ACCEPT and REFUSE keep it refused - the refusal never leaves
the record ("a term cannot cycle in and out", Fig 6 :44-46). -/
theorem refused_persists (r : Record) (e e'' : Entry) (h : Refused r e.term) :
    Refused (acceptEntry r e'') e.term ∧ Refused (refuseEntry r e'') e.term := by
  unfold Refused at h ⊢
  obtain ⟨e', he', ho, ht⟩ := h
  obtain ⟨hm, hr⟩ := non_deletion r e' e'' he'
  exact ⟨⟨e', hm, ho, ht⟩, ⟨e', hr, ho, ht⟩⟩

/-- THE FALL IS STABLE under ANY anchor route: the ground's answer - yes,
no, or refuse - appends and deletes nothing, so the refused term stays
refused (`groundStep_preserves` composed). The fall cannot cycle back
without new growth. -/
theorem refused_persists_ground (r : Record) (e e'' : Entry) {Sigma : Type}
    (O : Anchor Sigma) (w : List Sigma) (h : Refused r e.term) :
    Refused (groundStep r e'' O w) e.term := by
  unfold Refused at h ⊢
  obtain ⟨e', he', ho, ht⟩ := h
  exact ⟨e', groundStep_preserves r e'' e' O w he', ho, ht⟩

/-! ## THE COMPATIBILITY THEOREM (RF-F2): non-deletion AND reach-falls cohere -/

/-- THE COMPATIBILITY THEOREM (the branch table's named co-theorem): after
the refuse route, ALL FACES COEXIST - [1] nothing is deleted (every old
entry remains), [2] the record GROWS by one (the addition face), [3] the
refused term is STILL IN the record (held-and-given-up: TetherCore's
`held_then_refused` face generalized to the route - never-held stays
distinguishable by `never_held_distinct`), [4] AND the standing has
fallen. The record's monotone face and the reach's falling face are ONE
state, not a contradiction (Fig 6 :42-46; RF-F2). -/
theorem nondeletion_reachfall_cohere (r : Record) (e : Entry) (he : e ∈ r) :
    (∀ e' ∈ r, e' ∈ refuseEntry r e)
      ∧ (refuseEntry r e).length = r.length + 1
      ∧ e ∈ refuseEntry r e
      ∧ Refused (refuseEntry r e) e.term := by
  refine ⟨fun e' he' => (non_deletion r e' e he').2, refuse_len r e,
    (non_deletion r e e he).2, refused_here r e⟩

/-! ## The rightness face stays external through the fall (RF-F3's (v)) -/

/-- THE FALL IS INDEPENDENT OF RIGHTNESS (Fig 10 :65-66 composed with
T2.9): the standing falls at the refuse route WHATEVER the kernel's
verdict on the refused claim is - the fall is a record-side face, the
rightness a ground-side face, and the kernel never reads the record
(`verdict_record_blind` composed through the route). A wrongly refused
claim loses its composability just the same: that is the protocol's
honesty, and the correction stays the ground's office. -/
theorem fall_independent_of_rightness (r : Record) (e : Entry) (K : Kernel) :
    ¬ Standing (refuseEntry r e) e.term
      ∧ (RightFace K (refuseEntry r e) e ↔ RightFace K r e) := by
  refine ⟨standing_removed r e, ?_⟩
  have hr : groundStep r e (anchorRefuse (Sigma := Unit)) ([] : List Unit)
      = refuseEntry r e :=
    groundStep_refuse_route r e (anchorRefuse (Sigma := Unit)) ([] : List Unit)
      (anchorRefuse_ne_yes ([] : List Unit))
  rw [← hr]
  exact refuse_route_rightness_unchanged r e e (anchorRefuse (Sigma := Unit))
    ([] : List Unit) K

/-! ## THE REACH-FALLS THEOREM (T2.9, the consolidated form) -/

/-- THE REACH-FALLS THEOREM (T2.9, the consolidated form, DERIVED NOT
STIPULATED): at the refuse route the reach falls, and every conjunct is a
built face - [1] NOTHING deleted (every old entry remains), [2] the record
GROWS by one (the fall's cause is the ADDITION), [3] the refused claim's
standing to be composed over is REMOVED, [4] the Mint refuses the
downstream composition over the refused claim (the standing guard fails),
[5] the closure conjunct PERSISTS (the fall never came from the closure),
[6] the refusal is recorded and the term remains (held-and-given-up). The
derivation face: the only machinery is list membership over the append,
TetherCore's `non_deletion`/`refuse_len`, and the standing guard's
definition - no axiom, no assumption about rightness (RF-F1). -/
theorem reach_falls (r : Record) (e : Entry) (he : e ∈ r) (G : Library)
    (M : MintModel) (cur : Currencies) (b : Bond)
    (y : Term (Kd.other e.term.1))
    (hc : InClosure G (Kd.other e.term.1) (Term.bonded b e.term.2 y)) :
    (∀ e' ∈ r, e' ∈ refuseEntry r e)
      ∧ (refuseEntry r e).length = r.length + 1
      ∧ ¬ Standing (refuseEntry r e) e.term
      ∧ ¬ mintOKr (refuseEntry r e) M cur e.term
          (⟨Kd.other e.term.1, Term.bonded b e.term.2 y⟩ : TSig)
      ∧ InClosure G (Kd.other e.term.1) (Term.bonded b e.term.2 y)
      ∧ Refused (refuseEntry r e) e.term
      ∧ e ∈ refuseEntry r e := by
  refine ⟨fun e' he' => (non_deletion r e' e he').2, refuse_len r e,
    standing_removed r e, mint_refuses_downstream r e M cur b y, hc,
    refused_here r e, (non_deletion r e e he).2⟩

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms refused_entry_iff
#print axioms refused_appended
#print axioms refused_here
#print axioms standing_removed
#print axioms isRefusedB_iff
#print axioms isRefusedB_witness_true
#print axioms isRefusedB_witness_false
#print axioms mint_refuses_downstream
#print axioms fall_in_standing_not_closure
#print axioms refused_persists
#print axioms refused_persists_ground
#print axioms nondeletion_reachfall_cohere
#print axioms fall_independent_of_rightness
#print axioms reach_falls

end Tether
