import LeanReceipts.TetherCore
import LeanReceipts.RoleSeparation
import LeanReceipts.CompositionRow
import LeanReceipts.ReachFalls
import LeanReceipts.DB2Remainders

/-!
# Seats - L3-O1: THE SEATS COMPLETION BUILD, THE FOUR ROLES AS TYPED ROLES
WITH MODULE-BOUNDARY ACCESS CONTROL (Run 1315's second obligation, the
corridor's Lean lane; this module is NEW, built beside the banked
TetherCore / RoleSeparation / CompositionRow / ReachFalls / DB2Remainders
landings - nothing outside it and the new probe file is edited)

THE MAINTAINER RENAME (Run 1358's directive, carried 2026-12-12): the
routing rows below hand the named gap / mint / decision to "Isaiah" (the
person-name); each reads as handed to THE GROUND MAINTAINER (the office) -
roles bind to offices, not people (the relationship-relative law; the
occupant's operation delegated to the loop, Run 1055/1336). No identifier,
theorem or type changed by this row. Nothing here is, or supports, a
P-versus-NP claim. P VS NP: OPEN.

THE ONE QUESTION (L3-O1, carried verbatim): CAN THE FOUR-SEAT STRUCTURE
BUILD AT THE CORRIDOR'S STANDARD - [S1] THE FOUR ROLES TYPED: the maker
[exposes the artifact, NOT the criterion - the criterion's field absent
from the maker's type]; the auditor [exposes records, NOT interiors]; the
maintainer [routes/rules/allocates with provenance-stamped rulings - the
ruling's type carries its provenance]; the outside frame [reads shape
WITHOUT referent - the referent's field absent]; [S2] THE ACCESS-ASYMMETRY
LAW: provenance access and falsifiability access as TWO PROJECTIONS over
records good enough to keep them separable [the two projections typed; the
separability theorem: a record for which both projections agree on access
cannot distinguish the roles - or the honest form the bank's wording
prices]; [S3] THE PER-RECORD "GOOD ENOUGH" CHECK: records good enough that
the maintainer never has to look [a per-record DECIDABLE check - never a
theorem: the check's decidability built, its adequacy a parameter]; [S4]
THE MINIMUM VIABLE ARRANGEMENT: the anchor + maker-not-knowing-criterion +
maintainer-not-seeing-interiors + records-good-enough as ONE inhabited
structure [the four faces simultaneously - the non-vacuity capstone,
BridgeSpec.lean's precedent: the four toy instances simultaneously
inhabited].

MODE: grounded (the kernel settles every theorem below; the module is a
PROTOCOL object, never a complexity claim).

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build -
no lean/lake worker running (0 of the 4-lean cap; tasklist swept). The nine
banked modules' OLEANs fresh on disk at the stamped bytes (TetherCore
996,640 B sha 7aa875e2..., AnchorGround 489,480 B sha 940bcdee...,
RoleSeparation 575,720 B sha 44310abb..., CompositionRow 66,696 B,
NegActionsFace 75,184 B, ReachFalls 114,984 B, ReachFallsChain 249,000 B,
PromoteGate 133,696 B, DB2Remainders 220,904 B - the vocabrename stamp
log). THE SEAT MAP'S FOUR SEATS' OFFICES, VERBATIM (the amended guide):
Seat 1 "Holds the interiors. The implementation, the craft, the details
nobody above them sees. Must not hold the answer, and the criterion.
Produces the artifact, and its own failure record." Seat 2 "Holds the
code, the books, the metrics, the history of failed attempts... Must not
hold the deliberations of the seat above it, authorship of verdicts or of
content... Produces diagnoses with branches named in advance." Seat 3
"Rulings. Routing. Resource allocation... Must not hold the interiors of
the frame it grades... A ruling carries the residual it answered, the
reasoning, and the date." Seat 4 "Holds a different vocabulary. Nothing
else... It reads shape without referent... Produces corrections on shape,
named failure classes, and one question: could this have been anything
else?" The MINIMUM VIABLE ARRANGEMENT, verbatim: "an anchor that cannot be
moved by anyone in the arrangement; a maker who does not know the
criterion; a ground maintainer who cannot see the interiors and has
nothing to gain from a particular reading; records good enough that the
maintainer never has to look." The ACCESS ASYMMETRY, verbatim: "The
auditor must see the trail and must not see the interior. Provenance needs
full access to origins, dates and receipts; falsifiability needs none.
Record quality is what makes those separable." THE BANKED FACES REUSED
(never restated): RoleSeparation's provB/provenance_iff_provB/Provenance
and instDecEqTerm (the decidable lineage and the term grammar's decidable
equality); ReachFalls' isRefusedB/isRefusedB_iff and Refused/Standing;
DB2Remainders' admittedB/admittedB_iff/Admitted; TetherCore's
Record/Entry/Origin/acceptEntry/non_deletion, TSig, Residual; the Anchor
type and AnchorAns (TetherCore/AnchorGround); CompositionRow's
anchorRefuse. D3-C's priced gap (watson_layer3reground.md): "no module
composes the fragments; the OUTSIDE FRAME role... nothing built; the
ACCESS-ASYMMETRY LAW as a typed pair of projections (only the
verdict-record-blind single projection is a theorem); the 'records good
enough' obligation is not named or composed as such" - THIS MODULE IS
THAT COMPOSITION.

THE PRE-REGISTRATION (C2, frozen before the build; each obligation with
its planned theorem name):
- [S1] the four roles typed: `Maker` (craft/artifact/failureRecord; NO
  criterion field), `Auditor` (books : Record; NO interior field, NO
  ruling field), `Ruling` (answered/reasoning/dated/entry - the ruling's
  type CARRIES its provenance) + `Maintainer` (rulings/budget), `Shape` +
  `shapeOf` + `OutsideFrame` (vocabulary : List Shape; the referent's
  field absent). Planned theorems: `criterion_underdetermined` (the
  maker's face carries no trace of the criterion: two different criteria
  fit one face), `diagnose_craft_blind` (the auditor's diagnosis is
  unchanged by the interior swap), `maintainRoute_records` +
  `maintainRoute_preserves` (the routing is provenance-stamped and
  non-deleting), `route_decision_not_deliberation` (rulings arrive as
  decisions, not deliberations), `shape_hides_referent` (the shape
  projection's referent is not recoverable: "could this have been
  anything else?" answered constructively - which is why Seat 4 verifies
  nothing).
- [S2] the access-asymmetry law: `provProj` (the full trail: origins,
  dates, receipts) and `falsProj` (the losing conditions only) as the TWO
  typed projections over Record. Planned theorem: `access_asymmetry_row`
  - [1] the two projections are TWO (they differ at a built record), [2]
    the full trail determines the losing condition, [3] the converse
    FAILS at a built point (falsifiability needs none of the provenance
    access). Plus `fals_sees_losing` (the falsifiability projection
    locates the losing condition the banked standing checker fires on).
- [S3] the per-record check: `Adequate` (the adequacy PARAMETER) +
  `goodEnoughB` (the per-record Bool, composed from the banked checkers:
  provB, isRefusedB, admittedB). Planned theorems: `goodEnoughB_spec`
  (the iff: the check's decidability face), `goodEnough_witness` and
  `goodEnough_refuses` (the check passes and refuses - non-vacuous both
  sides), `good_enough_decides_in_scope` (on a good record the record
  alone decides every in-scope claim's face - the "never has to look"
  content).
- [S4] the capstone: `MinViable` (the four faces as ONE conjunction) +
  `min_viable_arrangement` (the four faces SIMULTANEOUSLY inhabited) +
  `seats_row` (the consolidated row, mirroring promote_gate_row's and
  db2_remainders_row's forms).

THE FALSIFIERS, ARMED:
- ST-F1: a criterion field leaked into the maker's type - REFUSED: the
  Maker structure carries craft/artifact/failureRecord and NO criterion
  field; `criterion_underdetermined` shows the face carries no trace of
  the criterion (two criteria fit one face).
- ST-F2: an access claim asserted without the projection types - REFUSED:
  S2's two projections are TYPED functions over Record;
  `access_asymmetry_row` is the only access claim, and it is proved.
- ST-F3: the adequacy claim made a theorem - REFUSED: S3's adequacy is a
  PARAMETER (the Adequate structure, supplied per instance); the module
  builds the check's DECIDABILITY (the spec iff) and never asserts that
  any record is adequate in general; the check refuses poor records
  (goodEnough_refuses). The bank's own pricing: "priced as a per-record
  decidable check, never a theorem."
- ST-F4: the roles merged - REFUSED: no role's type carries another
  role's held thing (no criterion in Maker; no Interior in Auditor or
  Maintainer; no Record/Anchor in OutsideFrame); the interior swap leaves
  the seats' outputs unchanged (the built points).

THE BRANCH TABLE (frozen): (a) the module builds clean - the audit's face
[propext, Quot.sound] or cleaner, 0 sorryAx, 0 NEW Classical.choice, S4's
capstone inhabited -> L3-O1 CLOSES; (b) a face blocks - named, priced;
(c) the Seat Map's wording underdetermines a type - the honest face
named. The branch-(c) faces PRE-NAMED so they cannot arrive silently:
- SC-1: the separability wording "a record for which both projections
  agree on access cannot distinguish the roles" prices at its honest
  direction-pair form (prov determines fals; fals never determines prov
  at a built point) - the projections' "agreement" is the one-way
  determination, the asymmetry IS the separability.
- SC-2: the maintainer's ALLOCATION office ("what gets resourced decides
  what evidence is ever collected") prices as a carried field (budget)
  plus documentation; the evidence-collection effect is not typed (the
  same honest face the bank carries for D3-D's grade).
- SC-3: the auditor's "directs the makers" office prices as
  documentation only: seats 2 and 4 have no direct channel; everything
  passes through the maintainer (Seat Map :176), so a direction channel
  is a Seat-3 routing, never a Seat-2 field.
- SC-4: the maker's "undetectable failure" (doing the wrong kind of work
  while believing it is the right kind) is the corpus's own named
  undetectable: no theorem is built (nothing scores itself, Fig 1 :27).
- SC-5: "holds the whole arrangement, the only seat that sees more than
  one level" prices as documentation: the maintainer's type carries the
  rulings list; a type-level "sees more than one level" claim is not
  priced anywhere in the corpus.

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the four roles are TYPED POSITIONS (the Seat Map's own
law: "a seat is a position in a checking arrangement, defined by what it
can and cannot see rather than by who occupies it" - Symbols :113); no
occupant, no psychology, no intent is modeled (D3-D stays the named gap
for Isaiah, untouched); the kernel's rightness is NOT certified for ANY
kernel model (RoleSeparation's scope line, carried); which ground the
anchor instantiates stays outside by construction (Run 1296 GAP 5's
remainder); the per-record check's adequacy is a PARAMETER, never a
theorem (ST-F3); the module composes the banked fragments and adds the
fourth role and the two projections - it does not restate, weaken or
re-derive any banked theorem; the anchor's non-movability is the type's
shape (the word in, no frame argument, D3-A's face) plus its banked
non-intervention faces (step_query_unchanged), cited, not re-proved.

BUILD-TIME DECISIONS NAMED (each reversible):
- SE-D1: the interiors are carried as `Interior` (a structure with one
  opaque detail field): the type is INHABITED (the maker must be able to
  hold something) and read by NOTHING outside the maker (the swap
  theorems are the check); an opaque uninhabited type would make S4's
  capstone vacuous.
- SE-D2: the maker's criterion is carried as `CheckCriterion := Entry ->
  Bool` - the check's face at the record grade, the same shape as the
  banked Kernel's verdict (RoleSeparation), carried SEPARATELY so the
  maker's criterion and the verifier's rightness never merge (the roles
  never merge, RS-F2's discipline).
- SE-D3: the reasoning in a Ruling is carried at the SHAPE grade
  (List Shape): the maintainer's own reasoning is recorded without
  referents - the type cannot carry an interior it must not hold, and
  the shape vocabulary is the outside frame's, borrowed (Seat Map :182's
  crossing composition face).
- SE-D4: the auditor's diagnosis branches are the THREE banked locator
  faces (lineage provB, standing isRefusedB, admission admittedB) - the
  branches named in advance ARE the banked checkers, fixed in the type;
  the auditor opens no discretionary branch and authors no verdict (the
  output type carries Bool faces of the record, never a claim about the
  world).
- SE-D5: falsProj is the refused-terms projection (the losing
  conditions); the falsifiability guard's PROSPECTIVE face (what could
  come back wrong) is carried by the standing checker's domain, not by a
  second function - one losing-conditions projection, checked by the
  banked checker (SE-D5 keeps the two projections exactly TWO, per the
  law's own count).
- SE-D6: the consolidated row (seats_row) conjoins the sections' faces
  as ONE banked theorem, mirroring promote_gate_row's and
  db2_remainders_row's consolidated forms.
-/


namespace Tether

/-! ## The interiors and the shape vocabulary (S1's shared types) -/

/-- THE INTERIORS (Seat Map :49: the maker "Holds the interiors. The
implementation, the craft, the details nobody above them sees"). Carried
as an inhabited structure with one opaque detail field (SE-D1): the type
is what the maker holds and what the auditor, the maintainer and the
outside frame must NOT hold; its content is read by nothing outside the
maker - the swap theorems below are the check. -/
structure Interior where
  detail : Nat
  deriving DecidableEq

/-- THE SHAPE VOCABULARY (Seat 4's "different vocabulary"): a term's
ARRANGEMENT with the referent dropped - two slots (state, structure), the
bonds, and negation. NO StateKind/StructKind/Atom6 field: the referent's
field is ABSENT from the type (S1's fourth face). -/
inductive Shape where
  | sslot
  | rslot
  | sbond (b : Bond) (c1 c2 : Shape)
  | sneg (c : Shape)
  deriving DecidableEq

/-- THE SHAPE PROJECTION (the outside frame's read: shape WITHOUT
referent). Every atom becomes a slot; the bonds and the arrangement
survive; WHICH atom was there does not. -/
def shapeOf : ∀ {k : Kd}, Term k -> Shape
  | _, Term.astate _ => Shape.sslot
  | _, Term.astruct _ => Shape.rslot
  | _, Term.bonded b x y => Shape.sbond b (shapeOf x) (shapeOf y)
  | _, Term.neg x => Shape.sneg (shapeOf x)

/-! ## SEAT 1, THE MAKERS (Seat Map :45-56, typed) -/

/-- SEAT 1, THE MAKER (Seat Map :45-56, typed): holds the interiors,
produces the artifact and its own failure record. THE CRITERION'S FIELD
IS ABSENT (S1's first face): the type has no slot for what the check is
looking for - "a maker who knows what counts as success can build toward
it, after which success proves nothing" (Seat Map :31). -/
structure Maker where
  craft : Interior          -- holds the interiors (Seat Map :49)
  artifact : TSig           -- produces the artifact
  failureRecord : List Entry -- and its own failure record

/-- The check's face at the record grade (SE-D2): the same shape as the
banked Kernel's verdict, carried separately so the maker's criterion and
the verifier's rightness never merge. -/
def CheckCriterion : Type := Entry -> Bool

/-- The maker's crossing: the entry bearing the maker's artifact (what
crosses up - Formula step 6: generators cross up, playback never does). -/
def makerEntry (m : Maker) : Entry := ⟨m.artifact, Origin.minted, 0⟩

/-- S1'S FIRST CONTENT THEOREM (`criterion_underdetermined`): the maker's
face carries NO trace of the criterion - two DIFFERENT criteria both fit
the same maker's crossing, so nothing the maker holds or produces
determines what the check was looking for. The maker-not-knowing-
criterion face as a built point, for EVERY maker (ST-F1). -/
theorem criterion_underdetermined (m : Maker) :
    ∃ C1 C2 : CheckCriterion, C1 ≠ C2
      ∧ C1 (makerEntry m) = true ∧ C2 (makerEntry m) = true := by
  refine ⟨fun e' => decide (e'.seq = 0), fun _ => true, ?_, rfl, rfl⟩
  intro h
  apply absurd (congrFun h ({ makerEntry m with seq := 1 } : Entry))
  simp

/-! ## SEAT 2, THE INTERIOR AUDITOR (Seat Map :59-72, typed) -/

/-- SEAT 2, THE INTERIOR AUDITOR (Seat Map :59-72, typed): holds the
records - "the code, the books, the metrics, the history of failed
attempts" - and NOT the interiors: no Interior field, no Ruling field
(the deliberations of the seat above must not be held, Seat Map :65).
The type's only field is a Record: records exposed, interiors not. -/
structure Auditor where
  books : Record

/-- THE AUDITOR'S DIAGNOSIS, BRANCHES NAMED IN ADVANCE (Seat Map :70):
the three locator branches ARE the banked checkers, fixed in the type -
lineage (provB), standing (isRefusedB), admission (admittedB). The
auditor opens no discretionary branch and authors no verdict: the output
type carries Bool faces of the RECORD, never a claim about the world
(Seat Map :66; a gate is not the ground). -/
structure Diag where
  lineageB : Bool    -- the receipt-chain branch (the banked provB)
  standingB : Bool   -- the standing branch (the banked isRefusedB)
  admissionB : Bool  -- the admission branch (the banked admittedB)

/-- The auditor's check: a function of the BOOKS and the queried term
alone - never of a maker, never of an interior. -/
def diagnose (r : Record) (t : TSig) : Diag :=
  ⟨provB r ⟨t, Origin.minted, 0⟩, isRefusedB r ⟨t, Origin.minted, 0⟩,
    admittedB r t⟩

/-- S1'S SECOND CONTENT THEOREM (`diagnose_craft_blind`): the auditor's
diagnosis is unchanged by the interior swap - two makers whose interiors
DIFFER and whose crossings coincide get the SAME diagnosis. The auditor
exposes records, not interiors (the swap is the check, SE-D1). -/
theorem diagnose_craft_blind :
    ∃ (m1 m2 : Maker), m1.craft ≠ m2.craft ∧ m1.artifact = m2.artifact
      ∧ diagnose (m1.failureRecord) m1.artifact
          = diagnose (m2.failureRecord) m2.artifact := by
  refine ⟨⟨⟨1⟩, ⟨.st, Term.astate StateKind.space⟩, []⟩,
    ⟨⟨7⟩, ⟨.st, Term.astate StateKind.space⟩, []⟩, ?_, rfl, rfl⟩
  intro h
  exact absurd h (by decide)

/-! ## SEAT 3, THE GROUND MAINTAINER (Seat Map :76-97, typed) -/

/-- THE RULING, PROVENANCE-STAMPED (Seat Map :161, verbatim as the type):
"a ruling carries provenance like an atom: the residual it answered, the
reasoning, the date". The ruling's type CARRIES its provenance - all
three fields are IN the type, and the entry stamp is the routed decision.
The reasoning is carried at the SHAPE grade (SE-D3): no referents, no
interiors - the type cannot carry what the maintainer must not hold. -/
structure Ruling where
  answered : Residual      -- the residual it answered (the provenance)
  reasoning : List Shape   -- the reasoning, shape-carried (no interiors)
  dated : Nat              -- the date (the provenance)
  entry : Entry            -- the ruling's stamp: the routed decision

/-- SEAT 3, THE GROUND MAINTAINER (Seat Map :76-97, typed): routes, rules,
allocates. The type carries the provenance-stamped rulings and the
allocation's currency; NO interior field, no model of the object judged
at the makers' level (Seat Map :82-84: reading the interiors collapses
the seat into a participant). -/
structure Maintainer where
  rulings : List Ruling    -- provenance-stamped rulings
  budget : Nat             -- the allocation face (SC-2: the field carried)

/-- The maintainer's ROUTE at the record grade: what crosses between
seats is appended stamped - the crossing is recorded, nothing deleted
(Formula step 4; the seat's office at the record grade,
AnchorGround's groundStep faces at the routing grade). -/
def maintainRoute (r : Record) (R : Ruling) : Record := acceptEntry r R.entry

/-- S1'S THIRD CONTENT THEOREM, FACE 1 (`maintainRoute_records`): the
routed ruling is PROVENANCED in the output record - the ruling's stamp
lands in the record the seats below can read (Fig 10 :62-64), never a
silent drop. -/
theorem maintainRoute_records (r : Record) (R : Ruling) :
    Provenance (maintainRoute r R) R.entry := by
  unfold maintainRoute Provenance
  exact List.mem_append_right _ (List.mem_singleton.mpr rfl)

/-- FACE 2 (`maintainRoute_preserves`): the routing is non-deleting -
every entry already in the record remains (the built core's T2.1 face
under the route). -/
theorem maintainRoute_preserves (r : Record) (R : Ruling) (e : Entry)
    (h : e ∈ r) : e ∈ maintainRoute r R := by
  unfold maintainRoute
  exact (non_deletion r e R.entry h).1

/-- FACE 3 (`route_decision_not_deliberation`): rulings arrive as
DECISIONS, not deliberations (Seat Map :175) - two rulings differing in
their reasoning and date but carrying the SAME stamp route the record
IDENTICALLY: only the provenance-stamped decision moves the record; the
deliberation content never does. -/
theorem route_decision_not_deliberation :
    ∃ (r : Record) (R1 R2 : Ruling), R1 ≠ R2 ∧ R1.entry = R2.entry
      ∧ maintainRoute r R1 = maintainRoute r R2 := by
  refine ⟨[], ⟨[], [Shape.sslot], 0, ⟨⟨.st, Term.astate StateKind.space⟩,
    .minted, 0⟩⟩, ⟨[0], [], 5,
    ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩⟩, ?_, rfl, rfl⟩
  intro h
  exact absurd (congrArg Ruling.reasoning h) (by decide)

/-! ## SEAT 4, THE OUTSIDE FRAME (Seat Map :133-143, typed) -/

/-- SEAT 4, THE OUTSIDE FRAME (Seat Map :133-143, typed): holds a
different vocabulary, NOTHING else - no Interior, no Record, no Anchor
field. What it reads are SHAPES: the referent's field is absent from the
vocabulary's type (S1's fourth face). -/
structure OutsideFrame where
  vocabulary : List Shape

/-- S1'S FOURTH CONTENT THEOREM (`shape_hides_referent`): the shape
projection's referent is NOT recoverable - two DISTINCT terms share one
shape. Seat 4's one question, "could this have been anything else?",
answered CONSTRUCTIVELY: yes - which is exactly why the outside frame
"verifies nothing and can check nothing" (Seat Map :139) and its
agreement stays cheap: it reads the arrangement, never the content. -/
theorem shape_hides_referent :
    ∃ t1 t2 : Term .st, t1 ≠ t2 ∧ shapeOf t1 = shapeOf t2 :=
  ⟨Term.astate StateKind.space, Term.astate StateKind.time,
    fun h => absurd (Term.astate.inj h) (by decide), rfl⟩

/-! ## S2 - THE ACCESS-ASYMMETRY LAW: two projections over the records -/

/-- The provenance triple: the record's receipt face, entry-wise
(term, origin stamp, seq stamp) - the trail. -/
def entryTriple (e : Entry) : TSig × Origin × ℕ := (e.term, e.origin, e.seq)

/-- PROJECTION 1, PROVENANCE ACCESS (Seat Map :151: "Provenance needs
full access to origins, dates and receipts"): the FULL TRAIL - every
entry's term, origin and seq. Typed over the record alone. -/
def provProj (r : Record) : List (TSig × Origin × ℕ) := r.map entryTriple

/-- PROJECTION 2, FALSIFIABILITY ACCESS (Seat Map :151: "falsifiability
needs none" - none of the provenance access): the LOSING CONDITIONS
only - the terms that came back wrong. No receipts, no dates, no
admission context: the strictly coarser projection (SE-D5). -/
def falsProj (r : Record) : List TSig :=
  (r.filter (fun e => decide (e.origin = Origin.refused))).map (fun e => e.term)

/-- The provenance triple is injective on entries (Entry IS the triple:
term, origin, seq - the full trail loses nothing). -/
theorem entryTriple_inj (e1 e2 : Entry)
    (h : entryTriple e1 = entryTriple e2) : e1 = e2 := by
  cases e1; cases e2
  simp only [entryTriple, Prod.mk.injEq] at h
  obtain ⟨rfl, rfl, rfl⟩ := h
  rfl

/-- THE FULL TRAIL IS INJECTIVE on records: provenance access carries
everything the record holds entry-wise. -/
theorem provProj_inj (r1 r2 : Record) (h : provProj r1 = provProj r2) :
    r1 = r2 := by
  induction r1 generalizing r2 with
  | nil =>
      cases r2 with
      | nil => rfl
      | cons e2 r2' =>
          simp only [provProj, List.map_nil, List.map_cons] at h
          exact absurd h (by simp)
  | cons e1 r1' ih =>
      cases r2 with
      | nil => simp only [provProj, List.map_cons, List.map_nil] at h
               exact absurd h (by simp)
      | cons e2 r2' =>
          simp only [provProj, List.map_cons] at h
          obtain ⟨ht, hrest⟩ := List.cons.inj h
          have he : e1 = e2 := entryTriple_inj e1 e2 ht
          rw [he, ih r2' hrest]

/-- S2'S THEOREM (`access_asymmetry_row`, the honest direction-pair form,
SC-1): [1] the two projections are TWO - over one built record the trail
and the losing conditions differ; [2] the full trail determines the
losing condition (the provenance access carries everything, including
what the falsifiability access needs none of); [3] the converse FAILS at
a built point - two records with the SAME losing conditions and
DIFFERENT trails: the falsifiability access does not determine the
provenance access. The asymmetry as a pair of typed projections, proved
- the "agreement on access" of the bank's wording prices exactly here:
the agreement is the one-way determination, and its failure in the other
direction is what keeps the two projections two (never one line read
twice, TRAPPINGS B2). -/
theorem access_asymmetry_row :
    (∃ r : Record, (provProj r).length ≠ (falsProj r).length)
      ∧ (∀ r1 r2 : Record, provProj r1 = provProj r2 → falsProj r1 = falsProj r2)
      ∧ (∃ r1 r2 : Record, falsProj r1 = falsProj r2
          ∧ provProj r1 ≠ provProj r2) := by
  refine ⟨?_, fun r1 r2 h => by rw [provProj_inj r1 r2 h], ?_⟩
  · exact ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩], by decide⟩
  · refine ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .refused, 0⟩],
      [⟨⟨.st, Term.astate StateKind.space⟩, .refused, 5⟩], ?_, ?_⟩
    · rfl
    · intro h
      simp only [provProj, entryTriple, List.map_cons, List.map_nil,
        List.cons.injEq, Prod.mk.injEq] at h
      simp at h

/-- THE S2-S3 TIE (`fals_sees_losing`): the falsifiability projection
locates the losing condition the banked standing checker fires on - from
the RECORD ALONE (the checker's Bool on the trail the projection
carries). The auditor's falsifiability branch needs none of the
provenance access beyond the record: the projections keep the two
guards' access separable, and the record quality is what the check (S3)
prices. -/
theorem fals_sees_losing (r : Record) (e : Entry) (h : isRefusedB r e = true) :
    e.term ∈ falsProj r := by
  rw [isRefusedB_iff r e] at h
  obtain ⟨e', he', ho, ht⟩ := h
  have hmem : e' ∈ r.filter (fun x => decide (x.origin = Origin.refused)) :=
    List.mem_filter.mpr ⟨he', by rw [ho]; rfl⟩
  unfold falsProj
  rw [← ht]
  exact List.mem_map_of_mem (f := fun x => x.term) hmem

/-! ## S3 - THE PER-RECORD "GOOD ENOUGH" CHECK (never a theorem: the
adequacy is a parameter) -/

/-- THE ADEQUACY PARAMETER (ST-F3): what "records good enough" prices
PER INSTANCE - the trail's minimum and the admissions' minimum, supplied
by the instance, NEVER asserted universal by any theorem here. The
corridor's per-model discipline (RS-F1), at the record-quality grade. -/
structure Adequate where
  minTrail : Nat      -- the receipt chain's least length the office needs
  minAdmitted : Nat   -- the admission-stamped entries' least count

/-- The Bool-conjunction iff (this core states `Bool.and_eq_true` as an
Eq of Props; these are the direction-facing forms, proved by cases). -/
theorem boolAnd_true {x y : Bool} : (x && y) = true ↔ x = true ∧ y = true := by
  cases x <;> cases y <;> simp

/-- The Bool-disjunction iff (the locator faces' direction-facing form). -/
theorem boolOr_true {x y : Bool} : (x || y) = true ↔ x = true ∨ y = true := by
  cases x <;> cases y <;> simp

/-- THE PER-RECORD "GOOD ENOUGH" CHECK (Seat Map :300, D3-C's hard priced
piece), DECIDABLE end to end, composed from the BANKED checkers (never
restated): [1] the trail meets the parameter's minimum; [2] the
admissions meet the parameter's minimum; [3] the LINEAGE face - every
entry's receipt chain is locatable by the banked provB; [4] the LOSING
face - every refusal stamped in the record is locatable by the banked
isRefusedB (never a silent drop); [5] the IN-SCOPE face - every
in-scope claim's face (admitted, or refused-recorded) is locatable by
the banked checkers. On a record passing, the maintainer routes and
rules from the record alone - "records good enough that the maintainer
never has to look" (Seat Map :300). ADEQUACY IS A PARAMETER: the check
verifies a record against a supplied parameter; no theorem here asserts
any universal adequacy (ST-F3). -/
def goodEnoughB (r : Record) (claims : List TSig) (A : Adequate) : Bool :=
  decide (A.minTrail ≤ r.length)
    && decide (A.minAdmitted
        ≤ (r.filter (fun e => decide (e.origin ≠ Origin.refused))).length)
    && r.all (fun e => provB r e)
    && r.all (fun e => decide (e.origin ≠ Origin.refused) || isRefusedB r e)
    && claims.all (fun t =>
        admittedB r t || isRefusedB r ⟨t, Origin.minted, 0⟩)

/-- S3'S SPEC THEOREM (`goodEnoughB_spec`, the check's decidability
face): the Bool check is EXACTLY the five-face conjunction - the check
is decided, and WHAT it decides is stated. -/
theorem goodEnoughB_spec (r : Record) (claims : List TSig) (A : Adequate) :
    goodEnoughB r claims A = true ↔
      (A.minTrail ≤ r.length
        ∧ A.minAdmitted
            ≤ (r.filter (fun e => decide (e.origin ≠ Origin.refused))).length
        ∧ (∀ e ∈ r, provB r e = true)
        ∧ (∀ e ∈ r, decide (e.origin ≠ Origin.refused) = true
            ∨ isRefusedB r e = true)
        ∧ (∀ t ∈ claims,
            admittedB r t = true ∨ isRefusedB r ⟨t, Origin.minted, 0⟩ = true)) := by
  constructor
  · intro h
    unfold goodEnoughB at h
    rw [Bool.and_eq_true] at h
    rw [Bool.and_eq_true] at h
    rw [Bool.and_eq_true] at h
    rw [Bool.and_eq_true] at h
    -- h is LEFT-nested: ((((d1 ∧ d2) ∧ a3) ∧ a4) ∧ a5)
    refine ⟨decide_eq_true_eq.mp h.1.1.1.1, decide_eq_true_eq.mp h.1.1.1.2,
      List.all_eq_true.mp h.1.1.2,
      fun e he => boolOr_true.mp ((List.all_eq_true.mp h.1.2) e he),
      fun t ht => boolOr_true.mp ((List.all_eq_true.mp h.2) t ht)⟩
  · intro h
    have b1 : decide (A.minTrail ≤ r.length) = true := decide_eq_true_eq.mpr h.1
    have b2 : decide (A.minAdmitted
        ≤ (r.filter (fun e => decide (e.origin ≠ Origin.refused))).length)
        = true := decide_eq_true_eq.mpr h.2.1
    have b3 : r.all (fun e => provB r e) = true :=
      List.all_eq_true.mpr h.2.2.1
    have b4 : r.all (fun e => decide (e.origin ≠ Origin.refused)
        || isRefusedB r e) = true :=
      List.all_eq_true.mpr
        (fun e he => boolOr_true.mpr (h.2.2.2.1 e he))
    have b5 : claims.all (fun t =>
        admittedB r t || isRefusedB r ⟨t, Origin.minted, 0⟩) = true :=
      List.all_eq_true.mpr
        (fun t ht => boolOr_true.mpr (h.2.2.2.2 t ht))
    unfold goodEnoughB
    rw [b1, b2, b3, b4, b5]
    rfl

/-- The check's Prop form is DECIDABLE (the decidability face, composed
on the spec iff; the corridor's decidable_of_iff route). -/
instance goodEnoughSpecDec (r : Record) (claims : List TSig) (A : Adequate) :
    Decidable (A.minTrail ≤ r.length
        ∧ A.minAdmitted
            ≤ (r.filter (fun e => decide (e.origin ≠ Origin.refused))).length
        ∧ (∀ e ∈ r, provB r e = true)
        ∧ (∀ e ∈ r, decide (e.origin ≠ Origin.refused) = true
            ∨ isRefusedB r e = true)
        ∧ (∀ t ∈ claims,
            admittedB r t = true ∨ isRefusedB r ⟨t, Origin.minted, 0⟩ = true)) :=
  decidable_of_iff _ (goodEnoughB_spec r claims A)

/-- S3'S NON-VACUITY, POSITIVE FACE (`goodEnough_witness`): a record
passing the check - one minted entry, its own claim in scope, the
parameter at the record's own size. The check is not a constant refuser. -/
theorem goodEnough_witness :
    ∃ (r : Record) (claims : List TSig) (A : Adequate),
      goodEnoughB r claims A = true :=
  ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩],
    [⟨.st, Term.astate StateKind.space⟩], ⟨1, 1⟩, by decide⟩

/-- S3'S NON-VACUITY, NEGATIVE FACE (`goodEnough_refuses`): a record the
check REFUSES - the empty trail under a parameter demanding one entry.
The check is not a constant passer: poor records are refused, and the
refusal is the per-record decision, never a verdict about the world. -/
theorem goodEnough_refuses :
    ∃ (r : Record) (claims : List TSig) (A : Adequate),
      goodEnoughB r claims A = false :=
  ⟨[], [⟨.st, Term.astate StateKind.space⟩], ⟨1, 1⟩, by decide⟩

/-- S3'S "NEVER HAS TO LOOK" FACE (`good_enough_decides_in_scope`): on a
record passing the check, the RECORD ALONE decides every in-scope
claim's locator face - the auditor's and the maintainer's branches fire
from the books, never from the interiors. This is the honest built form
of "records good enough that the maintainer never has to look": the
faces are locatable from the record; the general quantified claim stays
the parameter's office (ST-F3), never a theorem here. -/
theorem good_enough_decides_in_scope (r : Record) (claims : List TSig)
    (A : Adequate) (h : goodEnoughB r claims A = true) (t : TSig)
    (ht : t ∈ claims) :
    admittedB r t = true ∨ isRefusedB r ⟨t, Origin.minted, 0⟩ = true :=
  ((goodEnoughB_spec r claims A).mp h).2.2.2.2 t ht

/-! ## S4 - THE MINIMUM VIABLE ARRANGEMENT (the capstone) -/

/-- THE MINIMUM VIABLE ARRANGEMENT (Seat Map :295-302), the four faces as
ONE conjunction (the BridgeSpec capstone's precedent: the four toy
instances simultaneously inhabited). Each face is its clause's BUILT
form:
[1] the anchor cannot be moved: the ground's answer face takes a word
    and NO frame argument (the type's shape, D3-A's face) - INHABITED at
    a word (the banked constant-refuse anchor);
[2] the maker who does not know the criterion: the criterion is not
    carried by the maker's face (the built point: two criteria, one
    face);
[3] the maintainer who cannot see the interiors: the interior swap
    leaves the routed record and the diagnosis unchanged, and rulings
    differing in deliberation but sharing the stamp route identically
    (the built points);
[4] records good enough that the maintainer never has to look: the
    per-record check passes on a built record. -/
def MinViable : Prop :=
  (∃ (Sigma : Type) (O : Anchor Sigma) (w : List Sigma),
      O w = AnchorAns.refuse)
    ∧ (∃ m : Maker, ∃ C1 C2 : CheckCriterion, C1 ≠ C2
        ∧ C1 (makerEntry m) = true ∧ C2 (makerEntry m) = true)
    ∧ (∃ (m1 m2 : Maker) (r : Record) (R1 R2 : Ruling),
        m1.craft ≠ m2.craft ∧ R1 ≠ R2 ∧ R1.entry = R2.entry
        ∧ maintainRoute r R1 = maintainRoute r R2
        ∧ diagnose (m1.failureRecord) m1.artifact
            = diagnose (m2.failureRecord) m2.artifact)
    ∧ (∃ (r : Record) (claims : List TSig) (A : Adequate),
        goodEnoughB r claims A = true)

/-- S4'S CAPSTONE (`min_viable_arrangement`): the four faces
SIMULTANEOUSLY inhabited - one proof, four witnesses, no hypothesis.
The non-vacuity face: the minimum viable arrangement is not an empty
specification. -/
theorem min_viable_arrangement : MinViable := by
  refine ⟨⟨Unit, anchorRefuse, [], rfl⟩, ?_, ?_, goodEnough_witness⟩
  · exact ⟨⟨⟨1⟩, ⟨.st, Term.astate StateKind.space⟩, []⟩,
      criterion_underdetermined
        ⟨⟨1⟩, ⟨.st, Term.astate StateKind.space⟩, []⟩⟩
  · refine ⟨⟨⟨1⟩, ⟨.st, Term.astate StateKind.space⟩, []⟩,
      ⟨⟨7⟩, ⟨.st, Term.astate StateKind.space⟩, []⟩, [],
      ⟨[], [Shape.sslot], 0, ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩⟩,
      ⟨[0], [], 5, ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩⟩,
      ?_, ?_, rfl, rfl, rfl⟩
    · intro h; exact absurd h (by decide)
    · intro h
      exact absurd (congrArg Ruling.reasoning h) (by decide)

/-- THE CONSOLIDATED ROW (`seats_row`, SE-D6, mirroring promote_gate_row's
and db2_remainders_row's forms): [1] S1's maker face - the criterion
underdetermined for EVERY maker; [2] S1's outside-frame face - the
referent not recoverable from the shape; [3] S2's access-asymmetry row -
the two typed projections and the direction-pair; [4]-[5] S3's check -
passing and refusing witnesses (the check is per-record, never a
constant); [6] S4's capstone - the four faces simultaneously inhabited.
L3-O1's branch-(a) face: the module composes the banked fragments, adds
the fourth role and the two projections, and the arrangement is
inhabited. -/
theorem seats_row :
    (∀ m : Maker, ∃ C1 C2 : CheckCriterion, C1 ≠ C2
        ∧ C1 (makerEntry m) = true ∧ C2 (makerEntry m) = true)
      ∧ (∃ t1 t2 : Term .st, t1 ≠ t2 ∧ shapeOf t1 = shapeOf t2)
      ∧ (∃ r : Record, (provProj r).length ≠ (falsProj r).length)
      ∧ (∀ r1 r2 : Record, provProj r1 = provProj r2 → falsProj r1 = falsProj r2)
      ∧ (∃ r1 r2 : Record, falsProj r1 = falsProj r2
          ∧ provProj r1 ≠ provProj r2)
      ∧ (∃ (r : Record) (claims : List TSig) (A : Adequate),
          goodEnoughB r claims A = true)
      ∧ (∃ (r : Record) (claims : List TSig) (A : Adequate),
          goodEnoughB r claims A = false)
      ∧ MinViable :=
  ⟨criterion_underdetermined, shape_hides_referent, access_asymmetry_row.1,
    access_asymmetry_row.2.1, access_asymmetry_row.2.2, goodEnough_witness,
    goodEnough_refuses, min_viable_arrangement⟩

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms boolAnd_true
#print axioms boolOr_true
#print axioms criterion_underdetermined
#print axioms diagnose_craft_blind
#print axioms maintainRoute_records
#print axioms maintainRoute_preserves
#print axioms route_decision_not_deliberation
#print axioms shape_hides_referent
#print axioms access_asymmetry_row
#print axioms fals_sees_losing
#print axioms goodEnoughB_spec
#print axioms goodEnough_witness
#print axioms goodEnough_refuses
#print axioms good_enough_decides_in_scope
#print axioms min_viable_arrangement
#print axioms seats_row

end Tether
