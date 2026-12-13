import PaperLib.Computability.Complexity.OneWayFunctions.Selman
import PaperLib.Computability.Complexity.PolynomialTime.Defs
import PaperLib.Computability.Complexity.PolynomialTime.Basic
import PaperLib.Computability.Complexity.PolynomialTime.ArrayMachine
import PaperLib.Computability.Complexity.KarpReduction.Basic
import PaperLib.Computability.Complexity.ThreeSAT

/-!
# CryptomaniaChain - RUN 1266: THE CRYPTOMANIA-AS-LAW LOOP, THE CERTIFICATION PASS

THE ONE QUESTION (the banked Run 1264 reading, carried verbatim into this pass):
CAN THE CONDITIONAL CHAIN'S CERTIFIABLE CORE BE BUILT IN LEAN AT THE CORRIDOR'S
STANDARD - the theorem F**P = F**NP -> NO ONE-WAY FUNCTIONS EXIST (the
bit-by-bit inverter's contrapositive form) - with the statement-correspondence
face GREEN, the axiom audit clean, and the OLEAN verified?

THE SEARCHED RESULT FIRST (A3; this module's existence is its record): the
certifiable core was NOT built here from primitives. It was FOUND in the
closure, upstream: `PaperLib.Computability.Complexity.OneWayFunctions.Selman`
in google-deepmind/formal-papers, pinned at the tag `v4.36.0`, whose pins are
IDENTICAL to the corridor's (leanprover/lean4:v4.36.0 toolchain; mathlib
rev v4.36.0 - lake reuses the corridor's existing mathlib checkout). The lane
rule "REUSE, never reimplement" fired at maximum strength: the upstream module
already carries, kernel-checked,

- `IsAverageCaseOneWay` / `IsWorstCaseOneWay` / `IsLengthWorstCaseOneWay`:
  the STANDARD one-way-function predicates over `List Bool` under mathlib's
  `Turing.FinTM2` polynomial-time machinery (`ComputableInPolyTime`), the
  average case with the cryptographic negligible-probability definition
  (`avgInversionSuccessProb`, uniform coins, negligible bound `n^(-c)`),
- `exists_polyTime_preimage_solver`: THE BIT-BY-BIT INVERTER. Under `PEqNP`,
  every polynomial-time `f` admits a polynomial-time `g` that returns a
  preimage of `target c` whenever one of length at most `bound c` exists - the
  proof builds `g` one bit at a time, querying the prefix-extension decision
  `d (c, u ++ [false])`, `d (c, u ++ [true])` (the standard argument, exactly:
  the inversion-decision language in P, extended bit by bit),
- `IsLengthWorstCaseOneWay.not_pEqNP`, `IsWorstCaseOneWay.not_pEqNP`,
  `IsAverageCaseOneWay.not_pEqNP`: OWF existence -> NOT (P = NP) at all three
  grades, including the cryptographic average-case one,
- `selman_exists_worstCaseOneWay_iff_not_pEqNP`: Selman's equivalence
  (Math. Systems Theory 25 (1992), 203-221).

THIS MODULE (the certification pass, not a re-derivation): the chain is
CONSUMED into the corridor at the lane's standard. Each `chain_*` theorem
below is a NEW corridor-facing statement whose proof delegates to the upstream
kernel-checked lemma; nothing here re-proves, redefines, or generalizes.

THE MODULE-SYSTEM VISIBILITY NOTE (the build's earned discipline): the Lean
module system re-exports only `public import` chains, so this file imports
the DEFINING modules directly (`PolynomialTime.Defs/Basic/ArrayMachine`,
`KarpReduction.Basic`, `ThreeSAT`) and opens the root `Computability`
namespace where `InP` / `InNP` / `ComputableInPolyTime` / `unaryUnit` /
`encodeProdList` / `encodeBool` live. `autoImplicit` is OFF: every identifier
below must resolve, no silent garbage.

THE STATEMENT-CORRESPONDENCE FACE (the Arthanari lesson, stated): the
formalized statement IS the standard claim. The classes are the standard ones
(P/NP over the universal collapse `PEqNP`: every `InNP` language is `InP`, at
every carrier and encoding; the one-way functions: poly-time computable +
average-case negligible / worst-case inversion hardness). NO nonstandard
redefinition was introduced. THE NAMED DELTA (not a strain, a mapping):
Run 1264's reading is phrased F**P = F**NP (the function/search classes); the
consumed premise is `PEqNP` (the decision classes). The search face is
DELIVERED, not assumed: `exists_polyTime_preimage_solver` derives the
poly-time preimage solvers (the F**P face on the inversion tasks) FROM
`PEqNP` inside the upstream proof - that derivation IS the bit-by-bit
inverter. The contrapositive chain below is therefore the Run 1264 form:
P = NP -> the inversion tasks collapse into P -> the bit-by-bit inverter
exists -> no one-way functions exist.

THE NO-CLAIM DISCIPLINE (CC-F3): every theorem here is CONDITIONAL. The
premise's truth (both `PEqNP` and OWF existence) stays OPEN; nothing in this
module or its header claims P = NP, P != NP, F**P = F**NP, F**P != F**NP, or
that any one-way function does or does not exist. The built theorem is what
banks - never more.

THE SCOPE LINE: the conditional chain Cryptomania -> OWFs -> P != NP, at its
contrapositive certified core (P = NP -> no OWFs), kernel-checked at the
imported grade; the one-way direction's oracle-separation face (P != NP does
NOT buy OWFs - the priced, likely-too-deep face from Run 1264) is NOT here
and stays PRICED for a future pass.

THE AXIOM AUDIT is the acceptance test (see the bottom of this file): the
`#print axioms` lines report each theorem's axiom set; the record banks
whatever grade the audit returns, per theorem, with any delta named in
watson_chaincert.md. The upstream `Selman`/`PvsNP` modules are asserted to
compile under the formal-papers project's own allowlist audit ("propext,
Classical.choice, Quot.sound only, no sorry") by that project's CI; the
corridor audit below measures them at the corridor's own grade.

THE RUN 1271 FRAMING AMENDMENT (the two grades, never merged):

[1] THE FORMAL GRADE (what this module certifies): the conditional's formal
object - if F**P = F**NP then no one-way functions exist, with one-way
function meaning a FIXED mathematical function family with PROVEN
average-case inversion hardness - is kernel-checked below. Untouched by the
correction.

[2] THE PREMISE'S EXISTENCE STAYS THE FORMAL GRADE'S OPEN FACE: the
existence of a fixed-family formal one-way function is exactly what nobody
has ever exhibited. The protocol-shape witness banked at Run 1271 -
natural selection, running for four billion years (the environment the
lock, the genome the brute-force-forged key, the lineage the receipt, the
one-wayness with NO TRAPDOOR anywhere) - is a PROTOCOL-GRADE exhibit. It is
NOT evidence for the formal premise, which refers to the fixed-family
formal object. The formal and protocol grades are never merged.

[3] THE STATEMENT-CORRESPONDENCE FACE CARRIES THE AMENDMENT: the
correspondence check must not absorb the protocol-shape witness as evidence
for the formal premise (Run 1232's fit check). The built theorem is a
conditional; its premise remains formally open.

[4] THE WORLD-PROFILE SHARPENING TRAVELS: at the protocol grade the demand
face is Minicrypt-leaning - the keys exist, THE TRAPDOOR IS WHAT'S ABSENT.
NO P = NP OR P != NP CLAIM ANYWHERE. P VS NP: OPEN. Circle.

THE RUN 1272 PROTOCOL-SHAPE WITNESS: NATURAL SELECTION AS THE EXHIBITED
ONE-WAY PROTOCOL - THE EIGHT FACES (the user's example, carried verbatim in
substance; documentation only; NO theorem statement changes):

[1] THE FORWARD MAP IS CHEAP AND AVAILABLE: genotype to phenotype to fitness
is the easy side, and at the DNA level breeding or simulating gives the child
from the parents - an OWF needs exactly that: an efficiently computable f.

[2] THE INVERSE IS EXPENSIVE: from a descendant, a fossil, or a phenotype,
recovering the specific ancestor's genotype and route is a SEARCH, not a
lookup.

[3] THE MAP IS MANY-TO-ONE AND LOSSY: recombination has no inverse, and the
phenotype is stochastic (Punnett segregation, then penetrance, expressivity,
environment) - so even a perfect inverter returns A PREIMAGE, NOT THE
ANCESTOR.

[4] THE DISTRIBUTION EXISTS: the population IS the average-case ensemble OWF
hardness is stated over, so the average-case form is not foreign.

[5] THE WITNESS IS INHERITED: DNA is the accumulated record of past
acceptances, and the lineage is the only provenance that survives the
crossings.

[6] THE VERIFIER IS CHEAP AND SEPARATE: the environment checks the phenotype
WITHOUT reconstructing the genotype - the acceptance layer's design: a
checker that can reconstruct the claim cannot verify it.

[7] THE ADVERSARY IS REAL AND SPLITS: the lineage attacks the ground through
readaptation and SUCCEEDS ON FITNESS while FAILING ON PROVENANCE - two
inversions, two verdicts.

[8] THE CAVEATS ARE THE SAME AS FOR ANY CRYPTO PRIMITIVE: forward poly-time
computability of development is UNESTABLISHED, average-case hardness is
UNPROVEN (exactly as for RSA accumulators), and the model is PHYSICAL rather
than a Turing machine.

THE GRADE LINE (Run 1271's amendment, carried with the example): this example
banks at the PROTOCOL-SHAPE GRADE (the exhibited protocol, Run 1271/1272) and
is NEVER evidence for the formal premise (the fixed-family formal object's
existence - the conditional's open face); the caveats [face 8] ARE the formal
grade's open faces; the two grades never merge (Run 1232's fit check).

THE MEANING FOR THE BUILT THEOREM (the connection face): the built
conditional (PEqNP -> no formal OWFs) and the protocol witness (evolution's
running one-wayness WITHOUT a trapdoor - Minicrypt's shape) are the two
grades of one question; the example shows WHAT the formal premise would be
claiming if exhibited: a fixed, poly-time, average-case-hard instance of what
evolution runs concretely. NO P = NP OR P != NP CLAIM ANYWHERE. P VS NP:
OPEN. Circle.
-/

set_option autoImplicit false
set_option relaxedAutoImplicit false

namespace CryptomaniaChain

open PaperLib.Computability PaperLib.Computability.Complexity
open _root_.Computability

/-! ### The conditional chain, at its three standard grades

The direct form (one-way functions exist -> NOT (P = NP)), and the
contrapositive (P = NP -> no one-way functions exist), which is the banked
Run 1264 reading's canonical face: THE CRYPTOMANIA CHAIN'S CERTIFIABLE CORE.
-/

/-- **THE CHAIN, DIRECT FORM (average-case grade):** if a cryptographic
(average-case) one-way function exists, then NOT (P = NP). -/
theorem chain_owf_not_pEqNP_avg (h : ∃ f : List Bool → List Bool,
    IsAverageCaseOneWay f) : ¬ PEqNP := by
  obtain ⟨f, hf⟩ := h
  exact hf.not_pEqNP

/-- **THE CHAIN, CONTRAPOSITIVE (average-case grade) - the Run 1264 form:**
P = NP implies NO cryptographic one-way functions exist. -/
theorem chain_pEqNP_no_owf_avg (hP : PEqNP) :
    ∀ f : List Bool → List Bool, ¬ IsAverageCaseOneWay f :=
  fun _f hf => hf.not_pEqNP hP

/-- **THE CHAIN, CONTRAPOSITIVE (worst-case grade):** P = NP implies no
worst-case (complexity-theoretic) one-way functions exist. -/
theorem chain_pEqNP_no_owf_worst (hP : PEqNP) :
    ∀ f : List Bool → List Bool, ¬ IsWorstCaseOneWay f :=
  fun _f hf => hf.not_pEqNP hP

/-- **THE CHAIN, CONTRAPOSITIVE (length-aware worst-case grade):** P = NP
implies no length-aware worst-case one-way functions exist. -/
theorem chain_pEqNP_no_owf_lengthWorst (hP : PEqNP) :
    ∀ f : List Bool → List Bool, ¬ IsLengthWorstCaseOneWay f :=
  fun _f hf => hf.not_pEqNP hP

/-- **SELMAN'S EQUIVALENCE (the chain's tightness at the worst-case grade):**
a worst-case one-way function exists IF AND ONLY IF NOT (P = NP). -/
theorem chain_selman_iff :
    (∃ f : List Bool → List Bool, IsWorstCaseOneWay f) ↔ ¬ PEqNP :=
  selman_exists_worstCaseOneWay_iff_not_pEqNP

/-- **AVERAGE-TO-WORST-CASE TRANSFER:** an average-case one-way function
yields a worst-case one-way function (the length-padding `pairBit`
construction), so the chain's contrapositive at the worst-case grade already
covers the cryptographic grade. -/
theorem chain_avg_to_worst (h : ∃ f : List Bool → List Bool,
    IsAverageCaseOneWay f) : ∃ f : List Bool → List Bool,
    IsWorstCaseOneWay f :=
  IsAverageCaseOneWay.exists_worstCaseOneWay h

/-! ### The bit-by-bit inverter (the search face, DELIVERED from P = NP)

The standard argument, formalized upstream: under `PEqNP` the bounded
prefix-preimage language belongs to `InNP` (`inNP_prefixPreimageLang`), hence
to `InP`; its decider is queried once per bit, extending the prefix by
`[false]` and `[true]`, and the extending iteration is itself polynomial-time
(`ComputableInPolyTime.iterate_unary`). The resulting `g` inverts every
polynomial-time `f` on every target with a preimage inside the bound.
-/

/-- **THE BIT-BY-BIT INVERTER:** under `PEqNP`, for every polynomial-time
`f`, every polynomial-time bound, and every polynomial-time target, there is
a polynomial-time `g` with `f (g c) = target c` whenever a preimage of length
at most `bound c` exists. This IS the F**P = F**NP face on the inversion
tasks: the search collapse is derived from the decision collapse. -/
theorem chain_bitByBitInverter (hP : PEqNP) {γ γΓ : Type} {ec : γ → List γΓ}
    {f : List Bool → List Bool} {bound : γ → ℕ} {target : γ → List Bool}
    (hf : ComputableInPolyTime (id : List Bool → List Bool) id f)
    (hbound : ComputableInPolyTime ec unaryUnit bound)
    (htarget : ComputableInPolyTime ec id target) :
    ∃ g : γ → List Bool, ComputableInPolyTime ec id g ∧
      ∀ c : γ, (∃ x : List Bool, x.length ≤ bound c ∧ f x = target c) →
        f (g c) = target c :=
  exists_polyTime_preimage_solver hP hf hbound htarget

/-- **THE INVERTER'S NP FACE:** the bounded prefix-preimage language (pairs
`(c, u)` where `u` is a prefix of some `x` with `x.length ≤ bound c` and
`f x = target c`) belongs to `InNP` for every polynomial-time `f`, `bound`,
and `target` - this is the inversion-decision language the inverter queries. -/
theorem chain_inversionLanguage_inNP {γ γΓ : Type} {ec : γ → List γΓ}
    {f : List Bool → List Bool} {bound : γ → ℕ} {target : γ → List Bool}
    (hf : ComputableInPolyTime (id : List Bool → List Bool) id f)
    (hbound : ComputableInPolyTime ec unaryUnit bound)
    (htarget : ComputableInPolyTime ec id target) :
    InNP (encodeProdList ec (id : List Bool → List Bool))
      (prefixPreimageLang f bound target) :=
  inNP_prefixPreimageLang hf hbound htarget

/-! ### The P = NP collapse's standard characterizations (the premise's face)

The premise `PEqNP` is the STANDARD universal collapse, with its standard
equivalences (3-SAT in P; the binary-language classes equal; 3-SAT reduction
characterizations) - banked here so the correspondence face's premise side is
corridor-visible.
-/

/-- The standard premise: the universal decision collapse `PEqNP` holds iff
canonical 3-SAT lies in P (the `pEqNP_tfae` four-way equivalence). -/
theorem chain_premise_tfae :
    List.TFAE
      [PEqNP,
       InP encodeThreeSAT threeSATLanguage,
       {L : Set (List Bool) | InP (id : List Bool → List Bool) L} =
         {L : Set (List Bool) | InNP (id : List Bool → List Bool) L},
       ∃ (X Γ : Type) (_ : Finite Γ) (e : X → List Γ) (L : Set X),
         InNP e L ∧ PolyTimeManyOneReducible encodeThreeSAT e threeSATLanguage L ∧
           InP e L] :=
  pEqNP_tfae

/-! ### THE AXIOM AUDIT (the acceptance test) -/

#print axioms chain_owf_not_pEqNP_avg
#print axioms chain_pEqNP_no_owf_avg
#print axioms chain_pEqNP_no_owf_worst
#print axioms chain_pEqNP_no_owf_lengthWorst
#print axioms chain_selman_iff
#print axioms chain_avg_to_worst
#print axioms chain_bitByBitInverter
#print axioms chain_inversionLanguage_inNP
#print axioms chain_premise_tfae
#print axioms exists_polyTime_preimage_solver
#print axioms inNP_prefixPreimageLang
#print axioms IsAverageCaseOneWay.not_pEqNP
#print axioms IsWorstCaseOneWay.not_pEqNP
#print axioms IsLengthWorstCaseOneWay.not_pEqNP
#print axioms IsAverageCaseOneWay.exists_worstCaseOneWay
#print axioms selman_exists_worstCaseOneWay_iff_not_pEqNP
#print axioms pEqNP_tfae

end CryptomaniaChain
