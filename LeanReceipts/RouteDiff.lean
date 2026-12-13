import LeanReceipts.TetherCore
import LeanReceipts.AnchorGround
import LeanReceipts.RoleSeparation
import LeanReceipts.CompositionRow
import LeanReceipts.ReachFalls
import LeanReceipts.DB2Remainders

/-!
# RouteDiff - THE ROUTE DIFF + THE PREDICTION FUNCTION (L3-O7 + L3-O10,
the re-grounded build order's FINAL PAIRED OBLIGATION, Runs 1315-1323's
sequence) (the corridor's Lean lane; this module is NEW, built beside the
banked landings - nothing outside it is edited)

THE ONE QUESTION (the orchestrator's order, carried verbatim): CAN THE ROUTE
DIFF AND THE PREDICTION FUNCTION BUILD AT THE CORRIDOR'S STANDARD - [P1] THE
PREDICTION FUNCTION [L3-O10]: the per-instance prediction's type built [the
frame's prediction over a slot: predict : Prediction -> Slot -> Answer or the
corridor's own form per the bank's pricing "the prediction function MID per
instance" - the bank's exact pricing, verbatim (watson_layer3reground.md
L3-O10): "L3-O10 (PERCEIVE remainder): the prediction function `Gamma(b,a)`
concrete per instance (DB3's parameterized shape at the belief/action grade).
MID - per-instance, scales with instances."; the prediction's falsifiable
face [the prediction carries what would refute it]]; [P2] THE RESIDUAL PER
SLOT [the R stage]: the residual's computation typed [the banked per-slot
residual in TetherCore REUSED - verified: `Residual := List Z`, `slotRead`,
`liveMass`, `Support`, `support_iff` all present and reused verbatim -
composed, never duplicated]; [P3] THE ROUTE DIFF [L3-O7]: the boundary diff's
FIVE ROUTES as an enumerated outcome type [transferred | novel |
brokenRebinding | brokenMechanism | refuted - THE README'S EXACT NAMES]; the
diff's routing law PROVED [which route a residual takes, as a function of the
prediction's face and the record: a REFUTED prediction routes to MINT; a
mechanism-broken one routes to MINT; transferred/novel/broken-rebinding route
back to PERCEIVE - the routing table as a theorem]; the route's determinism
face [the same residual, same record, same route]; [P4] THE MINT TIE [the two
MINT-routing routes compose with the banked mintOK/admission faces - the
route's output feeds the built Mint predicate, never a separate channel];
[P5] the non-vacuity capstone [all five routes inhabited simultaneously - one
instance per route].

MODE: grounded (the kernel settles every instance below; the module is a
PROTOCOL object, never a complexity claim).

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build - no
lean/lake/docker worker running (0 of the 4-lean cap; one Lean build at a
time); the banked OLEANs fresh on disk (TetherCore 996,640 B, AnchorGround,
RoleSeparation, CompositionRow, ReachFalls, DB2Remainders - today's stamped
bytes). THE README'S FLOWCHART, VERBATIM (branch general-agent, fetched):
"P[PERCEIVE bet act observe] --> R[R residual per slot]; R --> Q{ROUTE
boundary diff}; Q -->|TRANSFERRED| P; Q -->|NOVEL| P; Q -->|BROKEN
rebinding| P; Q -->|BROKEN mechanism| M[MINT if the bargain pays];
Q -->|REFUTED| M; M --> A[ACCEPT stamp origin and seq]; A --> S[SETTLE ground
pays]; S --> PR[PROMOTE generators cross up]; PR --> P" - THE FIVE ROUTES
ARE THE DIFF'S ONLY OUTCOMES. THE FORMULA'S STEP 2, VERBATIM: "TRANSFERRED
nothing owed / NOVEL extend perception, aim the probe / BROKEN - rebinding
re-fit, do not mint / BROKEN - mechanism a mint is owed / REFUTED a term held
is false; what is owed is a refusal, not an explanation - the first four sort
R by what is MISSING; the fifth by what is WRONG, and no arrangement of the
other four reaches it". Fig 5 :49-54, verbatim: "held: the model was right,
nothing owed / new: extend perception, aim the probe here / mis-attached:
refit what you have, do not invent / mechanism broken: a new term is owed"
and the amendment ":53 refuted: a term we hold is wrong; a term is owed that
says so"; :54 "Same mint operator, same three guards, same bargain." Symbols
:31-33, verbatim: "Gamma(b,a) the prediction - What the library says should
happen, given belief b and action a."; :36-44: "R the residual - The gap
between prediction and observation ... R is measured per slot, never as a
single global number." Fig 1 :9-11, verbatim: "perceive - plan - act -
predict / one bet per object slot, every action / residual R indexed by
object slot".

THE PRE-REGISTRATION (C2, frozen before the build):
- [P1] THE PREDICTION FUNCTION: `PredictModel (B A)` - the belief `b` and the
  action `a` are the model's OWN grade parameters (DB3's parameterized shape
  at the belief/action grade; the bank's pricing is PER INSTANCE, and the
  coverage table's named gap "no instance supplies a concrete prediction
  function" is closed by the built `bitPredict`); `pred : B -> A -> Residual`
  is the per-slot prediction (Fig 1 :9-11: one bet per object slot; the
  residual indexed by object slot, NEVER aggregated); the R stage's
  computation `residualOf` types the per-slot gap `slotGap`; THE FALSIFIABLE
  FACE: `perceive_support_iff` - the prediction is refuted exactly at the
  slots where the prediction's reading differs from the observation's, and
  the refutation is DECIDABLE (`perceiveDec`, composed on the banked
  `support_iff`).
- [P2] THE RESIDUAL PER SLOT: `residualOf` lands in the BANKED `Residual`
  (`List Z`, TetherCore, kept verbatim); `support_of_residualOf_iff` composes
  the banked `liveMass_lt_iff`/`Support` - the banked per-slot residual is
  REUSED, never duplicated, and the Mint's SUPPORT guard consumes it
  UNCHANGED (the RouteModel's `missingFace` is the banked `Support` of the
  computed residual; `mint_route_gated` composes the banked admission whose
  first guard IS that Support).
- [P3] THE ROUTE DIFF: `Route` - the FIVE constructors, exactly the README's
  five names (transferred / novel / brokenRebinding / brokenMechanism /
  refuted); `Route.all_len = 5` and `Route.exhaustive` are theorems (RF-F1:
  no sixth route, no renamed route); `routeOf` is the boundary diff; the
  routing table is FIVE IFF THEOREMS (`route_refuted_iff`,
  `route_transferred_iff`, `route_novel_iff`, `route_brokenRebinding_iff`,
  `route_brokenMechanism_iff`) + the WRONG/MISSING disjointness
  (`missing_routes_never_refuted`: no arrangement of the four MISSING bins
  reaches REFUTED - THE_FORMULA step 2 verbatim) + the determinism
  (`route_congr`/`route_deterministic`: the same residual, the same record
  face, the same route); the destination law
  (`route_destinations`/`mintOwed_iff`): REFUTED and BROKEN-mechanism route
  to MINT, the other three back to PERCEIVE.
- [P4] THE MINT TIE: on either MINT route the admission consumes the FULL
  BUILT `admitOK` (`mint_route_gated` composes the banked
  `admission_guards_all_present`: the route alone never admits - the
  README's MINT node is conditional, "MINT if the bargain pays"); the
  refuted route's record face is the BUILT refuse machinery
  (`refuted_route_records_refusal`, `refuted_route_standing_falls`,
  `refuted_route_ground_records` - CompositionRow/ReachFalls/AnchorGround
  composed); a refusal-stamped entry is never an admission
  (`refuted_route_no_explanation_channel` - THE_FORMULA: "what is owed is a
  refusal, not an explanation"); and the refusing TERM pays the SAME
  bargain through the SAME `admitOK` on the SAME `mintOK`
  (`refuted_route_pays_same_bargain` - Fig 5 :54 verbatim: "Same mint
  operator, same three guards, same bargain"). NO NEW ADMISSION PREDICATE
  EXISTS IN THIS MODULE.
- [P5] THE CAPSTONE: `capstone_all_five_routes` - ONE record, FIVE models,
  all five routes inhabited SIMULTANEOUSLY (one instance per route).

THE FALSIFIERS, ARMED:
- RDF-F1: a sixth route or a renamed route - REFUSED: the five EXACTLY as
  the README names them; `Route.all_len = 5` and `Route.exhaustive` are
  theorems, not conventions.
- RDF-F2: the routing asserted - REFUSED: every routing row is an IFF
  THEOREM derived from `routeOf`'s definition; the disjointness and the
  determinism are theorems; no route is postulated.
- RDF-F3: a MINT route bypassing mintOK - REFUSED: the two MINT routes
  compose the BANKED `mintOK`/`admitOK`/`refuseEntry`/admission machinery
  verbatim; the refuted route's refusal is recorded by the BUILT
  `refuseEntry` and its standing falls by the BUILT reach faces; the
  module defines NO admission predicate and NO new channel.

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the DIRECTION check (THE_FORMULA step 2's LIMIT face: "a
frame searching for an answer of a given SHAPE holds that shape as a
PREFERENCE, not a term ... Every check here runs on the MECHANISM and none
on the DIRECTION OF THE QUESTION") is D3-D's NAMED GAP - no theorem here
touches the frame's intent, and none is smuggled in (the honest face, as
priced). The WHICH-TERM ranking (Fig 5 :58-60: the candidates are
ENUMERABLE, ranked by the residual that PERSISTS AND DOES NOT TREND DOWN)
is NAMED, NOT BUILT - it prices as a follow-on; the diff reads ONE bound
term (`held : TSig`, DB-RD2). The belief `b`, the weighting `w` (Symbols
:18-26) and the action `a` stay the model's grade parameters - the model is
PARAMETERIZED by them; no universal frame is built. The observation `o'`
is a parameter of the model's application (the world's face, Symbols
:31-32). The kernel's rightness is NOT certified for ANY kernel model
(RoleSeparation's scope line, carried); which ground the anchor
instantiates stays outside by construction (Run 1296 GAP 5's remainder).

BUILD-TIME DECISIONS NAMED (each reversible):
- DB-RD1: the WRONG face routes FIRST (`routeOf`'s order): the fifth bin is
  what is WRONG; a MISSING-first arrangement would let the four MISSING
  bins reach REFUTED, which THE_FORMULA step 2 refuses verbatim ("no
  arrangement of the other four reaches it").
- DB-RD2: the diff reads ONE bound term (`held : TSig`) - the candidates
  are enumerable (Fig 5 :58) and the WHICH-TERM ranking prices as a
  follow-on; the single-bound grade is where the routing law is derived
  (ReachFalls' RF-D2 single-grade discipline, carried).
- DB-RD3: the MISSING bins' two classification faces (`isNew`,
  `isRebind`) are explicit Bool fields supplied PER INSTANCE (DB3's
  parameterized shape); BROKEN-mechanism is the residual bin of the
  MISSING sort (Fig 5 :12-14).
- DB-RD4: the prediction is per-instance OPAQUE (`pred` is a field) - the
  corpus supplies the prediction's SHAPE (Gamma(b,a), per slot), never a
  universal Gamma; the concrete instance `bitPredict` is this module's
  built witness (the bank's L3-O10 pricing: concrete PER INSTANCE).
- DB-RD5: `slotGap` is the Nat absolute value of the banked `slotRead`s'
  difference (`Int.natAbs`), and `residualOf`'s entries are cast to `Z` to
  land in the BANKED `Residual := List Z` - the banked type is kept, never
  duplicated.
-/

namespace Tether

/-! ## [P1] The prediction function (L3-O10): the per-instance face -/

/-- THE PREDICTION FACE, PER INSTANCE (the bank's L3-O10 pricing verbatim:
"the prediction function `Gamma(b,a)` concrete per instance - DB3's
parameterized shape at the belief/action grade"). Symbols :31-33 verbatim:
"Gamma(b,a) the prediction - What the library says should happen, given
belief b and action a." The belief `B` and the action `A` are the model's
own grade parameters; the prediction is read PER SLOT (Fig 1 :9-11: one bet
per object slot, every action; the residual indexed by object slot, never
aggregated). -/
structure PredictModel (B A : Type) where
  /-- Gamma(b,a): the per-slot prediction, as a slot map (Symbols :31-33). -/
  pred : B → A → Residual

/-- o' the observation (Symbols :31-32): what actually happened, per slot. -/
abbrev Observation := Residual

/-- The per-slot gap: |Gamma(b,a)_s - o'_s| (THE_FORMULA step 1 verbatim:
"R = |Gamma(b,a) - o'| per slot s"), as the absolute value of the BANKED
`slotRead`s' difference (DB-RD5: the banked per-slot reader is reused,
never duplicated). -/
def slotGap (p o : Residual) (s : ℕ) : ℕ :=
  (slotRead p s - slotRead o s).natAbs

/-- The per-slot tail: o shifted by one slot. o's slot-(s+1) reading IS
the tail's slot-s reading, which keeps the per-slot face exact. -/
def slotTail (o : Residual) : Residual :=
  match o with
  | [] => []
  | _ :: t => t

theorem slotTail_slotRead (o : Residual) (s : ℕ) :
    slotRead (slotTail o) s = slotRead o (s + 1) := by
  cases o with
  | nil => rfl
  | cons _ _ => rfl

/-- THE R STAGE'S COMPUTATION, TYPED: the residual as the per-slot gap's
slot map, landing in the BANKED `Residual := List Z` (DB-RD5). The
recursion is STRUCTURAL on the prediction's slots (the observation is
consumed slot by slot through the banked `slotRead`/`slotTail`), so every
equation is definitionally reducible. -/
def residualOf : Residual → Residual → Residual
  | [], o => o.map (fun v => ((Int.natAbs (0 - v) : ℕ) : ℤ))
  | p :: pt, o =>
      ((Int.natAbs (p - slotRead o 0) : ℕ) : ℤ) :: residualOf pt (slotTail o)

/-- THE PER-SLOT FACE: the computed residual's slot-s reading IS the slot-s
gap - the computation is per slot, never an aggregate (Fig 1 :19 verbatim:
"The residual is indexed by object slot, not aggregated"). -/
theorem residualOf_slotRead (p o : Residual) (s : ℕ) :
    slotRead (residualOf p o) s = ((slotGap p o s : ℕ) : ℤ) := by
  induction s generalizing p o with
  | zero =>
      cases p with
      | nil =>
          cases o with
          | nil => rfl
          | cons _ _ => rfl
      | cons _ _ => rfl
  | succ s ih =>
      cases p with
      | nil =>
          cases o with
          | nil => rfl
          | cons _ ot => exact ih [] ot
      | cons _ pt =>
          cases o with
          | nil => exact ih pt []
          | cons _ ot => exact ih pt ot

/-- The liveness core, CHOICE-FREE: a difference's absolute value is live
exactly when the operands differ - the core `Int` facts (`Int.natAbs_eq_zero`,
`Int.eq_of_sub_eq_zero`, `sub_self`) and the Nat order, no Classical.choice
(the audit's finding: `Int.natAbs_sub_pos_iff` drags Classical.choice, which
the corridor's standard refuses). -/
theorem natAbs_sub_live (x y : ℤ) : 0 < (x - y).natAbs ↔ x ≠ y := by
  constructor
  intro h hc
  rw [hc] at h
  have hz : ((y : ℤ) - y).natAbs = 0 := by
    rw [sub_self]
    rfl
  rw [hz] at h
  exact absurd h (Nat.lt_irrefl 0)
  intro h
  cases hb : (x - y).natAbs with
  | zero =>
      exfalso
      rw [Int.natAbs_eq_zero] at hb
      exact h (Int.eq_of_sub_eq_zero hb)
  | succ m =>
      exact Nat.succ_pos m

/-- THE FALSIFIER, PER SLOT: the gap is live at slot s EXACTLY where the
prediction's reading differs from the observation's - the prediction
carries what would refute it, and the refuter is the per-slot difference
itself (THE_FORMULA step 1's |Gamma(b,a) - o'|; Fig 5 :49's "held" face at
the empty extreme). -/
theorem slotGap_live_iff (p o : Residual) (s : ℕ) :
    0 < slotGap p o s ↔ slotRead p s ≠ slotRead o s :=
  natAbs_sub_live (slotRead p s) (slotRead o s)

/-- THE PREDICTION FUNCTION AT THE CORRIDOR'S OWN FORM: the frame's
prediction over the slots, queried with the observation - the R stage of
the README's loop (P[PERCEIVE bet act observe] --> R[R residual per slot]),
composed on the banked `residualOf`. -/
def perceive (B A : Type) (m : PredictModel B A) (o : Observation) (b : B)
    (a : A) : Residual :=
  residualOf (m.pred b a) o

theorem perceive_slotRead (B A : Type) (m : PredictModel B A) (o : Observation)
    (b : B) (a : A) (s : ℕ) :
    slotRead (perceive B A m o b a) s = ((slotGap (m.pred b a) o s : ℕ) : ℤ) :=
  residualOf_slotRead (m.pred b a) o s

/-- [P2] THE RESIDUAL PER SLOT, COMPOSED ON THE BANKED FACES: the computed
residual has live mass at a slot iff the gap is live there - the BANKED
`liveMass_lt_iff` composed with the computation's per-slot face; the banked
per-slot residual is REUSED, never duplicated. -/
theorem support_of_residualOf_iff (p o : Residual) :
    Support (residualOf p o) ↔ ∃ s : ℕ, 0 < slotGap p o s := by
  constructor
  · rintro ⟨s, hs⟩
    rw [liveMass_lt_iff, residualOf_slotRead, Int.natCast_pos] at hs
    exact ⟨s, hs⟩
  · rintro ⟨s, hs⟩
    refine ⟨s, ?_⟩
    rw [liveMass_lt_iff, residualOf_slotRead, Int.natCast_pos]
    exact hs

/-- THE PREDICTION'S FALSIFIABLE FACE (P1): the prediction is refuted
EXACTLY where its reading differs from the observation's - the falsifier
is carried by the prediction itself, per slot, and it is DECIDABLE
(`perceiveDec` below, composed on the banked `support_iff`). THE_FORMULA
step 1's face at the falsifiable grade. -/
theorem perceive_support_iff (B A : Type) (m : PredictModel B A)
    (o : Observation) (b : B) (a : A) :
    Support (perceive B A m o b a) ↔ ∃ s : ℕ, slotRead (m.pred b a) s ≠ slotRead o s := by
  unfold perceive
  rw [support_of_residualOf_iff]
  constructor
  · rintro ⟨s, hs⟩
    exact ⟨s, (slotGap_live_iff _ _ s).mp hs⟩
  · rintro ⟨s, hs⟩
    exact ⟨s, (slotGap_live_iff _ _ s).mpr hs⟩

instance perceiveDec (B A : Type) (m : PredictModel B A) (o : Observation)
    (b : B) (a : A) : Decidable (Support (perceive B A m o b a)) := by
  unfold perceive
  infer_instance

/-- THE FALSIFIABLE-FACE ROW: the prediction carries its refutation - the
iff above AND the decidability of the refutation, one conjunction (P1's
"the prediction carries what would refute it"). -/
theorem perceive_refutation_carried (B A : Type) (m : PredictModel B A)
    (o : Observation) (b : B) (a : A) :
    (Support (perceive B A m o b a) ↔ ∃ s : ℕ, slotRead (m.pred b a) s ≠ slotRead o s)
      ∧ Nonempty (Decidable (Support (perceive B A m o b a))) :=
  ⟨perceive_support_iff B A m o b a, ⟨perceiveDec B A m o b a⟩⟩

/-- THE CONCRETE PREDICTION FUNCTION (the bank's named gap, L3-O10's
coverage row verbatim: "no instance supplies a concrete prediction
function" - this one does): the betting instance over the Bool belief and
action grades; the prediction is a per-slot slot map supplied at the model
(DB-RD4: per instance, opaque at the model). -/
def bitPredict : PredictModel Bool Bool := ⟨fun _ _ => [1, -1]⟩

/-- The instance's held face: the prediction matches the observation it
bet on, at EVERY slot - nothing is owed (Fig 5 :49's "held" face as a
built point on the concrete instance). -/
theorem bitPredict_holds (b : Bool) (a : Bool) :
    ¬ Support (perceive Bool Bool bitPredict [1, -1] b a) := by
  intro h
  rw [perceive_support_iff] at h
  obtain ⟨s, hs⟩ := h
  simp only [bitPredict] at hs
  exact hs rfl

/-- The instance's refuted face: against the observation that differs at
slot 1, the prediction IS refuted, and the falsifier is the slot-1
difference (the refutation carried, as a built point). -/
theorem bitPredict_refuted_witness (b : Bool) (a : Bool) :
    Support (perceive Bool Bool bitPredict [1, 1] b a)
      ∧ slotRead (bitPredict.pred b a) 1 ≠ slotRead [1, 1] 1 := by
  refine ⟨?_, ?_⟩
  · rw [perceive_support_iff]
    exact ⟨1, by simp only [bitPredict]; decide⟩
  · simp only [bitPredict]
    decide

/-! ## [P3] The route diff (L3-O7): the boundary diff's five routes -/

/-- THE FIVE ROUTES, exactly as the README's flowchart names them (branch
general-agent, verbatim): "Q{ROUTE boundary diff}; Q -->|TRANSFERRED| P;
Q -->|NOVEL| P; Q -->|BROKEN rebinding| P; Q -->|BROKEN mechanism|
M[MINT if the bargain pays]; Q -->|REFUTED| M". THE_FORMULA step 2: the
first four sort R by what is MISSING; the fifth by what is WRONG. (RF-F1:
no sixth route, no renamed route - `Route.all_len` and `Route.exhaustive`
are theorems.) -/
inductive Route where
  | transferred
  | novel
  | brokenRebinding
  | brokenMechanism
  | refuted
  deriving DecidableEq

def Route.all : List Route :=
  [.transferred, .novel, .brokenRebinding, .brokenMechanism, .refuted]

theorem Route.all_len : Route.all.length = 5 := rfl

theorem Route.exhaustive (q : Route) : q ∈ Route.all := by
  cases q <;> simp [Route.all]

/-- Bool helper: from ¬(b = true) conclude b = false (the Bool's two
constructors, a noConfusion step, never an assertion). -/
theorem bool_eq_false_of_not_eq_true {b : Bool} (h : ¬(b = true)) : b = false := by
  cases hb : b with
  | false => rfl
  | true => exact absurd hb h

/-- Bool helper: from b = false conclude ¬(b = true) (the same
noConfusion face, the other direction). -/
theorem not_eq_true_of_eq_false {b : Bool} (h : b = false) : ¬(b = true) :=
  fun hc => Bool.noConfusion (h.symm.trans hc)

/-- The admission stamp is distinct from the refusal stamp (the origin
alphabet's distinctness, a noConfusion step). -/
theorem Origin.minted_ne_refused : Origin.minted ≠ Origin.refused := by
  intro hc
  cases hc

/-! The five routes are pairwise distinct (RF-F1's distinctness face; each
is a noConfusion step, never an assertion). -/

theorem Route.transferred_ne_novel (h : Route.transferred = Route.novel) : False := by cases h
theorem Route.transferred_ne_rebinding (h : Route.transferred = Route.brokenRebinding) : False := by cases h
theorem Route.transferred_ne_mechanism (h : Route.transferred = Route.brokenMechanism) : False := by cases h
theorem Route.transferred_ne_refuted (h : Route.transferred = Route.refuted) : False := by cases h
theorem Route.novel_ne_transferred (h : Route.novel = Route.transferred) : False := by cases h
theorem Route.novel_ne_rebinding (h : Route.novel = Route.brokenRebinding) : False := by cases h
theorem Route.novel_ne_mechanism (h : Route.novel = Route.brokenMechanism) : False := by cases h
theorem Route.novel_ne_refuted (h : Route.novel = Route.refuted) : False := by cases h
theorem Route.rebinding_ne_transferred (h : Route.brokenRebinding = Route.transferred) : False := by cases h
theorem Route.rebinding_ne_novel (h : Route.brokenRebinding = Route.novel) : False := by cases h
theorem Route.rebinding_ne_mechanism (h : Route.brokenRebinding = Route.brokenMechanism) : False := by cases h
theorem Route.rebinding_ne_refuted (h : Route.brokenRebinding = Route.refuted) : False := by cases h
theorem Route.mechanism_ne_transferred (h : Route.brokenMechanism = Route.transferred) : False := by cases h
theorem Route.mechanism_ne_novel (h : Route.brokenMechanism = Route.novel) : False := by cases h
theorem Route.mechanism_ne_rebinding (h : Route.brokenMechanism = Route.brokenRebinding) : False := by cases h
theorem Route.mechanism_ne_refuted (h : Route.brokenMechanism = Route.refuted) : False := by cases h

/-- THE DIFF'S MODEL: the prediction's face (P1), the observation, the ONE
bound term the diff reads (DB-RD2), and the MISSING bins' two
classification faces supplied per instance (DB-RD3). -/
structure RouteModel where
  /-- Gamma(b,a): the per-slot prediction (P1). -/
  pred : Residual
  /-- o': the observation (Symbols :31-32). -/
  obs : Residual
  /-- the bound term the diff reads (Fig 5 :58: the candidates are
  enumerable; the WHICH-TERM ranking prices as a follow-on, DB-RD2). -/
  held : TSig
  /-- NOVEL's face: extend perception, aim the probe (Fig 5 :50). -/
  isNew : Bool
  /-- BROKEN-rebinding's face: re-fit, do not mint (Fig 5 :51). -/
  isRebind : Bool

/-- THE DIFF'S WRONG FACE: a term held is false - read from the BUILT
record's refusal face (ReachFalls' `Refused`, reused verbatim; the fifth
bin sorts by what is WRONG, never by a new quantity). -/
def wrongFace (r : Record) (m : RouteModel) : Prop := Refused r m.held

/-- THE DIFF'S MISSING FACE: the gap is live somewhere - the BANKED
`Support` of the computed residual (P2's composition; the first four bins
sort R by what is MISSING, THE_FORMULA step 2). -/
def missingFace (m : RouteModel) : Prop := Support (residualOf m.pred m.obs)

/-- The WRONG face's exact Bool checker over the built record (the
corridor's decidability discipline; a filter, never the ground). -/
def refusedTB (r : Record) (t : TSig) : Bool :=
  r.any fun e => decide (e.origin = Origin.refused) && decide (e.term = t)

theorem refusedTB_iff (r : Record) (t : TSig) :
    Refused r t ↔ refusedTB r t = true := by
  simp only [Refused, refusedTB, List.any_eq_true, Bool.and_eq_true,
    decide_eq_true_eq]

instance refusedTDec (r : Record) (t : TSig) : Decidable (Refused r t) :=
  decidable_of_iff _ (refusedTB_iff r t).symm

instance wrongFaceDec (r : Record) (m : RouteModel) : Decidable (wrongFace r m) := by
  unfold wrongFace
  exact refusedTDec r m.held

instance missingFaceDec (m : RouteModel) : Decidable (missingFace m) := by
  unfold missingFace
  infer_instance

/-- THE BOUNDARY DIFF (THE_FORMULA step 2, the README's ROUTE node): the
WRONG face routes FIRST (DB-RD1 - the fifth bin is what is WRONG, and no
arrangement of the other four reaches it); the first four sort the MISSING
face by the three kinds: NOVEL (extend perception), BROKEN-rebinding
(re-fit, do not mint), BROKEN-mechanism (a mint is owed - the residual
bin); TRANSFERRED is the empty-owed route (nothing is MISSING: Fig 5 :49's
"held" face). -/
def routeOf (r : Record) (m : RouteModel) : Route :=
  if wrongFace r m then .refuted
  else if missingFace m then
    (if m.isNew then .novel else if m.isRebind then .brokenRebinding else .brokenMechanism)
  else .transferred

/-- ROUTING ROW 1 (THE ROUTING TABLE AS A THEOREM, RDF-F2): the diff
routes to REFUTED iff the WRONG face fires - a term held is false (Fig 5
:53 verbatim: "refuted: a term we hold is wrong"). -/
theorem route_refuted_iff (r : Record) (m : RouteModel) :
    routeOf r m = .refuted ↔ wrongFace r m := by
  unfold routeOf
  by_cases hw : wrongFace r m
  · rw [if_pos hw]
    exact ⟨fun _ => hw, fun _ => rfl⟩
  · refine ⟨fun h => absurd ?_ hw, fun hc => absurd hc hw⟩
    rw [if_neg hw] at h
    by_cases hm : missingFace m
    · rw [if_pos hm] at h
      by_cases hn : m.isNew = true
      · rw [if_pos hn] at h
        exact absurd h Route.novel_ne_refuted
      · rw [if_neg hn] at h
        by_cases hr : m.isRebind = true
        · rw [if_pos hr] at h
          exact absurd h Route.rebinding_ne_refuted
        · rw [if_neg hr] at h
          exact absurd h Route.mechanism_ne_refuted
    · rw [if_neg hm] at h
      exact absurd h Route.transferred_ne_refuted

/-- ROUTING ROW 2: the diff routes to TRANSFERRED iff nothing is wrong AND
nothing is missing - the model was right, nothing owed (Fig 5 :49
verbatim). -/
theorem route_transferred_iff (r : Record) (m : RouteModel) :
    routeOf r m = .transferred ↔ ¬wrongFace r m ∧ ¬missingFace m := by
  unfold routeOf
  constructor
  · intro h
    by_cases hc : wrongFace r m
    · rw [if_pos hc] at h
      exact absurd h.symm Route.transferred_ne_refuted
    · refine ⟨hc, ?_⟩
      intro hm
      rw [if_neg hc, if_pos hm] at h
      by_cases hn : m.isNew = true
      · rw [if_pos hn] at h
        exact absurd h Route.novel_ne_transferred
      · rw [if_neg hn] at h
        by_cases hr : m.isRebind = true
        · rw [if_pos hr] at h
          exact absurd h Route.rebinding_ne_transferred
        · rw [if_neg hr] at h
          exact absurd h Route.mechanism_ne_transferred
  · rintro ⟨hw, hm⟩
    rw [if_neg hw, if_neg hm]

/-- ROUTING ROW 3: the diff routes to NOVEL iff nothing is wrong, the gap
is live, and the bin is new - extend perception, aim the probe (Fig 5 :50
verbatim). -/
theorem route_novel_iff (r : Record) (m : RouteModel) :
    routeOf r m = .novel ↔ ¬wrongFace r m ∧ missingFace m ∧ m.isNew = true := by
  unfold routeOf
  constructor
  · intro h
    by_cases hc : wrongFace r m
    · rw [if_pos hc] at h
      exact absurd h.symm Route.novel_ne_refuted
    · by_cases hm : missingFace m
      · rw [if_neg hc, if_pos hm] at h
        by_cases hn : m.isNew = true
        · rw [if_pos hn] at h
          exact ⟨hc, hm, hn⟩
        · rw [if_neg hn] at h
          by_cases hr : m.isRebind = true
          · rw [if_pos hr] at h
            exact absurd h Route.rebinding_ne_novel
          · rw [if_neg hr] at h
            exact absurd h Route.mechanism_ne_novel
      · rw [if_neg hc, if_neg hm] at h
        exact absurd h Route.transferred_ne_novel
  · rintro ⟨hw, hm, hn⟩
    rw [if_neg hw, if_pos hm, if_pos hn]

/-- ROUTING ROW 4: the diff routes to BROKEN-rebinding iff nothing is
wrong, the gap is live, the bin is not new, and it re-binds - re-fit, do
not mint (Fig 5 :51 verbatim). -/
theorem route_brokenRebinding_iff (r : Record) (m : RouteModel) :
    routeOf r m = .brokenRebinding ↔
      ¬wrongFace r m ∧ missingFace m ∧ m.isNew = false ∧ m.isRebind = true := by
  unfold routeOf
  constructor
  · intro h
    by_cases hc : wrongFace r m
    · rw [if_pos hc] at h
      exact absurd h.symm Route.rebinding_ne_refuted
    · by_cases hm : missingFace m
      · rw [if_neg hc, if_pos hm] at h
        by_cases hn : m.isNew = true
        · rw [if_pos hn] at h
          exact absurd h Route.novel_ne_rebinding
        · rw [if_neg hn] at h
          by_cases hr : m.isRebind = true
          · rw [if_pos hr] at h
            exact ⟨hc, hm, bool_eq_false_of_not_eq_true hn, hr⟩
          · rw [if_neg hr] at h
            exact absurd h Route.mechanism_ne_rebinding
      · rw [if_neg hc, if_neg hm] at h
        exact absurd h Route.transferred_ne_rebinding
  · rintro ⟨hw, hm, hn, hr⟩
    rw [if_neg hw, if_pos hm, if_neg (not_eq_true_of_eq_false hn), if_pos hr]

/-- ROUTING ROW 5: the diff routes to BROKEN-mechanism iff nothing is
wrong, the gap is live, the bin is not new, and it does not re-bind - a
mint is owed (Fig 5 :52 verbatim; the MISSING sort's residual bin). -/
theorem route_brokenMechanism_iff (r : Record) (m : RouteModel) :
    routeOf r m = .brokenMechanism ↔
      ¬wrongFace r m ∧ missingFace m ∧ m.isNew = false ∧ m.isRebind = false := by
  unfold routeOf
  constructor
  · intro h
    by_cases hc : wrongFace r m
    · rw [if_pos hc] at h
      exact absurd h.symm Route.mechanism_ne_refuted
    · by_cases hm : missingFace m
      · rw [if_neg hc, if_pos hm] at h
        by_cases hn : m.isNew = true
        · rw [if_pos hn] at h
          exact absurd h Route.novel_ne_mechanism
        · rw [if_neg hn] at h
          by_cases hr : m.isRebind = true
          · rw [if_pos hr] at h
            exact absurd h Route.rebinding_ne_mechanism
          · rw [if_neg hr] at h
            exact ⟨hc, hm, bool_eq_false_of_not_eq_true hn, bool_eq_false_of_not_eq_true hr⟩
      · rw [if_neg hc, if_neg hm] at h
        exact absurd h Route.transferred_ne_mechanism
  · rintro ⟨hw, hm, hn, hr⟩
    rw [if_neg hw, if_pos hm, if_neg (not_eq_true_of_eq_false hn), if_neg (not_eq_true_of_eq_false hr)]

/-- THE WRONG/MISSING DISJOINTNESS (THE_FORMULA step 2 verbatim: "the
first four sort R by what is MISSING; the fifth by what is WRONG, and no
arrangement of the other four reaches it"): with the WRONG face quiet, the
diff NEVER routes to REFUTED - the four MISSING bins cannot reach the
fifth, by the diff's own order (DB-RD1). -/
theorem missing_routes_never_refuted (r : Record) (m : RouteModel)
    (h : ¬wrongFace r m) : routeOf r m ≠ .refuted :=
  fun hc => h ((route_refuted_iff r m).mp hc)

/-- THE ROUTE CONSUMES THE PREDICTION FUNCTION (the pairing's exact face):
the diff's MISSING face, taken at the model built FROM the prediction
function (`pred := mP.pred b a`, `obs := o`), IS the banked Support of the
R stage's computation - the ROUTE node consumes the PERCEIVE node's
output, definitional (the README's R --> Q edge). -/
theorem missingFace_of_perceive (B A : Type) (mP : PredictModel B A)
    (o : Observation) (b : B) (a : A) (held : TSig) (isNew isRebind : Bool) :
    missingFace { pred := mP.pred b a, obs := o, held := held,
                  isNew := isNew, isRebind := isRebind }
      ↔ Support (perceive B A mP o b a) :=
  Iff.rfl

/-- THE DETERMINISM FACE (P3): the same residual (the model's prediction
and observation), the same record face, THE SAME ROUTE - the diff is a
FUNCTION of its inputs, proved as a congruence over every face it reads. -/
theorem route_congr (r r' : Record) (m m' : RouteModel)
    (hp : m.pred = m'.pred) (ho : m.obs = m'.obs) (hh : m.held = m'.held)
    (hn : m.isNew = m'.isNew) (hr : m.isRebind = m'.isRebind)
    (hw : wrongFace r m ↔ wrongFace r' m') :
    routeOf r m = routeOf r' m' := by
  rcases m with ⟨p, o, t, n, rb⟩
  rcases m' with ⟨p', o', t', n', rb'⟩
  cases hp; cases ho; cases hh; cases hn; cases hr
  unfold routeOf
  by_cases hw1 : wrongFace r ⟨p, o, t, n, rb⟩
  · rw [if_pos hw1, if_pos (hw.mp hw1)]
  · rw [if_neg hw1, if_neg (fun _h => hw1 (hw.mpr _h))]

/-- THE DETERMINISM FACE AT THE RECORD GRADE: the same record, the same
residual, the same route (P3's "the same residual, same record, same
route"). -/
theorem route_deterministic (r : Record) (m m' : RouteModel)
    (hp : m.pred = m'.pred) (ho : m.obs = m'.obs) (hh : m.held = m'.held)
    (hn : m.isNew = m'.isNew) (hr : m.isRebind = m'.isRebind) :
    routeOf r m = routeOf r m' :=
  route_congr r r m m' hp ho hh hn hr (by unfold wrongFace; rw [hh])

/-! ## [P4] The MINT tie: the two MINT routes compose the built Mint -/

/-- THE DESTINATION LAW (the README's five edges, typed): the MINT node is
owed exactly on BROKEN-mechanism and REFUTED; TRANSFERRED, NOVEL and
BROKEN-rebinding route back to PERCEIVE (no mint owed). -/
def mintOwed (q : Route) : Bool :=
  match q with
  | .brokenMechanism | .refuted => true
  | _ => false

theorem mintOwed_iff (q : Route) :
    mintOwed q = true ↔ q = .brokenMechanism ∨ q = .refuted := by
  cases q <;> simp [mintOwed]

theorem perceive_routes_no_mint (q : Route)
    (h : q = .transferred ∨ q = .novel ∨ q = .brokenRebinding) :
    mintOwed q = false := by
  rcases h with h | h
  · rw [h]; rfl
  · rcases h with h | h
    · rw [h]; rfl
    · rw [h]; rfl

/-- THE DESTINATION ROW (the routing table's destinations, as one theorem
on the diff's own output): the three PERCEIVE routes owe no mint; the two
MINT routes owe one. -/
theorem route_destinations (r : Record) (m : RouteModel) :
    (routeOf r m = .transferred ∨ routeOf r m = .novel ∨ routeOf r m = .brokenRebinding
        → mintOwed (routeOf r m) = false)
      ∧ (routeOf r m = .brokenMechanism ∨ routeOf r m = .refuted
        → mintOwed (routeOf r m) = true) := by
  constructor
  · intro h
    rcases h with h | h
    · rw [h]; rfl
    · rcases h with h | h
      · rw [h]; rfl
      · rw [h]; rfl
  · intro h
    exact (mintOwed_iff _).mpr h

/-- BROKEN-REBINDING NEVER MINTS (Fig 5 :51 verbatim: "mis-attached: refit
what you have, do not invent"; THE_FORMULA step 2: "BROKEN - rebinding
re-fit, do not mint") - the routing table's own row, on the diff's output. -/
theorem rebinding_never_mints (r : Record) (m : RouteModel)
    (h : routeOf r m = .brokenRebinding) : mintOwed (routeOf r m) = false := by
  rw [h]; rfl

/-- THE MINT ROUTES ARE OWED (the README's two MINT edges, on the diff's
output). -/
theorem mint_routes_owed (r : Record) (m : RouteModel)
    (h : routeOf r m = .brokenMechanism ∨ routeOf r m = .refuted) :
    mintOwed (routeOf r m) = true :=
  (mintOwed_iff _).mpr h

/-- THE MINT TIE, GATED (P4; RDF-F3): on either MINT route the admission
consumes the FULL BUILT `admitOK` - the route's output feeds the BUILT Mint
predicate (the banked `mintOK` and the banked origin-stamp admission grade,
`admission_guards_all_present` composed verbatim): the route alone never
admits - the README's MINT node is CONDITIONAL, "MINT if the bargain pays".
No new admission predicate exists in this module (RDF-F3). -/
theorem mint_route_gated (r : Record) (m : RouteModel) (M : MintModel)
    (cur : Currencies) (e : Entry)
    (hroute : routeOf r m = .brokenMechanism ∨ routeOf r m = .refuted) :
    mintOwed (routeOf r m) = true
      ∧ (¬ mintOK M cur e.term → ¬ admitOK M cur e)
      ∧ ((¬ Support M.R → ¬ admitOK M cur e)
          ∧ (¬ Reachable M.G e.term → ¬ admitOK M cur e)
          ∧ (¬ Novel M.G e.term → ¬ admitOK M cur e)
          ∧ (¬ bargainAt M cur.bits e.term → ¬ admitOK M cur e)) :=
  ⟨mint_routes_owed r m hroute, fun h hA => h hA.1,
    admission_guards_all_present M cur e⟩

/-- THE MINT ROUTE'S RECORD FACE (the README's M --> A edge, on the BUILT
transition): the owed term, admitted through the BUILT `admitOK`, is
recorded by the BUILT `acceptEntry` with the admission face
(`admission_appends_admitted` composed; Formula step 4: stamped with
origin and seq). -/
theorem mint_route_admission_recorded (r : Record) (m : RouteModel)
    (M : MintModel) (cur : Currencies) (e : Entry)
    (h : routeOf r m = .brokenMechanism ∨ routeOf r m = .refuted)
    (hadmit : admitOK M cur e) :
    mintOwed (routeOf r m) = true ∧ Admitted (acceptEntry r e) e.term :=
  ⟨mint_routes_owed r m h, admission_appends_admitted r e M cur hadmit⟩

/-- THE REFUTED ROUTE'S RECORD FACE (the classifier's hardest bin, on the
BUILT refuse machinery): at the REFUTED route the refusal is recorded
(CompositionRow's refuse-route face, at `refuseEntry` directly), the
claim's term IS refused in the output (ReachFalls' `refused_here`), and
the record GROWS by one - nothing is deleted (Fig 6 :42-46). -/
theorem refuted_route_records_refusal (r : Record) (m : RouteModel) (e : Entry)
    (_h : routeOf r m = .refuted) :
    Provenance (refuseEntry r e) (refusedOf e)
      ∧ Refused (refuseEntry r e) e.term
      ∧ (refuseEntry r e).length = r.length + 1 := by
  refine ⟨?_, refused_here r e, refuse_len r e⟩
  simp [refuseEntry, refusedOf, Provenance]

/-- THE REFUTED ROUTE'S STANDING FACE (ReachFalls' faces composed at the
route): the owed refusal REMOVES the refused claim's standing to be
composed over - what the refusal removes is not a term but a term's
standing (Fig 5 :54; T2.9's first half at the route). -/
theorem refuted_route_standing_falls (r : Record) (m : RouteModel) (e : Entry)
    (_h : routeOf r m = .refuted) :
    ¬ Standing (refuseEntry r e) e.term
      ∧ Refused (refuseEntry r e) e.term :=
  ⟨standing_removed r e, refused_here r e⟩

/-- THE REFUTED ROUTE OWES A REFUSAL, NOT AN EXPLANATION (THE_FORMULA step
2, verbatim: "REFUTED ... what is owed is a refusal, not an explanation"):
a refusal-stamped entry is NEVER an admission - the BUILT `admitOK`'s
origin conjunct refuses the refused stamp; the refusing TERM's own bargain
runs through the SAME Mint (`refuted_route_pays_same_bargain` below). No
separate channel exists (RDF-F3). -/
theorem refuted_route_no_explanation_channel (r : Record) (m : RouteModel)
    (M : MintModel) (cur : Currencies) (e : Entry)
    (_h : routeOf r m = .refuted) (hor : e.origin = Origin.refused) :
    ¬ admitOK M cur e := by
  unfold admitOK
  exact fun hA => hA.2 hor

/-- SAME MINT OPERATOR, SAME THREE GUARDS, SAME BARGAIN (Fig 5 :54,
verbatim, as a built row): the refusing term - the term the REFUTED route
owes, minted with the admission stamp - is admitted through the SAME
`admitOK` on the SAME `mintOK`: the origin conjunct passes and the guards
and the bargain are the BUILT ones, unchanged. -/
theorem refuted_route_pays_same_bargain (M : MintModel) (cur : Currencies)
    (t : TSig) :
    admitOK M cur ⟨t, Origin.minted, 0⟩ ↔ mintOK M cur t :=
  ⟨fun h => h.1, fun h => ⟨h, Origin.minted_ne_refused⟩⟩

/-- THE REFUTED ROUTE AT THE SEAT'S OFFICE (the SETTLE tie-in, the BUILT
`groundStep` composed): the ground's no-or-refuse answer records the
refused route's refusal entry (CompositionRow's refuse-route row) - the
route's output survives the seat's routing (Fig 10 :24's channel face at
the record grade). -/
theorem refuted_route_ground_records (r : Record) (m : RouteModel) (e : Entry)
    (_h : routeOf r m = .refuted) {Sigma : Type} (O : Anchor Sigma)
    (w : List Sigma) (hne : O w ≠ AnchorAns.yes) :
    Provenance (groundStep r e O w) (refusedOf e) :=
  refuse_route_records r e O w hne

/-! ## [P5] The non-vacuity capstone: all five routes, simultaneously -/

/-- Helper: the singleton refusal record refuses its own term (the
refused-here face of the singleton refusal record; ReachFalls'
`refused_here`'s shape at the constructed record). -/
theorem refused_singleton (t : TSig) :
    Refused [⟨t, Origin.refused, 0⟩] t :=
  ⟨⟨t, Origin.refused, 0⟩, List.mem_cons_self, rfl, rfl⟩

/-- Helper: in a one-refusal record, a DIFFERENT term is not refused
(the never-refused face of the singleton refusal record). -/
theorem not_refused_singleton_other (t u : TSig) (h : t ≠ u) :
    ¬ Refused [⟨t, Origin.refused, 0⟩] u := by
  rintro ⟨e', he', _, ht⟩
  rcases List.mem_cons.mp he' with rfl | hnil
  · exact h ht
  · cases hnil

/-- Helper: the refusal entry's term and the four held terms of the
capstone's witnesses are distinct (different KINDS, so the disequality is
the first projection's noConfusion step, never an assertion). -/
theorem route_capstone_held_ne :
    (⟨.st, Term.astate StateKind.space⟩ : TSig)
      ≠ (⟨.sr, Term.astruct StructKind.spectrum⟩ : TSig) := by
  intro hc
  have h1 : Kd.st = Kd.sr := congrArg Sigma.fst hc
  cases h1

/-- THE NON-VACUITY CAPSTONE (P5): all five routes inhabited
SIMULTANEOUSLY - ONE record (a single refusal entry), FIVE models, one
instance per route: the same record carries a transferred, a novel, a
broken-rebinding, a broken-mechanism and a refuted reading, each on its
own bound term. No route is vacuous; the diff's five bins all fire. -/
theorem capstone_all_five_routes :
    ∃ (r : Record) (m1 m2 m3 m4 m5 : RouteModel),
      routeOf r m1 = .transferred
        ∧ routeOf r m2 = .novel
        ∧ routeOf r m3 = .brokenRebinding
        ∧ routeOf r m4 = .brokenMechanism
        ∧ routeOf r m5 = .refuted := by
  refine ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .refused, 0⟩],
    ⟨[1], [1], ⟨.sr, Term.astruct StructKind.spectrum⟩, false, false⟩,
    ⟨[1], [2], ⟨.sr, Term.astruct StructKind.spectrum⟩, true, false⟩,
    ⟨[1], [2], ⟨.sr, Term.astruct StructKind.spectrum⟩, false, true⟩,
    ⟨[1], [2], ⟨.sr, Term.astruct StructKind.spectrum⟩, false, false⟩,
    ⟨[1], [2], ⟨.st, Term.astate StateKind.space⟩, false, false⟩,
    ?_, ?_, ?_, ?_, ?_⟩
  · exact (route_transferred_iff _ _).mpr
      ⟨by unfold wrongFace; exact not_refused_singleton_other _ _ route_capstone_held_ne,
       by unfold missingFace; rw [support_iff]; decide⟩
  · exact (route_novel_iff _ _).mpr
      ⟨by unfold wrongFace; exact not_refused_singleton_other _ _ route_capstone_held_ne,
       by unfold missingFace; rw [support_iff]; decide, rfl⟩
  · exact (route_brokenRebinding_iff _ _).mpr
      ⟨by unfold wrongFace; exact not_refused_singleton_other _ _ route_capstone_held_ne,
       by unfold missingFace; rw [support_iff]; decide, rfl, rfl⟩
  · exact (route_brokenMechanism_iff _ _).mpr
      ⟨by unfold wrongFace; exact not_refused_singleton_other _ _ route_capstone_held_ne,
       by unfold missingFace; rw [support_iff]; decide, rfl, rfl⟩
  · exact (route_refuted_iff _ _).mpr
      (by unfold wrongFace; exact refused_singleton _)

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms residualOf_slotRead
#print axioms slotGap_live_iff
#print axioms support_of_residualOf_iff
#print axioms perceive_slotRead
#print axioms perceive_support_iff
#print axioms perceive_refutation_carried
#print axioms bitPredict_holds
#print axioms bitPredict_refuted_witness
#print axioms Route.all_len
#print axioms Route.exhaustive
#print axioms Route.transferred_ne_novel
#print axioms Route.transferred_ne_rebinding
#print axioms Route.transferred_ne_mechanism
#print axioms Route.transferred_ne_refuted
#print axioms Route.novel_ne_transferred
#print axioms Route.novel_ne_rebinding
#print axioms Route.novel_ne_mechanism
#print axioms Route.novel_ne_refuted
#print axioms Route.rebinding_ne_transferred
#print axioms Route.rebinding_ne_novel
#print axioms Route.rebinding_ne_mechanism
#print axioms Route.rebinding_ne_refuted
#print axioms Route.mechanism_ne_transferred
#print axioms Route.mechanism_ne_novel
#print axioms Route.mechanism_ne_rebinding
#print axioms Route.mechanism_ne_refuted
#print axioms refusedTB_iff
#print axioms route_refuted_iff
#print axioms route_transferred_iff
#print axioms route_novel_iff
#print axioms route_brokenRebinding_iff
#print axioms route_brokenMechanism_iff
#print axioms missing_routes_never_refuted
#print axioms missingFace_of_perceive
#print axioms route_congr
#print axioms route_deterministic
#print axioms mintOwed_iff
#print axioms perceive_routes_no_mint
#print axioms route_destinations
#print axioms rebinding_never_mints
#print axioms mint_routes_owed
#print axioms mint_route_gated
#print axioms mint_route_admission_recorded
#print axioms refuted_route_records_refusal
#print axioms refuted_route_standing_falls
#print axioms refuted_route_no_explanation_channel
#print axioms refuted_route_pays_same_bargain
#print axioms refuted_route_ground_records
#print axioms natAbs_sub_live
#print axioms slotTail_slotRead
#print axioms bool_eq_false_of_not_eq_true
#print axioms not_eq_true_of_eq_false
#print axioms Origin.minted_ne_refused
#print axioms not_refused_singleton_other
#print axioms refused_singleton
#print axioms route_capstone_held_ne
#print axioms capstone_all_five_routes

end Tether
