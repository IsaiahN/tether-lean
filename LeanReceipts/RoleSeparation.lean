import LeanReceipts.TetherCore

/-!
# RoleSeparation - THE TWO-ANCHOR BUILD, ANCHOR 2: THE PROVENANCE/RIGHTNESS
SEPARATION LEMMA
(Run 1296's named next move, the corridor's Lean lane; this module is NEW,
built beside the TetherCore landing - nothing outside it is edited)

THE ONE QUESTION (the orchestrator's order, carried verbatim): CAN THE TWO
LEAN-CARRYABLE ANCHORS BUILD INTO THE CORRIDOR'S LANE AT THE CORRIDOR'S
STANDARD - [ANCHOR 2] the provenance/rightness separation lemma [the
lineage/legitimacy relation DECIDABLE [the proof relation's decidability];
the kernel/rightness face EXTERNALLY STATED [the soundness face's boundary
- the lemma states the separation, never certifies the kernel's rightness
itself]].

MODE: grounded (the kernel settles every instance below; the module is a
PROTOCOL object, never a complexity claim).

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build -
Module A (AnchorGround.lean, named OracleGround.lean at its landing and
renamed to the Tether's terms per the user's correction) banked clean this
loop as the lane's first worker; this module ran second in the same loop.
The anchor's sources REUSED (Run 1296's GAP 6 fishing, re-read this loop):
Goedel I+II +
Tarski + the reflection scheme - soundness is expressible only as
Prov_F(A) -> A, which entails Con(F) and is BARRED INSIDE; Prf_F(x, y)
(the proof relation) is STRONGLY REPRESENTABLE, hence decidable on its
code domain; and the Tether's own governing lines, verbatim: Fig 10
:65-66 "Provenance shows a ruling was reached legitimately. It never
shows it was right: the ground does that, and a wrong ruling stays wrong
however clean its record. A perfectly provenanced wrong ruling is an
unimpeachable record of nothing, and it is still to be corrected."; Fig
13 :127-130 "The array cannot be checked by inspection, so the record is
what makes it verifiable ... A term carries the atoms it was built from
and the bonds that joined them. That record is not documentation of the
term. It is the term."

THE PRE-REGISTRATION (C2, frozen before the build):
- FIRST (RS-F3's precondition, built before the lemma composes over it):
  the lineage relation - entry e is provenanced in record r iff e is on
  the receipt chain r - is DECIDABLE, with an exact Bool checker and the
  iff theorem. The receipts' verification is the corridor's own
  kernel-check, ALREADY OPERATING (Run 1296's GAP 6 statement); the built
  core's non-deletion face composes over it (the lineage survives both
  record transitions).
- THEN the separation lemma: the SAME record, the SAME entry, the SAME
  lineage - and the rightness faces DIFFER across the externally supplied
  kernel models. The kernel's verdict is a parameter supplied from
  OUTSIDE and never certified here (the boundary as the framework's
  statement; the soundness face barred inside).
- the distinctness face: a provenanced entry that is not right, under the
  refusing kernel - Fig 10 :65-66's content as a built point.

THE FALSIFIERS, ARMED:
- RS-F1: the lemma claiming the kernel's rightness unprovable-in-general
  - REFUSED BY CONSTRUCTION: the lemma states the SEPARATION for the
  built modules, as a constructed witness with externally supplied
  verdicts - never a general unprovability claim (the meta-halting
  corrections, Run 1266, honored; the universal verifier-non-access law
  stays a discipline, priced per-model, exactly as Run 1265 banked).
- RS-F2: the roles merged - REFUSED: the Kernel structure's verdict type
  takes the ENTRY alone and no record input; rightness is not a function
  of the lineage data, and the separation theorem's two conjuncts share
  the identical lineage face while the verdicts differ only because the
  kernels differ.
- RS-F3: the separation claimed without the decidable face built -
  REFUSED: the decidability face (Provenance/provB/iff + persistence)
  precedes the Kernel section in this file, and the separation's witness
  sits on a record whose provenance is decidable-checkable.

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the kernel's rightness is NOT certified by this module
for ANY kernel model - the external verdict stays external; no general
unprovability claim is made anywhere; the consistency of the framework is
ASSUMED, never certified internally (Run 1296 GAP 6's remainder).
[Run 1343: These are the arrangement's proof that it has an outside. - the kernel-unreachable faces are not defects but the arrangement's own law: no seat checks itself; the boundary drawn as types.]

BUILD-TIME DECISION NAMED (reversible): the built core's term grammar is
INDEXED by the kind (DB1's kind-alternation), and the bonded
constructor's index is `Kd.other` of the first operand's index - a
non-invertible-looking match for the dependent matcher, which is why
`deriving DecidableEq` fails on `Term`. The route taken: an INDEX-FAITHFUL
code type `TermCode` (non-indexed, so its decidable equality derives),
an encoder `encode`, a kind-indexed decoder `decode` (the sub-indices
recovered through the involution `Kd.other_other`, already banked in the
built core), the round-trip theorem `decode_encode`, and the decidable
equality lifted from the code equality through injectivity. This buys
the lineage relation's decidability WITHOUT touching the built core.
-/

namespace Tether

/-! ## The code face: an index-faithful encoding of the built grammar -/

/-- A NON-INDEXED code for the built core's term grammar: the same atoms,
bonds and negation, with the kind information carried by the shape of the
code (state atoms code to `cstate`, structure atoms to `cstruct`, and
`cbond`'s two sub-codes encode the operands, whose kinds the decoder
recovers through the kind-alternation involution). -/
inductive TermCode where
  | cstate (s : StateKind)
  | cstruct (r : StructKind)
  | cbond (b : Bond) (c1 c2 : TermCode)
  | cneg (c : TermCode)
  deriving DecidableEq

/-- The encoder: every built term has a code. -/
def encode : ∀ {k : Kd}, Term k → TermCode
  | _, .astate s => .cstate s
  | _, .astruct r => .cstruct r
  | _, .bonded b x y => .cbond b (encode x) (encode y)
  | _, .neg x => .cneg (encode x)

/-- The decoder: a code decodes AT a kind; the bonded case recovers the
first operand's kind through the kind-alternation involution (the built
core's `Kd.other_other`). The decoding is index-faithful: a code decodes
to a term of exactly one kind. -/
def decode : TermCode → (k : Kd) → Option (Term k)
  | .cstate s, .st => some (.astate s)
  | .cstate _, _ => none
  | .cstruct r, .sr => some (.astruct r)
  | .cstruct _, _ => none
  | .cneg c, k =>
      match decode c k with
      | some x => some (.neg x)
      | none => none
  | .cbond b c1 c2, .st =>
      match decode c1 .sr, decode c2 .st with
      | some x, some y => some (@Term.bonded .sr b x y)
      | _, _ => none
  | .cbond b c1 c2, .sr =>
      match decode c1 .st, decode c2 .sr with
      | some x, some y => some (@Term.bonded .st b x y)
      | _, _ => none

/-- The decoder's bonded faces at concrete indices (the kind-alternation
split, each with its sub-decodes as hypotheses - the route around the
dependent matcher's `Kd.other` inversion wall, which no `cases` tactic
can cross on this grammar). -/
theorem decode_cbond_st (b : Bond) (c1 c2 : TermCode)
    (x : Term .sr) (y : Term .st)
    (h1 : decode c1 .sr = some x) (h2 : decode c2 .st = some y) :
    decode (TermCode.cbond b c1 c2) .st = some (@Term.bonded .sr b x y) := by
  simp only [decode]
  rw [h1, h2]
  rfl

theorem decode_cbond_sr (b : Bond) (c1 c2 : TermCode)
    (x : Term .st) (y : Term .sr)
    (h1 : decode c1 .st = some x) (h2 : decode c2 .sr = some y) :
    decode (TermCode.cbond b c1 c2) .sr = some (@Term.bonded .st b x y) := by
  simp only [decode]
  rw [h1, h2]
  rfl

/-- THE ROUND TRIP: decoding the encoding of a term at its own kind
returns the term. This is the injectivity face the decidability lifts
through - no case analysis on fixed-index terms anywhere (the dependent
matcher's `Kd.other` inversion wall is never touched). -/
theorem decode_encode : ∀ (k : Kd) (x : Term k), decode (encode x) k = some x := by
  intro k x
  induction x with
  | astate s => simp [encode, decode]
  | astruct r => simp [encode, decode]
  | neg x ih => simp only [encode, decode, ih]
  | @bonded k' b x y ihx ihy =>
      cases k'
      · show decode (encode (Term.bonded b x y)) .sr = some (Term.bonded b x y)
        simp only [encode]
        rw [decode_cbond_sr b (encode x) (encode y) x y ihx ihy]
      · show decode (encode (Term.bonded b x y)) .st = some (Term.bonded b x y)
        simp only [encode]
        rw [decode_cbond_st b (encode x) (encode y) x y ihx ihy]

/-- The encoder is INJECTIVE on each fixed kind (the decidability's
soundness face). -/
theorem encode_inj {k : Kd} (x y : Term k) (h : encode x = encode y) : x = y := by
  have hd : decode (encode x) k = decode (encode y) k :=
    congrArg (fun c => decode c k) h
  rw [decode_encode k x, decode_encode k y] at hd
  rw [Option.some.injEq] at hd
  exact hd

theorem encode_eq_iff {k : Kd} (x y : Term k) : encode x = encode y ↔ x = y :=
  ⟨encode_inj x y, fun h => by rw [h]⟩

/-- The Bool equality checker on the built grammar: two terms are equal
exactly when their codes are. -/
def termBeq {k : Kd} (x y : Term k) : Bool := decide (encode x = encode y)

theorem termBeq_iff {k : Kd} (x y : Term k) : termBeq x y = true ↔ x = y := by
  rw [termBeq, decide_eq_true_eq]
  exact encode_eq_iff x y

/-- Decidable equality on the built core's term grammar, lifted from the
code equality through injectivity (the built core carries no such
instance; this one lives in THIS module only). -/
instance instDecEqTerm {k : Kd} : DecidableEq (Term k) :=
  fun x y => decidable_of_iff _ (termBeq_iff x y)

/-! ## The lineage relation, DECIDABLE first (RS-F3) -/

-- Decidable equality on the built core's record entries (fields: the
-- kind-tagged term, the origin stamp, the sequence number).
deriving instance DecidableEq for Entry

/-- The lineage relation (Fig 10 :62-66; Fig 13 :127-130 "That record is
not documentation of the term. It is the term"): entry e is PROVENANCED
in record r iff e is on the receipt chain r. The corridor's own
kernel-check ALREADY OPERATES this: the receipts' verification is a
membership test, and the built core's record operations are exactly the
receipt discipline. -/
def Provenance (r : Record) (e : Entry) : Prop := e ∈ r

/-- The lineage relation's DECIDABLE face (Run 1296 GAP 6: "the
lineage/legitimacy = the DECIDABLE PROOF RELATION"; Goedel's Prf_F(x, y)
is strongly representable - here the receipt check is literally
decidable). -/
instance provDec (r : Record) (e : Entry) : Decidable (Provenance r e) :=
  inferInstanceAs (Decidable (e ∈ r))

/-- The lineage relation's Bool checker, EXACT by the decidability face:
the receipts' verification is a membership decision, never a filter (Fig
9 :60: "Never let a filter hand you a verdict"). -/
def provB (r : Record) (e : Entry) : Bool := decide (Provenance r e)

theorem provenance_iff_provB (r : Record) (e : Entry) :
    Provenance r e ↔ provB r e = true := by
  unfold provB
  rw [decide_eq_true_eq]

/-- The lineage survives both record transitions (the built core's
non-deletion face composed over): provenance in r persists under ACCEPT
and under REFUSE - the append-only record keeps the receipt chain, so the
lineage relation is closed under the core's append-only transition
(Formula step 4; Fig 6 :42-46). -/
theorem provenance_persists (r : Record) (e e' : Entry) (h : Provenance r e) :
    Provenance (acceptEntry r e') e ∧ Provenance (refuseEntry r e') e :=
  non_deletion r e e' h

/-- The decidable face is EXACT on the built records: the checker fires
on a present receipt and refuses an absent one (the never-held vs
held-and-given-up distinguishability's decidable face, Fig 6 :46). -/
theorem provB_witness_true :
    provB [⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩]
        ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩ = true := by
  decide

theorem provB_witness_false :
    provB [⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩]
        ⟨⟨.st, Term.astate StateKind.time⟩, .minted, 0⟩ = false := by
  decide

/-! ## The kernel's face, EXTERNALLY STATED (the boundary as the statement) -/

/-- THE KERNEL'S VERDICT IS EXTERNAL (the boundary as the framework's
statement): the kernel's per-entry verdict is a parameter SUPPLIED FROM
OUTSIDE and never certified here. The soundness face is barred inside
(Run 1296 GAP 6: Goedel I+II + Tarski + the reflection scheme - soundness
is expressible only as Prov_F(A) -> A, which entails Con(F) and is BARRED
INSIDE; the kernel/rightness = the SOUNDNESS face, externally stated).
The structure deliberately takes NO record input: rightness is not a
function of the lineage data (RS-F2: the roles never merge). -/
structure Kernel where
  verdict : Entry → Bool

/-- The rightness face, per kernel model, scoped to the built modules'
records. The record parameter marks the scope; the verdict itself never
reads it. -/
def RightFace (K : Kernel) (_r : Record) (e : Entry) : Prop :=
  K.verdict e = true

/-! ## THE SEPARATION LEMMA -/

/-- THE SEPARATION LEMMA (the anchor's named form): the SAME record, the
SAME entry, the SAME lineage - and the rightness faces DIFFER across the
externally supplied kernel models. The lineage relation is shared; the
kernel's verdict is not a function of it. Fig 10 :65-66 verbatim as a
theorem shape: "Provenance shows a ruling was reached legitimately. It
never shows it was right: the ground does that." Per-model and scoped to
the built modules - NEVER a general unprovability claim (RS-F1: the
meta-halting corrections, Run 1266). -/
theorem separation :
    ∃ (r : Record) (e : Entry) (K1 K2 : Kernel),
      Provenance r e ∧ RightFace K1 r e ∧ ¬ RightFace K2 r e := by
  refine ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩],
    ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩,
    ⟨fun _ => true⟩, ⟨fun _ => false⟩, List.mem_cons_self, rfl, ?_⟩
  intro h
  simp only [RightFace] at h
  simp at h

/-- FACE 2 - THE TWO RELATIONS ARE DISTINCT (Fig 10 :65-66's content as a
built point, under the externally supplied refusing kernel): a
provenanced entry that is not right. "A perfectly provenanced wrong
ruling is an unimpeachable record of nothing, and it is still to be
corrected." -/
theorem provenance_not_right :
    ∃ (K : Kernel) (r : Record) (e : Entry),
      Provenance r e ∧ ¬ RightFace K r e := by
  refine ⟨⟨fun _ => false⟩,
    [⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩],
    ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩,
    List.mem_cons_self, ?_⟩
  intro h
  simp only [RightFace] at h
  simp at h

/-- RS-F2's typed face, stated so it cannot be silent: the verdict is
INSENSIBLE to the record - a kernel's verdict on an entry cannot see the
record it sits in, so no composition of the lineage data reaches it (the
roles never merge; the maker's record and the verifier's verdict are
different kinds of thing). -/
theorem verdict_record_blind (K : Kernel) (r r' : Record) (e : Entry)
    (h : RightFace K r e) : RightFace K r' e :=
  h

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms decode_cbond_st
#print axioms decode_cbond_sr
#print axioms decode_encode
#print axioms encode_inj
#print axioms encode_eq_iff
#print axioms termBeq_iff
#print axioms provenance_iff_provB
#print axioms provenance_persists
#print axioms provB_witness_true
#print axioms provB_witness_false
#print axioms separation
#print axioms provenance_not_right
#print axioms verdict_record_blind

end Tether
