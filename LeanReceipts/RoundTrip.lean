import LeanReceipts.TetherCore
import LeanReceipts.AnchorGround

/-!
# RoundTrip - L3-O9 + L3-O8'S MEMBRANE FACE: THE T2.5 GALOIS ROUND-TRIP
THEOREM + THE MEMBRANE DEBIT FACE (the re-grounded build order's step 5,
Runs 1315-1322's sequence; this module is NEW, built beside the banked
landings - nothing outside it is edited)

THE ONE QUESTION (the orchestrator's order, carried verbatim): CAN T2.5'S
GALOIS ROUND-TRIP GAP AND THE MEMBRANE'S DEBIT FACE BUILD AT THE CORRIDOR'S
STANDARD - [G1] T2.5: the round-trip gap (the amend-then-reach-again face:
T_A the abstractor's move, T_E the explorer's move; the gap R_T = the reach
lost on the round trip) PROVED NON-NEGATIVE BY THE GALOIS CONNECTION (the
standard adjunction-unit proof: the unit's face - the round trip lands at
or below where it started, by construction); [G2] THE MEMBRANE FACE
(Fig 10 :67-69: a generator crosses, an instance does not - the crossing's
direction typed: GENERATORS cross up, INSTANCES die at the membrane);
[G3] L3-O8's DEBIT FIELD: the import carries its independence debit (a
crossing's entry carries the debit of its origin's correlation - the field
typed, the debit's arithmetic named, never guessed); [G4] the non-vacuity
capstone (the gap strictly positive on at least one instance; a generator
crossing and an instance refused, simultaneously inhabited).

THE VERBATIM SEAT-MAP CLAUSE, CARRIED (THE_SEAT_MAP_Field_Guide_amended.md,
the R_T Galois clause, word for word): "Step 6 is the membrane. **Generators
cross, instances do not**, in both directions, and an unbracketed transform
is dead reckoning, which is why `R_T` closes the loop rather than decorating
it. `R_T` is directional: `T_A` and `T_E` form a Galois connection, so the
gap is non-negative by construction rather than by hope."

MODE: grounded (the kernel settles every named theorem below; the module is
a PROTOCOL object, never a complexity claim). NO P=NP OR P!=NP CLAIM
ANYWHERE; P VS NP: OPEN.

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build -
no lean/lake worker running (0 of the 4-lean cap; one Lean build at a
time); the banked .lean files SHA256-recorded BEFORE the build
(roundtrip_hashes_before.txt, 14 files incl. the Interpretation landing
and probe) and re-checked AFTER. The banked modules' reusable faces REUSED
verbatim: TetherCore's `insertAtom`/`import_reaches_new` (IMPORT's banked
library-grade face), `mintOK`/`mint_bits_only` (the Mint's no-summing
rule), `MintModel`/`Currencies` (the two-currency ledger);
AnchorGround's `groundStep`/`groundStep_preserves` (the seat's office at
the record grade, the SETTLE tie-in). The figures read at the membrane's
site: Fig 4 :6-24 IN FULL (the membrane's rows verbatim: ":22 Only methods
cross up. Only head starts come down. / :23 upward: a method that can be
reapplied. Never the recording of a particular success. / :24 downward:
something that makes the next search cheaper. Never a replay of what
worked once."); Fig 10 :67-69 verbatim ("a generator crosses, an instance
does not, and the level it lands on remakes it") and :80-81 verbatim
("frames whose correlation is fixed at origin can only be rotated, because
no amount of use makes them less alike and replacement is the only
refresh"); Fig 6 :24 verbatim ("Import from a live peer is debited against
that frame's independence"); THE_FORMULA step 6 verbatim ("generators
cross up, playback never does / priors descend, replays never do /
unbracketed the transform is dead reckoning: R_T = gap( x , (T_E ∘
T_A)(x) )"). L3-O8's anchor, verbatim (watson_layer3reground.md):
"IMPORT PARTIAL: import_reaches_new banked but no source gate, no shadow
test, no independence debit, NO MEMBRANE per Fig 10 :67-69 [a generator
crosses, an instance does not]".

THE PRE-REGISTRATION (C2, frozen before the build):
- [G1] planned theorems: `galois_unit` and `galois_counit` (BOTH adjunction
  units CONSTRUCTED from the hom-set adjunction, never asserted - GF-F1);
  `rt_nonneg` (R_T >= 0, the standard adjunction-unit proof: unit +
  valuation anti-monotonicity); `rt_strict_of_collapse` (the strict face
  under the PRICED hypothesis, T2.5's banked pricing: "The STRICT
  non-zeroity (the gap > 0 for some x) needs the added hypothesis that the
  abstraction is non-identity - priced as a hypothesis, never asserted
  bare"); `roundTrip_lands_below` (the unit in the composition's own
  vocabulary).
- [G2] planned theorems: `instance_dies_at_membrane` (the direction typed,
  the instance's membrane death BUILT - GF-F2), `crossUp_iff_generator`,
  `crossDown_iff_headStart`, `membrane_direction_row`.
- [G3] planned theorems: `use_never_refreshes` (the debit FIXED AT ORIGIN,
  Fig 10 :80-81's law), `import_never_manufactures` (the Seat Map's
  ignorance law's import face), `indep_ledger_never_manufactures`,
  `replacement_refreshes` (the only refresh is replacement),
  `debit_not_summed` (the no-summing face, mint_bits_only's pattern),
  `debit_buys_no_passage`, `debited_generator_carries`.
- [G4] planned theorem: `nonvacuity_capstone_row` (the gap strictly positive at the
  built witness, a generator crossing, and an instance refused,
  SIMULTANEOUSLY inhabited).
- DB-RT1 (the modeling decision, named and reversible): the concrete side
  of the built connection is the precision mass ℕ, T_A halves (Fig 4 :27-29
  "Going up throws away detail"), T_E doubles ("it makes the next agent's
  search cheaper"), the concrete order is the mass order (the landing is at
  or below the start exactly when its mass is at most the start's), and the
  valuation is the identity. The corpus does not fix the order; the
  CONNECTION'S SHAPE is the corpus's own clause, the instance is this
  module's built witness (the Interpretation module's SubstrateInterp
  precedent).
- DB-RT2: the debit's currency is INDEPENDENCE, a quantity of not-knowing
  (the Seat Map's ignorance law), carried as a typed field on the crossing
  entry - NEVER summed into the bits bargain (`debit_not_summed`), never
  silently zero.

THE FALSIFIERS, ARMED:
- GF-F1: the Galois clause asserted without the adjunction units - REFUSED
  BY CONSTRUCTION: the hom-set adjunction `adj` is a FIELD of the
  structure, both unit faces are THEOREMS derived from it (`galois_unit`
  from adj + ale_refl; `galois_counit` from adj + cle_refl), and
  `rt_nonneg`'s proof consumes the derived unit + the valuation's
  anti-monotonicity - the standard adjunction-unit form, not an assertion.
- GF-F2: an instance crossing - REFUSED: the direction is typed
  (`crossUp`/`crossDown` total functions with `crossUp_iff_generator` /
  `crossDown_iff_headStart`), and the instance's membrane death is BUILT
  (`instance_dies_at_membrane`, both directions) - and the debit cannot
  buy passage (`debit_buys_no_passage`).
- GF-F3: the debit guessed - REFUSED: the debit's arithmetic is NAMED from
  the corpus's own correlation law (Fig 6 :24: the debit IS the origin's
  correlation; Fig 10 :80-81: fixed at origin, replacement the only
  refresh); the field is typed, the ledger's law is a theorem, and the
  refresh face is proved, not stipulated.

THE BRANCH TABLE (frozen):
(a) both faces build clean at the audit's face -> L3-O9 CLOSES (LAYER 2
    COMPLETE: T2.5 was the one remaining Layer-2 theorem) and L3-O8's
    membrane + debit faces close (the source gate and the shadow test stay
    L3-O8's open sub-faces, named not built here);
(b) a face blocks -> named, priced;
(c) the clause's wording underdetermines the units -> the honest face
    named (the corpus does not fix the concrete order - DB-RT1 is the
    named decision, not a silent one).

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the built connection is THIS module's instance over ℕ
(DB-RT1) - the corpus supplies the connection's shape, never a universal
order; the strict face is UNDER THE PRICED HYPOTHESIS (a collapse with
strictly unequal mass), never asserted bare; the debit's independence
quantity is the corpus's named gap (the corridor cannot manufacture it) -
the FIELD and its arithmetic are built, the VALUES are per-instance
measurements; the source gate and the shadow test stay L3-O8's open
sub-faces; `debit_does_not_block_reach` is the scope row stating that the
debit is NOT the source gate.
-/

namespace Tether

/-! ## The Galois connection, the standard adjunction form (G1) -/

/-- THE GALOIS CONNECTION in the standard adjunction form. `down` is T_A,
the abstractor's move (carry up: Fig 4 :7-9, "a method that can be
reapplied, verified, and compressed to its essentials"); `up` is T_E, the
explorer's move (send down: Fig 4 :10-12, "a head start, never a
recording"). `cle x y` reads: y is AT OR BELOW x - the round trip's
direction (the landing coarser than the start); `ale` likewise on the
abstract side. THE HOM-SET ADJUNCTION is the field `adj`: the connection's
content, never an assertion. -/
structure Galois (C A : Type) where
  down : C → A
  up : A → C
  cle : C → C → Prop
  ale : A → A → Prop
  cle_refl : ∀ x : C, cle x x
  ale_refl : ∀ a : A, ale a a
  down_mono : ∀ x y : C, cle x y → ale (down y) (down x)
  up_mono : ∀ a b : A, ale a b → cle (up b) (up a)
  adj : ∀ (x : C) (a : A), cle x (up a) ↔ ale a (down x)

/-- THE ADJUNCTION UNIT, the standard derivation (GF-F1): the round trip
lands at or below where it started, BY CONSTRUCTION from the hom-set
adjunction - instantiate the adjunction at a := T_A(x) and reflectivity. -/
theorem galois_unit {C A : Type} (G : Galois C A) (x : C) :
    G.cle x (G.up (G.down x)) :=
  (G.adj x (G.down x)).mpr (G.ale_refl (G.down x))

/-- THE ADJUNCTION COUNIT, the other unit face of the same adjunction: the
abstraction of a concretization recovers it from below (down (up a) is at
or below a). -/
theorem galois_counit {C A : Type} (G : Galois C A) (a : A) :
    G.ale a (G.down (G.up a)) :=
  (G.adj (G.up a) a).mp (G.cle_refl (G.up a))

/-! ## The priced connection and the round-trip gap R_T (T2.5) -/

/-- THE PRICED GALOIS CONNECTION: the frame's own precision mass `val`,
monotone AGAINST the order (an over-approximation holds no more mass than
what was given up). -/
structure PricedGalois (C A : Type) where
  down : C → A
  up : A → C
  cle : C → C → Prop
  ale : A → A → Prop
  cle_refl : ∀ x : C, cle x x
  ale_refl : ∀ a : A, ale a a
  down_mono : ∀ x y : C, cle x y → ale (down y) (down x)
  up_mono : ∀ a b : A, ale a b → cle (up b) (up a)
  adj : ∀ (x : C) (a : A), cle x (up a) ↔ ale a (down x)
  val : C → ℕ
  val_anti : ∀ x y : C, cle x y → val y ≤ val x

/-- THE FORMULA'S VERBATIM OBJECT (step 6): the round trip itself,
(T_E ∘ T_A)(x) - the landing whose gap R_T measures. -/
def roundTrip {C A : Type} (P : PricedGalois C A) (x : C) : C :=
  (P.up ∘ P.down) x

/-- THE ROUND TRIP LANDS AT OR BELOW WHERE IT STARTED, BY CONSTRUCTION:
the unit face in the composition's own vocabulary (the Seat Map's clause,
derived from the adjunction - GF-F1). -/
theorem roundTrip_lands_below {C A : Type} (P : PricedGalois C A) (x : C) :
    P.cle x (roundTrip P x) :=
  (P.adj x (P.down x)).mpr (P.ale_refl (P.down x))

/-- THE ROUND-TRIP GAP (Formula step 6, verbatim shape: "R_T = gap( x ,
(T_E ∘ T_A)(x) )"): the start's precision mass minus the landing's, in ONE
currency (the frame's own valuation), signed so the loss is positive. -/
def RT {C A : Type} (P : PricedGalois C A) (x : C) : ℤ :=
  (P.val x : ℤ) - (P.val (roundTrip P x) : ℤ)

/-- T2.5 THE ROUND-TRIP-GAP THEOREM (L3-O9, LAYER 2'S ONE REMAINING
THEOREM): R_T >= 0. THE STANDARD ADJUNCTION-UNIT PROOF: the unit
(`roundTrip_lands_below`, derived from the hom-set adjunction, never
asserted) + the valuation's anti-monotonicity. THE VERBATIM SEAT-MAP
CLAUSE CARRIED: "T_A and T_E form a Galois connection, so the gap is
non-negative by construction rather than by hope." -/
theorem rt_nonneg {C A : Type} (P : PricedGalois C A) (x : C) : 0 ≤ RT P x := by
  have hv : P.val (roundTrip P x) ≤ P.val x :=
    P.val_anti x _ (roundTrip_lands_below P x)
  unfold RT
  omega

/-- The STRICT face under the PRICED hypothesis (T2.5's banked pricing,
never asserted bare): if the abstraction collapses two objects
(`down x = down x'`) while the more massive one is strictly more massive,
the round trip at the massive one LOSES - the loss is exactly what the
coarser description cannot hold (Fig 4 :31-32). -/
theorem rt_strict_of_collapse {C A : Type} (P : PricedGalois C A) (x x' : C)
    (hcol : P.down x = P.down x') (hlt : P.val x' < P.val x) : 0 < RT P x := by
  have hv' : P.val (roundTrip P x) ≤ P.val x' := by
    refine P.val_anti x' _ ?_
    show P.cle x' (P.up (P.down x))
    rw [hcol]
    exact (P.adj x' (P.down x')).mpr (P.ale_refl (P.down x'))
  unfold RT
  omega

/-! ## The built instance: the precision-halving round trip (DB-RT1) -/

/-- The built instance's concrete order: the landing is at or below the
start exactly when the landing's mass is at most the start's. -/
def tripCle (x y : ℕ) : Prop := y ≤ x

/-- The built instance's abstract order. -/
def tripAle (a b : ℕ) : Prop := a ≤ b

/-- THE BUILT CONNECTION'S ADJUNCTION FACE: halving is left adjoint to
doubling in exactly the round trip's direction - (2*a ≤ x) ↔ (a ≤ x/2).
GF-F1's face ON THE BUILT INSTANCE: the hom-set adjunction is PROVED, not
declared. -/
theorem half_double_adj (x a : ℕ) : (2 * a ≤ x) ↔ (a ≤ x / 2) := by
  constructor <;> intro h <;> omega

/-- THE BUILT GALOIS INSTANCE (DB-RT1, the corridor's concrete witness):
the concrete side is the precision mass ℕ; T_A halves (Fig 4 :27-29:
"Going up throws away detail; that is what makes the result reapplicable");
T_E doubles (Fig 4 :12: "it makes the next agent's search cheaper"); the
valuation is the identity. -/
def PrecisionTrip : PricedGalois ℕ ℕ where
  down := fun x => x / 2
  up := fun a => 2 * a
  cle := tripCle
  ale := tripAle
  cle_refl := fun x => le_refl x
  ale_refl := fun a => le_refl a
  down_mono := fun x y h => by
    show y / 2 ≤ x / 2
    have h2 : y ≤ x := h
    omega
  up_mono := fun a b h => Nat.mul_le_mul_left 2 h
  adj := half_double_adj
  val := fun x => x
  val_anti := fun x y h => h

/-- The unit face ON THE BUILT INSTANCE: 2 * (x / 2) ≤ x - Fig 4 :27-29's
loss ("the trip is not reversible") as a built point. -/
theorem trip_unit (x : ℕ) : 2 * (x / 2) ≤ x := by
  rw [Nat.mul_comm]
  exact Nat.div_mul_le_self x 2

/-- The gap's exact form on the built instance: start minus doubled half. -/
theorem trip_rt (x : ℕ) :
    RT PrecisionTrip x = ((x : ℤ) - ((2 * (x / 2) : ℕ) : ℤ)) := rfl

/-- THE GAP'S EXACT MEANING ON THE BUILT INSTANCE: the low bit - the
abstraction threw away exactly the low bit, which is "the measurement of
what the coarser description cannot hold" (Fig 4 :31-32, verbatim). -/
theorem trip_rt_low_bit (x : ℕ) : RT PrecisionTrip x = ((x % 2 : ℕ) : ℤ) := by
  have hdm : 2 * (x / 2) + x % 2 = x := Nat.div_add_mod x 2
  rw [trip_rt x]
  omega

/-- THE STRICT FACE, BUILT: at x = 1 the gap is exactly 1 - the odd
objects are what the halving cannot hold. -/
theorem trip_rt_strict_witness : 0 < RT PrecisionTrip 1 := by
  rw [trip_rt_low_bit 1]
  decide

/-! ## The membrane: the crossing's direction, typed (G2; Fig 4 :6-24) -/

/-- THE MEMBRANE'S CARGO (Fig 4 :6-24, the rows verbatim): what may attempt
the crossing between scales. A GENERATOR is "a method that can be
reapplied, verified, and compressed to its essentials" (:8-9); an INSTANCE
is "the recording of a particular success" (:23); a HEAD START is
"something that makes the next search cheaper" (:11); a REPLAY is "a
replay of what worked once" (:24). -/
inductive Cargo
  | generator
  | instance
  | headStart
  | replay
  deriving DecidableEq

/-- THE CROSSING UP (Fig 4 :22, verbatim: "Only methods cross up. Only
head starts come down."). "Not a wall: a filter with a direction" (:21). -/
def crossUp : Cargo → Option Cargo
  | .generator => some .generator
  | _ => none

/-- THE CROSSING DOWN (Fig 4 :22: "Only head starts come down."). -/
def crossDown : Cargo → Option Cargo
  | .headStart => some .headStart
  | _ => none

/-- A generator crosses up (Formula step 6, verbatim: "generators cross
up, playback never does"). -/
theorem generator_crosses_up :
    crossUp Cargo.generator = some Cargo.generator := rfl

/-- A head start descends (Formula step 6, verbatim: "priors descend,
replays never do"). -/
theorem headStart_descends :
    crossDown Cargo.headStart = some Cargo.headStart := rfl

/-- GF-F2'S REFUSAL, BUILT: an INSTANCE DIES at the membrane - in both
directions (Fig 10 :67-69, verbatim: "a generator crosses, an instance
does not, and the level it lands on remakes it"; Fig 4 :23: "Never the
recording of a particular success"). -/
theorem instance_dies_at_membrane :
    crossUp Cargo.instance = none ∧ crossDown Cargo.instance = none :=
  ⟨rfl, rfl⟩

/-- A replay never crosses, in either direction (Fig 4 :24: "Never a
replay of what worked once"). -/
theorem replay_never_crosses :
    crossUp Cargo.replay = none ∧ crossDown Cargo.replay = none :=
  ⟨rfl, rfl⟩

/-- The membrane's direction as an iff: crossing up is EXACTLY being a
generator. -/
theorem crossUp_iff_generator (c : Cargo) :
    crossUp c ≠ none ↔ c = Cargo.generator := by
  cases c <;> simp [crossUp]

/-- The membrane's direction as an iff: descending is EXACTLY being a
head start. -/
theorem crossDown_iff_headStart (c : Cargo) :
    crossDown c ≠ none ↔ c = Cargo.headStart := by
  cases c <;> simp [crossDown]

/-- FIG 4 :22-24 AS ONE TYPED ROW: methods cross up (generators), head
starts come down, and the two recording faces cross NOTHING - the
membrane's filter with a direction, built. -/
theorem membrane_direction_row :
    crossUp Cargo.generator = some Cargo.generator
      ∧ crossDown Cargo.headStart = some Cargo.headStart
      ∧ (crossUp Cargo.instance = none ∧ crossDown Cargo.instance = none)
      ∧ (crossUp Cargo.replay = none ∧ crossDown Cargo.replay = none) :=
  ⟨rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩

/-! ## The import debit field (G3; Fig 6 :24; Fig 10 :80-81) -/

/-- A CROSSING'S ENTRY (L3-O8's debit field, typed): what enters from
outside carries its independence debit. `originCorr` is the origin's
correlation with the receiving frame - the evidence the two SHARE (B2's
law: count evidence pools, not sources). -/
structure CrossingEntry where
  cargo : Cargo
  originCorr : ℕ

/-- THE DEBIT, NAMED NEVER GUESSED (GF-F3): the debit IS the origin's
correlation (Fig 6 :24, verbatim: "Import from a live peer is debited
against that frame's independence"). -/
def debitOf (e : CrossingEntry) : ℕ := e.originCorr

/-- THE CORRELATION IS FIXED AT ORIGIN (Fig 10 :80-81, verbatim: "frames
whose correlation is fixed at origin can only be rotated, because no
amount of use makes them less alike and replacement is the only
refresh"): the debit after use is the debit at origin. -/
def corrAfterUse (e : CrossingEntry) (_n : ℕ) : ℕ := e.originCorr

/-- USE NEVER REFRESHES: no amount of use makes the frames less alike -
the corpus's correlation law as a built point. -/
theorem use_never_refreshes (e : CrossingEntry) (n : ℕ) :
    corrAfterUse e n = debitOf e := rfl

/-- THE DEBIT'S ARITHMETIC: the import debits the receiving frame's
independence by the origin's correlation (clamped at none - independence
is a form of not-knowing, and there is no less than none). -/
def indepAfter (indep : ℕ) (e : CrossingEntry) : ℕ := indep - debitOf e

/-- THE IGNORANCE LAW'S IMPORT FACE (the amended Seat Map, verbatim:
"independence is a form of not-knowing, and it is the one quantity the
arrangement cannot manufacture"): an import NEVER RAISES the receiving
frame's independence. -/
theorem import_never_manufactures (indep : ℕ) (e : CrossingEntry) :
    indepAfter indep e ≤ indep := Nat.sub_le _ _

/-- The debit's LEDGER over repeated imports: each entry debits its own
origin's correlation, in order. -/
def indepLedger (indep : ℕ) (cs : List ℕ) : ℕ :=
  cs.foldl (fun acc c => acc - c) indep

/-- The ledger never manufactures independence either. -/
theorem indep_ledger_never_manufactures (indep : ℕ) (cs : List ℕ) :
    indepLedger indep cs ≤ indep := by
  unfold indepLedger
  induction cs generalizing indep with
  | nil => exact Nat.le_refl _
  | cons c cs ih =>
      simp only [List.foldl_cons]
      exact Nat.le_trans (ih (indep - c)) (Nat.sub_le _ _)

/-- THE ONLY REFRESH IS REPLACEMENT (Fig 10 :80-81): re-importing from an
origin with LOWER correlation leaves the frame strictly more independent -
the debit falls, the independence comes back. -/
theorem replacement_refreshes (indep : ℕ) (corr corr' : ℕ)
    (h : corr' < corr) (hfit : corr ≤ indep) :
    indepAfter indep ⟨Cargo.generator, corr'⟩
      > indepAfter indep ⟨Cargo.generator, corr⟩ := by
  show indep - corr' > indep - corr
  omega

/-- THE NO-SUMMING FACE (Fig 12 :125-130, verbatim: "Summing them into one
figure is the error this names"; Run 1258's mint_bits_only; the
NegActionsFace pattern): the debit lives in the INDEPENDENCE currency -
loading it into the ledger's actions slot cannot move the mint's verdict,
and the debit is never summed into the bits bargain. -/
theorem debit_not_summed (e : CrossingEntry) (M : MintModel) (cur : Currencies)
    (t : TSig) :
    mintOK M cur t ↔ mintOK M { cur with actions := indepAfter cur.actions e } t :=
  mint_bits_only M cur _ rfl t

/-- THE DEBITED CROSSING: the entry attempts the crossing WITH its debit -
the debit rides the entry. -/
def debitedCrossUp (e : CrossingEntry) : Option CrossingEntry :=
  (crossUp e.cargo).map fun c => { e with cargo := c }

/-- A debited generator crosses AND its entry carries the debit: the
surviving entry's debit is the origin's correlation (the field rides the
crossing). -/
theorem debited_generator_carries (cargo : Cargo) (corr : ℕ)
    (hc : cargo = Cargo.generator) :
    debitedCrossUp ⟨cargo, corr⟩ = some ⟨cargo, corr⟩ := by
  unfold debitedCrossUp
  rw [hc]
  simp [crossUp]

/-- THE DEBIT BUYS NO PASSAGE (GF-F2 composed with G3): whatever the
debit, an instance still dies at the membrane - the filter is the
DIRECTION, never the price. -/
theorem debit_buys_no_passage (corr : ℕ) :
    debitedCrossUp ⟨Cargo.instance, corr⟩ = none := by
  unfold debitedCrossUp crossUp
  rfl

/-- THE DEBIT IS NOT THE SOURCE GATE (the honest scope row): the banked
import face (`import_reaches_new`, TetherCore) is unchanged by the debit -
the reach is a function of the library, the debit rides the crossing's
ledger. The source gate and the shadow test stay L3-O8's open sub-faces,
named not built here. -/
theorem debit_does_not_block_reach (G : Library) (a : Atom6) (ha : a ∉ G)
    (corr : ℕ) :
    (∀ b ∈ atomsOf (atomTerm a).2, b ∈ insertAtom G a)
      ∧ ¬(∀ b ∈ atomsOf (atomTerm a).2, b ∈ G) :=
  import_reaches_new G a ha

/-! ## The SETTLE tie-in: the gap enters the record and is never deleted -/

/-- THE SETTLE TIE-IN (the seat's office at the record grade,
AnchorGround's groundStep reused): whatever the ground answers, an entry
already in the record survives the routing - the round trip's gap is
RECORDED, never deleted (Fig 4 :31-32: "the only honest report of how much
was given up"). -/
theorem rt_entry_persists (r : Record) (e e' : Entry) {Sigma : Type}
    (O : Anchor Sigma) (w : List Sigma) (h : e' ∈ r) :
    e' ∈ groundStep r e O w := groundStep_preserves r e e' O w h

/-! ## The non-vacuity capstone (G4) -/

/-- THE NON-VACUITY CAPSTONE (G4), all inhabited SIMULTANEOUSLY on the
built data: the gap strictly positive on an instance (x = 1 loses its low
bit), a generator crossing up, and an instance refused at the membrane. -/
theorem nonvacuity_capstone_row :
    0 < RT PrecisionTrip 1
      ∧ crossUp Cargo.generator = some Cargo.generator
      ∧ crossUp Cargo.instance = none :=
  ⟨trip_rt_strict_witness, rfl, rfl⟩

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms galois_unit
#print axioms galois_counit
#print axioms roundTrip_lands_below
#print axioms rt_nonneg
#print axioms rt_strict_of_collapse
#print axioms half_double_adj
#print axioms trip_unit
#print axioms trip_rt
#print axioms trip_rt_low_bit
#print axioms trip_rt_strict_witness
#print axioms generator_crosses_up
#print axioms headStart_descends
#print axioms instance_dies_at_membrane
#print axioms replay_never_crosses
#print axioms crossUp_iff_generator
#print axioms crossDown_iff_headStart
#print axioms membrane_direction_row
#print axioms use_never_refreshes
#print axioms import_never_manufactures
#print axioms indep_ledger_never_manufactures
#print axioms replacement_refreshes
#print axioms debit_not_summed
#print axioms debited_generator_carries
#print axioms debit_buys_no_passage
#print axioms debit_does_not_block_reach
#print axioms rt_entry_persists
#print axioms nonvacuity_capstone_row

end Tether
