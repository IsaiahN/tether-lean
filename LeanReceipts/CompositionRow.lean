import LeanReceipts.TetherCore
import LeanReceipts.AnchorGround
import LeanReceipts.RoleSeparation

/-!
# CompositionRow - THE COMPOSITION ROW (Run 1297's named next move, BUILD 1)
(the corridor's Lean lane; this module is NEW, built beside the banked
TetherCore / AnchorGround / RoleSeparation landings - nothing outside it
is edited)

THE ONE QUESTION (the orchestrator's order, carried verbatim): DOES THE
REFUSE-ROUTE'S COMPOSITION PRESERVE BOTH FACES - the refuse appends
[provenance persists] AND the rightness face stays externally stated [the
kernel's verdict on the refused claim is NOT derivable from the appended
record] - the composition row's theorem at the corridor's standard.

MODE: grounded (the kernel settles every instance below; the module is a
PROTOCOL object, never a complexity claim).

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build -
no lean/lake worker running (0 of the 4-lean cap; UP-CB-2b co-resident is
not a lean lane); the three banked modules' OLEANs fresh on disk
(TetherCore 996640 B, AnchorGround 485392 B, RoleSeparation 575616 B,
Run 1297's stamped bytes). The row's governing faces REUSED verbatim:
AnchorGround's `groundStep` routes yes -> acceptEntry, no-or-refuse ->
refuseEntry, with `groundStep_preserves` (non-deletion under BOTH routes)
and `groundStep_refused_of_ne_yes` (the refuse route appends a refusal
entry); RoleSeparation's `provenance_persists` (the lineage survives both
record transitions) and `verdict_record_blind` (the kernel's verdict type
takes NO record input: rightness is not a function of the lineage data,
RS-F2's typed face). The figures: Fig 10 :65-66 "Provenance shows a ruling
was reached legitimately. It never shows it was right: the ground does
that."; Fig 6 :42-46 "What is recorded only grows. What is reachable is
derived, and it can fall."; Formula step 4 (stamped with origin and seq).

THE PRE-REGISTRATION (C2, frozen before the build):
- THE ROW'S THREE CONJUNCTS at the refuse route (O w =/= .yes):
  [1] provenance persists: every entry provenanced in r stays provenanced
      in the refuse-route output (the refuse appends; nothing deleted);
  [2] the refusal recorded: the refusal entry itself is provenanced in
      the output (the refusal is IN the record, never a silent drop);
  [3] the rightness face externally stated: for every kernel and every
      entry, the rightness face on the output equals the rightness face
      on the input - the composition cannot move it, because the verdict
      never reads the record. Rightness stays a parameter supplied from
      OUTSIDE; the appended record never derives it.
- THE DIVERGENCE FACE: a witness reached THROUGH the refuse route on
  which both faces hold and come apart - the refused claim is provenanced
  (the refusal recorded) AND not right (under the externally supplied
  refusing kernel). Fig 10 :65-66 as a built point on the refuse route.

THE FALSIFIERS, ARMED:
- CR-F1: the composition row overreaching [the rightness face's
  externality is the built face - the row composes, never certifies] -
  REFUSED BY CONSTRUCTION: no conjunct asserts any kernel's verdict is
  true or false; conjunct [3] states record-blindness (the verdict's
  value is unchanged across the composition), and the divergence witness
  takes the kernel as a free parameter. The row composes the faces; the
  ground alone certifies rightness (a gate is not the ground).
- CR-F2: the actions-face price claimed as a bits face - NOT THIS
  MODULE'S CLAIM: the two currencies never sum (Fig 12 :130; Run 1258's
  mint_bits_only); the pricing lives in NegActionsFace.lean (BUILD 2),
  which enforces the no-summing type rule.
- CR-F3: the pricing guessed - NOT THIS MODULE'S CLAIM: E3's measured
  price form (Run 1279: Bill(n) = Population(n) x ProbesPerCarrier(n),
  both factors measured, the per-carrier term price-bearing) is cited in
  NegActionsFace.lean and never invented here.

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the kernel's rightness is NOT certified for ANY kernel
model - the external verdict stays external (RoleSeparation's scope line,
carried); which ground the anchor instantiates stays outside by
construction (Run 1296 GAP 5's remainder); the row is per-model (RS-F1's
discipline: a constructed witness, never a general unprovability claim);
the reach-falls theorem (what the refusal removes the standing of) prices
MID and is NOT built here (TetherCore's T2.9 remainder, untouched).
[Run 1343: These are the arrangement's proof that it has an outside. - the kernel-unreachable faces are not defects but the arrangement's own law: no seat checks itself; the boundary drawn as types.]
-/

namespace Tether

/-! ## The refuse route at the composition face -/

/-- The refuse entry: the claim's own entry re-stamped as refused (the
appended face of REFUSE; TetherCore's `refuseEntry` appends exactly
this). -/
def refusedOf (e : Entry) : Entry := { e with origin := Origin.refused }

/-- The refuse route IS the append-only refusal transition: the anchor's
no-or-refuse routes to `refuseEntry` (AnchorGround's face, restated as
the row's route lemma). -/
theorem groundStep_refuse_route (r : Record) (e : Entry) {Sigma : Type}
    (O : Anchor Sigma) (w : List Sigma) (h : O w ≠ AnchorAns.yes) :
    groundStep r e O w = refuseEntry r e :=
  groundStep_refused_of_ne_yes r e O w h

/-! ## The provenance face: the refuse appends -/

/-- CONJUNCT [1]: provenance persists under the refuse route - the
refusal appends and nothing is deleted, so every entry provenanced in the
input record stays provenanced in the output (AnchorGround's
`groundStep_preserves` composed at the refuse route; the core's
non-deletion face, Fig 6 :42-46). -/
theorem refuse_route_provenance_persists (r : Record) (e e' : Entry)
    {Sigma : Type} (O : Anchor Sigma) (w : List Sigma) (hp : Provenance r e') :
    Provenance (groundStep r e O w) e' :=
  groundStep_preserves r e e' O w hp

/-- CONJUNCT [2]: the refusal is RECORDED - the refusal entry itself is
provenanced in the refuse-route output. The refusal is an entry too
(TetherCore's Origin.refused): it is in the record, never a silent drop
(Formula step 4; Fig 5 :53-55). -/
theorem refuse_route_records (r : Record) (e : Entry) {Sigma : Type}
    (O : Anchor Sigma) (w : List Sigma) (h : O w ≠ AnchorAns.yes) :
    Provenance (groundStep r e O w) (refusedOf e) := by
  rw [groundStep_refuse_route r e O w h]
  simp [refuseEntry, refusedOf, Provenance]

/-! ## The rightness face: externally stated through the composition -/

/-- CONJUNCT [3]: the rightness face stays EXTERNALLY STATED through the
refuse route - for every kernel and every entry, the rightness face on
the output record EQUALS the rightness face on the input record. The
composition cannot move the verdict, because the verdict never reads the
record (`verdict_record_blind`, RS-F2's typed face): appending the
refusal - or anything - leaves the kernel's verdict on the refused claim
bit-identical. Route-independent by the same blindness; the refuse route
composes it (CR-F1: the row composes, never certifies). -/
theorem refuse_route_rightness_unchanged (r : Record) (e e'' : Entry)
    {Sigma : Type} (O : Anchor Sigma) (w : List Sigma) (K : Kernel) :
    RightFace K (groundStep r e O w) e'' ↔ RightFace K r e'' :=
  ⟨fun hh => verdict_record_blind K (groundStep r e O w) r e'' hh,
   fun hh => verdict_record_blind K r (groundStep r e O w) e'' hh⟩

/-! ## THE COMPOSITION ROW -/

/-- THE COMPOSITION ROW (the theorem): at the refuse route the
composition preserves BOTH FACES - [1] provenance persists (the refuse
appends), [2] the refusal is recorded, and [3] the rightness face stays
externally stated (unchanged across the composition for every kernel:
never derivable from the appended record). Both faces exist on the
refuse route's own output and stay apart. -/
theorem groundStep_refuse_route_row (r : Record) (e : Entry) {Sigma : Type}
    (O : Anchor Sigma) (w : List Sigma) (K : Kernel)
    (h : O w ≠ AnchorAns.yes) :
    (∀ e' : Entry, Provenance r e' → Provenance (groundStep r e O w) e')
      ∧ Provenance (groundStep r e O w) (refusedOf e)
      ∧ ∀ e'' : Entry, (RightFace K (groundStep r e O w) e'' ↔ RightFace K r e'') := by
  refine ⟨fun e' hp => refuse_route_provenance_persists r e e' O w hp,
    refuse_route_records r e O w h,
    fun e'' => refuse_route_rightness_unchanged r e e'' O w K⟩

/-! ## The divergence face: both faces exist and come apart on the refuse route -/

/-- The constant refuse anchor: the ground that refuses every query (the
refusal face of Run 1236: "a ground, something that refuses, a bill that
gets paid"). -/
def anchorRefuse {Sigma : Type} : Anchor Sigma := fun _ => AnchorAns.refuse

theorem anchorRefuse_app {Sigma : Type} (w : List Sigma) :
    anchorRefuse w = AnchorAns.refuse := rfl

theorem anchorRefuse_ne_yes {Sigma : Type} (w : List Sigma) :
    anchorRefuse w ≠ AnchorAns.yes := by
  intro h
  rw [anchorRefuse_app] at h
  exact AnchorAns.three_distinct.2.1 h.symm

/-- THE DIVERGENCE FACE (the row's both-faces-exist witness, reached
THROUGH the refuse route): a record, a claim, the constant refuse anchor,
and an externally supplied refusing kernel such that the refused claim is
PROVENANCED in the refuse-route output (the refusal recorded) AND NOT
RIGHT (the kernel's verdict, supplied from outside). Fig 10 :65-66's
content on the refuse route: the record is clean and the ruling is still
to be corrected. Per-model and constructed (RS-F1), never a general
unprovability claim (CR-F1). -/
theorem refuse_route_faces_diverge :
    ∃ (r : Record) (e : Entry) (O : Anchor Unit) (w : List Unit) (K : Kernel),
      O w ≠ AnchorAns.yes
        ∧ Provenance (groundStep r e O w) (refusedOf e)
        ∧ ¬ RightFace K (groundStep r e O w) (refusedOf e) := by
  refine ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩],
    ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩,
    anchorRefuse, [], ⟨fun _ => false⟩, anchorRefuse_ne_yes [], ?_, ?_⟩
  · unfold groundStep anchorRefuse
    simp [refuseEntry, refusedOf, Provenance]
  · intro hh
    simp [RightFace] at hh

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms refuse_route_provenance_persists
#print axioms refuse_route_records
#print axioms refuse_route_rightness_unchanged
#print axioms groundStep_refuse_route_row
#print axioms refuse_route_faces_diverge

end Tether
