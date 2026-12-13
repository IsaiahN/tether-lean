import LeanReceipts.TetherCore

/-!
# NegActionsFace - GAP 1'S ACTIONS FACE (Run 1297's named next move, BUILD 2)
(the corridor's Lean lane; this module is NEW, built beside the banked
TetherCore landing - nothing outside it is edited)

THE ONE QUESTION (the orchestrator's order, carried verbatim): WHAT IS
NEGATION'S ACTIONS-FACE PRICE in the record's own metering [the find
side's cost for the refutation's target - E3's price form applied to the
negation's choice]?

MODE: grounded (the kernel settles every theorem below; the module is a
PROTOCOL object, never a complexity claim; the price FORM is a record-side
row banked in watson_composition_actions.md, its faces kernel-checked
here).

THE SEARCHED RESULT FIRST (A3): the lane state checked before the build -
BUILD 1 (CompositionRow.lean) is this lane's first worker, this module the
second (0 of the 4-lean cap exceeded by 2, within discipline). The
pricing's governing rows REUSED verbatim: Run 1279's E3 price form
"Bill(n) = Population(n) x ProbesPerCarrier(n), A TWO-FACTOR PRODUCT,
BOTH FACTORS MEASURED - NOT LINEAR-IN-POPULATION ... PER-CARRIER IS THE
PRICE-BEARING FACE"; Run 1296 GAP 1: "THE BITS FACE NOW BOUNDED: Fig 5
:58 makes the refusal candidates enumerable, so the choice costs an index
code <= log2[#bound terms], >0 under more than one candidate; 'nothing'
IS THE FLAT CASE OF THE SAME FORMULA [one candidate = log2(1) = 0] ...
THE OPEN FACES: the ACTIONS face [the find side's own price - the other
currency, Fig 12 :125-130, outside MDL's reach] and the ATOM-SLOT face
[arity, not priced by MDL]"; Run 1258's Mint inequality (the bill's
formal home) and `mint_bits_only` (the two-currency no-summing rule);
Fig 12 :125-130 "A composition costs in two currencies, and they do not
add ... Summing them into one figure is the error this names, not the fix
for it."

THE PRE-REGISTRATION (C2, frozen before the build):
- THE PRICING STATED FIRST: the negation's actions-face price is the
  refutation's target's FIND cost, and it INHERITS THE CORRIDOR'S OWN
  METERING STRUCTURE: the search for what to negate runs over the bound
  terms' census (the candidates are ENUMERABLE, Fig 5 :58), so its price
  takes E3's form - findBill = [#bound terms] x [probes per candidate] -
  with the per-candidate term the price-bearing face. The price is banked
  as the OTHER CURRENCY (actions), outside MDL's reach.
- THE BITS FACE, BOUNDED: the choice among n enumerable candidates costs
  an index code bounded on the integer-power bridge: the chosen index
  satisfies i < 2^c whenever n <= 2^c, hence at most
  2^(myLog2 n + 1) - Run 1296's "<= log2[#bound terms]" carried as the
  ceiling form on the choice-free log bridge (DB5's route). The
  single-candidate case is FLAT at the exact-log reading: index 0 and
  0 < 2^0, zero bits - "nothing is the flat case of the same formula".
- THE ATOM-SLOT FACE: negation joins nothing - it adds no operand and no
  bond - so arity prices it at nothing, which is WHY it is open in the
  MDL formula and must not be silently zero'd into it (Operators :77-78).
- THE NO-SUMMING FACE: the find bill is carried on the ACTIONS side of
  the two-currency ledger and the mint's verdict provably cannot consume
  it (Run 1258's mint_bits_only applied): the refutation's price in
  actions never enters the bits bargain, and the two are never summed.

THE FALSIFIERS, ARMED:
- CR-F2: the actions-face price claimed as a bits face - REFUSED BY
  CONSTRUCTION: the find bill is a separate quantity from the price
  formula's terms; the no-summing theorem proves the mint's verdict is
  invariant under loading the bill into the actions slot, and no
  comparison between the currencies type-checks through the predicate.
- CR-F3: the pricing guessed - REFUSED: the find bill's FORM is E3's
  measured two-factor product (Run 1279, both factors measured at widths
  23-25), inherited as structure, never invented; the module banks the
  FORM and carries the factors as census data (a per-instance
  measurement obligation, never a default).
- CR-F1: overreach - REFUSED: no conjunct claims the refutation SUCCEEDS
  or that the refused claim is wrong; the module prices the SEARCH, never
  its verdict (the ground settles that; a gate is not the ground).

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

THE SCOPE LINES: the factors (the census's population and the per-carrier
probes) are PER-INSTANCE measured quantities - the module carries them as
data and certifies no value; the corridor's own metering (Run 1279's
measured table, widths 23-25) is the banked instance, not assumed here;
negation's price stays THREE-FACED and open in the corpus (Run 1296:
negPrice_carried_open STANDS, now three-faced); the conversion rate
between the currencies remains the standing open theorem (CANDIDATES.md's
named gap 1); the reach-falls face of a refusal is NOT priced here
(TetherCore's T2.9 remainder).
[Run 1343: These are the arrangement's proof that it has an outside. - the kernel-unreachable faces are not defects but the arrangement's own law: no seat checks itself; the boundary drawn as types.]
-/

namespace Tether

/-! ## The refutation census: the enumerable candidates (Fig 5 :58) -/

/-- The refutation census: the bound terms' enumeration (the candidates
are ENUMERABLE - every term bound and predicting is one, Fig 5 :58), the
chosen index of the refused one, and the per-candidate probe count (E3's
per-carrier face, carried as a per-instance measured quantity). -/
structure RefuteCensus where
  boundTerms : List Entry
  chosen : ℕ
  probesPerCarrier : ℕ

/-- Well-formedness, imposed separately (the census pattern of
FrameTM.WellFormed): the chosen index is a member of the enumeration. -/
def RefuteCensus.WellFormed (c : RefuteCensus) : Prop :=
  c.chosen < c.boundTerms.length

/-! ## The bits face, BOUNDED (Run 1296's index-code bound) -/

/-- The bits face's bound on the integer-power bridge: choosing one of
n candidates by index costs fewer than c bits whenever the population
fits in c bits. Run 1296's "<= log2[#bound terms]" at its formal route
(DB5's integer-power bridge; no Real analysis in the kernel path). -/
theorem index_code_bits_bound (n c i : ℕ) (hn : n ≤ 2 ^ c) (hi : i < n) :
    i < 2 ^ c :=
  Nat.lt_of_lt_of_le hi hn

/-- The bits face's exact-log form, choice-free: the index of one of n
candidates is below 2^(myLog2 n + 1) - the ceiling form of
"<= log2[#bound terms]" on the choice-free log bridge. -/
theorem index_code_mylog (n i : ℕ) (hn : 0 < n) (hi : i < n) :
    i < 2 ^ (myLog2 n + 1) :=
  Nat.lt_trans hi (myLog2_spec hn).2

/-- THE FLAT CASE, exact: with ONE candidate the choice is index 0 and
0 < 2^0 - ZERO bits at the exact-log reading. "Nothing is the flat case
of the same formula [one candidate = log2(1) = 0], matching one bond type
costing nothing" (Run 1296 GAP 1). -/
theorem index_code_flat (i : ℕ) (hi : i < 1) : i < 2 ^ 0 := hi

/-- The census's own bits face: a well-formed census's chosen index
satisfies the bounded choice over its bound-term population. -/
theorem census_bits_face (c : RefuteCensus) (hw : c.WellFormed) :
    c.chosen < 2 ^ (myLog2 c.boundTerms.length + 1) := by
  unfold RefuteCensus.WellFormed at hw
  have hn : 0 < c.boundTerms.length := by
    cases hlen : c.boundTerms.length with
    | zero => rw [hlen] at hw; exact absurd hw (Nat.not_lt_zero _)
    | succ n => exact Nat.succ_pos _
  exact index_code_mylog _ _ hn hw

/-! ## The actions face: E3's price form inherited (Run 1279) -/

/-- THE NEGATION'S ACTIONS-FACE PRICE (the build's central definition):
the find side's cost for the refutation's target, in E3's measured form -
the bill is the population times the per-carrier term, the per-carrier
term the price-bearing face (Run 1279: "Bill(n) = Population(n) x
ProbesPerCarrier(n), A TWO-Factor PRODUCT, BOTH FACTORS MEASURED"). Here
the corridor's metering structure is inherited: the search for what to
negate runs over the bound terms' census, at [probes per candidate] per
candidate. The FORM is banked; the factors are per-instance measurements
(this module certifies the form, never a value - CR-F3). -/
def refutationFindBill (c : RefuteCensus) : ℕ :=
  c.boundTerms.length * c.probesPerCarrier

/-- The form, exactly E3's: the find bill IS the two-factor product. -/
theorem refute_bill_form (c : RefuteCensus) :
    refutationFindBill c = c.boundTerms.length * c.probesPerCarrier := rfl

/-- The bill's positivity faces: a nonempty census at a positive
per-candidate probe count pays a positive actions price (the population
and the per-carrier term both measured quantities; nothing from nothing,
Run 1258's bill-conservation face). -/
theorem refute_bill_pos (c : RefuteCensus)
    (hpop : 0 < c.boundTerms.length) (hppc : 0 < c.probesPerCarrier) :
    0 < refutationFindBill c :=
  Nat.mul_pos hpop hppc

/-- THE NO-SUMMING FACE (CR-F2, Run 1258's `mint_bits_only` applied):
loading the negation's find bill into the ACTIONS slot of the
two-currency ledger CANNOT move the mint's verdict - the verdict is a
function of the BITS currency alone, so the refutation's price in actions
never enters the bits bargain, and the two currencies are never summed
(Fig 12 :130: "Summing them into one figure is the error this names"). -/
theorem refute_bill_not_summed (c : RefuteCensus) (M : MintModel)
    (cur : Currencies) (t : TSig) :
    mintOK M cur t ↔
      mintOK M { cur with actions := refutationFindBill c } t :=
  mint_bits_only M cur _ rfl t

/-- THE THREE FACES CARRIED, stated so none can be silent (Run 1296:
negPrice_carried_open STANDS, now three-faced): [1] the unresolved BITS
parameter provably does not enter the current bargain (the banked
`negPrice_carried_open`); [2] the ACTIONS find bill provably does not
enter the mint's verdict (the no-summing face above); [3] the ATOM-SLOT
face prices negation at nothing - it joins nothing, adding no operand and
no bond (Operators :77-78: "What a unary operator costs is open: an atom
slot, nothing, or the choice of what to negate" - the third option is
what this module prices). -/
theorem neg_price_faces_carried (M : MintModel) (c : RefuteCensus)
    (cur : Currencies) (t : TSig) :
    (bargainAt M M.budget t =
       bargainAt { M with negPrice := M.negPrice + 1 } M.budget t)
      ∧ (mintOK M cur t ↔
           mintOK M { cur with actions := refutationFindBill c } t) :=
  ⟨negPrice_carried_open M t, refute_bill_not_summed c M cur t⟩

/-! ## The atom-slot face: arity prices negation at nothing -/

/-- The atom-slot face (Run 1296's "arity, not priced by MDL"): negation
joins nothing, so it adds NO operand - the price formula's k is unchanged
under negation. -/
theorem operandCount_neg {k : Kd} (x : Term k) :
    operandCount (Term.neg x) = operandCount x := rfl

/-- THE NEGATION'S NON-ENTRY, both faces: no operand and no bond - the
MDL formula's two terms are both unchanged under negation, which is
exactly WHY the unary operator's price is open in the formula and must
not be silently zero'd into it (Operators :77-78; the open faces are the
bits-choice face and the actions-find face, banked above). -/
theorem neg_atom_slot_face {k : Kd} (x : Term k) :
    operandCount (Term.neg x) = operandCount x
      ∧ bondCount (Term.neg x) = bondCount x :=
  ⟨rfl, bondCount_neg x⟩

/-! ## The audit probes (the corridor standard: [propext, Quot.sound] or
cleaner; no sorryAx; no new Classical.choice) -/

#print axioms index_code_bits_bound
#print axioms index_code_mylog
#print axioms index_code_flat
#print axioms census_bits_face
#print axioms refute_bill_form
#print axioms refute_bill_pos
#print axioms refute_bill_not_summed
#print axioms neg_price_faces_carried
#print axioms neg_atom_slot_face

end Tether
