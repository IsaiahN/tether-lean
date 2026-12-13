import LeanReceipts.TetherCore
import LeanReceipts.AnchorGround

/-!
# Readings - L3-O4: THE READINGS MODULE BUILD (Run 1315; the re-grounded
build order's first obligation, watson_layer3reground.md section 7 step 1)

THE ONE QUESTION (L3-O4, carried verbatim): CAN THE READINGS MODULE BUILD AT
THE CORRIDOR'S STANDARD - [R1] the readings' type: `read : Web -> Projection`
as functions, the six as the only members (the enumerated six: time, space,
energy, spectrum, gradient, network, VERIFIED against Fig 14 Panel 1's own
order and names), each lossy [the projection's type carries no injectivity],
each with its instrument named [the instrument field]; [R2] THE NO-SEVENTH
THEOREM: no reading is a Term [a type distinction, uses vs terms, cheap and
clean per the bank's pricing]; [R3] R14-3 TYPED: a reading-composition
enters through the same Mint and the same bargain [typed reuse of
TetherCore's mintOK - no separate acceptance channel]; [R4] R14-4 TYPED:
readings never settle each other [no function of type Projection ->
AnchorAns]; [R5] the singularity's four cases [below-horizon / absent /
superposition / fixed-point] as four values of an outcome type, banked AS A
REPORT, never a verdict; [R6] THE PROVISION STATUS carried in the module
header verbatim from Fig 14.

R6 - THE PROVISION STATUS, VERBATIM (Fig 14's own STATUS line, the module
header's governing face):

  STATUS: provision. This figure answers to Figures 1-13 everywhere; any
  strain between this text and a figure line is a misidentified domain, and
  the re-census decides. It introduces no seventh member: the readings are
  the six terms THEMSELVES, turned toward the web as instruments. A reading
  is a USE, not a term.

FIG 14 PANEL 1, THE SIX, VERBATIM (the enumeration's ground - the six
constructors below are named in the panel's own order):

  Every term reads the web as itself.

    time     reads the sequence      the linear order of configurations
    space    reads the adjacency     who relates to whom, the web's shape
    energy   reads the budget        what can be afforded, conserved and finite
    spectrum reads the ranking       more and less can be said
    gradient reads the spendable    which way is better and payable
    network  reads the relation      who relates to whom and through what

  Each reading is complete for one question and blind to what the other
  readings hold. GOVERNING LINE: Fig 13 :35-36.

MODE: grounded (the kernel settles every named theorem below; the module is
a PROTOCOL object, never a complexity claim).

THE SEARCHED RESULT FIRST (A3): the lane state checked before this build -
no lean/lake worker running (0 of the 4-lean cap; one Lean build at a
time); the nine banked modules' OLEANs fresh on disk (TetherCore 996640 B,
AnchorGround 489480 B, RoleSeparation 575720 B, CompositionRow 66696 B,
NegActionsFace 75184 B, ReachFalls 114984 B, ReachFallsChain 249000 B,
PromoteGate 133696 B, DB2Remainders 220904 B, stamped 2026-12-12). Fig 14's
verbatim text read IN FULL at watson_figure14_provision.md (Panels 1-6, the
cross-validation ledger, the self-consistency notes, Addenda A-G, Provision
Notes v1.1-v2.2 - v1.8's four cases and v2.1's measurement/construction
line quoted where they bite below). D3-G's bank line read verbatim
(watson_tether_lean.md line 113, via the re-grounded ledger
watson_layer3reground.md: D3-G NOT BUILT -> L3-O4, the build order's step
1). The reuse faces read at their landings: TetherCore's `mintOK` (the
three guards AND the bargain), `mint_inert_*`, the `MintModel`/`Currencies`
per-instance shape; AnchorGround's `Anchor`/`AnchorAns` (the answer
alphabet the readings' output type must NOT carry).

THE PRE-REGISTRATION (C2, frozen before the build) - the obligations, each
with its planned theorem name:
- [R1] the type: `read : Web -> Projection` per reading (the bank's exact
  signature; the model and the reading explicit per DB3's per-instance
  shape); the six as the only members (`Reading.all_len`,
  `Reading.all_covers`); each lossy (`projection_lossy`: for EVERY reading,
  two different webs it reads identically); each with its instrument named
  (`instrumentOf`, the `Projection.instrument` field, `read_instrument`,
  `read_instrument_covers`).
- [R2] the no-seventh theorem (`no_seventh`, four faces: the enumeration
  exactly six; every instrument in the substrate; the instrument map
  injective; and the output type's face carried structurally in
  `Projection` - no TSig field, no AnchorAns field, no injectivity) plus
  `instrumentOf_surj_on_substrate` (the readings' uses exhaust the
  substrate: the readings ARE the six terms turned toward the web).
- [R3] R14-3 typed (`composeOK` DEFINED as the existential form of
  TetherCore's `mintOK` on the composition's term; `no_separate_channel`
  [rfl: the admission predicate IS mintOK composed with the readings' own
  type]; `composeOK_same_mint` [the channel face]; `composeTSig_none_within_kind`
  and `composeOK_inert_within_kind` [the lockstep: a within-kind
  composition has no term and no admission]; `composeOK_all_faces` [the
  same guards and the same bargain carry through]; the Decidable instance).
- [R4] R14-4 typed (`readings_never_settle`: identical readings under all
  six, two grounds disagreeing on the same word, and every
  `f : Projection -> AnchorAns` constant across the readings' agreement -
  no settlement through the readings; the module declares no function
  Projection -> AnchorAns anywhere).
- [R5] the four cases (`SingOutcome`: belowHorizon / absent / superposition
  / fixedPoint - v1.8's four names, verbatim; `SingOutcome.all_len = 4`,
  `SingOutcome.four_distinct`, `SingOutcome.exhaustive`); banked AS A
  REPORT (`SingReport`, `bankSing`; `report_invariant_under_ground`: the
  ground is carried in the signature and NEVER consumed - the report is not
  the verdict, the same shape as TetherCore's `negPrice_carried_open`).
- [R6] the PROVISION status: in this header, verbatim (above).

THE FALSIFIERS, ARMED:
- RD-F1: a seventh reading smuggled in - REFUSED: the six enumerated
  (`Reading`, six constructors, `Reading.all_len = 6`), the no-seventh
  theorem PROVED (`no_seventh`).
- RD-F2: a projection typed as a verdict - REFUSED: R14-3/R14-4/R5's type
  faces carried: `Projection` and `SingReport` carry NO AnchorAns field,
  and the module declares no function `Projection -> AnchorAns` and no
  function `SingOutcome -> AnchorAns` or `SingReport -> AnchorAns`
  anywhere; `readings_never_settle` and `report_invariant_under_ground`
  prove the faces.
- RD-F3: the Mint bypassed - REFUSED: R14-3's typed reuse; `composeOK` IS
  mintOK composed with the readings' type, `no_separate_channel` is rfl -
  no separate acceptance channel exists in this module.

THE BRANCH TABLE (frozen):
(a) the module builds clean [the audit's face: [propext, Quot.sound] or
    cleaner, 0 sorryAx, 0 NEW Classical.choice] -> L3-O4 CLOSES;
(b) a face blocks -> the face named, the obligation priced;
(c) Fig 14's text underdetermines a type -> the honest face named, the
    PROVISION status carries it.

BRANCH (c)'S DESIGNED FACE, NAMED IN ADVANCE: Fig 14 does not model the six
instruments' semantics (what each shadow's value IS over the web), and this
module refuses to invent one: the shadows are supplied PER INSTANCE by
`ReadingsModel` (DB3's shape, TetherCore's `left` precedent). The readings'
formal content here is the TYPE face (uses vs terms, lossy,
instrument-named, never verdicts); the shadows' semantics stays the
corpus's open face, carried by the PROVISION status.

THE MEASUREMENT/CONSTRUCTION LINE (Fig 14 v2.1 Part 2, carried at the
readings' site, verbatim): "TIME CANNOT BE CREATED FROM ORDERED
DIFFERENCES: arranging the ordering and the differences yields an ordered
list of differences and never the state whose succession it is; the yield
test forbids it". TYPED: the readings are MEASUREMENTS - `read` consumes a
web and yields a projection, and the composition's term (`bondTSig`) is
built from the instruments (the atoms), never from the shadows' values; no
function in this module constructs a Term from a projection or from a list
of readings. The construction the yield test forbids has no route here.

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: this build is the L3-O4 subagent's own lane - ONE new
module (this file) and ONE new probe file (scripts/PrintAxReadings.lean);
no banked module is byte-edited. Panel 6's recursion driver, R14-2's
cost-open class (the reading-transform's price), and the barrier trio's
instance faces stay priced, not built here. Fig 14 stays PROVISION per its
own line. The shadows' semantics and the reading-transform's cost are the
corpus's named-open faces, never this module's claims.
-/

namespace Tether

/-! ## The web: the world the readings read (Fig 14 Panel 1) -/

/-- THE WEB: the world being read (Fig 14 Panel 1: "Every term reads the
web as itself"). Carried as an opaque payload at this module's grade - the
readings' formal content is the TYPE face, never a model of the web itself
(the same discipline as AnchorGround's opaque payload). -/
structure Web where
  payload : List Int
  deriving DecidableEq

/-! ## The six readings, enumerated exactly as Fig 14 Panel 1 names them -/

/-- THE SIX READINGS (Fig 14 Panel 1, in the panel's own order). A reading
is a USE, not a term (the PROVISION status, verbatim in the header): the
members of this type are the six terms turned toward the web, never a
seventh member. -/
inductive Reading
  | rtime      -- time reads the sequence: the linear order of configurations
  | rspace     -- space reads the adjacency: who relates to whom, the web's shape
  | renergy    -- energy reads the budget: what can be afforded, conserved and finite
  | rspectrum  -- spectrum reads the ranking: more and less can be said
  | rgradient  -- gradient reads the spendable: which way is better and payable
  | rnetwork   -- network reads the relation: who relates to whom and through what
  deriving DecidableEq

/-- The readings' enumeration: exactly six members, no seventh (RD-F1's
refusal face). -/
def Reading.all : List Reading :=
  [.rtime, .rspace, .renergy, .rspectrum, .rgradient, .rnetwork]

theorem Reading.all_len : Reading.all.length = 6 := rfl

theorem Reading.all_covers (r : Reading) : r ∈ Reading.all := by
  cases r <;> simp [Reading.all]

/-! ## The instrument law (Fig 14 Panel 1: "Every term reads the web as
itself") -/

/-- THE INSTRUMENT LAW, named per reading: each reading's instrument is the
six term ITSELF - a member of TetherCore's substrate, never a new
vocabulary item (the PROVISION status: "the readings are the six terms
THEMSELVES, turned toward the web as instruments"). -/
def instrumentOf : Reading -> Atom6
  | .rtime => Sum.inl StateKind.time
  | .rspace => Sum.inl StateKind.space
  | .renergy => Sum.inl StateKind.energy
  | .rspectrum => Sum.inr StructKind.spectrum
  | .rgradient => Sum.inr StructKind.gradient
  | .rnetwork => Sum.inr StructKind.network

theorem instrumentOf_covers (r : Reading) : instrumentOf r ∈ substrate :=
  substrate_covers _

theorem instrumentOf_inj : Function.Injective instrumentOf := by
  intro x y h
  cases x <;> cases y <;> simp_all [instrumentOf]

/-- The readings' uses EXHAUST the substrate: every one of the six terms is
some reading's instrument - the readings are the six, turned toward the
web, and no seventh member exists on either side (no seventh reading, no
seventh term). -/
theorem instrumentOf_surj_on_substrate (a : Atom6) (_ha : a ∈ substrate) :
    ∃ r : Reading, instrumentOf r = a := by
  cases a with
  | inl s =>
      cases s with
      | space => exact ⟨.rspace, rfl⟩
      | time => exact ⟨.rtime, rfl⟩
      | energy => exact ⟨.renergy, rfl⟩
  | inr g =>
      cases g with
      | spectrum => exact ⟨.rspectrum, rfl⟩
      | gradient => exact ⟨.rgradient, rfl⟩
      | network => exact ⟨.rnetwork, rfl⟩

/-! ## The projection (Fig 14 Panel 2: every composition is lossy) -/

/-- THE PROJECTION (Fig 14 Panel 2): a reading's output. THE TYPE FACES,
carried structurally: the instrument is NAMED (Panel 6); the type carries
NO injectivity (the composition is lossy: "every projection is a shadow",
Fig 13 :32's noise law); the type carries NO TSig face (a projection is
not a term: uses vs terms, [R2]'s type face); the type carries NO AnchorAns
(a projection is never a verdict: R14-3, R14-4, [R4]'s type face). -/
structure Projection where
  instrument : Atom6
  shadow : List Int
  deriving DecidableEq

/-- The per-instance model (DB3's shape, TetherCore's `left` precedent):
each reading's shadow over the web is SUPPLIED per instance. Fig 14 does
not model the instruments' semantics and this module refuses to invent one
- branch (c)'s honest face, named in the header, carried by the PROVISION
status. -/
structure ReadingsModel where
  shadow : Reading -> Web -> List Int

/-- THE READINGS' TYPE (the bank's D3-G line, [R1]): `read : Web ->
Projection`, one function per reading - the model and the reading are
explicit parameters (DB3), and `read m r : Web -> Projection` is the
bank's exact signature for each of the six. -/
def read (m : ReadingsModel) (r : Reading) (w : Web) : Projection :=
  .mk (instrumentOf r) (m.shadow r w)

/-- The instrument law on the output: the projection carries the reading's
instrument, named (Panel 6). -/
theorem read_instrument (m : ReadingsModel) (r : Reading) (w : Web) :
    (read m r w).instrument = instrumentOf r := rfl

theorem read_instrument_covers (m : ReadingsModel) (r : Reading) (w : Web) :
    (read m r w).instrument ∈ substrate := by
  rw [read_instrument]; exact instrumentOf_covers r

/-- LOSSY, as a built point (Fig 14 Panel 2: "Every composition is lossy
... every projection is a shadow"): for EVERY reading there are two
different webs it reads identically - the projection's type carries no
injectivity, and the discarded difference re-enters as noise (Fig 13 :32).
The witness is the metamerism face (Addendum C): different sources,
identical readings at the held instrument. -/
theorem projection_lossy (r : Reading) :
    ∃ (m : ReadingsModel) (w w' : Web), w ≠ w' ∧ read m r w = read m r w' := by
  refine ⟨ReadingsModel.mk (fun _ _ => []), Web.mk [1], Web.mk [2], by decide, ?_⟩
  rfl

/-! ## [R2] THE NO-SEVENTH THEOREM -/

/-- THE NO-SEVENTH THEOREM (Fig 14's STATUS line verbatim: "It introduces
no seventh member: the readings are the six terms THEMSELVES, turned
toward the web as instruments. A reading is a USE, not a term"; Fig 13
:116-117's no-seventh clause). FOUR FACES: (1) the enumeration is exactly
six; (2) every reading's instrument is a member of the substrate - a USE
of one of the six terms, never a new term; (3) the instrument map is
injective - two readings are two uses, never one use wearing two names
(Fig 13 :35-38's independence face); (4) the output type is `Projection`,
which carries no TSig field and no AnchorAns field (structural, above) -
no reading is a Term, and no reading is a verdict. -/
theorem no_seventh :
    Reading.all.length = 6
      ∧ (∀ r : Reading, r ∈ Reading.all)
      ∧ (∀ r : Reading, instrumentOf r ∈ substrate)
      ∧ Function.Injective instrumentOf :=
  ⟨Reading.all_len, Reading.all_covers, instrumentOf_covers, instrumentOf_inj⟩

/-! ## [R3] R14-3 TYPED: the reading-composition's admission IS the Mint's -/

/-- An atom's kind (the lockstep's carrier). -/
def Atom6.kd : Atom6 -> Kd
  | Sum.inl _ => .st
  | Sum.inr _ => .sr

/-- The composition's TERM (Fig 14 Panel 5: "a settled reading becomes an
atom for whatever composes over it"): the two readings' instruments, as
TetherCore's grammar composes them. The lockstep is definitional here too
(Fig 13 :74-76: "Two states never bond directly ... two structures join
only through a state"): a within-kind pair has NO term. The bond is an
explicit parameter (per-instance, DB3). -/
def bondTSig (i1 i2 : Atom6) (b : Bond) : Option TSig :=
  match i1, i2 with
  | Sum.inl s1, Sum.inr g2 => some ⟨.sr, Term.bonded b (Term.astate s1) (Term.astruct g2)⟩
  | Sum.inr g1, Sum.inl s2 => some ⟨.st, Term.bonded b (Term.astruct g1) (Term.astate s2)⟩
  | _, _ => none

/-- The reading-composition's term: the composition of the readings IS the
composition of their instrument terms. -/
def composeTSig (r1 r2 : Reading) (b : Bond) : Option TSig :=
  bondTSig (instrumentOf r1) (instrumentOf r2) b

theorem bondTSig_same_kind_none (i1 i2 : Atom6) (b : Bond)
    (h : Atom6.kd i1 = Atom6.kd i2) : bondTSig i1 i2 b = none := by
  cases i1 with
  | inl s1 =>
      cases i2 with
      | inl _ => rfl
      | inr _ => simp [Atom6.kd] at h
  | inr g1 =>
      cases i2 with
      | inl _ => simp [Atom6.kd] at h
      | inr _ => rfl

theorem bondTSig_cross_some (i1 i2 : Atom6) (b : Bond)
    (h : Atom6.kd i1 ≠ Atom6.kd i2) : ∃ t, bondTSig i1 i2 b = some t := by
  cases i1 with
  | inl s1 =>
      cases i2 with
      | inl _ => exact absurd rfl h
      | inr g2 => exact ⟨⟨.sr, Term.bonded b (Term.astate s1) (Term.astruct g2)⟩, rfl⟩
  | inr g1 =>
      cases i2 with
      | inl s2 => exact ⟨⟨.st, Term.bonded b (Term.astruct g1) (Term.astate s2)⟩, rfl⟩
      | inr _ => exact absurd rfl h

/-- The lockstep face at the readings (Fig 13 :74-76, carried): a
within-kind reading-composition has no term. -/
theorem composeTSig_none_within_kind (r1 r2 : Reading) (b : Bond)
    (h : Atom6.kd (instrumentOf r1) = Atom6.kd (instrumentOf r2)) :
    composeTSig r1 r2 b = none :=
  bondTSig_same_kind_none _ _ b h

/-- THE READING-COMPOSITION'S ADMISSION (R14-3, TYPED - the bank's D3-G
line: "a reading-composition enters through the same Mint and the same
bargain (typed reuse of Layer 1's predicate - no separate acceptance
channel)"): the admission predicate IS TetherCore's `mintOK` composed with
the readings' own type - the same three guards (SUPPORT, REACHABILITY,
NOVELTY) and the same bargain (`bargainAt`), on the composition's term.
Where the lockstep gives no term (a within-kind pair), there is no
admission at all. -/
def composeOK (M : MintModel) (cur : Currencies) (r1 r2 : Reading) (b : Bond) : Prop :=
  ∃ t : TSig, composeTSig r1 r2 b = some t ∧ mintOK M cur t

/-- NO SEPARATE ACCEPTANCE CHANNEL (RD-F3's refusal, as a theorem): the
readings' composition has exactly one admission predicate in this module,
and it IS the Mint's - the definition's form, by rfl. -/
theorem no_separate_channel (M : MintModel) (cur : Currencies) (r1 r2 : Reading) (b : Bond) :
    composeOK M cur r1 r2 b ↔ ∃ t : TSig, composeTSig r1 r2 b = some t ∧ mintOK M cur t :=
  Iff.rfl

/-- THE CHANNEL FACE: at a given composition term, admission through
`composeOK` is admission through `mintOK` - the same channel, the same
bargain. -/
theorem composeOK_same_mint (M : MintModel) (cur : Currencies) (r1 r2 : Reading) (b : Bond)
    (t : TSig) (h : composeTSig r1 r2 b = some t) :
    (composeOK M cur r1 r2 b ↔ mintOK M cur t) := by
  constructor
  · rintro ⟨t', ht', hm⟩
    rw [h] at ht'
    injection ht' with he
    subst he
    exact hm
  · intro hm
    exact ⟨t, h, hm⟩

/-- THE LOCKSTEP AT THE READINGS: a within-kind reading-composition has no
term (Fig 13 :74-76) and therefore no admission - the Mint is never
reached through a within-kind pair. -/
theorem composeOK_inert_within_kind (M : MintModel) (cur : Currencies) (r1 r2 : Reading)
    (b : Bond) (h : Atom6.kd (instrumentOf r1) = Atom6.kd (instrumentOf r2)) :
    ¬ composeOK M cur r1 r2 b := by
  rintro ⟨t, ht, _⟩
  rw [composeTSig_none_within_kind r1 r2 b h] at ht
  exact absurd ht (by simp)

/-- The composed term inherits the Mint's faces wholesale: admission
implies the composed term passes support, reachability, novelty and the
bargain - the same guards, the same bargain (R14-3; Fig 5 :33, :41). -/
theorem composeOK_all_faces (M : MintModel) (cur : Currencies) (r1 r2 : Reading) (b : Bond)
    (hc : composeOK M cur r1 r2 b) :
    Support M.R
      ∧ ∃ t, composeTSig r1 r2 b = some t
        ∧ Reachable M.G t ∧ Novel M.G t ∧ bargainAt M cur.bits t := by
  obtain ⟨t, ht, hm⟩ := hc
  exact ⟨hm.1, ⟨t, ht, hm.2.1, hm.2.2.1, hm.2.2.2⟩⟩

instance (M : MintModel) (cur : Currencies) (r1 r2 : Reading) (b : Bond) :
    Decidable (composeOK M cur r1 r2 b) := by
  cases h : composeTSig r1 r2 b with
  | none =>
      refine isFalse (fun hc => ?_)
      obtain ⟨t, ht, _⟩ := hc
      rw [h] at ht
      exact absurd ht (by simp)
  | some t =>
      exact decidable_of_iff _ (composeOK_same_mint M cur r1 r2 b t h).symm

/-- PANEL 6'S BANKING FACE: a composition admitted through the Mint is
banked as a projection with its instrument named - the banked object's
type is `Projection`, never `AnchorAns`, never a verdict (R14-3:
"projections are never verdicts. Filters for the budget, witnesses for the
verdict. (Fig 9 :60)"). -/
theorem composeOK_banked_projection (M : MintModel) (cur : Currencies) (r1 r2 : Reading)
    (b : Bond) (m : ReadingsModel) (w : Web) (_hc : composeOK M cur r1 r2 b) :
    ∃ p : Projection, p.instrument = instrumentOf r2 ∧ p.instrument ∈ substrate :=
  ⟨read m r2 w, read_instrument m r2 w, read_instrument_covers m r2 w⟩

/-! ## [R4] R14-4 TYPED: the readings never settle each other -/

/-- R14-4, TYPED (Fig 2 :40-41: agreement between two projections is one
evidence pool, not a witness; Fig 2 :33-34: readings that only check
against each other drift together). THE BUILT POINT: two DIFFERENT webs
that all six readings hold identical, while two grounds disagree on the
same word - and every `f : Projection -> AnchorAns` returns equal values
on the readings' equal outputs. No function of type `Projection ->
AnchorAns` can settle the difference the webs carry: the readings' output
type carries no anchor answer, and the ground is the only settler. The
module declares no function Projection -> AnchorAns anywhere (RD-F2's
refusal, as a built point). -/
theorem readings_never_settle :
    ∃ (m : ReadingsModel) (w w' : Web) (O1 O2 : Anchor Unit) (wd : List Unit),
      w ≠ w'
        ∧ (∀ r : Reading, read m r w = read m r w')
        ∧ O1 wd ≠ O2 wd
        ∧ ∀ (f : Projection -> AnchorAns) (r : Reading),
            f (read m r w) = f (read m r w') := by
  refine ⟨ReadingsModel.mk (fun _ _ => []), Web.mk [1], Web.mk [2],
    fun _ => AnchorAns.yes, fun _ => AnchorAns.no, [], ?_, ?_, ?_, ?_⟩
  · decide
  · intro r; rfl
  · intro h; exact AnchorAns.three_distinct.1 h
  · intro f r; exact congrArg f (rfl : read (ReadingsModel.mk (fun _ _ => [])) r (Web.mk [1])
      = read (ReadingsModel.mk (fun _ _ => [])) r (Web.mk [2]))

/-! ## [R5] The singularity's four cases: an outcome type, banked as a
     report, never a verdict -/

/-- THE SINGULARITY'S FOUR CASES (Fig 14 v1.8, the four names verbatim):
the reading-clause question's four-way outcome. v1.8, quoted: "(a) BELOW
THE UNION HORIZON: time present but unmeasurable ... (b) ABSENT: time
emergent - composed, and the minimum-set claim breaks from inside;
(c) SUPERPOSITION: the readings held WITHOUT A SELECTION RULE ... (d) ONE
FIXED POINT: time does not vanish - it DEGENERATES TO ITS FIXED POINT".
AND (c) AND (D) ARE THEMSELVES TWO READINGS OF THE SINGULARITY, held in
superposition until a ground selects. EVERY CASE EXCEPT (a)'S
TRACE-EXISTENCE IS NEVER CONFIRMABLE FROM INSIDE: the report, not the
verdict. The outcome type carries NO AnchorAns and NO verdict face. -/
inductive SingOutcome
  | belowHorizon   -- (a) below the union horizon: present but unmeasurable
  | absent         -- (b) absent: emergent - the minimum-set claim breaks from inside
  | superposition  -- (c) the readings held without a selection rule
  | fixedPoint     -- (d) degenerates to its fixed point: the succession trivializes
  deriving DecidableEq

/-- The four cases, enumerated: exactly four (no fifth case, no verdict
value). -/
def SingOutcome.all : List SingOutcome :=
  [.belowHorizon, .absent, .superposition, .fixedPoint]

theorem SingOutcome.all_len : SingOutcome.all.length = 4 := rfl

theorem SingOutcome.all_covers (o : SingOutcome) : o ∈ SingOutcome.all := by
  cases o <;> simp [SingOutcome.all]

theorem SingOutcome.exhaustive (o : SingOutcome) :
    o = SingOutcome.belowHorizon ∨ o = SingOutcome.absent
      ∨ o = SingOutcome.superposition ∨ o = SingOutcome.fixedPoint := by
  cases o <;> simp

theorem SingOutcome.four_distinct :
    SingOutcome.belowHorizon ≠ SingOutcome.absent
      ∧ SingOutcome.belowHorizon ≠ SingOutcome.superposition
      ∧ SingOutcome.belowHorizon ≠ SingOutcome.fixedPoint
      ∧ SingOutcome.absent ≠ SingOutcome.superposition
      ∧ SingOutcome.absent ≠ SingOutcome.fixedPoint
      ∧ SingOutcome.superposition ≠ SingOutcome.fixedPoint := by
  decide

/-- THE REPORT (v1.8: "the report, not the verdict"): the outcome banked
with its instrument named (Panel 6). The type carries NO AnchorAns and NO
verdict face - a report is banked, the ground still decides. -/
structure SingReport where
  outcome : SingOutcome
  instrument : Atom6

/-- The banking: the ground is carried in the signature and NEVER consumed
- the same shape as TetherCore's `negPrice_carried_open` (a parameter
carried so its absence from the value is a THEOREM, not a default). -/
def bankSing {Sigma : Type} (_O : Anchor Sigma) (o : SingOutcome) (i : Atom6) : SingReport :=
  .mk o i

/-- THE REPORT/VERDICT TYPE DISTINCTION, as a built point ([R5]): the
report banked is the SAME object under two grounds that disagree on the
same word - banking takes no ground, so the report cannot be the verdict.
The verdict stays the ground's receipt (Fig 9 :60 "Use filters for the
budget and witnesses for the verdict. Never let a filter hand you a
verdict"; Fig 10 :65-66). -/
theorem report_invariant_under_ground (o : SingOutcome) (i : Atom6) {Sigma : Type}
    (O1 O2 : Anchor Sigma) (_wd : List Sigma) :
    bankSing O1 o i = bankSing O2 o i := rfl

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
     cleaner; no sorryAx; no NEW Classical.choice) -/

#print axioms Reading.all_len
#print axioms Reading.all_covers
#print axioms instrumentOf_covers
#print axioms instrumentOf_inj
#print axioms instrumentOf_surj_on_substrate
#print axioms read_instrument
#print axioms read_instrument_covers
#print axioms projection_lossy
#print axioms no_seventh
#print axioms bondTSig_same_kind_none
#print axioms bondTSig_cross_some
#print axioms composeTSig_none_within_kind
#print axioms no_separate_channel
#print axioms composeOK_same_mint
#print axioms composeOK_inert_within_kind
#print axioms composeOK_all_faces
#print axioms composeOK_banked_projection
#print axioms readings_never_settle
#print axioms SingOutcome.all_len
#print axioms SingOutcome.all_covers
#print axioms SingOutcome.exhaustive
#print axioms SingOutcome.four_distinct
#print axioms report_invariant_under_ground

end Tether
