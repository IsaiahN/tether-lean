import LeanReceipts.TetherCore
import LeanReceipts.AnchorGround
import LeanReceipts.RoleSeparation
import LeanReceipts.CompositionRow
import LeanReceipts.ReachFalls

/-!
# ReachFallsChain - THE REACH-FALLS CHAIN'S RESIDUAL (Run 1300's named next
moves, the corridor's Lean lane; this module is NEW, built beside the banked
TetherCore / AnchorGround / RoleSeparation / CompositionRow / NegActionsFace /
ReachFalls landings - nothing outside it is edited)

THE ONE QUESTION (the orchestrator's fire, carried verbatim): CAN THE
REACH-FALLS CHAIN'S THREE RESIDUAL FACES BUILD AT THE CORRIDOR'S STANDARD -
[1] the deep-sub-term enumeration [the fall at every composition depth
through the refused term]; [2] the run-level fold [the refusal's persistence
across an arbitrary ground-step sequence]; [3] DB2's settle-seam PRICED [the
promote map's relation to the refuse operation - priced, not built]?

MODE: grounded (the kernel settles every theorem below; the module is a
PROTOCOL object, never a complexity claim).

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build -
no lean/lake worker running (0 of the 4-lean cap); the six banked modules'
OLEANs fresh on disk at their stamped bytes (TetherCore 996,640 B,
AnchorGround 485,392 B, RoleSeparation 575,616 B, CompositionRow 66,696 B,
NegActionsFace 75,184 B, ReachFalls 114,984 B). The three faces' existing
coverage searched in the built modules: ReachFalls.lean prices BOTH follow-on
faces in its scope lines (RF-D2: the deep sub-term enumeration - "prices as a
follow-on; the direct grade is where the fall is derived"; RF-D4: the
run-level fold - "priced, not built - the single-step persistence is what
the fold would compose over, named so it cannot be silently assumed") and
banks the single-step stock the two builds extend: `Refused`, `Standing`,
`refused_here`, `standing_removed`, `mintOKr`, `mint_refuses_downstream`,
`refused_persists`, `refused_persists_ground`, `reach_falls`.
TetherCore's DB2 block prices the settle-seam ("composing OVER a settled
molecule needs a promote map Term k -> Atom k, which is a Layer-2 seam
decision, parked"). The seam's source content, verbatim: Seat Map :194
"Settling is necessary for a term to be composed over and it is not
sufficient. A term is settled when the ground pays for it; it is usable when
something can compose over it ... So a record that grows is not a reach that
grows"; Seat Map :188 "The refused claim keeps its place in the record and
loses its standing to be composed over ... a refused claim cannot cycle back
without new growth"; Fig 12 :104-106 "A settled molecule becomes an atom for
whatever composes over it ... Nothing composes over what was never admitted
as a part"; Fig 6 :44-46 "a term cannot cycle in and out, because the
refusal never leaves the record". THE GAP: nothing in the built modules
builds the depth face, the fold face, or the seam's pricing - this module is
that build + that pricing.

THE PRE-REGISTRATION (C2, frozen before the build):
- [FACE 1 THE DEEP-SUB-TERM ENUMERATION] the theorem: for ANY composition
  depth d, the compositions THROUGH the refused term at depth d have their
  standing removed. The form: the occurrence relation `Occurs kt ks t s`
  (s occurs in t, at any depth, through either operand of a bond or through
  a negation; the depth of an occurrence is its derivation's length, so the
  relation ranges over EVERY composition depth) + the deep refusal face
  `RefusedDeep r t` (t refused, or some sub-term of t refused) + the deep
  standing `StandingDeep r t := ¬ RefusedDeep r t` + the deep Mint face
  `mintOKrd` (the built Mint predicate + the DEEP standing guard on the
  operand). The theorem: after the refuse route, ANY operand through which
  the refused term occurs - at depth 0, 1, 2, ... - loses its deep standing,
  so the Mint refuses the composition over it. DERIVED BY INDUCTION on the
  occurrence (the depth induction: the single-step face is the base, the
  bond cases are the step), never stipulated.
- [FACE 2 THE RUN-LEVEL FOLD] the theorem: `Refused r t` composed over an
  ARBITRARY `List (word × entry)` of ground steps at any anchor - the
  refusal's persistence is invariant under any sequence of accept/refuse
  transitions after it (each step's anchor answer is yes, no or refuse, and
  the fold never reads the answers: only the non-deletion face is consumed).
  DERIVED by list induction composing the banked `groundStep_preserves`,
  never stipulated. The co-face: the DEEP refusal persists across the run
  the same way (faces 1 + 2 composed).
- [FACE 3 DB2'S SETTLE-SEAM PRICED] the promote map's relation to the
  refuse operation: the two transitions' seam (SETTLE admits to
  composition-over via the promote map; REFUSE removes standing). PRICED,
  NOT BUILT (RC-F2: no promote map is defined, no atom universe is
  extended). The pricing's built evidence, four faces:
  [i] the seam is REAL: the library-grade closure and the record-grade
      refusal come apart on one library (the promote gate is not derivable
      from either side alone);
  [ii] the refusal's reach is SIGNATURE-EXACT: it reaches only the refused
      term's signature (and its sub-terms, by face 1) - a DIFFERENT
      signature does not inherit the refusal from the record alone;
  [iii] THE BYPASS WITNESS (the pricing's central built point): a record
      refusing one term, and a DIFFERENT atom-grade operand, on which the
      deep standing HOLDS and the Mint ADMITS the composition at the
      refuse-route output - so a promote map that carried a settled
      molecule to a fresh atom-grade signature WITHOUT reading the record
      would re-admit what the refusal removed the standing of. The
      orchestrator's question - "the promote ACCEPTS a claim the refuse
      refused?" - is answered BY THE WITNESS: it would, exactly when the
      promotion does not carry the refusal forward;
  [iv] the fold binds any resolution: the refusal persists across any run
      (face 2), so the no-cycling law (Fig 6 :44-46; Seat Map :188) holds
      only if the promote gate READS THE RECORD - the standing conjunct
      crossing the seam. THE OBLIGATION'S PRICE: Layer 2's promote gate
      adds the standing conjunct to its domain (the promoted atom carries
      its originating term's refusal), an extension of the SAME standing
      guard faces 1 and 2 extend - priced SMALL, named, never built here.

THE FALSIFIERS, ARMED:
- RC-F1: a face stipulated - REFUSED BY CONSTRUCTION: the deep face is
  DERIVED by induction on the occurrence relation (the depth induction; the
  base case is the banked single-step face, never restipulated), the fold is
  DERIVED by list induction over the banked non-deletion face, and every
  banked theorem is probed by `#print axioms` at the end of this file. No
  axiom, no assumption about rightness enters any theorem (the fall stays
  independent of rightness, ReachFalls' banked face, untouched).
- RC-F2: the seam built without pricing - REFUSED BY CONSTRUCTION: no
  promote map is defined anywhere in this module; no atom universe is
  extended; DB2 stays parked. The seam's deliverables are the pricing
  witnesses (separation, signature-exactness, bypass, fold constraint) and
  the obligation's price statement - the promote map itself is Layer 2's
  remaining obligation, untouched.
- RC-F3: the modules patched outside the lane - REFUSED: this module is
  NEW; TetherCore / AnchorGround / RoleSeparation / CompositionRow /
  NegActionsFace / ReachFalls are byte-untouched (the extension is by
  import and new definitions only); no existing watson_* file is edited.

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the deep face is built at the TERM-OCCURRENCE grade (the
occurrence relation is structural; a bounded-depth index is not needed
because every occurrence has a finite derivation and the induction covers
all of them); the run-level fold is built at the RECORD grade over the
built `groundStep` (the machine-grade run, AnchorGround's `runFrom`, is a
different grade, untouched); the seam is PRICED not built (the promote map,
the atom-universe extension and the admission face stay Layer 2's
obligations - RF-D5's discipline carried: StandingDeep is the REMOVAL face
extended through occurrence, never the admission face); the record enters
the Mint ONLY through the standing guard (the three guards and the bargain
reuse TetherCore's model untouched); the kernel's rightness is NOT
certified for ANY kernel model; which ground the anchor instantiates stays
outside by construction; the pricing's factors are per-instance
constructive witnesses, never measured claims about the world.
[Run 1343: These are the arrangement's proof that it has an outside. - the kernel-unreachable faces are not defects but the arrangement's own law: no seat checks itself; the boundary drawn as types.]

BUILD-TIME DECISIONS NAMED (each reversible):
- RC-D1: the occurrence relation carries BOTH kind indices explicitly
  (`Occurs kt ks t s`: s occurs in t) so the sub-term's kind is free of the
  container's recursion - the transitivity and the atom-collapse lemma both
  need the sub-kind independent (a bonded arrangement's sub-terms have
  kinds of BOTH alternating kinds).
- RC-D2: `RefusedDeep` keeps the banked direct face as an EXPLICIT
  disjunct (Refused r t ∨ ∃ sub-term refused), so the single-step form is
  visible as the base case and `RefusedDeep` degenerates to `Refused` on
  refusal-free-depth occurrences by the Or.inl route.
- RC-D3: the deep Mint face `mintOKrd` reuses the built `mintOK` UNTOUCHED
  and swaps ONLY the standing conjunct to the deep face - the record enters
  the Mint through the standing guard exactly as in ReachFalls (RF-D3's
  discipline, carried), so the closure stays record-blind by construction.
- RC-D4: the run's step type is `(word, entry)` pairs folded with the
  built `groundStep` at a FIXED anchor - one anchor per run (a run consults
  one ground); the fold's invariance is over the STEPS (their length,
  entries and anchor answers), never over the anchor.
- RC-D5: the seam's pricing witnesses are CONSTRUCTED instances
  (substrate-valued libraries, concrete records and models), per-model and
  per-instance (RS-F1's discipline carried): the pricing exhibits the seam's
  shape, never a general claim about promote maps.
-/

namespace Tether

/-! ## FACE 1 - the deep-sub-term enumeration: the occurrence grammar (RC-D1) -/

/-- The sub-term occurrence relation (the deep face's grammar): `s` occurs
in `t`. Both kind indices are explicit; the SUB's kind is free of the
container's recursion (a bonded arrangement's sub-terms carry kinds of BOTH
alternating kinds, and a negation preserves the kind). The depth of an
occurrence is its derivation's length: `here` is depth 0, each bond/neg
constructor adds one - so the relation ranges over EVERY composition depth
(RF-D2's priced face, built here). -/
inductive Occurs : (kt ks : Kd) -> Term kt -> Term ks -> Prop
  | here (k : Kd) (t : Term k) : Occurs k k t t
  | bondL (b : Bond) {k : Kd} (x : Term k) (y : Term (Kd.other k))
      {ks : Kd} {s : Term ks} (h : Occurs k ks x s) :
      Occurs (Kd.other k) ks (Term.bonded b x y) s
  | bondR (b : Bond) {k : Kd} (x : Term k) (y : Term (Kd.other k))
      {ks : Kd} {s : Term ks} (h : Occurs (Kd.other k) ks y s) :
      Occurs (Kd.other k) ks (Term.bonded b x y) s
  | throughNeg {k : Kd} (x : Term k) {ks : Kd} {s : Term ks}
      (h : Occurs k ks x s) : Occurs k ks (Term.neg x) s

/-- The occurrence relation at the kind-tagged grade (the record's entries
bear `TSig` terms). -/
abbrev OccursS (t s : TSig) : Prop := Occurs t.1 s.1 t.2 s.2

/-- The occurrence relation is TRANSITIVE: a sub-term of a sub-term is a
sub-term (the depth induction's step face, derived by induction on the
outer occurrence). -/
theorem occurs_trans {a b c : Kd} {t : Term a} {s : Term b} {u : Term c}
    (h1 : Occurs a b t s) (h2 : Occurs b c s u) : Occurs a c t u := by
  induction h1 with
  | here _ _ => exact h2
  | bondL b x y _ ih => exact Occurs.bondL b x y (ih h2)
  | bondR b x y _ ih => exact Occurs.bondR b x y (ih h2)
  | throughNeg x _ ih => exact Occurs.throughNeg x (ih h2)

theorem occursS_trans {t s u : TSig} (h1 : OccursS t s) (h2 : OccursS s u) :
    OccursS t u :=
  occurs_trans h1 h2

/-- An ATOM has no proper sub-terms: an occurrence INTO an atom collapses to
the atom itself (the deep face's atom-collapse lemma; `ha` excludes the
bonded and negation shapes, leaving the two atom constructors, whose only
occurrence constructor is `here`). Stated at the kind-tagged grade, where
the equality is well-typed for every kind pair. DERIVED by induction on the
occurrence (the four constructor cases; the three non-here cases are
refused by `ha` directly, since their container is bonded or negated). -/
theorem occurs_of_atom {kt ks : Kd} {a : Term kt} {u : Term ks}
    (ha : Term.atomCode a ≠ none) (h : Occurs kt ks a u) :
    (⟨ks, u⟩ : TSig) = (⟨kt, a⟩ : TSig) := by
  induction h with
  | here _ _ => rfl
  | bondL _ _ _ _ _ => exact absurd rfl ha
  | bondR _ _ _ _ _ => exact absurd rfl ha
  | throughNeg _ _ _ => exact absurd rfl ha

/-- The zero-depth occurrence: the term itself. -/
theorem OccursS.refl (t : TSig) : OccursS t t := Occurs.here t.1 t.2

/-! ## FACE 1 - the deep refusal and standing faces (RC-D2) -/

/-- THE DEEP REFUSAL FACE (RC-D2): the term `t` is refused-through in
record `r` iff `t` itself is refused there (the banked direct face, the
EXPLICIT base disjunct) or SOME sub-term of `t` is refused there (the
depth face). One face, the base visible. -/
def RefusedDeep (r : Record) (t : TSig) : Prop :=
  Refused r t ∨ ∃ s : TSig, OccursS t s ∧ Refused r s

/-- THE DEEP STANDING (RF-D5's discipline, carried): the deep removal face
ONLY - `¬ RefusedDeep`. The admission face ("nothing composes over what was
never admitted as a part", Fig 12 :106) stays at DB2's settle-seam pricing,
never silently merged. -/
def StandingDeep (r : Record) (t : TSig) : Prop := ¬ RefusedDeep r t

/-- The deep face is MONOTONE up the occurrence tree: if a refused term
occurs in `t`, the refusal is refused-through in `t` (the transitivity
composed with the witness). -/
theorem refusedDeep_mono (r : Record) {t s : TSig} (hocc : OccursS t s)
    (h : RefusedDeep r s) : RefusedDeep r t := by
  rcases h with href | ⟨s', hs', hr⟩
  · exact Or.inr ⟨s, hocc, href⟩
  · exact Or.inr ⟨s', occursS_trans hocc hs', hr⟩

/-- The deep face EXTENDS the banked direct face: a refused term is
refused-through (the Or.inl route - the base case is the banked face,
never restipulated). -/
theorem refusedDeep_of_refused (r : Record) (t : TSig) (h : Refused r t) :
    RefusedDeep r t := Or.inl h

/-- THE DEEP STANDING EXTENDS THE BANKED STANDING downward: deep standing
implies the banked standing (a fortiori, the direct face is a disjunct of
the deep face). -/
theorem standing_of_standingDeep (r : Record) (t : TSig)
    (h : StandingDeep r t) : Standing r t := fun href => h (Or.inl href)

/-- THE DEEP FACE'S DERIVATION (FACE 1's central induction): if the refused
claim's term occurs in `t` at ANY depth, then after the refuse route `t` is
refused-through. DERIVED by induction on the occurrence (the depth
induction): the base case is the banked `refused_here` (the single-step
face), the bond/negation cases compose the monotonicity - no axiom, no
assumption (RC-F1). -/
theorem refusedDeep_after_refuse_gen (r : Record) (e : Entry) {kt ks : Kd}
    (t : Term kt) (s : Term ks) (hocc : Occurs kt ks t s)
    (hs : Refused (refuseEntry r e) ⟨ks, s⟩) :
    RefusedDeep (refuseEntry r e) ⟨kt, t⟩ := by
  induction hocc with
  | here _ _ => exact Or.inl hs
  | @bondL b k x y _ _ hsub ih =>
      exact refusedDeep_mono (refuseEntry r e)
        (show OccursS ⟨Kd.other k, Term.bonded b x y⟩ ⟨k, x⟩ from
          Occurs.bondL b x y (Occurs.here k x)) (ih hs)
  | @bondR b k x y _ _ hsub ih =>
      exact refusedDeep_mono (refuseEntry r e)
        (show OccursS ⟨Kd.other k, Term.bonded b x y⟩ ⟨Kd.other k, y⟩ from
          Occurs.bondR b x y (Occurs.here (Kd.other k) y)) (ih hs)
  | @throughNeg k x _ _ hsub ih =>
      exact refusedDeep_mono (refuseEntry r e)
        (show OccursS ⟨k, Term.neg x⟩ ⟨k, x⟩ from
          Occurs.throughNeg x (Occurs.here k x)) (ih hs)

/-- FACE 1, THE DEEP-SUB-TERM ENUMERATION (the theorem): for ANY composition
depth, the compositions THROUGH the refused term have their standing
removed - after the refuse route, ANY term through which the refused claim
occurs (at depth 0, 1, 2, ...) is refused-through in the route's output.
The depth-0 case IS the banked `refused_here` (composed over, below). -/
theorem refusedDeep_after_refuse (r : Record) (e : Entry) (t : TSig)
    (hocc : OccursS t e.term) : RefusedDeep (refuseEntry r e) t :=
  refusedDeep_after_refuse_gen r e t.2 e.term.2 hocc (refused_here r e)

/-- THE DEEP FACE'S BASE IS THE BANKED SINGLE-STEP FACE (RC-F1): at the
zero-depth occurrence the deep theorem returns exactly the banked
`refused_here`'s face, via the Or.inl route - the single-step reach_falls
is the induction's base, composed over, never restipulated. -/
theorem deep_base_single_step (r : Record) (e : Entry) :
    refusedDeep_after_refuse r e e.term (OccursS.refl e.term) =
      Or.inl (refused_here r e) := rfl

/-- THE DEEP MINT FACE (RC-D3): the built Mint predicate UNTOUCHED plus the
DEEP standing guard on the operand composed over - the record enters ONLY
through the standing guard, exactly as in ReachFalls (RF-D3's discipline,
carried; the closure stays record-blind by construction). -/
def mintOKrd (r : Record) (M : MintModel) (cur : Currencies) (x : TSig)
    (d : TSig) : Prop :=
  mintOK M cur d ∧ StandingDeep r x

/-- FACE 1, THE DEEP FALL (the theorem): after the refuse route, the Mint
refuses EVERY composition over an operand through which the refused claim
occurs - at EVERY depth. The single-step `mint_refuses_downstream` (banked)
is the depth-0 instance. -/
theorem mint_refuses_deep (r : Record) (e : Entry) (M : MintModel)
    (cur : Currencies) (x d : TSig) (hocc : OccursS x e.term) :
    ¬ mintOKrd (refuseEntry r e) M cur x d :=
  fun h => h.2 (refusedDeep_after_refuse r e x hocc)

/-- The depth-2 WITNESS: the composition THROUGH the refused term at depth
2 - bonded over the depth-1 arrangement's first operand - is enumerated by
the deep face: the refused term occurs in the depth-2 operand through the
two bondL steps, so the deep fall fires at depth 2 exactly as the banked
single-step face fired at depth 1. -/
theorem deep_depth2_witness (r : Record) (e : Entry) (M : MintModel)
    (cur : Currencies) (b1 : Bond) (y1 : Term (Kd.other e.term.1))
    (b2 : Bond) (y2 : Term (Kd.other (Kd.other e.term.1))) (d : TSig) :
    ¬ mintOKrd (refuseEntry r e) M cur
        (⟨Kd.other (Kd.other e.term.1),
            Term.bonded b2 (Term.bonded b1 e.term.2 y1) y2⟩ : TSig) d :=
  mint_refuses_deep r e M cur _ d
    (show OccursS
        ⟨Kd.other (Kd.other e.term.1),
          Term.bonded b2 (Term.bonded b1 e.term.2 y1) y2⟩ e.term from
      occursS_trans
        (show OccursS
            ⟨Kd.other (Kd.other e.term.1),
              Term.bonded b2 (Term.bonded b1 e.term.2 y1) y2⟩
            ⟨Kd.other e.term.1, Term.bonded b1 e.term.2 y1⟩ from
          Occurs.bondL b2 (Term.bonded b1 e.term.2 y1) y2
            (Occurs.here (Kd.other e.term.1) (Term.bonded b1 e.term.2 y1)))
        (show OccursS ⟨Kd.other e.term.1, Term.bonded b1 e.term.2 y1⟩ e.term from
          Occurs.bondL b1 e.term.2 y1 (Occurs.here e.term.1 e.term.2)))

/-- The deep standing for an ATOM-grade operand is the banked standing:
an atom's only occurrence is itself, so the deep face collapses to the
direct face (the atom-collapse lemma composed with the banked face). -/
theorem standingDeep_atom (r : Record) (t : TSig)
    (ha : Term.atomCode t.2 ≠ none) (h : Standing r t) : StandingDeep r t := by
  intro hd
  rcases hd with href | ⟨u, hu, hur⟩
  · exact h href
  · obtain hue : u = t := occurs_of_atom ha hu
    rw [hue] at hur
    exact h hur

/-! ## FACE 2 - the run-level fold: the refusal persists across any
ground-step sequence (RC-D4) -/

/-- A RUN of ground steps at a fixed anchor: a list of (query word, entry)
pairs folded over the built `groundStep`. One anchor per run (a run
consults one ground); the fold's invariance is over the STEPS - their
length, their entries and the anchor's answers (yes, no or refuse, each
step's answer never read by the theorem). -/
def groundRun (r : Record) {Sigma : Type} (O : Anchor Sigma)
    (steps : List (List Sigma × Entry)) : Record :=
  steps.foldl (fun acc p => groundStep acc p.2 O p.1) r

/-- FACE 2, THE RUN-LEVEL FOLD (the theorem): the refusal's persistence
composed over an ARBITRARY list of ground steps - the refusal is invariant
under any sequence of accept/refuse transitions after it, whatever the
anchor answers at each step. DERIVED by list induction composing the banked
`groundStep_preserves` (the non-deletion face is the only machinery used at
each step; RC-F1). -/
theorem refused_persists_run (r : Record) {Sigma : Type} (O : Anchor Sigma)
    (steps : List (List Sigma × Entry)) (t : TSig) (h : Refused r t) :
    Refused (groundRun r O steps) t := by
  induction steps generalizing r with
  | nil => exact h
  | cons p steps ih =>
      have hrun : groundRun r O (p :: steps) =
          groundRun (groundStep r p.2 O p.1) O steps := rfl
      obtain ⟨e', he', ho, ht⟩ := h
      rw [hrun]
      exact ih (groundStep r p.2 O p.1)
        ⟨e', groundStep_preserves r p.2 e' O p.1 he', ho, ht⟩

/-- The co-face (faces 1 + 2 composed, derived never stipulated): the DEEP
refusal persists across any run of ground steps the same way - the deep
face's two disjuncts each persist by the fold's non-deletion machinery. -/
theorem refusedDeep_persists_run (r : Record) {Sigma : Type} (O : Anchor Sigma)
    (steps : List (List Sigma × Entry)) (t : TSig) (h : RefusedDeep r t) :
    RefusedDeep (groundRun r O steps) t := by
  rcases h with href | ⟨s, hs, hr⟩
  · exact Or.inl (refused_persists_run r O steps t href)
  · exact Or.inr ⟨s, hs, refused_persists_run r O steps s hr⟩

/-- The single-step face of the fold, at the deep grade: the deep refusal
persists under ANY single anchor route (composed with the banked
`groundStep_preserves`, the fold's induction base at the record grade).
First the arbitrary-term single-step persistence the fold's base needs
(the banked `refused_persists_ground` is stated at the stepped entry's own
term; the fold's base needs it for ANY refused term - same machinery). -/
theorem refused_persists_groundStep (r : Record) (e'' : Entry) {Sigma : Type}
    (O : Anchor Sigma) (w : List Sigma) (t : TSig) (h : Refused r t) :
    Refused (groundStep r e'' O w) t := by
  obtain ⟨e', he', ho, ht⟩ := h
  exact ⟨e', groundStep_preserves r e'' e' O w he', ho, ht⟩

theorem refusedDeep_persists_ground (r : Record) (e'' : Entry) {Sigma : Type}
    (O : Anchor Sigma) (w : List Sigma) (t : TSig) (h : RefusedDeep r t) :
    RefusedDeep (groundStep r e'' O w) t := by
  rcases h with ⟨e', he', ho, ht⟩ | ⟨s, hs, hr⟩
  · exact Or.inl ⟨e', groundStep_preserves r e'' e' O w he', ho, ht⟩
  · exact Or.inr ⟨s, hs, refused_persists_groundStep r e'' O w s hr⟩

/-! ## FACE 3 - DB2's settle-seam PRICED, not built (RC-F2) -/

/-- THE SEAM IS REAL: the library-grade closure and the record-grade
refusal come apart ON ONE LIBRARY - the same `substrate` library carries
the term inside the closure in both records while the refusal differs, so
the promote gate's decision is not derivable from either side alone (the
promote map, DB2's parked object, reads a seam whose two sides are separate
quantities: Fig 6 :43's "the closure and the reach are two quantities"). -/
theorem seam_grades_separate :
    ∃ (G : Library) (r1 r2 : Record) (t : TSig),
      InClosure G t.1 t.2 ∧ Refused r1 t ∧ ¬ Refused r2 t := by
  refine ⟨substrate, [⟨⟨.st, Term.astate StateKind.space⟩, .refused, 0⟩], [],
    ⟨.st, Term.astate StateKind.space⟩,
    InClosure.stIn StateKind.space (substrate_covers _), ?_, ?_⟩
  · exact ⟨⟨⟨.st, Term.astate StateKind.space⟩, .refused, 0⟩, List.mem_cons_self,
      rfl, rfl⟩
  · rintro ⟨_, he', _, _⟩
    exact absurd he' List.not_mem_nil

/-- THE REFUSAL'S REACH IS SIGNATURE-EXACT: the record-grade refusal
reaches ONLY the refused term's signature - an entry bearing a DIFFERENT
signature does not make that signature refused (the refusal is a
term-graded membership face, never a diffuse effect). -/
theorem seam_refusal_reaches_only_the_term (r : Record) (e : Entry) (s : TSig)
    (hs : ∀ e' ∈ refuseEntry r e, e'.term ≠ s) : ¬ Refused (refuseEntry r e) s := by
  rintro ⟨e', he', _, htu⟩
  exact hs e' he' htu

/-- THE SIGNATURE-EXACTNESS AT THE DEEP GRADE: for an ATOM-grade operand,
the refuse route leaves the deep standing INTACT exactly when no entry of
the route's output bears the operand's signature (the atom's only sub-term
is itself, by the atom-collapse lemma - so the deep face adds nothing
beyond the signature check). -/
theorem seam_refusal_reaches_only_the_term_deep (r : Record) (e : Entry)
    (s : TSig) (hs : ∀ e' ∈ refuseEntry r e, e'.term ≠ s)
    (hatom : Term.atomCode s.2 ≠ none) : StandingDeep (refuseEntry r e) s := by
  intro hd
  rcases hd with ⟨e', he', _, htu⟩ | ⟨u, hu, hur⟩
  · exact hs e' he' htu
  · rcases hur with ⟨e', he', _, htu⟩
    obtain hue : u = s := occurs_of_atom hatom hu
    exact hs e' he' (by rw [htu]; exact hue)

/-- The refuse-route output of the empty record holds exactly one entry:
the refusal of the claim (the witness's record face, exact). -/
theorem refuseEntry_nil_eq (e : Entry) :
    refuseEntry ([] : Record) e = [refusedOf e] := rfl

/-- The bypass witness's refused claim: a minted entry bearing the state
atom space (a named definition so every reduction below is computable). -/
def bypassEntry : Entry := ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩

/-- THE BYPASS WITNESS (the pricing's central built point, RC-D5): a
record refusing one term, and a DIFFERENT atom-grade operand, on which the
deep standing HOLDS and the built Mint ADMITS the composition at the
refuse-route output - the three guards, the bargain AND the deep standing
all pass while the refusal sits in the record. This is the seam's shape:
a promote map that carried a settled molecule to a fresh atom-grade
signature WITHOUT reading the record would re-admit compositions over it
even though the originating claim's refusal is in the record. The
orchestrator's question - "the promote ACCEPTS a claim the refuse
refused?" - is answered BY THIS WITNESS: it would, exactly when the
promotion does not carry the refusal forward. The promote map itself is
NOT built (RC-F2): the witness prices the obligation, it does not build
the map. -/
theorem seam_bypass_witness :
    ∃ (r : Record) (e : Entry) (t' : TSig) (M : MintModel) (cur : Currencies)
      (d : TSig),
      Refused (refuseEntry r e) e.term
        ∧ ¬ Refused (refuseEntry r e) t'
        ∧ mintOK M cur d
        ∧ StandingDeep (refuseEntry r e) t' := by
  refine ⟨[], bypassEntry, ⟨.sr, Term.astruct StructKind.spectrum⟩,
    ⟨substrate, [1], fun _ => 0, 100, 0⟩, ⟨100, 0⟩,
    ⟨.st, Term.bonded Bond.conj (Term.astruct StructKind.spectrum)
      (Term.astate StateKind.time)⟩, ?_, ?_, ?_, ?_⟩
  · -- [1] the refusal IS in the record, bearing the claim's own term
    refine ⟨refusedOf bypassEntry, ?_, rfl, rfl⟩
    rw [refuseEntry_nil_eq]
    exact List.mem_singleton.mpr rfl
  · -- [2] a DIFFERENT signature does not inherit the refusal
    rintro ⟨e', he', _, htu⟩
    have hmem : e' = refusedOf bypassEntry := by
      rw [refuseEntry_nil_eq] at he'
      exact List.mem_singleton.mp he'
    rw [hmem] at htu
    simp [refusedOf, bypassEntry] at htu
  · -- [3] the built Mint ADMITS the composition over the different operand
    refine ⟨⟨0, by decide⟩, ?_, ?_, ⟨100, rfl, by decide⟩⟩
    · intro a ha
      simp only [atomsOf, List.mem_append, List.mem_singleton] at ha
      rcases ha with ha | ha
      · rw [ha]; exact substrate_covers _
      · rw [ha]; exact substrate_covers _
    · rfl
  · -- [4] the DEEP standing holds on the different operand at the output
    exact seam_refusal_reaches_only_the_term_deep [] bypassEntry
      ⟨.sr, Term.astruct StructKind.spectrum⟩
      (by
        intro e' he''
        rw [refuseEntry_nil_eq] at he''
        rw [List.mem_singleton.mp he'']
        intro hcon
        simp [refusedOf, bypassEntry] at hcon)
      (by decide)

/-- THE SETTLE-SEAM PRICED (DB2, Layer 2's remaining obligation, PRICED NOT
BUILT - the consolidated pricing theorem): the seam's face is REAL (the two
grades separate on one library), the refusal's reach is SIGNATURE-EXACT at
both grades, a record-blind promotion WOULD re-admit a refused claim's
compositions (the bypass witness - the seam's danger, exhibited), and the
FOLD BINDS any resolution: the refusal persists across any run of ground
steps, so the no-cycling law (Fig 6 :44-46; Seat Map :188) holds only if
the promote gate READS THE RECORD - the standing conjunct crossing the
seam. THE OBLIGATION'S PRICE: Layer 2's promote gate adds the standing
conjunct to its domain (the promoted atom carries its originating term's
refusal), an extension of the SAME standing guard faces 1 and 2 extend -
priced SMALL, named here, built NEVER in this module (RC-F2). -/
theorem settle_seam_priced :
    (∃ (G : Library) (r1 r2 : Record) (t : TSig),
        InClosure G t.1 t.2 ∧ Refused r1 t ∧ ¬ Refused r2 t)
      ∧ (∀ (r : Record) (e : Entry) (s : TSig),
          (∀ e' ∈ refuseEntry r e, e'.term ≠ s) →
            Term.atomCode s.2 ≠ none → StandingDeep (refuseEntry r e) s)
      ∧ (∃ (r : Record) (e : Entry) (t' : TSig) (M : MintModel)
          (cur : Currencies) (d : TSig),
          Refused (refuseEntry r e) e.term ∧ ¬ Refused (refuseEntry r e) t'
            ∧ mintOK M cur d ∧ StandingDeep (refuseEntry r e) t')
      ∧ (∀ (r : Record) {Sigma : Type} (O : Anchor Sigma)
          (steps : List (List Sigma × Entry)) (t : TSig),
          Refused r t → Refused (groundRun r O steps) t) :=
  ⟨seam_grades_separate, seam_refusal_reaches_only_the_term_deep,
    seam_bypass_witness, refused_persists_run⟩

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms occurs_trans
#print axioms occurs_of_atom
#print axioms refusedDeep_mono
#print axioms refusedDeep_of_refused
#print axioms standing_of_standingDeep
#print axioms refusedDeep_after_refuse_gen
#print axioms refusedDeep_after_refuse
#print axioms deep_base_single_step
#print axioms mint_refuses_deep
#print axioms deep_depth2_witness
#print axioms standingDeep_atom
#print axioms refused_persists_run
#print axioms refusedDeep_persists_run
#print axioms refused_persists_groundStep
#print axioms refusedDeep_persists_ground
#print axioms refuseEntry_nil_eq
#print axioms bypassEntry
#print axioms seam_grades_separate
#print axioms seam_refusal_reaches_only_the_term
#print axioms seam_refusal_reaches_only_the_term_deep
#print axioms seam_bypass_witness
#print axioms settle_seam_priced

end Tether
