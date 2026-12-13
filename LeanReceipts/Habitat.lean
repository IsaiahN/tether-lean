import LeanReceipts.TetherCore
import LeanReceipts.Seats

/-!
# Habitat - L3-O2: THE HABITAT BUILD, D3-E (Run 1315's third obligation, the
corridor's Lean lane; this module is NEW, built beside the banked
TetherCore / Seats landings - nothing outside it and the new probe file
is edited)

THE MAINTAINER RENAME (Run 1358's directive, carried 2026-12-12): the
routing rows below hand the named gap / mint / decision to "Isaiah" (the
person-name); each reads as handed to THE GROUND MAINTAINER (the office) -
roles bind to offices, not people (the relationship-relative law; the
occupant's operation delegated to the loop, Run 1055/1336). No identifier,
theorem or type changed by this row. Nothing here is, or supports, a
P-versus-NP claim. P VS NP: OPEN.

THE ONE QUESTION (L3-O2, carried verbatim): CAN THE HABITAT BUILD AT THE
CORRIDOR'S STANDARD - [H1] THE HABITAT AS AN INDUCTIVE ENUMERATION (Fig 11
:43-48: "The habitat is enumerated, never composed" - the enumeration's
inductive type built; the NEVER-COMPOSED face typed: no function Habitat
-> Term/the habitat's members are not compositions); [H2] THE CASCADE
PREDICATE (the DDT face :52-54: enumerate outward until the cascade stops
mattering - the cascade's monotone face typed; the stop condition
explicit); [H3] VALENCE AS A FUNCTION OF THE RESIDUAL (typed:
`valence : Actor -> Residual -> Valence` - NEVER a property of the actor:
the valence's type takes the residual as an argument; the never-a-property
face: two actors with the same residual get the same valence); [H4] THE
INTRODUCTION/EXCLUSION ASYMMETRY AS A MONOTONICITY THEOREM (the seat's
operations never SHRINK the enumerated set - the monotonicity theorem
PROVED over the seat operations banked in Seats.lean); [H5] the
non-vacuity capstone (the habitat inhabited; the asymmetry's strict face:
at least one operation that strictly grows it, at least one exclusion
that is real).

MODE: grounded (the kernel settles every theorem below; the module is a
PROTOCOL object, never a complexity claim).

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build -
no lean/lake worker running (0 of the 4-lean cap; tasklist swept). The
banked modules' OLEANs fresh on disk (TetherCore 996,640 B, Seats 610,816
B, RoleSeparation / CompositionRow / ReachFalls / ReachFallsChain /
PromoteGate / DB2Remainders / Readings all 12/12-stamped). D3-E's verbatim
anchor (watson_layer3reground.md, the bank line): "an inductive
enumeration (Fig 11 :43-48) with the cascade predicate (enumerate outward
until the cascade stops mattering - the DDT face, :52-54); valence as a
function OF the residual, never a property of the actor (typed:
`valence : Actor -> Residual -> Valence`); the introduction/exclusion
asymmetry as a monotonicity theorem (the seat's operations never shrink
the enumerated set). LOW-MID". FIG 11'S ROWS, VERBATIM: :43 "The habitat
is enumerated, never composed."; :44 "List everything in contact with the
residual, then what is in contact with those, and outward until the
cascade stops mattering."; :45 "actors: what acts on it, and what it acts
on"; :46 "conditions: light, water, temperature, season, terrain"; :47
"relations: pollination, predation, competition, dependency"; :48 "You do
not invent the list. You read it off the world, and what you cannot
perceive or measure yet is the residual."; :49 "An actor's valence is
relative to the residual, not a property it carries."; :50 "The same
actor is a benefactor to one residual and a malfactor to another, so
mutualism and parasitism are relations rather than kinds."; :51 "No
standing list of good actors survives a change of residual."; :52-53 "And
contact cascades. Scoping the habitat to direct contact is how DDT
reached the eagles: first-order enumeration, second-order effect, and the
residual that mattered was three steps out."; :61-62 "The seat's power is
asymmetric. Introduction is available; exclusion is not. You can add an
actor and you cannot subtract the habitat, because contact is a fact
about the world and does not consult you."; :63-64 "And in neither mode
is the habitat composed: unmaintained nothing composes it, maintained the
seat adds to a habitat it still did not author."; :66 "Isolation is not
removal of the habitat. It is substitution of one habitat for another."
THE BANKED FACES REUSED (never restated): TetherCore's Residual (the
per-slot residual, the valence's second argument and the enumeration's
anchor), Record/Entry/Origin; Seats.lean's Ruling and maintainRoute (the
maintainer's banked record-grade operation - the vehicle for the
never-composed face and the H4 monotonicity's second operation). The
closest banked fragment, `insertAtom` + `import_reaches_new` (TetherCore),
is the addition-only face at the LIBRARY grade; the habitat's ACTOR grade
is a different quantity, never silently substituted.

THE PRE-REGISTRATION (C2, frozen before the build; each obligation with
its planned theorem name):
- [H1] the inductive enumeration: `Actor` (uninterpreted, one field,
  DecidableEq), `Condition` (Fig 11 :46's five, exactly), `RelKind` (Fig
  11 :47's four, exactly), `World` (the list read off the world: the
  pool, the conditions, the direct-contact members, the relations, the
  impact read, the residual), `edge`, `Cascade` (the inductive cascade,
  base + outward step - NO Term/Bond/Record constructor anywhere), `Hab`
  (the habitat: enumerate the cascade). Planned theorems:
  `seat_route_world_invariant` (the banked record operation leaves the
  enumeration's source untouched, rfl), `habitat_record_blind` (the
  enumeration is unchanged across the record's whole content).
- [H2] the cascade predicate: `Cascade.up` (the monotone face in depth),
  `Cascade.up_le`, `CascadeStop` (the stop condition, EXPLICIT) +
  `cascade_stop_complete` (stabilization collapses the enumeration:
  Hab W a <-> Cascade W n a) + `stopWorldStop` (the stop condition
  inhabited).
- [H3] valence: `Valence` (two-valued, exactly the figure's :50 names),
  `valence (W : World) : Actor -> Residual -> Valence` (the residual an
  ARGUMENT). Planned theorems: `valence_ext` (same effect against the
  residual, same valence - the sameness face), `valence_ext_witness`
  (two DIFFERENT actors, same effect, same valence - valence is a
  function of the residual's reading, not of the actor's identity),
  `valence_flips` (the SAME actor, benefactor to one residual and
  malfactor to another - not carried; :50-51's face).
- [H4] the asymmetry: `Cascade.mono_world` (the enumeration is monotone
  in the world's contact data), `hab_mono_world`, `HabState` +
  `introWorld` + `seatIntroduce` (the habitat-grade seat operation:
  INTRODUCTION, Fig 11 :61) + `seatRoute` (the record-grade seat
  operation, composing Seats.lean's banked maintainRoute). Planned
  theorem: `seat_never_shrinks` (BOTH operations never shrink the
  enumerated set; the exclusion operation does not exist to test - HC-3).
- [H5] the capstone: `habitat_inhabited`, `introduce_strict_grows` (the
  asymmetry's strict face: an operation that strictly grows it),
  `exclusion_real` (an exclusion that is real: an enumerated actor that
  survives EVERY introduction), `ddt_three_steps` (the DDT face as a
  built point: an actor the first-order enumeration misses and the
  three-step enumeration catches - Fig 11 :52-54),
  `HabitatViable` + `habitat_viable` (the five faces simultaneously
  inhabited, the BridgeSpec/MinViable capstone's precedent) +
  `habitat_row` (the consolidated row).

THE FALSIFIERS, ARMED:
- HB-F1: the habitat composed - REFUSED: H1's never-composed face typed:
  `Cascade`'s constructors carry actors, contact edges and depths ONLY
  (no Term, no Bond, no Record, no Entry); the banked record-grade
  operation provably leaves the enumeration's source untouched
  (`seat_route_world_invariant`, rfl; `habitat_record_blind`).
- HB-F2: valence a property of the actor - REFUSED: the
  function-of-residual type carried (`valence W : Actor -> Residual ->
  Valence`, the residual an argument, never dropped) and the sameness
  theorem PROVED (`valence_ext` + `valence_ext_witness`) and the
  never-carried face PROVED (`valence_flips`: the same actor flips).
- HB-F3: the monotonicity asserted - REFUSED: H4 PROVED over the banked
  seat operations (`seat_never_shrinks` over `seatIntroduce` and
  `seatRoute`, the latter composing Seats.lean's `maintainRoute`).
- HB-F4: the non-vacuity skipped - REFUSED: H5's four witnesses built
  (inhabited; strict growth; a real exclusion; the DDT three-steps).

THE BRANCH TABLE (frozen): (a) the module builds clean - the audit's face
[propext, Quot.sound] or cleaner, 0 sorryAx, 0 NEW Classical.choice, H5's
capstone inhabited -> L3-O2 CLOSES; (b) a face blocks - named, priced;
(c) Fig 11's wording underdetermines a type - the honest face named. The
branch-(c) faces PRE-NAMED so they cannot arrive silently:
- HC-1: "outward until the cascade stops mattering" (:44) prices as the
  STABILIZATION condition `CascadeStop` + the collapse theorem
  (`cascade_stop_complete`): the seat judges per world when the cascade
  stops mattering; the module types the condition and proves what it
  buys, and never asserts a universal depth - the DDT face is the proof
  the bound matters (`ddt_three_steps`).
- HC-2: the valence read is TWO-VALUED (benefactor | malfactor, exactly
  the figure's :50 names; no third value invented); zero-or-negative
  impact reads malfactor at this grade.
- HC-3: the exclusion face is typed at the module boundary: the
  operations this module defines are `seatIntroduce` and `seatRoute`,
  and the monotonicity theorem covers BOTH; a universal "no removing
  function exists anywhere" is a meta-face the lane does not price (the
  same face as the criterion's field absence, Seats' ST-F1).
- HC-4: the conditions row (:46) and the relations row (:47) are typed
  as data (`Condition`'s five named; `RelKind`'s four named) carried in
  `World`; they do not enter the cascade (contact cascades between
  ACTORS, :45); the enumeration's active face is the actor grade.
- HC-5: the bank's `valence : Actor -> Residual -> Valence` is carried
  with the world's read PREPENDED (`valence W : Actor -> Residual ->
  Valence`; the MintModel per-instance precedent, DB3): the residual
  remains an ARGUMENT - the never-a-property face is the type's shape
  plus the theorems, not the arity alone.

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the actors are typed positions in a READ contact
structure (Fig 11 :48: the list is read off the world, never invented -
the pool is data in `World`, never constructed by a theorem); no
psychology, no intent is modeled (D3-D stays the named gap for Isaiah,
untouched); the impact read and the contact edges are per-world DATA
(the per-instance discipline, DB3's shape); the module composes the
banked faces (Residual; Ruling/maintainRoute) and adds the habitat's
actor-grade enumeration - it does not restate, weaken or re-derive any
banked theorem; `insertAtom` + `import_reaches_new` (the library grade)
is a RELATED, DIFFERENT quantity and is never substituted for the
habitat's actor grade.

BUILD-TIME DECISIONS NAMED (each reversible):
- HB-D1: `Actor` is an uninterpreted one-field structure (name : Nat)
  with DecidableEq: inhabited, admits distinct actors for the built
  witnesses; the names carry no semantics - the semantics lives in the
  witness worlds' documentation, never in the type.
- HB-D2: the cascade's base is DEPTH-AGNOSTIC (base at every depth): the
  enumeration is monotone in depth by construction and the stop
  condition prices exactly (`CascadeStop`).
- HB-D3: `impact : Actor -> Residual -> Int` is a `World` field: the
  actor's effect ON the residual, read per world; `valence` is DEFINED
  from it, never asserted.
- HB-D4: `HabState` carries the banked `Record` beside the world: the
  seat's record-grade operation (`seatRoute`, composing Seats.lean's
  `maintainRoute`) is the vehicle for the never-composed face: the
  habitat's source is provably untouched by the record's whole content.
- HB-D5: `HabitatViable` + `habitat_row`: the capstone def + the
  consolidated row, the Seats precedent (SE-D6).
- HB-D6: the three witness worlds (`habWorld0`, `stopWorld`, `ddtWorld`)
  are named defs so the characterization lemmas and the membership
  proofs stay decidable and readable; each is documentation carried in
  its doc comment.
- HB-N1 (a named remainder, NOT owed by D3-E's line): a computable
  bounded-enumeration function with a Bool membership face prices LOW
  and is left unbuilt; H2's ask (the monotone face typed; the stop
  condition explicit) is met by `Cascade.up` + `CascadeStop` +
  `cascade_stop_complete`.
-/

namespace Tether

/-! ## H1 - THE ENUMERATION'S TYPES (Fig 11 :45-48, typed) -/

/-- THE ACTOR (Fig 11 :45: "what acts on it, and what it acts on").
Uninterpreted, one field, DecidableEq (HB-D1): inhabited, admits distinct
actors; the name carries no semantics - the pool is READ data in `World`,
never invented (:48). -/
structure Actor where
  name : Nat
  deriving DecidableEq

/-- THE CONDITIONS (Fig 11 :46, the five named, exactly - no sixth
invented, no member dropped). -/
inductive Condition
  | light
  | water
  | temperature
  | season
  | terrain
  deriving DecidableEq

/-- THE RELATIONS (Fig 11 :47, the four named, exactly). The contact
edges' labels: the relations row of the enumeration. -/
inductive RelKind
  | pollination
  | predation
  | competition
  | dependency
  deriving DecidableEq

/-- THE WORLD, READ OFF (Fig 11 :48: "You do not invent the list. You
read it off the world"): the actors' pool, the conditions, the actors in
direct contact with the residual (the enumeration's stage one, :44),
the contact relations with their labels (:47), the impact read (HB-D3:
each actor's effect on a residual), and the residual itself (the
banked `Residual`, TetherCore's per-slot type - the enumeration's
anchor and the valence's second argument). -/
structure World where
  actors : List Actor
  conditions : List Condition
  direct : List Actor
  relations : List (Actor × Actor × RelKind)
  impact : Actor -> Residual -> Int
  residual : Residual

/-- THE CONTACT (Fig 11 :45's "what it acts on", at the actor grade):
`edge W a b` = a stands to b in one of the world's relations. -/
def edge (W : World) (a b : Actor) : Prop :=
  ∃ k : RelKind, (a, b, k) ∈ W.relations

/-- THE CASCADE ENUMERATION (Fig 11 :44), the inductive face of H1:
stage zero is direct contact with the residual (:44's first list); each
step enumerates outward - what is in contact with an enumerated member
is enumerated next. The NEVER-COMPOSED face is the type's shape: the
constructors carry actors, contact edges and depths ONLY - no `Term`, no
`Bond`, no `Record`, no `Entry` anywhere (HB-F1). The base is
DEPTH-AGNOSTIC (HB-D2). -/
inductive Cascade (W : World) : Nat -> Actor -> Prop
  | base (n : Nat) (a : Actor) (h : a ∈ W.direct) : Cascade W n a
  | step (n : Nat) (a b : Actor) (h : edge W a b) (hb : Cascade W n b) :
      Cascade W (n + 1) a

/-- THE HABITAT (Fig 11 :43: "The habitat is enumerated, never
composed"): an actor is in the habitat iff the cascade enumerates it at
some depth. The enumeration's members are actors read off the world,
not compositions of terms. -/
def Hab (W : World) (a : Actor) : Prop := ∃ n : Nat, Cascade W n a

/-! ## H2 - THE CASCADE PREDICATE (the DDT face :52-54) -/

/-- THE MONOTONE FACE IN DEPTH (H2): the enumeration only grows outward
- a member at depth n is a member at every deeper depth (HB-D2's
depth-agnostic base is what makes this definitional-friendly). -/
theorem Cascade.up (W : World) {n : Nat} {a : Actor} (h : Cascade W n a) :
    Cascade W (n + 1) a := by
  induction h with
  | base n a ha => exact Cascade.base (n + 1) a ha
  | step n a b he _ ih => exact Cascade.step (n + 1) a b he ih

/-- The monotone face, at every deeper depth. -/
theorem Cascade.up_le (W : World) {a : Actor} :
    ∀ {m n : Nat}, m ≤ n → Cascade W m a → Cascade W n a := by
  intro m n hmn
  induction hmn with
  | refl => intro hc; exact hc
  | step _ ih => intro hc; exact Cascade.up W (ih hc)

/-- THE STOP CONDITION, EXPLICIT (H2; Fig 11 :44's "outward until the
cascade stops mattering", HC-1): at depth n the cascade STOPS when every
member at depth n+1 is already a member at depth n - the stage where
enumerating further adds nothing. The seat judges this per world; the
module types the condition and proves below what it buys. -/
def CascadeStop (W : World) (n : Nat) : Prop :=
  ∀ a : Actor, Cascade W (n + 1) a → Cascade W n a

/-- A stopped cascade stays stopped: stabilization at n carries to every
deeper depth. -/
theorem cascade_stop_succ (W : World) (n : Nat) (h : CascadeStop W n) :
    CascadeStop W (n + 1) := by
  intro a hc
  rcases hc with ⟨m, a, ha⟩ | ⟨m, a, b, he, hb⟩
  · exact Cascade.base (n + 1) a ha
  · exact Cascade.step n a b he (h b hb)

theorem cascade_stop_ge (W : World) (n : Nat) (h : CascadeStop W n) :
    ∀ m : Nat, n ≤ m → CascadeStop W m := by
  intro m
  induction m with
  | zero =>
      intro hm
      have hn : n = 0 := Nat.le_zero.mp hm
      rw [hn] at h
      exact h
  | succ m ih =>
      intro hm
      rcases Nat.lt_or_ge n m with hlt | hge
      · exact cascade_stop_succ W m (ih (Nat.le_of_lt hlt))
      · rcases Nat.lt_or_ge n (m + 1) with h2 | h2
        · -- n = m: the goal is one stop-step beyond h
          have heq : n = m := Nat.le_antisymm (Nat.le_of_lt_succ h2) hge
          rw [heq] at h
          exact cascade_stop_succ W m h
        · have heq : n = m + 1 := Nat.le_antisymm hm h2
          rw [heq] at h
          exact h

/-- THE STOP'S COLLAPSE, downward: once the cascade has stopped at n,
no deeper member is new - every member at depth m >= n is a member at
depth n. -/
theorem cascade_stop_down (W : World) (n : Nat) (h : CascadeStop W n)
    {a : Actor} : ∀ m : Nat, n ≤ m → Cascade W m a → Cascade W n a := by
  intro m
  induction m with
  | zero =>
      intro hm hc
      have hn : n = 0 := Nat.le_zero.mp hm
      rw [hn]
      exact hc
  | succ m ih =>
      intro hm hc
      rcases Nat.lt_or_ge n m with hlt | hge
      · exact ih (Nat.le_of_lt hlt)
          ((cascade_stop_ge W n h m (Nat.le_of_lt hlt)) a hc)
      · rcases Nat.lt_or_ge n (m + 1) with h2 | h2
        · -- n = m: the stop itself steps the member down from m+1 to m
          have heq : n = m := Nat.le_antisymm (Nat.le_of_lt_succ h2) hge
          rw [heq] at h ⊢
          exact h a hc
        · have heq : n = m + 1 := Nat.le_antisymm hm h2
          rw [heq]
          exact hc

/-- H2'S THEOREM (`cascade_stop_complete`): the stop condition is
EXACTLY the enumeration's completion - once the cascade has stopped at
n, the habitat is the depth-n enumeration and nothing more. What the
stop buys, stated: enumerating to the stopped depth IS enumerating the
habitat. -/
theorem cascade_stop_complete (W : World) (n : Nat) (h : CascadeStop W n)
    (a : Actor) : Hab W a ↔ Cascade W n a := by
  constructor
  · rintro ⟨m, hm⟩
    rcases Nat.lt_or_ge m n with hlt | hge
    · exact Cascade.up_le W (Nat.le_of_lt hlt) hm
    · exact cascade_stop_down W n h m hge hm
  · intro hc
    exact ⟨n, hc⟩

/-! ## H3 - THE VALENCE, A FUNCTION OF THE RESIDUAL (Fig 11 :49-51) -/

/-- THE VALENCE (Fig 11 :50, exactly the figure's two names - HC-2: no
third value invented). -/
inductive Valence
  | benefactor
  | malfactor
  deriving DecidableEq

/-- THE VALENCE FUNCTION (H3; the bank's `valence : Actor -> Residual ->
Valence` carried with the world's read prepended, HC-5): the residual is
an ARGUMENT, never dropped. The valence is DEFINED from the impact read
(HB-D3), never asserted: an actor is a benefactor to a residual iff its
impact on that residual is positive; zero-or-negative impact reads
malfactor at this two-valued grade (HC-2). -/
def valence (W : World) : Actor -> Residual -> Valence := fun a R =>
  if 0 < W.impact a R then Valence.benefactor else Valence.malfactor

/-- H3'S SAMENESS THEOREM (`valence_ext`, the never-a-property face at
its typed core): valence depends on the actor only THROUGH its effect -
two actors whose impact reads agree against the residual get the SAME
valence. Valence is a function of the residual's reading, not of the
actor's identity (HB-F2). -/
theorem valence_ext (W : World) (a a' : Actor) (R : Residual)
    (h : W.impact a R = W.impact a' R) :
    valence W a R = valence W a' R := by
  unfold valence
  rw [h]

/-- The witness world for the valence faces (HB-D6): one actor; the
impact read ignores the actor and reads the residual's head slot. -/
def flipWorld : World :=
  { actors := [⟨0⟩], conditions := [], direct := [], relations := [],
    impact := (fun _ R => match R with
      | [] => (0 : Int)
      | v :: _ => v),
    residual := [] }

/-- H3'S NON-VACUITY FOR THE SAMENESS FACE (`valence_ext_witness`): two
DIFFERENT actors whose effect reads agree get the same valence - the
sameness face is not vacuous. -/
theorem valence_ext_witness :
    ∃ W a a' R, a ≠ a' ∧ valence W a R = valence W a' R :=
  ⟨flipWorld, ⟨0⟩, ⟨1⟩, [], by decide, by decide⟩

/-- H3'S NEVER-CARRIED FACE (`valence_flips`, Fig 11 :50-51 verbatim as
a built point): the SAME actor is a benefactor to one residual and a
malfactor to another - no standing list of good actors survives a change
of residual. The valence is NOT a property the actor carries (HB-F2). -/
theorem valence_flips :
    ∃ W a R1 R2, valence W a R1 = Valence.benefactor
      ∧ valence W a R2 = Valence.malfactor :=
  ⟨flipWorld, ⟨0⟩, [1], [-1], by decide, by decide⟩

/-! ## H4 - THE SEAT'S OPERATIONS AND THE ASYMMETRY (Fig 11 :61-64) -/

/-- THE HABITAT STATE: the world (the enumeration's source) beside the
banked record (HB-D4) - the seat's two grades of operation, the habitat
grade and the record grade, typed against one state. -/
structure HabState where
  world : World
  record : Record

/-- THE INTRODUCTION (Fig 11 :61: "You can add an actor"): the seat's
habitat-grade operation. The actor joins the pool and its relations
join the contact data; NOTHING is removed (the direct members, the
conditions, the impact read and the residual are carried unchanged). -/
def introWorld (W : World) (a : Actor)
    (rels : List (Actor × Actor × RelKind)) : World :=
  { W with actors := W.actors ++ [a], relations := W.relations ++ rels }

def seatIntroduce (S : HabState) (a : Actor)
    (rels : List (Actor × Actor × RelKind)) : HabState :=
  ⟨introWorld S.world a rels, S.record⟩

/-- THE ROUTE (the record grade): the banked maintainer operation
(Seats.lean's `maintainRoute`) routed on the state's record; the world
is carried UNTOUCHED - the record's whole content never reaches the
enumeration's source (HB-D4, the never-composed face's vehicle). -/
def seatRoute (S : HabState) (R : Ruling) : HabState :=
  ⟨S.world, maintainRoute S.record R⟩

/-- H1'S NEVER-COMPOSED FACE, PART 1 (`seat_route_world_invariant`): the
record-grade seat operation leaves the enumeration's source
definitionally untouched - the habitat is not composed from the record
(HB-F1; the rfl face, the `negPrice_carried_open` precedent). -/
theorem seat_route_world_invariant (S : HabState) (R : Ruling) :
    (seatRoute S R).world = S.world := rfl

/-- H1'S NEVER-COMPOSED FACE, PART 2 (`habitat_record_blind`): the
enumeration is unchanged across the record's whole content - two
records, one world, one habitat. The cascade consumed no Term, no Bond,
no Entry (HB-F1). -/
theorem habitat_record_blind (S : HabState) (R : Ruling) (a : Actor) :
    Hab S.world a ↔ Hab (seatRoute S R).world a := Iff.rfl

/-- THE ENUMERATION IS MONOTONE IN THE WORLD'S CONTACT DATA (H4's core
lemma): more direct members and more relations never lose a member. -/
theorem Cascade.mono_world (W W' : World)
    (hd : ∀ x : Actor, x ∈ W.direct → x ∈ W'.direct)
    (he : ∀ a b : Actor, edge W a b → edge W' a b) :
    ∀ {n : Nat} {a : Actor}, Cascade W n a → Cascade W' n a := by
  intro n a h
  induction h with
  | base n a ha => exact Cascade.base n a (hd a ha)
  | step n a b he' _ ih => exact Cascade.step n a b (he a b he') ih

theorem hab_mono_world (W W' : World)
    (hd : ∀ x : Actor, x ∈ W.direct → x ∈ W'.direct)
    (he : ∀ a b : Actor, edge W a b → edge W' a b)
    (a : Actor) (h : Hab W a) : Hab W' a := by
  obtain ⟨n, hc⟩ := h
  exact ⟨n, Cascade.mono_world W W' hd he hc⟩

/-- H4'S MONOTONICITY THEOREM (`seat_never_shrinks`, the
introduction/exclusion asymmetry as a theorem, Fig 11 :61-62): the
seat's operations NEVER shrink the enumerated set - the introduction
(habitat grade) only adds pool members and relations (the enumeration
is monotone in the contact data), and the route (record grade) leaves
the world untouched. There is no exclusion operation to test: the
module defines none, and any future seat operation must come with its
own never-shrinks proof (HC-3). -/
theorem seat_never_shrinks (S : HabState) (a : Actor)
    (rels : List (Actor × Actor × RelKind)) :
    (∀ x : Actor, Hab S.world x → Hab (seatIntroduce S a rels).world x)
      ∧ (∀ (R : Ruling) (x : Actor),
          Hab S.world x → Hab (seatRoute S R).world x) := by
  constructor
  · intro x h
    refine hab_mono_world S.world (seatIntroduce S a rels).world
      (fun _ hx => hx) ?_ x h
    intro x' y' he
    obtain ⟨k, hk⟩ := he
    exact ⟨k, List.mem_append_left _ hk⟩
  · intro _ _ h
    exact h

/-! ## H5 - THE NON-VACUITY CAPSTONE -/

/-- THE BUILT WORLDS (HB-D6). `habWorld0`: one actor, in direct contact
with the residual, no relations - the minimal inhabited habitat.
`stopWorld`: one direct member and one one-step contact - the cascade
stops at depth 1. `ddtWorld`: the DDT face's chain (documentation
carries the reading, never the type, HB-D1): the spray acts on the
insect (in direct contact with the residual); the fish is in contact
with the spray; the eagle is in contact with the fish - the eagle is
THREE steps out, the residual Carson traced (Fig 11 :52-54). -/
def habWorld0 : World :=
  { actors := [⟨0⟩], conditions := [], direct := [⟨0⟩], relations := [],
    impact := fun _ _ => 0, residual := [] }

def stopWorld : World :=
  { actors := [⟨0⟩, ⟨1⟩], conditions := [], direct := [⟨0⟩],
    relations := [(⟨1⟩, ⟨0⟩, RelKind.dependency)],
    impact := fun _ _ => 0, residual := [] }

def ddtWorld : World :=
  { actors := [⟨0⟩, ⟨1⟩, ⟨2⟩, ⟨3⟩], conditions := [], direct := [⟨0⟩],
    relations := [(⟨1⟩, ⟨0⟩, RelKind.predation),
      (⟨2⟩, ⟨1⟩, RelKind.predation), (⟨3⟩, ⟨2⟩, RelKind.predation)],
    impact := fun _ _ => 0, residual := [] }

/-- The DDT world's characterization: the cascade enumerates only the
chain, and each member's depth is at least its chain length. -/
theorem ddtWorldChar (n : Nat) (a : Actor) (hc : Cascade ddtWorld n a) :
    a = ⟨0⟩ ∨ (a = ⟨1⟩ ∧ 1 ≤ n) ∨ (a = ⟨2⟩ ∧ 2 ≤ n)
      ∨ (a = ⟨3⟩ ∧ 3 ≤ n) := by
  induction hc with
  | base _ a ha =>
      simp only [ddtWorld] at ha
      simp at ha
      exact Or.inl ha
  | step _ a b he _ ih =>
      simp only [edge] at he
      obtain ⟨k, hk⟩ := he
      simp only [ddtWorld] at hk
      simp at hk
      rcases hk with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
      · -- a = ⟨1⟩, b = ⟨0⟩: 1 <= n+1 unconditionally
        exact Or.inr (Or.inl ⟨rfl, Nat.succ_le_succ (Nat.zero_le _)⟩)
      · -- a = ⟨2⟩, b = ⟨1⟩: the IH puts b at depth >= 1
        rcases ih with h | ⟨-, h⟩ | ⟨h, -⟩ | ⟨h, -⟩
        · exact absurd h (by decide)
        · exact Or.inr (Or.inr (Or.inl ⟨rfl, Nat.succ_le_succ h⟩))
        · exact absurd h (by decide)
        · exact absurd h (by decide)
      · -- a = ⟨3⟩, b = ⟨2⟩: the IH puts b at depth >= 2
        rcases ih with h | ⟨h, -⟩ | ⟨-, h⟩ | ⟨h, -⟩
        · exact absurd h (by decide)
        · exact absurd h (by decide)
        · exact Or.inr (Or.inr (Or.inr ⟨rfl, Nat.succ_le_succ h⟩))
        · exact absurd h (by decide)

/-- THE DDT FACE, NEGATIVE SIDE: the first-order enumeration (depth 2)
misses the eagle - first-order enumeration is how DDT reached the
eagles unseen (Fig 11 :52-54). -/
theorem ddt_not_two : ¬ Cascade ddtWorld 2 ⟨3⟩ := by
  intro hc
  rcases ddtWorldChar 2 ⟨3⟩ hc with h | ⟨h, -⟩ | ⟨h, -⟩ | ⟨-, h⟩
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · omega

/-- THE DDT FACE, POSITIVE SIDE: the three-step enumeration catches the
eagle - "the residual that mattered was three steps out". -/
theorem ddt_at_three : Cascade ddtWorld 3 ⟨3⟩ :=
  Cascade.step 2 ⟨3⟩ ⟨2⟩ ⟨RelKind.predation, by simp [ddtWorld]⟩
    (Cascade.step 1 ⟨2⟩ ⟨1⟩ ⟨RelKind.predation, by simp [ddtWorld]⟩
      (Cascade.step 0 ⟨1⟩ ⟨0⟩ ⟨RelKind.predation, by simp [ddtWorld]⟩
        (Cascade.base 0 ⟨0⟩ (by simp [ddtWorld]))))

/-- H5'S DDT FACE (`ddt_three_steps`): a built world and an actor the
first-order enumeration misses and the three-step enumeration catches -
the cascade's depth bound matters, and the stop condition is where the
seat's judgment lives (HC-1). -/
theorem ddt_three_steps : ∃ W x, ¬ Cascade W 2 x ∧ Cascade W 3 x :=
  ⟨ddtWorld, ⟨3⟩, ddt_not_two, ddt_at_three⟩

/-- THE STOP CONDITION INHABITED (`stopWorldStop`): at depth 1 the
cascade has stopped on `stopWorld` - every depth-2 member is already a
depth-1 member. The stop condition is not an empty specification
(HC-1). -/
theorem stopWorldStop : CascadeStop stopWorld 1 := by
  intro a hc
  rcases hc with ⟨m, a, ha⟩ | ⟨m, a, b, he, -⟩
  · exact Cascade.base 1 a ha
  · simp only [edge] at he
    obtain ⟨k, hk⟩ := he
    simp only [stopWorld] at hk
    simp at hk
    obtain ⟨rfl, rfl, -⟩ := hk
    exact Cascade.step 0 ⟨1⟩ ⟨0⟩ ⟨RelKind.dependency, by simp [stopWorld]⟩
      (Cascade.base 0 ⟨0⟩ (by simp [stopWorld]))

/-- H5'S INHABITED FACE (`habitat_inhabited`): the habitat is not an
empty specification - the minimal world's one actor is enumerated at
depth 0. -/
theorem habitat_inhabited : ∃ W a, Hab W a :=
  ⟨habWorld0, ⟨0⟩, ⟨0, Cascade.base 0 ⟨0⟩ (by simp [habWorld0])⟩⟩

/-- H5'S STRICT FACE (`introduce_strict_grows`): at least one seat
operation STRICTLY grows the enumerated set - an actor outside the
habitat, introduced in contact with a member, lands inside. The
asymmetry is not the trivial identity. -/
theorem introduce_strict_grows :
    ∃ (S : HabState) (a : Actor) (rels : List (Actor × Actor × RelKind))
      (x : Actor), ¬ Hab S.world x
        ∧ Hab (seatIntroduce S a rels).world x := by
  refine ⟨⟨ddtWorld, []⟩, ⟨5⟩, [(⟨5⟩, ⟨0⟩, RelKind.predation)], ⟨5⟩, ?_, ?_⟩
  · rintro ⟨n, hc⟩
    rcases ddtWorldChar n ⟨5⟩ hc with h | ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩
    · exact absurd h (by decide)
    · exact absurd h (by decide)
    · exact absurd h (by decide)
    · exact absurd h (by decide)
  · exact ⟨1, Cascade.step 0 ⟨5⟩ ⟨0⟩
      ⟨RelKind.predation, List.mem_append_right _ (by simp)⟩
      (Cascade.base 0 ⟨0⟩
        (by show (⟨0⟩ : Actor) ∈ ddtWorld.direct
            exact by simp [ddtWorld]))⟩

/-- H5'S REAL-EXCLUSION FACE (`exclusion_real`): an exclusion that is
REAL - an actually-enumerated actor that survives EVERY introduction:
the seat cannot subtract the habitat, because contact is a fact about
the world and does not consult you (Fig 11 :61-62). -/
theorem exclusion_real :
    ∃ (S : HabState) (x : Actor), Hab S.world x
      ∧ ∀ (a : Actor) (rels : List (Actor × Actor × RelKind)),
          Hab (seatIntroduce S a rels).world x := by
  refine ⟨⟨habWorld0, []⟩, ⟨0⟩,
    ⟨0, Cascade.base 0 ⟨0⟩ (by simp [habWorld0])⟩, ?_⟩
  intro a rels
  exact (seat_never_shrinks ⟨habWorld0, []⟩ a rels).1 ⟨0⟩
    ⟨0, Cascade.base 0 ⟨0⟩ (by simp [habWorld0])⟩

/-- THE CAPSTONE (`HabitatViable`): the five faces as ONE conjunction -
the habitat inhabited; the strict face; the real-exclusion face; the
DDT face; the stop condition inhabited (the BridgeSpec/MinViable
capstone's precedent). -/
def HabitatViable : Prop :=
  (∃ W a, Hab W a)
    ∧ (∃ (S : HabState) (a : Actor)
        (rels : List (Actor × Actor × RelKind)) (x : Actor),
        ¬ Hab S.world x ∧ Hab (seatIntroduce S a rels).world x)
    ∧ (∃ (S : HabState) (x : Actor), Hab S.world x
        ∧ ∀ (a : Actor) (rels : List (Actor × Actor × RelKind)),
            Hab (seatIntroduce S a rels).world x)
    ∧ (∃ W x, ¬ Cascade W 2 x ∧ Cascade W 3 x)
    ∧ (∃ W n, CascadeStop W n ∧ ∃ a : Actor, Cascade W n a)

/-- H5'S CAPSTONE (`habitat_viable`): the five faces SIMULTANEOUSLY
inhabited - one proof, five witnesses, no hypothesis. -/
theorem habitat_viable : HabitatViable :=
  ⟨habitat_inhabited, introduce_strict_grows, exclusion_real,
    ddt_three_steps,
    ⟨stopWorld, 1, stopWorldStop,
      ⟨⟨0⟩, Cascade.base 1 ⟨0⟩ (by simp [stopWorld])⟩⟩⟩

/-- THE CONSOLIDATED ROW (`habitat_row`, HB-D5, mirroring seats_row's
form): [1] H2's monotone face in depth; [2] H2's stop-collapse theorem;
[3] H3's sameness face; [4] H3's never-carried face; [5]-[6] H4's
monotonicity over both seat operations; [7] H1's never-composed face
(the record operation never touches the enumeration's source); [8]-[12]
H5's five non-vacuity faces including the capstone. L3-O2's branch-(a)
face. -/
theorem habitat_row :
    (∀ (W : World) (n : Nat) (a : Actor), Cascade W n a → Cascade W (n + 1) a)
      ∧ (∀ (W : World) (n : Nat), CascadeStop W n →
          ∀ a : Actor, Hab W a ↔ Cascade W n a)
      ∧ (∀ (W : World) (a a' : Actor) (R : Residual),
          W.impact a R = W.impact a' R → valence W a R = valence W a' R)
      ∧ (∃ W a R1 R2, valence W a R1 = Valence.benefactor
          ∧ valence W a R2 = Valence.malfactor)
      ∧ (∀ (S : HabState) (a : Actor)
          (rels : List (Actor × Actor × RelKind)) (x : Actor),
          Hab S.world x → Hab (seatIntroduce S a rels).world x)
      ∧ (∀ (S : HabState) (R : Ruling) (x : Actor),
          Hab S.world x → Hab (seatRoute S R).world x)
      ∧ (∀ (S : HabState) (R : Ruling), (seatRoute S R).world = S.world)
      ∧ (∃ W a, Hab W a)
      ∧ (∃ (S : HabState) (a : Actor)
          (rels : List (Actor × Actor × RelKind)) (x : Actor),
          ¬ Hab S.world x ∧ Hab (seatIntroduce S a rels).world x)
      ∧ (∃ (S : HabState) (x : Actor), Hab S.world x
          ∧ ∀ (a : Actor) (rels : List (Actor × Actor × RelKind)),
              Hab (seatIntroduce S a rels).world x)
      ∧ (∃ W x, ¬ Cascade W 2 x ∧ Cascade W 3 x)
      ∧ (∃ W n, CascadeStop W n ∧ ∃ a : Actor, Cascade W n a)
      ∧ HabitatViable :=
  ⟨fun W n a hc => Cascade.up W hc,
    fun W n h a => cascade_stop_complete W n h a,
    valence_ext, valence_flips,
    fun S a rels x h => (seat_never_shrinks S a rels).1 x h,
    fun S R x h => (seat_never_shrinks S ⟨0⟩ []).2 R x h,
    seat_route_world_invariant, habitat_inhabited, introduce_strict_grows,
    exclusion_real, ddt_three_steps,
    ⟨stopWorld, 1, stopWorldStop,
      ⟨⟨0⟩, Cascade.base 1 ⟨0⟩ (by simp [stopWorld])⟩⟩,
    habitat_viable⟩

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms Cascade.up
#print axioms Cascade.up_le
#print axioms cascade_stop_complete
#print axioms valence_ext
#print axioms valence_ext_witness
#print axioms valence_flips
#print axioms Cascade.mono_world
#print axioms seat_never_shrinks
#print axioms seat_route_world_invariant
#print axioms habitat_record_blind
#print axioms ddt_not_two
#print axioms ddt_at_three
#print axioms ddt_three_steps
#print axioms stopWorldStop
#print axioms habitat_inhabited
#print axioms introduce_strict_grows
#print axioms exclusion_real
#print axioms habitat_viable
#print axioms habitat_row

end Tether
