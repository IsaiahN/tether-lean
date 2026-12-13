import LeanReceipts.TetherCore
import LeanReceipts.RoleSeparation
import LeanReceipts.DB2Remainders
import LeanReceipts.RoundTrip
import LeanReceipts.Seats

/-!
# FoldIns - THE LOW FOLD-IN PASS [F1+F2+F3]: L3-O3 + L3-O5 + L3-O8'S LOW
FACES (the re-grounded build order's final repriced obligations, Runs
1315-1329's sequence; the MAIN BUILD ORDER IS COMPLETE - this pass banks
the three LOW faces that fold in beside their pairs; this module is NEW,
built beside the banked landings - nothing outside it and the new probe
file is edited)

THE ONE QUESTION (the orchestrator's order, carried verbatim): CAN THE
THREE LOW FACES BUILD AT THE CORRIDOR'S STANDARD - [F1] THE CHANNEL-DECAY
PARAMETER [L3-O3]: the decay parameter's TYPE built [the channel's rho: a
parameter of the seat model, TYPED as a parameter, NEVER A THEOREM - the
shelf life's law as the parameter's docstring; the n_eff arithmetic typed:
n_eff = k/(1+(k-1)rho) as a DEFINITIONAL function over the parameter + the
monotonicity faces [n_eff strictly decreasing in rho; n_eff = k iff
rho = 0]; the built debit faces COMPOSED [use_never_refreshes +
replacement_refreshes from RoundTrip.lean - the parameter's two regimes:
maintained [rotation] vs fixed-at-origin [replacement]]; [F2] THE
PER-VERIFIER THEOREMS [L3-O5]: for each CONSTRUCTED verifier type beyond
the banked Kernel: prove the cannot-distinguish face [the per-model
instances: a verifier whose type exposes a reconstruction of the claim -
construct at least TWO such types and prove each cannot distinguish
rightness from reconstruction-match; the vacuous-check face typed [a
verifier that checks nothing passes everything - the VACUOUS state's
formal face]]; [F3] THE SOURCE GATE + THE SHADOW TEST [L3-O8's LOW faces]:
the SOURCE GATE as a typed record-side check [did anything enter off the
books - a decidable walk-the-trail face over the Record: every entry's
origin != none; composes the banked provB]; the SHADOW TEST as a typed
record-side check [the coupon's shadow face: does the entry answer an
EXISTING gap or re-buy the corpus's own periphery - typed as a decidable
check over the record's residual-ledger: the entry's answered-residual
must MATCH a live residual, not a closed one; the re-buying face: an entry
answering an already-closed residual flags]; the non-vacuity capstone
[the source-gate catch + the shadow-test catch + the decay parameter's two
regimes + the two verifier types, simultaneously inhabited].

RUN 1326'S SHARPENING, CARRIED (the collapse face): the value's home = THE
CORRELATION CURRENCY - the rho/n_eff arithmetic typed beside the shelf
life; "a refusal bought by negotiation costs no bits and no actions; it
costs THE ROOM'S INDEPENDENCE [rho rises, n_eff falls, agency
dissipates], CARRIED BY THE ROOM NOT THE TERM"; the correlation currency
is its own ledger, never summed with the bits/actions/atom-slot faces.

MODE: grounded (the kernel settles every named theorem below; the module
is a PROTOCOL object, never a complexity claim). NO P=NP OR P!=NP CLAIM
ANYWHERE; P VS NP: OPEN.

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build -
no lean/lake worker running (0 of the 4-lean cap, tasklist swept); ONE
Lean build at a time. The fifteen banked .lean files SHA256-recorded
BEFORE the build (foldins_hashes_before.txt) and re-checked AFTER. The
banked modules' reusable faces REUSED verbatim, never restated:
TetherCore's `Residual`/`supportB`/`Support`/`support_iff` (the live-gap
mass, Fig 5 :29's "is there anything to explain? the gap has real mass
somewhere") and `Origin`/`Entry`/`Record`; RoleSeparation's `provB`/
`Provenance`/`provenance_iff_provB` (the banked receipt-chain checker,
the walk-the-trail face) and `Kernel`/`RightFace` (the banked verifier
shape, the ONE banked cannot-distinguish-adjacent shape,
verdict_record_blind); DB2Remainders' `admittedB`/`Admitted`/`admittedB_iff`
(the banked admission checker, the coupon-redeemed face); RoundTrip's
`CrossingEntry`/`debitOf`/`corrAfterUse`/`use_never_refreshes`/
`replacement_refreshes`/`indepAfter` (the built debit faces - the
parameter's two regimes compose over them); Seats' `Shape`/`shapeOf`/
`shape_hides_referent` (the banked shape face the second verifier type
composes over) and `CheckCriterion`. The figures read at the fold-ins'
sites: the SHELF LIFE section IN FULL (Seat Map :231-239, the n_eff
arithmetic :119 verbatim "n_eff = k/(1+(k-1)rho)", :237 verbatim "frames
whose correlation is fixed at origin can only be rotated, no amount of use
makes them less alike, so replacement is the only refresh"); the
SOURCE-GATE faces verbatim (Seat Map :154: "Provenance, did anything enter
off the books? Retrospective, about the record, audited by walking the
trail"; Fig 6 :12: "source gate: provenance"); the SHADOW-TEST faces
verbatim (Fig 6 :13: "shadow test: explains a gap"; the coupon-validity
test's shadow face: "explain an existing gap; re-buying your own periphery
fails"; Seat Map :157: "Perfect provenance with an unfalsifiable claim is
an unimpeachable record of nothing"); Fig 10 :42-43 verbatim ("A verifier
that can reconstruct the claim cannot verify it. Soundness requires the
checker to be unable to produce what it is checking"); Fig 10 :43-44
verbatim ("Never a player, never a proxy, never the author of a verdict or
an atom"). L3-O3's anchor, verbatim (watson_layer3reground.md): "the drift
(B1's mutual update) prices as a channel-decay parameter of the seat model
(the shelf life), a measured quantity, never a theorem". L3-O5's anchor,
verbatim: "for each constructed verifier type, prove that a checker whose
type exposes a reconstruction of the claim cannot distinguish (or that the
check is vacuous). Each instance is provable; the universal is not".
L3-O8's open sub-faces, verbatim (Run 1323): "the source gate and shadow
test remain open sub-faces (named, not built)".

THE PRE-REGISTRATION (C2, frozen before the build; each obligation with
its planned theorem name):
- [F1] planned definitions: `Rho` (the channel's correlation rho, the
  decay parameter TYPED as a parameter - a structure supplied per
  instance, the MintModel/Adequate precedent), `nEffNum`/`nEffDen`/`nEff`
  (the n_eff arithmetic DEFINITIONAL over the parameter: the exact natural
  ratio k*den/(den+(k-1)*num), the cross-multiplied comparison the
  choice-free ordering), `Regime`/`SeatModel`/`rhoAfter` (the seat model
  carrying the parameter and its two regimes). Planned theorems:
  `nEff_eq_k_iff` (n_eff = k iff rho = 0), `nEff_lt_k_of_pos` (the
  complement face), `nEff_strict_decreasing` (n_eff strictly decreasing in
  rho, UNDER THE PRICED HYPOTHESIS 1 < k - the same priced-hypothesis
  discipline as rt_strict_of_collapse), `drift_falls_nEff` (the collapse
  face: rho rises, n_eff falls), `nEff_max_at_zero`, `rho_use_never_refreshes`,
  `regime_fixed_use_never_refreshes` + `regime_fixed_replacement_refreshes`
  (the two regimes COMPOSED from RoundTrip's banked debit faces, verbatim
  reuse), `replacement_raises_nEff` (replacement is the only refresh, at
  the n_eff grade).
- [F2] planned definitions: `ReconVerifier` (verifier type 1, the
  PICTURE-HOLDER: the type exposes a rebuilt copy of the claim),
  `vcheckRecon`; `ShapeVerifier` (verifier type 2, the SHAPE-RECONSTRUCTOR:
  the type exposes the reconstruction route from the shape -
  fill : Shape -> TSig - and its check consumes the shape only),
  `vcheckMirror`; `VacuousVerifier` (the type exposes nothing) +
  `vcheckVacuous`. Planned theorems: `vcheckRecon_term_blind`,
  `recon_cannot_distinguish` (per-model instance 1),
  `vcheckMirror_shape_blind`, `mirror_cannot_distinguish` (per-model
  instance 2, composing the BANKED shape_hides_referent),
  `vacuous_passes_everything`, `vacuous_never_refuses`, `vacuous_state`
  (the VACUOUS state's formal face: the check passes, the ground refuses).
- [F3] planned definitions: `GateClaim`/`stampedEntry`/`onTheBooks`/
  `OnTheBooks`/`sourceGateB`/`SourceGate`/`trailOf` (the walk-the-trail
  face), `LedgerRow`/`rowClosed`/`rowLive`/`shadowTestB`/`ShadowTest` (the
  residual-ledger check). Planned theorems: `trailOf_claim_onTheBooks`,
  `onTheBooks_iff`, `sourceGateB_all_iff`, `sourceGate_iff`,
  `sourceGate_passes`, `sourceGate_catches` (the source-gate catch),
  `sourceGate_catches_unstamped`, `sourceGate_catches_off_books`,
  `sourceGate_passes_clean`, `shadowTestB_spec`, `shadow_pass_witness`,
  `shadow_rebuy_flags` (the re-buying face), `shadow_no_gap_flags`,
  `guards_do_not_substitute` (the gate passes where the shadow flags -
  the two guards are not one check). Capstone: `foldins_row` (the
  source-gate catch + the shadow-test catch + the decay parameter's two
  regimes + the two verifier types, SIMULTANEOUSLY inhabited).

THE FALSIFIERS, ARMED:
- LF-F1: the decay parameter made a theorem - REFUSED: `Rho` and
  `SeatModel` are PARAMETERS (typed structures supplied per instance,
  never asserted universal by any theorem here); the monotonicity faces
  are theorems OVER the parameter (definitional functions of it), the
  strict face UNDER THE PRICED HYPOTHESIS 1 < k, never asserted bare; no
  theorem claims any particular channel's rho value.
- LF-F2: a universal cannot-distinguish claim - REFUSED: per-model
  instances only, at least TWO constructed types (the picture-holder and
  the shape-reconstructor), each with its OWN cannot-distinguish theorem;
  the rightness stays EXTERNALLY SUPPLIED (the banked Kernel/RightFace
  scope line carried verbatim); the universal stays a discipline, exactly
  as the bank prices it.
- LF-F3: the source gate or the shadow test asserted without the
  decidable walk - REFUSED: both are typed RECORD-SIDE DECIDABLE checks
  with their exact spec iffs; the source gate composes the banked provB
  (the receipt chain) verbatim; the shadow test composes the banked
  Support (the live mass) and admittedB (the coupon redeemed) verbatim;
  the catches are WITNESSED (the gate catches an off-the-books entry, the
  shadow flags a re-buying entry, both non-vacuous both sides).

THE BRANCH TABLE (frozen):
(a) all three build clean at the audit's face -> THE RE-PRICED LEDGER
    COMPLETE [Run 1315's ten obligations ALL CLOSED];
(b) a face blocks -> named, priced;
(c) the shelf life's wording underdetermines a type -> the honest face
    named. The branch-(c) faces PRE-NAMED so they cannot arrive silently:
- FC-1: the maintained regime's renewal operation is NOT built - the
  corridor cannot manufacture independence (the corpus's own law, Seat
  Map :39); the regime is TYPED (two constructors, distinct), and the
  FIXED regime's faces are theorems composed from the banked debit faces;
  the maintained face is documentation only.
- FC-2: the residual ledger's rows are CARRIED DATA at Ruling.answered's
  grade (Seats.lean's ruling type); the assembly ledger-from-rulings is
  not built - the check is typed over the ledger as supplied.
- FC-3: the walk's stamp-mismatch face (an observed stamp differing from
  the claimed entry's own origin) is not separately caught - the check
  audits the STAMPED entry the trail observes; a mismatched stamp is
  caught only insofar as the stamped entry misses the books.
- FC-4: the shape-reconstructor's `fill` is carried data (the exposed
  reconstruction route); no theorem ties fill to the check - the proved
  face is the verdict's shape-blindness and its cannot-distinguish
  instance.

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the kernel's rightness is NOT certified for ANY kernel
model - the rightness faces stay EXTERNALLY SUPPLIED (RoleSeparation's
scope line, carried); the decay parameter's rho VALUES are per-instance
measurements (the parameter is typed, the values are the corridor's to
measure - the one quantity the arrangement cannot manufacture); the
source gate audits a record against the BOOKS as supplied - the gate is a
record-side check, never a verdict about the world (a gate is not the
ground); the shadow test's ledger is supplied data (FC-2); the module
composes the banked faces and adds the three LOW faces - it does not
restate, weaken or re-derive any banked theorem.
-/

namespace Tether

/-! ## [F1] L3-O3: the channel-decay parameter - the correlation currency -/

/-- THE CHANNEL-DECAY PARAMETER (L3-O3, Run 1326's sharpening: the value's
home = THE CORRELATION CURRENCY). `Rho` is the channel's correlation rho,
carried as an exact natural ratio num/den with a positive denominator -
A PARAMETER OF THE SEAT MODEL, TYPED, NEVER A THEOREM (LF-F1): the values
are per-instance measurements, and no theorem here asserts any universal
channel. THE SHELF LIFE'S LAW IS THE PARAMETER'S DOCSTRING, verbatim (Seat
Map :233): "Every correction raises correlation between the corrector and
the corrected. The channel that catches failures becomes less able to
catch the next one through the use that proved its value. This is the
arrangement's physics, not anyone's error, standing is the mechanism of
decay." num = 0 reads: the frames draw on no shared evidence
(independent); num = den reads: one evidence pool (B2's law). -/
structure Rho where
  num : ℕ     -- the shared-evidence mass
  den : ℕ     -- the normalization mass
  den_pos : 0 < den

/-- THE EFFECTIVE SAMPLE SIZE (Seat Map :119, verbatim in the docstring:
"n_eff = k/(1+(k−1)ρ)"). THE ARITHMETIC TYPED, DEFINITIONAL over the
parameter and the room's size k: the numerator of the exact natural ratio
k·den / (den + (k−1)·num) - no division in the kernel path; the ordering
below routes through the exact cross-multiplied comparison. -/
def nEffNum (k : ℕ) (ρ : Rho) : ℕ := k * ρ.den

/-- The denominator of the exact natural ratio. -/
def nEffDen (k : ℕ) (ρ : Rho) : ℕ := ρ.den + (k - 1) * ρ.num

/-- n_eff as its exact pair. -/
def nEff (k : ℕ) (ρ : Rho) : ℕ × ℕ := ⟨nEffNum k ρ, nEffDen k ρ⟩

theorem nEff_spec (k : ℕ) (ρ : Rho) :
    nEff k ρ = ⟨nEffNum k ρ, nEffDen k ρ⟩ := rfl

theorem nEff_den_pos (k : ℕ) (ρ : Rho) : 0 < nEffDen k ρ := by
  simp only [nEffDen]
  have hd := ρ.den_pos
  omega

/-- THE EQUALITY FACE (the n_eff arithmetic's anchor): n_eff = k EXACTLY
WHEN rho = 0 - the room of k independent frames carries k effective
samples; any shared evidence shrinks it. -/
theorem nEff_eq_k_iff (k : ℕ) (hk : 1 < k) (ρ : Rho) :
    nEffNum k ρ = k * nEffDen k ρ ↔ ρ.num = 0 := by
  simp only [nEffNum, nEffDen]
  constructor
  · intro h
    rw [Nat.mul_add] at h
    have hzero : k * ((k - 1) * ρ.num) = 0 := by omega
    rcases Nat.mul_eq_zero.mp hzero with hk0 | hrest
    · exact absurd hk0 (by omega)
    · rcases Nat.mul_eq_zero.mp hrest with hk1 | hnum
      · exact absurd hk1 (by omega)
      · exact hnum
  · intro h
    rw [h, Nat.mul_zero, Nat.add_zero]

/-- THE COMPLEMENT FACE: with any shared evidence at all (rho > 0) and
more than one frame, the effective sample size is STRICTLY BELOW k. -/
theorem nEff_lt_k_of_pos (k : ℕ) (hk : 1 < k) (ρ : Rho) (hρ : 0 < ρ.num) :
    nEffNum k ρ < k * nEffDen k ρ := by
  simp only [nEffNum, nEffDen]
  rw [Nat.mul_add]
  have hpos : 0 < k * ((k - 1) * ρ.num) := by
    refine Nat.mul_pos (by omega) ?_
    exact Nat.mul_pos (by omega) hρ
  omega

/-- THE CROSS-MULTIPLIED COMPARISON (the exact ordering of the ratio, the
choice-free route): `nEffGt k ρ ρ'` reads n_eff(ρ) > n_eff(ρ') - both
denominators are positive (`nEff_den_pos`), so the comparison is exact. -/
def nEffGt (k : ℕ) (ρ ρ' : Rho) : Prop :=
  nEffNum k ρ' * nEffDen k ρ < nEffNum k ρ * nEffDen k ρ'

/-- THE MONOTONICITY FACE, STRICT (the priced-hypothesis form, the same
discipline as rt_strict_of_collapse: strictness needs the room to carry
more than one sample - `1 < k` - priced as a hypothesis, never asserted
bare): n_eff is STRICTLY DECREASING in rho. RUN 1326'S COLLAPSE FACE AS A
BUILT POINT: the correlation RISES, the effective sample size FALLS - "a
refusal bought by negotiation ... costs THE ROOM'S INDEPENDENCE [rho
rises, n_eff falls, agency dissipates], CARRIED BY THE ROOM NOT THE
TERM". -/
theorem nEff_strict_decreasing (k : ℕ) (hk : 1 < k) (ρ ρ' : Rho)
    (hlt : ρ.num * ρ'.den < ρ'.num * ρ.den) :
    nEffGt k ρ ρ' := by
  unfold nEffGt
  have e1 : nEffNum k ρ * nEffDen k ρ'
      = k * (ρ.den * ρ'.den) + k * (k - 1) * (ρ.den * ρ'.num) := by
    simp only [nEffNum, nEffDen]; ring
  have e2 : nEffNum k ρ' * nEffDen k ρ
      = k * (ρ.den * ρ'.den) + k * (k - 1) * (ρ'.den * ρ.num) := by
    simp only [nEffNum, nEffDen]; ring
  rw [e2, e1]
  have hswap : ρ'.den * ρ.num < ρ.den * ρ'.num := by
    rw [Nat.mul_comm ρ'.den ρ.num, Nat.mul_comm ρ.den ρ'.num]
    exact hlt
  have hkpos : 0 < k * (k - 1) := Nat.mul_pos (by omega) (by omega)
  have hmul : k * (k - 1) * (ρ'.den * ρ.num) < k * (k - 1) * (ρ.den * ρ'.num) :=
    Nat.mul_lt_mul_of_pos_left hswap hkpos
  exact Nat.add_lt_add_left hmul (k * (ρ.den * ρ'.den))

/-- THE DRIFT FACE (D3-F's anchor as a built point: "the drift (B1's
mutual update) prices as a channel-decay parameter of the seat model (the
shelf life), a measured quantity, never a theorem"): when the room's
frames drift together - B1's coherent drift raising the shared evidence
from rho to rho' - the effective sample size STRICTLY FALLS. -/
theorem drift_falls_nEff (k : ℕ) (hk : 1 < k) (ρ ρ' : Rho)
    (hup : ρ.num * ρ'.den < ρ'.num * ρ.den) :
    nEffGt k ρ ρ' := nEff_strict_decreasing k hk ρ ρ' hup

/-- THE MAXIMUM FACE: the effective sample size is maximized exactly at
rho = 0 - full independence is the ceiling, `nEff_eq_k_iff`'s equality
face composed with the strict monotonicity. -/
theorem nEff_max_at_zero (k : ℕ) (hk : 1 < k) (ρ : Rho) (hρ : 0 < ρ.num) :
    nEffGt k ⟨0, ρ.den, ρ.den_pos⟩ ρ := by
  refine nEff_strict_decreasing k hk ⟨0, ρ.den, ρ.den_pos⟩ ρ ?_
  show (0:ℕ) * ρ.den < ρ.num * ρ.den
  have h : (0:ℕ) < ρ.num * ρ.den := Nat.mul_pos hρ ρ.den_pos
  omega

/-- THE SEAT MODEL with the decay parameter TYPED AS A PARAMETER (LF-F1):
the room's size k (the n_eff arithmetic's k), the channel's correlation
rho (the decay parameter, the correlation currency), and the channel's
REGIME - the two the Seat Map names verbatim (:237): "Frames whose
independence is renewed by separate experience can be maintained. Frames
whose correlation is fixed at origin can only be rotated, no amount of use
makes them less alike, so replacement is the only refresh." -/
inductive Regime
  | maintained     -- independence renewed by separate experience
  | fixedAtOrigin  -- correlation fixed at origin: replacement the only refresh
  deriving DecidableEq

theorem Regime.two_distinct :
    Regime.maintained ≠ Regime.fixedAtOrigin := by decide

structure SeatModel where
  k : ℕ        -- the room's size
  rho : Rho    -- THE CHANNEL-DECAY PARAMETER (the correlation currency)
  regime : Regime

/-- The room's effective sample size, from the model. -/
def roomNEff (S : SeatModel) : ℕ × ℕ := nEff S.k S.rho

/-- The channel's correlation after use: a FUNCTION of the parameter
alone - use moves it not at all (the fixed-at-origin regime's law, typed
at the parameter grade; the shelf life's decay is priced in the
standings and the debits, never by re-writing the parameter). -/
def rhoAfter (S : SeatModel) (_n : ℕ) : Rho := S.rho

/-- USE NEVER REFRESHES THE PARAMETER (Fig 10 :80-81's law at the
parameter grade): no amount of use moves the channel's rho. -/
theorem rho_use_never_refreshes (S : SeatModel) (n : ℕ) :
    rhoAfter S n = S.rho := rfl

/-- THE FIXED-AT-ORIGIN REGIME'S LAW, COMPOSED FROM THE BANKED DEBIT FACE
(RoundTrip's `use_never_refreshes`, verbatim reuse - never restated): no
amount of use makes the frames less alike - the debit after use is the
debit at origin. -/
theorem regime_fixed_use_never_refreshes (e : CrossingEntry) (n : ℕ) :
    corrAfterUse e n = debitOf e := use_never_refreshes e n

/-- THE ONLY REFRESH IS REPLACEMENT, COMPOSED FROM THE BANKED DEBIT FACE
(RoundTrip's `replacement_refreshes`, verbatim reuse): re-importing from
an origin with LOWER correlation leaves the frame strictly more
independent - the debit falls, the independence comes back. -/
theorem regime_fixed_replacement_refreshes (indep corr corr' : ℕ)
    (h : corr' < corr) (hfit : corr ≤ indep) :
    indepAfter indep ⟨Cargo.generator, corr'⟩ > indepAfter indep ⟨Cargo.generator, corr⟩ :=
  replacement_refreshes indep corr corr' h hfit

/-- REPLACEMENT IS THE ONLY REFRESH, AT THE n_eff GRADE: a replacement
channel at strictly LOWER correlation strictly RAISES the room's
effective sample size - the monotonicity face read in the refresh
direction (Run 1326's ledger law: the correlation currency is its own
ledger, never summed with the bits/actions faces). -/
theorem replacement_raises_nEff (k : ℕ) (hk : 1 < k) (ρ ρ' : Rho)
    (hlt : ρ'.num * ρ.den < ρ.num * ρ'.den) :
    nEffGt k ρ' ρ := nEff_strict_decreasing k hk ρ' ρ hlt

/-! ## [F2] L3-O5: the per-verifier cannot-distinguish theorems -/

/-- VERIFIER TYPE 1 - THE PICTURE-HOLDER (the reconstruction-carrying
verifier, per-model instance 1 beyond the banked Kernel): the type EXPOSES
A RECONSTRUCTION OF THE CLAIM - a rebuilt copy the checker carries. The
banked `Kernel` (RoleSeparation) carries no reconstruction: its verdict is
external. Fig 10 :42 verbatim in the docstring: "A verifier that can
reconstruct the claim cannot verify it." -/
structure ReconVerifier where
  recon : TSig    -- the rebuilt copy: the type exposes the reconstruction

/-- THE CHECK THE TYPE AFFORDS: with the reconstruction exposed and no
ground access in the type, the check the verifier can run is the match
against its own picture. (The per-model discipline: the instance is the
CONSTRUCTED checker; each instance is provable, the universal is not -
Run 1315's bank line, verbatim in this file's header.) -/
def vcheckRecon (V : ReconVerifier) (e : Entry) : Bool :=
  decide (e.term = V.recon)

/-- THE MATCH-ONLY FACE: the verdict is a function of the match face
alone - two entries with the same term get the same verdict, whatever
else differs (the seq stamp, the origin, the record they sit in). The
reconstruction-match is all the verdict can see. -/
theorem vcheckRecon_term_blind (V : ReconVerifier) (e e' : Entry)
    (h : e.term = e'.term) : vcheckRecon V e = vcheckRecon V e' := by
  unfold vcheckRecon
  rw [h]

/-- THE CANNOT-DISTINGUISH THEOREM, PER-MODEL INSTANCE 1: the
picture-holder's check cannot distinguish RIGHTNESS from
RECONSTRUCTION-MATCH - the SAME verdict is returned on two DIFFERENT
entries, one of which the accepting kernel calls right and the other the
refusing kernel calls wrong, because both match the picture. The banked
separation's shape (RoleSeparation.separation) at the constructed
verifier; the rightness stays EXTERNALLY SUPPLIED (the banked scope line
carried; RS-F1: never a general unprovability claim). -/
theorem recon_cannot_distinguish (V : ReconVerifier) (r : Record) :
    ∃ (e1 e2 : Entry) (K1 K2 : Kernel), e1 ≠ e2 ∧
      vcheckRecon V e1 = vcheckRecon V e2 ∧
      RightFace K1 r e1 ∧ ¬ RightFace K2 r e2 := by
  refine ⟨⟨V.recon, .minted, 0⟩, ⟨V.recon, .minted, 1⟩,
    ⟨fun _ => true⟩, ⟨fun _ => false⟩, ?_, rfl, rfl, ?_⟩
  · intro h
    have hseq := congrArg Entry.seq h
    simp at hseq
  · intro h
    simp only [RightFace] at h
    simp at h

/-- VERIFIER TYPE 2 - THE SHAPE-RECONSTRUCTOR (per-model instance 2): the
type exposes the RECONSTRUCTION ROUTE from the shape - `fill` rebuilds a
claim from a shape - and the verifier's access to the claim is the shape
alone (the shape projection, Seats.lean's banked vocabulary). THE BANKED
FACE IT COMPOSES OVER: `shape_hides_referent` (two DISTINCT terms share
one shape - "could this have been anything else?" answered
constructively), which is exactly why a shape-side reconstruction cannot
tell them apart. -/
structure ShapeVerifier where
  fill : Shape → TSig   -- the exposed reconstruction route
  check : Shape → Bool  -- the check the shape-side access affords

/-- The shape-side verifier's verdict: a function of the presented
claim's SHAPE alone. -/
def vcheckMirror (V : ShapeVerifier) (e : Entry) : Bool :=
  V.check (shapeOf e.term.2)

/-- THE SHAPE-ONLY FACE: the verdict is a function of the shape alone -
two entries whose terms share a shape get the same verdict. -/
theorem vcheckMirror_shape_blind (V : ShapeVerifier) (e e' : Entry)
    (h : shapeOf e.term.2 = shapeOf e'.term.2) :
    vcheckMirror V e = vcheckMirror V e' := by
  unfold vcheckMirror
  rw [h]

/-- THE CANNOT-DISTINGUISH THEOREM, PER-MODEL INSTANCE 2: the
shape-reconstructor's check cannot distinguish RIGHTNESS from
RECONSTRUCTION-MATCH - two DIFFERENT entries (the banked witness pair:
space and time share one shape), one right under the accepting kernel and
one wrong under the refusing kernel, get the SAME verdict, because the
shape hides the referent. COMPOSES THE BANKED `shape_hides_referent`
VERBATIM (Seats.lean) - never restated. -/
theorem mirror_cannot_distinguish (V : ShapeVerifier) (r : Record) :
    ∃ (e1 e2 : Entry) (K1 K2 : Kernel), e1 ≠ e2 ∧
      vcheckMirror V e1 = vcheckMirror V e2 ∧
      RightFace K1 r e1 ∧ ¬ RightFace K2 r e2 := by
  obtain ⟨t1, t2, hne, hshape⟩ := shape_hides_referent
  refine ⟨⟨⟨.st, t1⟩, .minted, 0⟩, ⟨⟨.st, t2⟩, .minted, 0⟩,
    ⟨fun _ => true⟩, ⟨fun _ => false⟩, ?_, ?_, rfl, ?_⟩
  · intro h
    exact absurd (by
        have h2 : t1 = t2 := by
          simpa using congrArg (fun (e : Entry) => e.term) h
        exact h2) hne
  · exact vcheckMirror_shape_blind V _ _ hshape
  · intro h
    simp only [RightFace] at h
    simp at h

/-- THE VACUOUS VERIFIER (the VACUOUS state's formal face): a verifier
that checks nothing - its type exposes NOTHING, and its check is the
constant pass. THE VACUOUS STATE (the five-state report's face, Run 1328:
PASS reported where nothing was checked): the check passes everything,
and it passes a claim the ground refuses. -/
structure VacuousVerifier

/-- The vacuous check: the constant pass. -/
def vcheckVacuous (_ : VacuousVerifier) (_ : Entry) : Bool := true

/-- A verifier that checks nothing passes everything. -/
theorem vacuous_passes_everything (V : VacuousVerifier) (e : Entry) :
    vcheckVacuous V e = true := rfl

/-- The vacuous verifier refuses nothing - there is no entry its check
rejects. -/
theorem vacuous_never_refuses (V : VacuousVerifier) (e : Entry)
    (h : vcheckVacuous V e = false) : False := by
  simp [vcheckVacuous] at h

/-- THE VACUOUS STATE, FORMAL: the vacuous verifier's PASS and the
externally supplied refusing kernel's refusal COINCIDE at a built point -
a check that reports PASS while the ground refuses. The check's output
carries no information: it is the same for every entry. -/
theorem vacuous_state (r : Record) (V : VacuousVerifier) :
    ∃ (e : Entry) (K : Kernel),
      vcheckVacuous V e = true ∧ ¬ RightFace K r e := by
  refine ⟨⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩,
    ⟨fun _ => false⟩, rfl, ?_⟩
  intro h
  simp only [RightFace] at h
  simp at h

/-! ## [F3] L3-O8's LOW faces: the source gate and the shadow test -/

/-- THE SOURCE GATE (L3-O8's open sub-face, now built; Fig 6 :12 verbatim
in the docstring: "source gate: provenance"; Seat Map :154 verbatim:
"Provenance, did anything enter off the books? Retrospective, about the
record, audited by walking the trail"): a typed RECORD-SIDE check. A gate
claim is what the walk observes arriving: the entry, and the stamp the
walk finds on it - `none` reads: arrived UNSTAMPED (off the books). -/
structure GateClaim where
  claimed : Entry            -- what the walk observes arriving
  stamp : Option Origin      -- the stamp the walk finds on it

/-- The stamped entry the walk audits: the claim's entry AS STAMPED -
defined only under a stamp (an unstamped arrival has no entry to audit:
it entered off the books). -/
def stampedEntry (c : GateClaim) : Option Entry :=
  c.stamp.map (fun o => { c.claimed with origin := o })

/-- THE WALK (Seat Map :154, verbatim: "Retrospective, about the record,
audited by walking the trail"): a claim is ON THE BOOKS exactly when it
carries a stamp AND the stamped entry is provenanced on the audited books
by the BANKED `provB` (the receipt-chain checker, verbatim reuse - the
gate composes the banked lineage face, never restated). -/
def onTheBooks (books : Record) (c : GateClaim) : Bool :=
  match stampedEntry c with
  | none => false
  | some e => provB books e

/-- The walk's Prop form. -/
def OnTheBooks (books : Record) (c : GateClaim) : Prop :=
  ∃ o : Origin, c.stamp = some o ∧ provB books { c.claimed with origin := o }

/-- THE WALK'S SPEC (the decidable face, stated so it cannot be silent):
the Bool check is EXACTLY the Prop - stamped, and the stamped entry on
the books by the banked provB. -/
theorem onTheBooks_iff (books : Record) (c : GateClaim) :
    OnTheBooks books c ↔ onTheBooks books c = true := by
  unfold OnTheBooks onTheBooks stampedEntry
  cases hc : c.stamp with
  | none =>
      constructor
      · rintro ⟨o, ho, _⟩
        simp at ho
      · intro h
        simp at h
  | some o =>
      constructor
      · rintro ⟨o', ho', hp⟩
        simp only [Option.some.injEq] at ho'
        rw [ho']
        exact hp
      · intro h
        exact ⟨o, rfl, h⟩

/-- THE SOURCE GATE: the walk over the trail, conjunct by conjunct - the
check is DECIDABLE end to end (the banked provB's decidability face). -/
def sourceGateB (books : Record) (trail : List GateClaim) : Bool :=
  trail.all (onTheBooks books)

/-- The gate's Prop form. -/
def SourceGate (books : Record) (trail : List GateClaim) : Prop :=
  sourceGateB books trail = true

theorem sourceGateB_all_iff (books : Record) (trail : List GateClaim) :
    sourceGateB books trail = true ↔ ∀ c ∈ trail, onTheBooks books c = true := by
  unfold sourceGateB
  exact List.all_eq_true

/-- THE GATE'S SPEC: the gate passes exactly when EVERY claim on the
trail is on the books - nothing entered off the books. -/
theorem sourceGate_iff (books : Record) (trail : List GateClaim) :
    SourceGate books trail ↔ ∀ c ∈ trail, OnTheBooks books c := by
  rw [SourceGate, sourceGateB_all_iff]
  constructor
  · intro H
    intro c hc
    exact (onTheBooks_iff books c).mpr (H c hc)
  · intro H c hc
    exact (onTheBooks_iff books c).mp (H c hc)

/-- THE RECORD'S WALK: the trail a record's own arrivals claim - each
entry arriving with its stamp. The source gate audits a record's arrivals
against the BOOKS (the audited trail). -/
def trailOf (r : Record) : List GateClaim :=
  r.map (fun e => { claimed := e, stamp := some e.origin })

/-- The walk of a record's own entry audits THE ENTRY ITSELF: the claim
built from e carries e's stamp, so the stamped entry is e. -/
theorem trailOf_claim_onTheBooks (books : Record) (e : Entry) :
    onTheBooks books { claimed := e, stamp := some e.origin } = provB books e := by
  rfl

/-- THE SOURCE GATE PASSES (the general face): if every entry the record
holds is on the audited books, the walk of the record's arrivals passes -
nothing entered off the books. -/
theorem sourceGate_passes (books r : Record)
    (hcover : ∀ e ∈ r, provB books e = true) :
    sourceGateB books (trailOf r) = true := by
  unfold sourceGateB trailOf
  refine List.all_eq_true.mpr (fun c hc => ?_)
  obtain ⟨e, he, hc'⟩ := List.mem_map.mp hc
  subst hc'
  show onTheBooks books { claimed := e, stamp := some e.origin } = true
  rw [trailOf_claim_onTheBooks]
  exact hcover e he

/-- THE SOURCE GATE'S CATCH (the general face, the non-vacuity LF-F3
demands): if the record holds an entry that is NOT on the audited books -
the banked provB refusing its receipt - the walk of the record's arrivals
FAILS the gate: something entered off the books. The catch is the banked
checker's refusal, never a new verdict. -/
theorem sourceGate_catches (books r : Record) (e : Entry)
    (hin : e ∈ r) (hnot : provB books e = false) :
    sourceGateB books (trailOf r) = false := by
  unfold sourceGateB trailOf
  have hmem : ({ claimed := e, stamp := some e.origin } : GateClaim) ∈
      (r.map (fun (x : Entry) =>
        ({ claimed := x, stamp := some x.origin } : GateClaim))) :=
    List.mem_map_of_mem (f := fun (x : Entry) =>
      ({ claimed := x, stamp := some x.origin } : GateClaim)) hin
  have hval : onTheBooks books ({ claimed := e, stamp := some e.origin } : GateClaim)
      = false := by
    rw [trailOf_claim_onTheBooks]
    exact hnot
  have hall :
      (r.map (fun (x : Entry) =>
        ({ claimed := x, stamp := some x.origin } : GateClaim))).all
        (onTheBooks books) ≠ true := fun h => by
    have h1 := List.all_eq_true.mp h _ hmem
    rw [h1] at hval
    simp at hval
  cases hb :
      (r.map (fun (x : Entry) =>
        ({ claimed := x, stamp := some x.origin } : GateClaim))).all
        (onTheBooks books) with
  | false => rfl
  | true => exact absurd hb hall

/-- THE UNSTAMPED CATCH: an arrival the walk finds UNSTAMPED fails the
gate against ANY books - the off-the-books entry is caught by the walk
alone (Seat Map :154's "did anything enter off the books?" answered). -/
theorem sourceGate_catches_unstamped (books : Record) (c : GateClaim)
    (hc : c.stamp = none) : sourceGateB books [c] = false := by
  unfold sourceGateB onTheBooks stampedEntry
  simp only [List.all_cons, List.all_nil, Bool.and_true]
  rw [hc]
  simp

/-- THE CATCH, WITNESSED: a record whose entry is on NO books fails the
gate - the entry is in the record, the books hold no receipt for it, and
the banked provB refuses. -/
theorem sourceGate_catches_off_books :
    ∃ (books r : Record), r ≠ [] ∧ sourceGateB books (trailOf r) = false := by
  refine ⟨[], [⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩], by simp, ?_⟩
  refine sourceGate_catches [] _ ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩ ?_ ?_
  · simp
  · decide

/-- THE PASS, WITNESSED: the same record audited against books that DO
hold its receipt passes - the gate is not a constant refuser (and not a
constant passer: `sourceGate_catches_off_books`). -/
theorem sourceGate_passes_clean :
    ∃ (books r : Record), r ≠ [] ∧ sourceGateB books (trailOf r) = true :=
  ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩],
    [⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩], by simp, by
    unfold sourceGateB trailOf
    decide⟩

/-- THE RESIDUAL LEDGER (the record's residual-side rows, at
Ruling.answered's grade - Seats.lean's ruling type carries the residual a
ruling answered; the ledger is the record-side data the shadow test
checks against): a row names the residual a coupon claims and the COUPON
- the term that claims the gap. -/
structure LedgerRow where
  answered : Residual   -- the gap the row's coupon claims
  coupon : TSig         -- the term that claims the gap

/-- THE ROW'S CLOSED FACE, FROM THE BANKED ADMISSION CHECKER (verbatim
reuse - never restated): the row is closed exactly when its coupon is
ADMITTED in the record - the gap was already answered, the coupon already
redeemed. -/
def rowClosed (r : Record) (row : LedgerRow) : Bool := admittedB r row.coupon

/-- THE ROW'S LIVE FACE, FROM THE BANKED FACES (verbatim reuse): the row
is live exactly when the gap still has real mass (the banked `supportB` -
Fig 5 :29's "is there anything to explain? the gap has real mass
somewhere") AND its coupon is not admitted (the gap is not yet answered).
A closed row is not live: re-buying the corpus's own periphery. -/
def rowLive (r : Record) (row : LedgerRow) : Bool :=
  supportB row.answered && !(admittedB r row.coupon)

/-- THE SHADOW TEST (L3-O8's open sub-face, now built; Fig 6 :13 verbatim
in the docstring: "shadow test: explains a gap"; the coupon-validity
test's shadow face: "explain an existing gap; re-buying your own
periphery fails"): the entry's answered-residual must MATCH A LIVE
RESIDUAL, not a closed one. Typed record-side, DECIDABLE end to end,
composing the banked Support and admittedB - the entry's answered
residual is checked against the record's residual ledger. -/
def shadowTestB (r : Record) (L : List LedgerRow) (answered : Residual) : Bool :=
  L.any fun row => decide (row.answered = answered) && rowLive r row

/-- The shadow test's Prop form. -/
def ShadowTest (r : Record) (L : List LedgerRow) (answered : Residual) : Prop :=
  shadowTestB r L answered = true

/-- The Bool-negation iff, proved by cases (the corridor's own helper,
axiom-free). -/
theorem boolNot_true_iff (x : Bool) : (!x) = true ↔ x = false := by
  cases x <;> simp

/-- The List.any singleton-split, stated in the exact equation form the
spec proof consumes (List.any_cons + the Bool-disjunction iff, the
banked boolOr_true's own shape). -/
theorem listAny_split {α : Type} (p : α → Bool) (a : α) (l : List α) :
    (a :: l).any p = true ↔ p a = true ∨ l.any p = true := by
  simp only [List.any_cons]
  cases p a <;> cases l.any p <;> simp

/-- THE SHADOW TEST'S SPEC (the decidable face, stated so it cannot be
silent): the test passes exactly when the ledger holds a row whose
answered-residual IS the entry's, whose gap still has real mass (the
banked Support), and whose coupon is NOT admitted (the banked checker
refusing the closed row). -/
theorem shadowTestB_spec (r : Record) (L : List LedgerRow) (answered : Residual) :
    shadowTestB r L answered = true ↔
      ∃ row ∈ L, row.answered = answered ∧ Support row.answered
        ∧ admittedB r row.coupon = false := by
  unfold shadowTestB rowLive
  induction L with
  | nil => simp
  | cons row L ih =>
      rw [listAny_split]
      constructor
      · rintro (hand | hrest)
        · obtain ⟨hdeq, hliv⟩ := boolAnd_true.mp hand
          obtain ⟨hsup, hnc⟩ := boolAnd_true.mp hliv
          exact ⟨row, List.mem_cons_self, decide_eq_true_eq.mp hdeq,
            (support_iff row.answered).mpr hsup, (boolNot_true_iff _).mp hnc⟩
        · obtain ⟨x, hx, heq, hsup, hnc⟩ := ih.mp hrest
          exact ⟨x, List.mem_cons_of_mem _ hx, heq, hsup, hnc⟩
      · rintro ⟨x, hx, heq, hsup, hnc⟩
        rcases List.mem_cons.mp hx with hxe | hx'
        · subst hxe
          exact Or.inl (boolAnd_true.mpr ⟨decide_eq_true_eq.mpr heq,
            boolAnd_true.mpr ⟨(support_iff x.answered).mp hsup,
              (boolNot_true_iff _).mpr hnc⟩⟩)
        · exact Or.inr (ih.mpr ⟨x, hx', heq, hsup, hnc⟩)

/-- THE SHADOW TEST PASSES (witnessed): the ledger holds a live row whose
gap matches, the coupon unredeemed - the entry explains an EXISTING gap. -/
theorem shadow_pass_witness :
    ∃ (r : Record) (L : List LedgerRow) (answered : Residual),
      shadowTestB r L answered = true := by
  refine ⟨[], [{ answered := [1], coupon := ⟨.st, Term.astate StateKind.space⟩ }],
    [1], ?_⟩
  unfold shadowTestB rowLive
  decide

/-- THE RE-BUYING FACE (the coupon-validity test's shadow face, verbatim
in the docstring: "re-buying your own periphery fails"): an entry
answering an ALREADY-CLOSED residual FLAGS - the residual IS in the
ledger (the match exists) and the coupon IS admitted (the banked checker
confirming the redemption), and the test still refuses: the entry
re-buys the corpus's own periphery. -/
theorem shadow_rebuy_flags :
    ∃ (r : Record) (L : List LedgerRow) (answered : Residual) (row : LedgerRow),
      row ∈ L ∧ row.answered = answered ∧ rowClosed r row = true
        ∧ shadowTestB r L answered = false := by
  refine ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩],
    [{ answered := [1], coupon := ⟨.st, Term.astate StateKind.space⟩ }], [1],
    { answered := [1], coupon := ⟨.st, Term.astate StateKind.space⟩ },
    List.mem_cons_self, rfl, ?_, ?_⟩
  · unfold rowClosed
    decide
  · unfold shadowTestB rowLive
    decide

/-- Answering a residual that is NOWHERE in the ledger flags too - the
test is not a constant passer on the negative side either. -/
theorem shadow_no_gap_flags :
    ∃ (r : Record) (L : List LedgerRow) (answered : Residual),
      shadowTestB r L answered = false := by
  refine ⟨[], [{ answered := [1], coupon := ⟨.st, Term.astate StateKind.space⟩ }],
    [0], ?_⟩
  unfold shadowTestB
  decide

/-- THE TWO GUARDS DO NOT SUBSTITUTE (Seat Map :153-157 as a built point):
ONE record where the source gate PASSES (the provenance is clean - every
arrival on the books) and the shadow test FLAGS (the entry re-buys a
closed residual) - a clean trail does not buy the shadow, and a shadowed
entry does not buy the trail. Never one check read as the other. -/
theorem guards_do_not_substitute :
    ∃ (books r : Record) (L : List LedgerRow) (answered : Residual),
      sourceGateB books (trailOf r) = true ∧ shadowTestB r L answered = false := by
  refine ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩],
    [⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩],
    [{ answered := [1], coupon := ⟨.st, Term.astate StateKind.space⟩ }], [1], ?_, ?_⟩
  · unfold sourceGateB trailOf
    decide
  · unfold shadowTestB rowLive
    decide

/-! ## The non-vacuity capstone -/

/-- The capstone's fixed record: the entries and kernels the verifier
instances are read against. -/
def foldinsRecord : Record :=
  [⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩]

/-- THE NON-VACUITY CAPSTONE, all inhabited SIMULTANEOUSLY (the
BridgeSpec/seats_row precedent): the source gate's catch, the shadow
test's re-buy catch, the decay parameter's two regimes (use never
refreshes + replacement the only refresh, composed from RoundTrip's
banked debit faces), the drift falling n_eff, and the two verifier
types' cannot-distinguish instances beside the VACUOUS state - ONE
conjunction, one proof, no hypothesis. -/
theorem foldins_row :
    (∃ (books : Record) (trail : List GateClaim), sourceGateB books trail = false)
      ∧ (∃ (r : Record) (L : List LedgerRow) (answered : Residual) (row : LedgerRow),
          row ∈ L ∧ row.answered = answered ∧ rowClosed r row = true
            ∧ shadowTestB r L answered = false)
      ∧ (∀ e : CrossingEntry, ∀ n : ℕ, corrAfterUse e n = debitOf e)
      ∧ (∀ indep corr corr' : ℕ, corr' < corr → corr ≤ indep →
          indepAfter indep ⟨Cargo.generator, corr'⟩
            > indepAfter indep ⟨Cargo.generator, corr⟩)
      ∧ (∃ (k : ℕ) (ρ ρ' : Rho), 1 < k ∧ ρ.num * ρ'.den < ρ'.num * ρ.den
          ∧ nEffGt k ρ ρ')
      ∧ (∀ V : ReconVerifier, ∃ (e1 e2 : Entry) (K1 K2 : Kernel), e1 ≠ e2
          ∧ vcheckRecon V e1 = vcheckRecon V e2 ∧ RightFace K1 foldinsRecord e1
            ∧ ¬ RightFace K2 foldinsRecord e2)
      ∧ (∀ V : ShapeVerifier, ∃ (e1 e2 : Entry) (K1 K2 : Kernel), e1 ≠ e2
          ∧ vcheckMirror V e1 = vcheckMirror V e2 ∧ RightFace K1 foldinsRecord e1
            ∧ ¬ RightFace K2 foldinsRecord e2)
      ∧ (∃ (r : Record) (V : VacuousVerifier) (e : Entry) (K : Kernel),
          vcheckVacuous V e = true ∧ ¬ RightFace K r e) := by
  obtain ⟨books, r, hne, hgate⟩ := sourceGate_catches_off_books
  refine ⟨⟨books, trailOf r, hgate⟩, shadow_rebuy_flags,
    regime_fixed_use_never_refreshes, regime_fixed_replacement_refreshes,
    ⟨2, ⟨1, 2, by decide⟩, ⟨2, 3, by decide⟩, by decide, by decide,
      nEff_strict_decreasing 2 (by decide) ⟨1, 2, by decide⟩ ⟨2, 3, by decide⟩
        (by decide)⟩,
    fun V => recon_cannot_distinguish V foldinsRecord,
    fun V => mirror_cannot_distinguish V foldinsRecord,
    ⟨foldinsRecord, ⟨⟩, vacuous_state foldinsRecord ⟨⟩⟩⟩

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms nEff_spec
#print axioms nEff_den_pos
#print axioms nEff_eq_k_iff
#print axioms nEff_lt_k_of_pos
#print axioms nEff_strict_decreasing
#print axioms drift_falls_nEff
#print axioms nEff_max_at_zero
#print axioms Regime.two_distinct
#print axioms rho_use_never_refreshes
#print axioms regime_fixed_use_never_refreshes
#print axioms regime_fixed_replacement_refreshes
#print axioms replacement_raises_nEff
#print axioms vcheckRecon_term_blind
#print axioms recon_cannot_distinguish
#print axioms vcheckMirror_shape_blind
#print axioms mirror_cannot_distinguish
#print axioms vacuous_passes_everything
#print axioms vacuous_never_refuses
#print axioms vacuous_state
#print axioms trailOf_claim_onTheBooks
#print axioms onTheBooks_iff
#print axioms sourceGateB_all_iff
#print axioms sourceGate_iff
#print axioms sourceGate_passes
#print axioms sourceGate_catches
#print axioms sourceGate_catches_unstamped
#print axioms sourceGate_catches_off_books
#print axioms sourceGate_passes_clean
#print axioms shadowTestB_spec
#print axioms shadow_pass_witness
#print axioms shadow_rebuy_flags
#print axioms shadow_no_gap_flags
#print axioms guards_do_not_substitute
#print axioms foldins_row

end Tether
