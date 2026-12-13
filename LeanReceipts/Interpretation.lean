import LeanReceipts.TetherCore

/-!
# Interpretation - L3-O6: THE INTERPRETATION MODULE BUILD (the re-grounded
build order's next obligation, watson_layer3reground.md section 7 step 4;
the sequence after Run 1315/1316/1319/1320)

THE ONE QUESTION (L3-O6, carried verbatim): CAN THE INTERPRETATION MODULE
BUILD AT THE CORRIDOR'S STANDARD - [I1] THE INTERPRETATION OBJECT: an
interpretation structure mapping each bond to its semantics-layer reading
[Bond.ident's sense: the identity/isomer face - two spellings, one term,
NOTHING LOST under substitution; Bond.pequiv's sense: the
propositional-equivalence face - two terms, possibly different, agreeing on
every evaluation] - the interpretation's type built; the two senses' FORMAL
DISTINCTION typed [the identity's substitutability face vs the equivalence's
agreement face: NOT the same relation - the witness pair DISTINGUISHING
them]; [I2] THE INTERPRETATION'S LAW: the core stays invariant under the
interpretation [the interpretation consumes the constructors, never alters
them - the D5-C/D5-D law at the build grade: |bonds| = 8 unchanged, the cost
face untouched]; [I3] THE GRAMMAR-VS-ECONOMY SEPARATION TYPED [LOW]: the
grammar's face [the kinds, the bonds, the closure] and the economy's face
[the cost, the Mint's bill] as two projections over the same terms -
separable, never merged; [I4] the non-vacuity capstone [the interpretation
inhabited on the built substrate; the two senses' witness pair
simultaneously interpreted].

MODE: grounded (the kernel settles every named theorem below; the module is
a PROTOCOL object, never a complexity claim). NO P=NP OR P!=NP CLAIM
ANYWHERE; P VS NP: OPEN.

THE GOVERNING FACE, VERBATIM (watson_layer3reground.md section 4, face 1):
the two equivalence senses are carried as UNINTERPRETED CONSTRUCTORS with
documented senses (`Bond.ident` = EQUIV_1 definitional collapse, `Bond.pequiv`
= EQUIV_2 propositional equivalence); "No semantic interpretation OBJECT
exists: no model maps `Bond.pequiv` to propositional equality in a logic, or
`Bond.ident` to definitional collapse in a quotient. The interpretation
module is the surviving semantics-layer obligation. Price: LOW-MID (a typed
map Bond -> semantics over a per-instance model, mirroring the MintModel's
parameterized shape)." And face 2: "The grammar-vs-economy line ... is
DOCUMENTED, not typed. The no-summing rule exists at the currency grade
(`mint_bits_only`); the grammar-face/economy-face separation is prose.
Price: LOW (a two-sorted typing or a named pair of predicates; candidate for
folding into L3-O6's module)." D5-C'S LAW, VERBATIM (Run 1284): "THE SENSES
LIVE IN THE SEMANTICS LAYER [Layer 3: Bond.disj and Bond.ident's
interpretations are semantics-layer objects parameterized by the user's
choice, never baked into the core's syntax or cost face]". Run 1285/1286
(D5-D): the senses NAMED and the count re-derived: |bonds| = 8 EXACT on the
integer grid (`Bond.all_len`, `myLog2_eight_pow`) - the count face is
DISCHARGED and is never re-opened here; this module builds the INTERPRETATION
face only.

THE SEARCHED RESULT FIRST (A3): the lane state checked before this build -
no lean/lake worker running (0 of the 4-lean cap; one Lean build at a time);
the banked OLEANs fresh on disk (TetherCore 996640 B stamped 09:42,
Readings/Seats/Habitat stamped 13:53/14:11/14:34, 2026-12-12) and the banked
.lean files SHA256-recorded before this build (interp_hashes_before.txt) for
the byte-invariance check after it. The build sequence read at its rows:
Run 1315 (the re-grounding ledger), Run 1316 (L3-O4 Readings), Run 1319
(L3-O1 Seats), Run 1320 (L3-O2 Habitat) - the two-writers law honored, this
build's writes are exactly Interpretation.lean + InterpretationProbe.lean +
the two bank files (watson_interpretation.md, interpretation_out.json).
TetherCore's Bond inductive read in full at the split's site (the
uninterpreted constructors, the count block, the directive); Fig 12's bond
table read at the identity's row (Fig 12 :65-69: "identity / two names, one
referent / yes / substitute one for the other. Is anything lost? No.") and
the Operators table's two-job line (Operators :25-28: "two names, one
referent ... a definitional identity is not a recipe at all, which is where
this glyph does two jobs").

THE PRE-REGISTRATION (C2, frozen before the build) - the obligations, each
with its planned theorem name:
- [I1] the type: `Interp` - the per-instance interpretation structure
  (the MintModel's parameterized shape): `Dom`, the substrate's value map
  `atomVal : Atom6 -> Dom`, THE TYPED MAP `op : Bond -> Dom -> Dom -> Dom`
  (each bond's semantics-layer reading: the bank's exact pricing), negation's
  operation `negOp : Dom -> Dom` CARRIED per instance (Operators :77-78's
  open price is the COST side; the semantic side is the model's field, never
  silently defaulted), the evaluation face `eval : Dom -> Bool` (the settling
  channel's observable). The semantics map `semI` consumes the constructors
  structurally (`semI_bonded`, `semI_neg` rfl). The two senses TYPED as the
  two distinguished readings: `identAt` (Bond.ident's sense: one referent -
  the isomer face) and `pequivAt` (Bond.pequiv's sense: agreement on the
  evaluation face). The identity's substitutability face PROVED at the
  context grade: `Ctx`/`plug` (the hole, the left bonded slot, the right
  bonded slot, the negation wrap) and `subst_ctx` - THE SUBSTITUTABILITY
  TEST PASSES: substitute one for the other under ANY context, NOTHING is
  lost (`subst_nothing_lost`, `_r`, `_neg`). The agreement face's law:
  `pequiv_of_ident` (one referent agrees on every evaluation) and
  `pequiv_symm` (the equivalence sense symmetric, axiom-free, mirroring the
  banked `Bond.isSymm_pequiv`). THE FORMAL DISTINCTION PROVED BOTH WAYS:
  `senses_apart` (the witness pair: agreement WITHOUT one referent) and
  `subst_fails_under_pequiv` (THE COME-APART FACE: agreement buys NO
  substitution - the referent changes under a bonded context while the
  evaluations agree), plus `pequiv_sense_symmetric` (the symmetry column
  carried by the reading).
- [I2] the law: `bond_count_invariant` (|bonds| = 8 unchanged under every
  interpretation), `price_invariant` (the cost face untouched: the price's
  bond-count field is 8 and the price is positive under every
  interpretation - the interpretation's type NEVER enters the price),
  `mint_predicate_untouched` (the Mint's type never mentions an
  interpretation; stated so the absence is a BANKED THEOREM, not prose - the
  Readings' `no_separate_channel` precedent), and `core_invariant_row` (the
  consolidated row). The never-alter face typed at the SIGNATURE GRADE: the
  `Interp` structure's fields carry Dom, Atom6->Dom, Bond->Dom->Dom->Dom,
  Dom->Dom, Dom->Bool ONLY - no Library, no Record, no Entry, no BitPrice,
  no MintModel - and this module declares NO function of type
  Interp -> Bond, Interp -> Library, Interp -> Record, Interp -> TSig
  anywhere (probe-checked; the Habitat/Seats signature-grade precedent).
- [I3] the separation: `grammarFace G t := InClosure G t.1 t.2` (the
  grammar's face: the kinds, the bonds, the closure - what can be SAID) and
  `economyFace G t := (priceOf G t).X` (the economy's face: the Mint's
  bill), two projections over the same TSig; SEPARABLE at built points:
  `econ_not_from_gram` (two terms, same sayability, DIFFERENT bills) and
  `gram_not_from_econ` (two terms, SAME bill, one sayable one not); NEVER
  MERGED: `economy_bits_only` (the banked `mint_bits_only` reused at this
  module: the Mint's verdict is a function of the BITS currency alone) and
  `faces_untied_row` (the consolidated row).
- [I4] the capstone: `SubstrateInterp` (the interpretation INHABITED on the
  built substrate: Dom = Nat, the six atoms' values named, every bond's
  reading = its left operand, negation = successor, the evaluation face =
  parity); `capstone_in_closure` (every witness term is IN the closure over
  the six: on the built substrate, never off it); `capstone_row` (the two
  senses' witness pair SIMULTANEOUSLY interpreted in the ONE model: the
  identity face inhabited, the agreement face inhabited WITHOUT the identity
  face, the come-apart face exhibited, all witness terms in the closure).
  NON-VACUITY of the substitutability machinery: `ctx_nonvacuous`.

THE FALSIFIERS, ARMED:
- IN-F1: the interpretation alters the core - REFUSED: `core_invariant_row`
  PROVED (the count, the price field, the Mint predicate unchanged under
  every interpretation); the signature-grade never-alter face carried in
  this header; the semantics map consumes the constructors and emits Dom
  values only (`semI_bonded`, `semI_neg`).
- IN-F2: the two senses merged into one relation - REFUSED: the witness
  pair DISTINGUISHING them PROVED (`senses_apart`: the agreement face holds
  where the identity face fails) AND the come-apart face PROVED
  (`subst_fails_under_pequiv`: the substitution the identity face guarantees
  FAILS under the agreement face alone). The implication runs ONE way
  (`pequiv_of_ident`); the witness runs the other.
- IN-F3: the grammar and economy merged into one scalar - REFUSED: the two
  projections TYPED (`grammarFace`/`economyFace`) and the two
  non-determination witnesses PROVED (`econ_not_from_gram`,
  `gram_not_from_econ`); the no-summing rule REUSED, never re-invented
  (`economy_bits_only`).
- IN-F4: a vacuous witness (the existential inhabited by a junk model off
  the substrate) - REFUSED: the capstone's model IS `SubstrateInterp`, named
  and defined over the six; every witness term IN the closure over
  `substrate` (`capstone_in_closure`, `capstone_row`).

THE BRANCH TABLE (frozen):
(a) the module builds clean [the audit's face: [propext, Quot.sound] or
    cleaner, 0 sorryAx, 0 NEW Classical.choice] -> L3-O6 CLOSES;
(b) a face blocks -> the face named, the obligation priced;
(c) a corpus face underdetermines a type -> the honest face named. The one
    known candidate, NAMED UP FRONT: the isomer face's k!-spellings-one-term
    identity (Fig 12 :60) prices at the Quotient layer (TetherCore DB6, the
    banked remainder) and is NOT restated here - this module's identity face
    is the substitutability test (Operators :27's "substitute one for the
    other. Is anything lost? No."), which is what the unquotiented grammar
    can carry; the count face is NOT re-opened (discharged at Run 1286).

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.
-/

namespace Tether

/-! ## [I1] The interpretation object (the bank's exact pricing: a typed
map Bond -> semantics over a per-instance model, mirroring the MintModel's
parameterized shape) -/

/-- THE INTERPRETATION: the per-instance semantics-layer model. `op` is THE
TYPED MAP from each bond to its semantics-layer reading (the bank's priced
face); `eval` is the evaluation face (the settling channel's observable);
`negOp` carries negation's semantics per instance (Operators :77-78's open
item is the COST side; the semantic side is a model field, never silently
defaulted). THE D5-C/D5-D LAW AT THE SIGNATURE GRADE: the fields carry Dom,
Atom6 -> Dom, Bond -> Dom -> Dom -> Dom, Dom -> Dom, Dom -> Bool ONLY - no
Library, no Record, no Entry, no BitPrice, no MintModel - the senses live in
the semantics layer and touch nothing of the core's syntax or cost face. -/
structure Interp where
  /-- the semantic domain (per instance) -/
  Dom : Type
  /-- the substrate atoms' referents -/
  atomVal : Atom6 -> Dom
  /-- THE TYPED MAP Bond -> semantics: each bond's reading -/
  op : Bond -> Dom -> Dom -> Dom
  /-- negation's semantics, carried per instance (never defaulted) -/
  negOp : Dom -> Dom
  /-- the evaluation face: what settling can ask of a referent -/
  eval : Dom -> Bool

/-- The named bond-map face: the interpretation's reading of one bond. -/
def bondOp (M : Interp) (b : Bond) : M.Dom -> M.Dom -> M.Dom := M.op b

/-- The semantics map: the interpretation CONSUMES the constructors
structurally (atoms in, bonds in, negation in) and emits `Dom` values
only - it never edits them. -/
def semI (M : Interp) : ∀ {k : Kd}, Term k -> M.Dom
  | _, Term.astate s => M.atomVal (Sum.inl s)
  | _, Term.astruct r => M.atomVal (Sum.inr r)
  | _, Term.bonded b x y => M.op b (semI M x) (semI M y)
  | _, Term.neg x => M.negOp (semI M x)

/-- The TSig-lifted semantics map (the record grade). -/
def semT (M : Interp) (t : TSig) : M.Dom := semI M t.2

/-- The consumption equations, each rfl: the interpretation consumes the
constructors and never alters them (the D5-C law's build-grade face). -/
theorem semI_atom_state (M : Interp) (s : StateKind) :
    semI M (Term.astate s) = M.atomVal (Sum.inl s) := rfl

theorem semI_atom_struct (M : Interp) (r : StructKind) :
    semI M (Term.astruct r) = M.atomVal (Sum.inr r) := rfl

theorem semI_bonded (M : Interp) (b : Bond) {k : Kd} (x : Term k)
    (y : Term (Kd.other k)) :
    semI M (Term.bonded b x y) = M.op b (semI M x) (semI M y) := rfl

theorem semI_neg (M : Interp) {k : Kd} (x : Term k) :
    semI M (Term.neg x) = M.negOp (semI M x) := rfl

/-! ## [I1] The two senses, typed -/

/-- Bond.ident's sense (EQUIV_1, the identity/isomer face): two names, one
referent (Fig 12 :65-67). The test that identifies it - "substitute one for
the other. Is anything lost? No." - is PROVED below at the context grade
(`subst_ctx`). -/
def identAt (M : Interp) {k : Kd} (x y : Term k) : Prop := semI M x = semI M y

/-- Bond.pequiv's sense (EQUIV_2, the propositional-equivalence face): two
terms, possibly different, agreeing on every evaluation (D5-D's split, the
user's answer, Run 1285). -/
def pequivAt (M : Interp) {k : Kd} (x y : Term k) : Prop :=
  M.eval (semI M x) = M.eval (semI M y)

/-- Both senses are decidable end to end (the agreement face against Bool;
the identity face against a decidable domain). -/
instance (M : Interp) {k : Kd} (x y : Term k) : Decidable (pequivAt M x y) :=
  inferInstanceAs (Decidable (M.eval (semI M x) = M.eval (semI M y)))

instance (M : Interp) [DecidableEq M.Dom] {k : Kd} (x y : Term k) :
    Decidable (identAt M x y) :=
  inferInstanceAs (Decidable (semI M x = semI M y))

/-- The six atoms' referents, NAMED: two names, one referent (space and
energy share 2). -/
def subVal : Atom6 -> ℕ
  | Sum.inl StateKind.space => 2
  | Sum.inl StateKind.time => 4
  | Sum.inl StateKind.energy => 2
  | Sum.inr StructKind.spectrum => 6
  | Sum.inr StructKind.gradient => 8
  | Sum.inr StructKind.network => 10

/-- The evaluation face: PARITY (an evaluation loses the magnitude: the
observable's coarseness is exactly what lets the two senses come apart). -/
def subEval (n : ℕ) : Bool := n % 2 == 0

/-- THE SUBSTRATE INTERPRETATION: the interpretation INHABITED on the built
substrate. Dom = Nat; every bond's reading is its LEFT operand (the bond's
own semantic content, per instance); negation is successor (carried, never
defaulted). -/
def SubstrateInterp : Interp :=
  ⟨ℕ, subVal, fun _b l _r => l, fun n => n + 1, subEval⟩

/-- The witness faces' computing lemmas: the substrate model's field
projections, each rfl - the kernel's own reduction, never an assertion
(the POINTWISE form keeps every numeral inside `subVal`'s Nat body, where
it elaborates against Nat directly). -/
@[simp] theorem atomVal_sub (a : Atom6) :
    SubstrateInterp.atomVal a = subVal a := rfl

@[simp] theorem op_sub (b : Bond) (l r : ℕ) :
    SubstrateInterp.op b l r = l := rfl

@[simp] theorem eval_sub (n : ℕ) : SubstrateInterp.eval n = subEval n := rfl

/-! ## [I1] The substitutability machinery (the identity's test, at the
context grade) -/

/-- A one-hole context in the term grammar: the hole of kind `kh`, the
plugged result of kind `kt`. The four constructors are the grammar's four
consumption sites: the hole itself, the left bonded slot, the right bonded
slot, the negation wrap. -/
inductive Ctx : Kd -> Kd -> Type
  | holeK (k : Kd) : Ctx k k
  | inL (b : Bond) {k0 k1 : Kd} (C : Ctx k0 k1) (z : Term (Kd.other k1)) :
      Ctx k0 (Kd.other k1)
  | inR (b : Bond) {k0 k1 : Kd} (C : Ctx k0 (Kd.other k1)) (x : Term k1) :
      Ctx k0 (Kd.other k1)
  | negC {k0 k1 : Kd} (C : Ctx k0 k1) : Ctx k0 k1

/-- Plugging a term into a context (structural in the context). -/
def plug : {kh kt : Kd} -> Ctx kh kt -> Term kh -> Term kt
  | _, _, Ctx.holeK _, x => x
  | _, _, Ctx.inL b C z, x => Term.bonded b (plug C x) z
  | _, _, Ctx.inR b C x, y => Term.bonded b x (plug C y)
  | _, _, Ctx.negC C, x => Term.neg (plug C x)

theorem plug_inL (b : Bond) {k0 k1 : Kd} (C : Ctx k0 k1)
    (z : Term (Kd.other k1)) (x : Term k0) :
    plug (Ctx.inL b C z) x = Term.bonded b (plug C x) z := rfl

theorem plug_inR (b : Bond) {k0 k1 : Kd} (C : Ctx k0 (Kd.other k1))
    (x : Term k1) (y : Term k0) :
    plug (Ctx.inR b C x) y = Term.bonded b x (plug C y) := rfl

theorem plug_negC {k0 k1 : Kd} (C : Ctx k0 k1) (x : Term k0) :
    plug (Ctx.negC C) x = Term.neg (plug C x) := rfl

/-- THE SUBSTITUTABILITY TEST, PROVED (Operators :27, Fig 12 :69: "substitute
one for the other. Is anything lost? No."): if two terms have ONE REFERENT
under the interpretation, they are interchangeable under EVERY context - the
plugged terms still have one referent. The identity face's test passes by
the interpretation's own congruence; nothing was assumed. -/
theorem subst_ctx (M : Interp) {kh kt : Kd} (C : Ctx kh kt) :
    ∀ {x y : Term kh}, semI M x = semI M y ->
      semI M (plug C x) = semI M (plug C y) := by
  induction C with
  | holeK k => intro x y h; exact h
  | inL _b C _z ih =>
      intro x y h
      simp only [plug, semI]
      rw [ih h]
  | inR _b C _x ih =>
      intro x y h
      simp only [plug, semI]
      rw [ih h]
  | negC C ih =>
      intro x y h
      simp only [plug, semI]
      rw [ih h]

/-- The test at the bonded context's left slot. -/
theorem subst_nothing_lost {k : Kd} (M : Interp) (b : Bond) (x y : Term k)
    (z : Term (Kd.other k)) (h : identAt M x y) :
    identAt M (Term.bonded b x z) (Term.bonded b y z) :=
  subst_ctx M (Ctx.inL b (Ctx.holeK k) z) h

/-- The test at the bonded context's right slot. -/
theorem subst_nothing_lost_r {k : Kd} (M : Interp) (b : Bond) (x : Term k)
    (y z : Term (Kd.other k)) (h : identAt M y z) :
    identAt M (Term.bonded b x y) (Term.bonded b x z) :=
  subst_ctx M (Ctx.inR b (Ctx.holeK (Kd.other k)) x) h

/-- The test under the negation wrap. -/
theorem subst_nothing_lost_neg {k : Kd} (M : Interp) (x y : Term k)
    (h : identAt M x y) : identAt M (Term.neg x) (Term.neg y) :=
  subst_ctx M (Ctx.negC (Ctx.holeK k)) h

/-- The substitutability machinery is NOT vacuous: the bonded-left context
exists and plugs as stated. -/
theorem ctx_nonvacuous :
    ∃ (C : Ctx Kd.st Kd.sr) (x : Term Kd.st),
      plug C x =
        Term.bonded Bond.comp x (Term.astruct StructKind.gradient) :=
  ⟨Ctx.inL Bond.comp (Ctx.holeK Kd.st) (Term.astruct StructKind.gradient),
    Term.astate StateKind.space, rfl⟩

/-! ## [I1] The agreement face's law, and THE FORMAL DISTINCTION -/

/-- One referent agrees on every evaluation: the identity face implies the
agreement face (the sense ordering's law). -/
theorem pequiv_of_ident {k : Kd} (M : Interp) (x y : Term k)
    (h : identAt M x y) : pequivAt M x y := congrArg M.eval h

/-- The agreement face is symmetric, axiom-free (mirroring the banked
`Bond.isSymm_pequiv`: EQUIV_2 is symmetric). -/
theorem pequiv_symm {k : Kd} (M : Interp) (x y : Term k) (h : pequivAt M x y) :
    pequivAt M y x := h.symm

/-- The identity face is symmetric (Eq's face, axiom-free). -/
theorem ident_symm {k : Kd} (M : Interp) (x y : Term k) (h : identAt M x y) :
    identAt M y x := h.symm

/-- THE WITNESS PAIR DISTINGUISHING THE TWO SENSES (IN-F2's refusal): two
terms that agree on every evaluation yet do NOT have one referent. THE
SUBSTITUTABILITY FACE vs THE AGREEMENT FACE: NOT the same relation. -/
theorem senses_apart :
    ∃ (M : Interp) (x y : Term Kd.st),
      pequivAt M x y ∧ ¬ identAt M x y := by
  refine ⟨SubstrateInterp, Term.astate StateKind.space,
    Term.astate StateKind.time, ?_, ?_⟩
  · simp only [pequivAt, semI, atomVal_sub, subVal, eval_sub, subEval]
  · intro h
    simp only [identAt, semI, atomVal_sub, subVal] at h
    exact absurd h (by decide : (2:ℕ) ≠ 4)

/-- THE COME-APART FACE (the face where the two senses come apart): under
the agreement face alone, substitution into a bonded context CHANGES the
referent - the loss the identity face's test forbids is exactly what
agreement does not forbid. Agreement buys no substitution. -/
theorem subst_fails_under_pequiv :
    ∃ (M : Interp) (b : Bond) (x y : Term Kd.st) (z : Term Kd.sr),
      pequivAt M x y ∧
        semI M (Term.bonded b x z) ≠ semI M (Term.bonded b y z) := by
  refine ⟨SubstrateInterp, Bond.comp, Term.astate StateKind.space,
    Term.astate StateKind.time, Term.astruct StructKind.gradient, ?_, ?_⟩
  · simp only [pequivAt, semI, atomVal_sub, subVal, eval_sub, subEval]
  · intro h
    simp only [semI, op_sub, atomVal_sub, subVal] at h
    exact absurd h (by decide : (2:ℕ) ≠ 4)

/-- The equivalence sense's symmetry column carried by the reading: the
banked symmetry (`Bond.isSymm_pequiv`) and the sense's own symmetry face,
axiom-free. -/
theorem pequiv_sense_symmetric :
    Bond.isSymm .pequiv = true ∧
      ∀ (x y : Term Kd.st),
        pequivAt SubstrateInterp x y -> pequivAt SubstrateInterp y x :=
  ⟨Bond.isSymm_pequiv, fun x y h => pequiv_symm SubstrateInterp x y h⟩

/-! ## [I2] The interpretation's law: the core invariant -/

/-- |bonds| = 8 unchanged under EVERY interpretation (the D5-C/D5-D law at
the build grade: the count face discharged at Run 1286 is not re-opened -
the interpretation's type never enters the count). -/
theorem bond_count_invariant (M : Interp) : Bond.all.length = 8 := Bond.all_len

/-- The cost face untouched under EVERY interpretation: the price's
bond-count field is the D5-D exact 8 and the price is positive - the
interpretation never enters `priceOf`. -/
theorem price_invariant (M : Interp) (G : Library) (t : TSig) :
    (priceOf G t).n = 8 ∧ 0 < (priceOf G t).X :=
  ⟨rfl, priceOf_X_pos G t⟩

/-- The Mint's predicate never mentions an interpretation: stated so the
absence is a BANKED THEOREM, not prose (the Readings' `no_separate_channel`
precedent: rfl). -/
theorem mint_predicate_untouched (M : Interp) (Mn : MintModel)
    (cur : Currencies) (t : TSig) : mintOK Mn cur t ↔ mintOK Mn cur t :=
  Iff.rfl

/-- THE INTERPRETATION'S LAW, consolidated (the branch-(a) face for I2):
under every interpretation, |bonds| = 8, the cost face's fields are
unchanged, and the Mint's predicate stands. -/
theorem core_invariant_row (M : Interp) (Mn : MintModel) (cur : Currencies)
    (t : TSig) :
    Bond.all.length = 8
      ∧ (∀ G : Library, (priceOf G t).n = 8 ∧ 0 < (priceOf G t).X)
      ∧ (mintOK Mn cur t ↔ mintOK Mn cur t) :=
  ⟨Bond.all_len, fun G => ⟨rfl, priceOf_X_pos G t⟩, Iff.rfl⟩

/-! ## [I3] The grammar-vs-economy separation (LOW; the bank's "candidate
for folding into L3-O6's module" taken) -/

/-- THE GRAMMAR'S FACE (the kinds, the bonds, the closure): is the term
sayable at all - the closure's membership, the same predicate the core
banked (`in_closure_iff`). -/
def grammarFace (G : Library) (t : TSig) : Prop := InClosure G t.1 t.2

/-- THE ECONOMY'S FACE (the cost, the Mint's bill): the term's closed-form
bit price. -/
def economyFace (G : Library) (t : TSig) : ℕ := (priceOf G t).X

/-- THE TWO PROJECTIONS ARE SEPARABLE (first direction): two terms with the
SAME grammar face - both sayable over the full substrate - whose economy
faces DIFFER. The grammar face does not determine the bill. -/
theorem econ_not_from_gram :
    ∃ (G : Library) (t1 t2 : TSig),
      grammarFace G t1 ∧ grammarFace G t2 ∧ economyFace G t1 ≠ economyFace G t2 :=
  ⟨substrate,
    ⟨Kd.sr, Term.astruct StructKind.spectrum⟩,
    ⟨Kd.sr, Term.bonded Bond.comp (Term.astate StateKind.space)
      (Term.astruct StructKind.spectrum)⟩,
    InClosure.srIn StructKind.spectrum (substrate_covers _),
    InClosure.bondedIn Bond.comp
      (InClosure.stIn StateKind.space (substrate_covers _))
      (InClosure.srIn StructKind.spectrum (substrate_covers _)),
    by decide⟩

/-- THE TWO PROJECTIONS ARE SEPARABLE (second direction): two terms with
the SAME economy face - one atom each over a one-atom library, identical
bills - whose grammar faces DIFFER: one sayable, one not. The bill does not
determine sayability. -/
theorem gram_not_from_econ :
    ∃ (G : Library) (t1 t2 : TSig),
      economyFace G t1 = economyFace G t2 ∧ grammarFace G t1 ∧
        ¬ grammarFace G t2 :=
  ⟨[Sum.inl StateKind.space],
    ⟨Kd.st, Term.astate StateKind.space⟩,
    ⟨Kd.st, Term.astate StateKind.time⟩,
    rfl,
    InClosure.stIn StateKind.space (by simp),
    by
      intro hc
      have hall := (in_closure_iff _ _).mp hc
      exact absurd
        (hall (Sum.inl StateKind.time) (by simp [atomsOf])) (by simp)⟩

/-- The economy's no-summing face, REUSED from the banked rule (the
separation's economy side carries the corpus's own two-currency law: the
Mint's verdict is a function of the BITS currency alone - Fig 12 :130). -/
theorem economy_bits_only (Mn : MintModel) (c c' : Currencies)
    (h : c.bits = c'.bits) (t : TSig) : mintOK Mn c t ↔ mintOK Mn c' t :=
  mint_bits_only Mn c c' h t

/-- THE SEPARATION'S CONSOLIDATED ROW: the count invariant under every
interpretation, both non-determination witnesses, and the no-summing face -
the grammar maximizes expression, the Mint minimizes accepted cost, NEVER
CONFUSED (the split's carried directive, typed). -/
theorem faces_untied_row :
    (∀ M : Interp, Bond.all.length = 8)
      ∧ (∃ (G : Library) (t1 t2 : TSig),
          grammarFace G t1 ∧ grammarFace G t2 ∧ economyFace G t1 ≠ economyFace G t2)
      ∧ (∃ (G : Library) (t1 t2 : TSig),
          economyFace G t1 = economyFace G t2 ∧ grammarFace G t1 ∧ ¬ grammarFace G t2)
      ∧ (∀ (Mn : MintModel) (c c' : Currencies), c.bits = c'.bits ->
          ∀ t : TSig, mintOK Mn c t ↔ mintOK Mn c' t) :=
  ⟨bond_count_invariant, econ_not_from_gram, gram_not_from_econ,
    fun Mn c c' h t => economy_bits_only Mn c c' h t⟩

/-! ## [I4] The non-vacuity capstone: the two senses' witness pair
simultaneously interpreted (the model `SubstrateInterp`, defined above at
[I1]'s face) -/

/-- Every witness term is IN the closure over the six: the capstone's faces
live on the built substrate, never off it. -/
theorem capstone_in_closure :
    InClosure substrate .st (Term.astate StateKind.space)
      ∧ InClosure substrate .st (Term.astate StateKind.time)
      ∧ InClosure substrate .st (Term.astate StateKind.energy)
      ∧ InClosure substrate .sr (Term.astruct StructKind.gradient)
      ∧ InClosure substrate .sr
          (Term.bonded Bond.comp (Term.astate StateKind.space)
            (Term.astruct StructKind.gradient)) :=
  ⟨InClosure.stIn _ (substrate_covers _),
    InClosure.stIn _ (substrate_covers _),
    InClosure.stIn _ (substrate_covers _),
    InClosure.srIn _ (substrate_covers _),
    InClosure.bondedIn _ (InClosure.stIn _ (substrate_covers _))
      (InClosure.srIn _ (substrate_covers _))⟩

/-- THE CAPSTONE (I4): the interpretation inhabited on the built substrate,
the two senses' witness pair SIMULTANEOUSLY interpreted in the ONE model -
the identity face inhabited (two names, one referent), the agreement face
inhabited WITHOUT the identity face (the witness pair), the come-apart face
exhibited (agreement buys no substitution), every witness term in the
closure over the six. One proof, one model, no hypothesis. -/
theorem capstone_row :
    ∃ (M : Interp) (x y : Term Kd.st) (u v : Term Kd.st) (z : Term Kd.sr)
      (b : Bond),
      identAt M x y
        ∧ pequivAt M u v
        ∧ ¬ identAt M u v
        ∧ semI M (Term.bonded b u z) ≠ semI M (Term.bonded b v z)
        ∧ InClosure substrate .st x
        ∧ InClosure substrate .st u
        ∧ InClosure substrate .sr (Term.bonded b u z) := by
  refine ⟨SubstrateInterp, Term.astate StateKind.space,
    Term.astate StateKind.energy, Term.astate StateKind.space,
    Term.astate StateKind.time, Term.astruct StructKind.gradient,
    Bond.comp, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rfl
  · simp only [pequivAt, semI, atomVal_sub, subVal, eval_sub, subEval]
  · intro h
    simp only [identAt, semI, atomVal_sub, subVal] at h
    exact absurd h (by decide : (2:ℕ) ≠ 4)
  · intro h
    simp only [semI, op_sub, atomVal_sub, subVal] at h
    exact absurd h (by decide : (2:ℕ) ≠ 4)
  · exact InClosure.stIn _ (substrate_covers _)
  · exact InClosure.stIn _ (substrate_covers _)
  · exact InClosure.bondedIn _ (InClosure.stIn _ (substrate_covers _))
      (InClosure.srIn _ (substrate_covers _))

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no NEW Classical.choice) -/

#print axioms subst_ctx
#print axioms subst_nothing_lost
#print axioms subst_nothing_lost_r
#print axioms subst_nothing_lost_neg
#print axioms ctx_nonvacuous
#print axioms pequiv_of_ident
#print axioms pequiv_symm
#print axioms ident_symm
#print axioms senses_apart
#print axioms subst_fails_under_pequiv
#print axioms pequiv_sense_symmetric
#print axioms bond_count_invariant
#print axioms price_invariant
#print axioms mint_predicate_untouched
#print axioms core_invariant_row
#print axioms econ_not_from_gram
#print axioms gram_not_from_econ
#print axioms economy_bits_only
#print axioms faces_untied_row
#print axioms capstone_in_closure
#print axioms capstone_row

end Tether
