import Mathlib.Data.Nat.Log
import Mathlib.Tactic

/-!
# TetherCore - RUN 1268: THE TETHER-IN-LEAN LAYER 1 BUILD (ROUTE B, D5-AWARE)

THE ONE QUESTION (the user's order, carried verbatim): CAN THE TETHER
FRAMEWORK'S LAYER 1 CORE BUILD IN LEAN AT THE CORRIDOR'S STANDARD - the
two-kind grammar, the bonds' inductive, the closure, the append-only
transition, the per-slot residual - with D5's gated hole NAMED and the D5
DECISION DOCUMENT drafted, and the Layer 2 preview theorems kernel-checked
where D5-independent?

MODE: grounded (the kernel settles every instance below; the module is a
PROTOCOL, never a complexity claim).

THE SEARCHED RESULT FIRST (A3): the lane's state was checked before this
build - the CryptomaniaChain certification build (Run 1266) was IN FLIGHT
(lake up 02:18, one lean worker); this module ran as the lane's SECOND
worker (serial-or-2-wide discipline). The Run 1265 feasibility pass
(watson_tether_lean.md) priced Layer 1 at 8 obligations and 5 decisions with
D5 source-gated; nothing of Layer 1 was built - this module is that build.

THE PRE-REGISTRATION (C2, frozen before the build): the module's shape is
exactly as priced in Run 1265 -

- the two kinds (Fig 13 :6-8 :17-24) as SEPARATE types (StateKind,
  StructKind) and a kind-indexed term family `Term : Kd -> Type` whose
  bonded constructor takes operands of ALTERNATING kinds, so the lockstep
  (Fig 13 :27-31) is definitional: a within-kind bond has no term;
- the seven bonds + negation as typed constructors (Operators :11-58,
  :70-78; Fig 12 :134-136: negation joins nothing and does not enter the
  bond count);
- the closure as an inductive predicate `InClosure` (Fig 6 :21; Symbols
  :14-17), with the wall, idempotence and import-only-adds as theorems;
  [Run 1343: These are the arrangement's proof that it has an outside. - the kernel-unreachable faces are not defects but the arrangement's own law: no seat checks itself; the boundary drawn as types.]
- the append-only transition: ACCEPT stamps origin+seq (Formula step 4);
  REFUSE appends a refusal entry that removes the refused term's standing
  to be composed over - NOTHING IS EVER DELETED (Formula step 3; Fig 6
  :42-46; Seat Map :188);
- the per-slot residual `Residual` (Fig 1 :19; Symbols :36-48): a finite
  slot map, never a global number; SUPPORT is existential over slots;
- the Mint predicate (Fig 5 :29-31, :42-44; Run 1258: the bill's formal
  home) as the PRODUCT of the three guards plus the MDL bargain, decidable
  end-to-end;
- the cost model's units are NOT open (Run 1265's finding, upheld): bits
  via Rissanen MDL (Fig 5 :45); Fig 12 :125-130's two currencies never sum,
  enforced by `mint_bits_only`.

THE BRANCH TABLE (frozen):
(a) the core builds D5-independent -> the audit clean on the built part,
    the hole documented -> Layer 1 banks PARTIAL, the D5 document presented;
(b) the hole blocks more than priced -> the dependent obligations named,
    parked at D5;
(c) the build fails -> diagnostics-first, the obstruction named, the row
    banked.

THE FALSIFIERS, ARMED:
- TL-B1: a hole silently filled - D5's senses decided without the user.
  Refused by construction: see the D5 block below; the two contested
  constructors are carried as UNINTERPRETED typed tags and the D5-dependent
  obligations are parked, not built.
- UPDATE (Run 1283/1285): D5 RESOLVED by the user as D5-D - THE GLYPH
  SPLIT, SENSES NAMED (superseding Run 1284's D5-C routing before any
  D5-C edit landed: this file was byte-identical to the 1268 landing when
  the swap arrived, SHA256-verified). The EQUIV split joins the set
  (|bonds| = 8, the new `Bond.pequiv`); the PARALLEL split does NOT (the
  corpus check decides: Operators :22 names the side-by-side reading only
  to refuse it). See the D5 block below.
- TL-B2: the audit dirty - sorryAx or Classical.choice anywhere outside the
  documented hole. Enforced: every banked theorem is probed by `#print
  axioms` at the end of this file; the corridor standard is [propext,
  Quot.sound] or cleaner.
- TL-B3: a nuance dropped. Carried: the negation amendment (Operators
  :70-78), the two currencies (Fig 12 :125-130), the guards' product and
  timing (Fig 5 :33-41), the fifth ROUTE bin's non-deletion law (Fig 6
  :42-46), the aggregation ban (Fig 1 :19, :22, :28), the never-held vs
  held-and-given-up distinguishability (Fig 6 :46), and the amended Seat
  Map's non-deletion law (:188).

THE NO-CLAIM DISCIPLINE: this module formalizes a PROTOCOL. Nothing here
is, or supports, a P-versus-NP claim. P VS NP: OPEN.

BUILD-TIME DECISIONS NAMED (each reversible, each D5-independent):
- DB1: a bonded arrangement's kind index is the SECOND operand's kind
  (equivalently: the step acts on the first kind and yields the other, Fig
  13 :86-87 "the colours alternate by construction"). The convention affects
  no theorem banked here except the swap-face `swap_alters`, whose content
  is kind-flipping under EITHER convention.
- DB2: the closure is the compositional closure over atoms(G) (atoms in,
  bonds in, negation in). The corpus's "a settled molecule becomes an atom
  for whatever composes over it" (Fig 12 :104) prices at the settle
  semantics layer: composing OVER a settled molecule needs a promote map
  Term k -> Atom k, which is a Layer-2 seam decision, parked (not silently
  modeled).
- DB3: `left(R,phi)` is the per-instance model's re-scoring (Run 1265 D3):
  the Mint model carries it as an explicit function, never a universal
  metric the corpus does not supply.
- DB4: negation's price is an EXPLICIT unresolved parameter (Operators
  :77-78: open), carried in the Mint model and provably not consumed by the
  current bridge (`negPrice_carried_open`): never silently zero.
- DB5: the price comparison routes through the integer-power bridge (Run
  1265 D2's priced route): `BitPrice.ltNat` is DEFINED as X < 2^c and
  proved equivalent to the exact-log form via the choice-free re-derived
  spec (`myLog2`, `myLog2_lt_iff_lt_pow`, `ltNat_iff_mylog` - banked Run
  1283/1285 after Run 1268 priced it: this Mathlib's Nat.Log is choiceful
  end to end); the Real-analysis face stays refused at this lane's audit
  standard (Real drags Classical.choice).
- DB6: the spelling-count theorem's full form (Fig 12 :60: under a
  symmetric bond, k operands have k! spellings and ONE term) prices at the
  Quotient layer (O1.2's priced remainder): this unquotiented grammar is
  the spelling SPACE (Fig 12 :25-26: "a search enumerates every spelling"),
  and the ordered-bond face banks at the kind grade (`swap_alters`).
-/

namespace Tether

/-! ## The two kinds (Fig 13 :6-8, :17-24) -/

/-- The two kinds, in lockstep (Fig 13 :27-31: "They alternate, and the
alternation is where both the recursion and the randomness come from"). -/
inductive Kd
  | st -- the state kind: space, time, energy (Fig 13 :7-14)
  | sr -- the structure kind: spectrum, gradient, network (Fig 13 :17-24)
  deriving DecidableEq

def Kd.other : Kd -> Kd
  | .st => .sr
  | .sr => .st

theorem Kd.other_ne (k : Kd) : Kd.other k ≠ k := by cases k <;> simp [Kd.other]

theorem Kd.other_other (k : Kd) : Kd.other (Kd.other k) = k := by cases k <;> rfl

/-- The three states (Fig 13 :7-14). -/
inductive StateKind
  | space
  | time
  | energy
  deriving DecidableEq

/-- The three structures (Fig 13 :17-24). -/
inductive StructKind
  | spectrum
  | gradient
  | network
  deriving DecidableEq

/-- The six, tagged by kind. `atoms(Gamma)` ranges over these (Symbols
:11-13: the primitives, the floor of what it can say). -/
abbrev Atom6 := StateKind ⊕ StructKind

/-- The substrate is EXACTLY six (Fig 13 :6 "THE SIX, IN TWO KINDS"; no
seventh member: a new member would have to be a new kind, Fig 13 :116-117). -/
def substrate : List Atom6 :=
  [Sum.inl StateKind.space, Sum.inl StateKind.time, Sum.inl StateKind.energy,
   Sum.inr StructKind.spectrum, Sum.inr StructKind.gradient,
   Sum.inr StructKind.network]

theorem substrate_six : substrate.length = 6 := rfl

theorem substrate_covers (a : Atom6) : a ∈ substrate := by
  cases a with
  | inl s => cases s <;> simp [substrate]
  | inr r => cases r <;> simp [substrate]

/-! ## The seven bonds and the eighth operator (Operators :11-58, :70-78) -/

/-- THE BONDS, EIGHT AFTER D5-D (the user's answer, Run 1285; Operators
:11-52 plus the EQUIV split). Negation is the unary operator and is NOT a
bond: it joins nothing (Operators :70-72; Fig 12 :134-136), so it is a
constructor of `Term`, not of `Bond`.

THE COUNT QUESTION [8 OR 9], DECIDED BY THE FRAMEWORK'S OWN CONTENTS
(never a guess): the corpus check ran over all fifteen figures, both
tables, the Formula and the amended Seat Map. The EQUIV split JOINS the
set: EQUIV_1 and EQUIV_2 are different operations the merged glyph hid
(Operators :28 names the two jobs). The PARALLEL split does NOT join:
PARALLEL appears as composition-side-by-side NOWHERE in the corpus, and
the Operators table names that reading only to refuse it - Operators :22,
verbatim: "not concurrency. Two things running in parallel both matter;
remove one and it breaks, which is +". Every other PARALLEL row reads
"either suffices; not both required" (Fig 12 :60-64, Operators :17-21),
with PARALLEL listed among the symmetric bonds (Operators :75). VERDICT:
|bonds| = 7 -> 8, not 9.

MAXIMUM EXPRESSION AND COMPOSITION IS MORE IMPORTANT THAN
MINIMALITY/COMPRESSION WHEN IT COMES TO CORE THEOREMS (the user's reason,
carried at the split's site by directive). The Tether-grounding, carried
alongside: the MDL bargain (the Mint's acceptance inequality, Run 1258:
cost(phi) + left(R,phi) < cost(R)) governs the Mint's ACCEPTANCE face -
what enters the record - NOT the grammar's face, what the system can say;
the grammar's design goal is the OPPOSITE of compression: THE REACH (the
closure's composition range) is what matters, and the vocabulary serves
the reach (the closure wall's inside face); D5-D maximizes the grammar's
reach: the split expresses distinctions the merged glyph conflates -
definitional collapse vs propositional equivalence, and logical
disjunction vs parallel composition, are DIFFERENT operations the merged
glyph hid (the corpus check decides which distinctions the set CARRIES:
EQUIV's two are used, Operators :28; PARALLEL's second is used nowhere);
a minimal vocabulary would be a compression OF THE EXPRESSIVENESS - and
compression at the grammar face is the reach-limiting error. THE TWO
FACES STATED TOGETHER: the grammar maximizes expression (the core
theorems' substrate); the Mint minimizes accepted cost (the record's
economy) - NEVER CONFUSED: this is the two-currency no-summing rule's
grammar-face extension (Run 1258's mint_bits_only). -/
inductive Bond
  | conj   -- + : conjunction, both hold at once, symmetric (Operators :11-16)
  | disj   -- ∥ : disjunction, either suffices, symmetric (Operators :17-22); the corpus refuses the side-by-side reading (:22), so PARALLEL carries one sense and the PARALLEL split is NOT included
  | ident  -- ≡₁ : EQUIV_1, definitional collapse: they are exactly the same (Operators :23-28), symmetric
  | pequiv -- ≡₂ : EQUIV_2, propositional equivalence: proven to be the same (D5-D's split, the user's answer), symmetric
  | seq    -- → : sequence, A then B, ordered (Operators :29-34)
  | prod   -- ⇒ : production, B absent until A fires, ordered (Operators :35-40)
  | sub    -- − : subtraction, A with B removed, ordered (Operators :41-46)
  | comp   -- ⋛ : comparison, a threshold, ordered (Operators :47-52)
  deriving DecidableEq

/-- The symmetry column, as definitional data (Operators :14, :19, :25,
:32, :37, :43, :49; EQUIV_2 is symmetric: its operands substitute, so the
test's answer is yes). -/
def Bond.isSymm : Bond -> Bool
  | .conj | .disj | .ident | .pequiv => true
  | .seq | .prod | .sub | .comp => false

theorem Bond.isSymm_pequiv : Bond.isSymm .pequiv = true := rfl

/-- The bond vocabulary has exactly eight members after D5-D: `|bonds| = 8`
in the price formula (Operators :64-66; the corpus's own arithmetic at
Operators :43 - seven cost 2.8 bits each - becomes EIGHT COST 3 BITS EACH,
log2(8) = 3, and the bond term is now EXACT: see `myLog2_eight_pow`). -/
def Bond.all : List Bond :=
  [.conj, .disj, .ident, .pequiv, .seq, .prod, .sub, .comp]

theorem Bond.all_len : Bond.all.length = 8 := rfl

/-! ## D5 · RESOLVED: D5-D - THE GLYPH SPLIT, SENSES NAMED (the user's
answer, Run 1285; superseding Run 1284's D5-C routing before any D5-C edit
landed: this file was byte-identical to the 1268 landing when the swap
arrived, SHA256-verified)

SOURCE, verbatim (Operators Table :79-81): "OPEN ITEM - two of the bonds
carry a second sense the corpus and the code do not agree on, recorded
against the two of them. An unresolved disagreement about what two of these
operators mean is a visible open item and not a closing note."

THE SPLIT'S SENSES, AS NAMED BY THE USER:
- EQUIV [≡] can mean DEFINITIONAL COLLAPSE [they are exactly the same] OR
  PROPOSITIONAL EQUIVALENCE [they are proven to be the same]. THE SPLIT
  FORM: EQUIV_1 definitional (`Bond.ident`, Operators :25's "two names,
  one referent" and :28's definitional job), EQUIV_2 propositional (the
  NEW `Bond.pequiv`). -> |bonds| = 8.
- PARALLEL [∥] can mean LOGICAL DISJUNCTION [OR] OR PARALLEL COMPOSITION
  [side-by-side]. THE COUNT QUESTION [8 OR 9] IS DECIDED BY THE
  FRAMEWORK'S OWN CONTENTS (the corpus check, never a guess): PARALLEL
  appears as composition-side-by-side NOWHERE in the corpus, and the
  Operators table names that reading only to refuse it - Operators :22,
  verbatim: "not concurrency. Two things running in parallel both matter;
  remove one and it breaks, which is +". Every other PARALLEL row reads
  "either suffices; not both required" (Fig 12 :60-64, Operators :17-21),
  with PARALLEL among the symmetric bonds (Operators :75). VERDICT: the
  PARALLEL split is NOT included; |bonds| = 8.

THE RE-DERIVATION'S OUTCOME, AS BUILT: |bonds| = 8 (`Bond.all_len`);
the price re-derives (`priceOf`'s n := 8; the bond term is now EXACT:
`myLog2_eight_pow`, log2(8) = 3 - "eight cost 3 bits each", the corpus's
own arithmetic at Operators :43 now on the integer grid); the Mint
predicate's NOVELTY face re-checked and UNCHANGED (novelty is
ATOM-relative: `novelB` never counts bonds); the closure's rules
re-checked and UNCHANGED (the constructor rules never count bonds); the
Layer 2 theorems re-checked: NON-DELETION, THE CLOSURE WALL and LOCKSTEP
survive unchanged (none counts bonds); the Mint faces survive (their
statements are count-free). The re-check is the rebuild itself: every
theorem re-elaborates and re-audits under the new count.

MAXIMUM EXPRESSION AND COMPOSITION IS MORE IMPORTANT THAN
MINIMALITY/COMPRESSION WHEN IT COMES TO CORE THEOREMS (the user's reason,
carried here by directive; the full statement and its Tether-grounding
stand at the Bond block above, the split's site). The one-line form: the
MDL bargain governs the Mint's ACCEPTANCE face, not the grammar's face;
the grammar maximizes the reach and the Mint minimizes accepted cost -
NEVER CONFUSED (the two-currency no-summing rule's grammar-face
extension, Run 1258's mint_bits_only).
-/

/-! ## The two-kind term grammar (O1.1; Fig 13 :74-76) -/

/-- The molecule grammar, kind-indexed. A bonded arrangement carries
operands of ALTERNATING kinds (Fig 13 :74-76: "Two states never bond
directly ... two structures join only through a state"): the constructor's
TYPE makes the lockstep definitional - a within-kind bond has no term.
DB1: the result's kind is the second operand's kind (the step acts on the
first kind and yields the other, Fig 13 :86-87). -/
inductive Term : Kd -> Type
  | astate (s : StateKind) : Term .st
  | astruct (r : StructKind) : Term .sr
  | bonded (b : Bond) : Term k -> Term (Kd.other k) -> Term (Kd.other k)
  | neg : Term k -> Term k

/-- A term as a kind-tagged value (for the record and the Mint model). -/
abbrev TSig := Σ _k : Kd, Term _k

/-- The atoms a term was built from: the lineage IS the term (Fig 13
:127-130: "That record is not documentation of the term. It is the term"). -/
def atomsOf : ∀ {k : Kd}, Term k -> List Atom6
  | _, Term.astate s => [Sum.inl s]
  | _, Term.astruct r => [Sum.inr r]
  | _, Term.bonded _ x y => atomsOf x ++ atomsOf y
  | _, Term.neg x => atomsOf x

def atomTerm : Atom6 -> TSig
  | Sum.inl s => ⟨.st, Term.astate s⟩
  | Sum.inr r => ⟨.sr, Term.astruct r⟩

theorem atomsOf_atomTerm (a : Atom6) : atomsOf (atomTerm a).2 = [a] := by
  cases a with
  | inl s => simp [atomTerm, atomsOf]
  | inr r => simp [atomTerm, atomsOf]

/-- V2's face at the grammar grade (Operators :30-33: "swap them. Does it
become a different thing? Yes."). The swapped arrangement has the OTHER
kind index, so it is never the same term. Under the symmetric bonds the
corpus's one-term identity prices at the Quotient layer (DB6). -/
theorem swap_alters (k : Kd) (b : Bond) (x : Term k) (y : Term (Kd.other k)) :
    Kd.other k ≠ k := Kd.other_ne k

/-! ## The cost model: bits via Rissanen MDL, two currencies (D1, D2, D4) -/

/-- `atoms(Γ)`: the primitives (Symbols :11-13), carried as a list.
REPRESENTATION NOTE (the audit drove this): this Mathlib's Finset
membership lemmas (`Finset.mem_union`, `mem_singleton`, `mem_insert_self`)
each carry `Classical.choice` in their dependency chains, which the
corridor's audit standard refuses; the List/Multiset layer is clean
([propext, Quot.sound]), so the library is a List and every set face below
routes through `List.mem_*`. The list is a RECORD of the primitives; a
per-instance dedup obligation (no duplicated primitives) is carried by the
instance, never asserted here. -/
abbrev Library := List Atom6

/-- A closed-form bit price: `(k+1) * log2 m + (k-1) * log2 n` (Operators
:64-66), carried as the integer quadruple so every comparison routes
through the integer-power bridge (DB5). -/
structure BitPrice where
  ka : ℕ -- the (k+1) coefficient on the atoms log
  m : ℕ  -- |atoms|+1
  kb : ℕ -- the (k-1) coefficient on the bonds log
  n : ℕ  -- |bonds|

def BitPrice.X (p : BitPrice) : ℕ := p.m ^ p.ka * p.n ^ p.kb

/-- The price's ordering against an integer budget `c` (in bits): the
exact-log ordering, by the integer-power bridge (DB5; Run 1265 D2's priced
route: "a*log2 m + b*log2 n < c iff m^a * n^b < 2^c ... no Real analysis in
the kernel path"). -/
def BitPrice.ltNat (p : BitPrice) (c : ℕ) : Prop := p.X < 2 ^ c

instance (p : BitPrice) (c : ℕ) : Decidable (p.ltNat c) :=
  inferInstanceAs (Decidable (p.X < 2 ^ c))

-- THE AUDIT FINDING (Run 1268, banked): this Mathlib's entire Nat.Log
-- module drags Classical.choice through every lemma (`Nat.log_lt_iff_lt_pow`,
-- `Nat.log2_eq_log_two`, all probed), which the corridor's audit standard
-- refuses. UPDATE (Run 1283/1285): the log-agreement face is now BANKED
-- choice-free via the re-derived spec below (`myLog2`), which also makes
-- the D5-D count face's arithmetic exact (`myLog2_eight_pow`: log2(8) = 3).

/-- The comparison is order-preserving in the budget: the choice-free face
of the price's ordering (the integer-power bridge is a genuine price
ordering, not an arbitrary test). -/
theorem ltNat_mono (p : BitPrice) (c c' : ℕ) (h : c ≤ c') (hlt : p.ltNat c) :
    p.ltNat c' :=
  Nat.lt_of_lt_of_le hlt (Nat.pow_le_pow_right (by decide) h)

/-- Operand count of an arrangement: k in the price formula. Negation joins
nothing, so it does not change the operand count. -/
def operandCount : ∀ {k : Kd}, Term k -> ℕ
  | _, Term.astate _ => 1
  | _, Term.astruct _ => 1
  | _, Term.bonded _ x y => operandCount x + operandCount y
  | _, Term.neg x => operandCount x

/-- Bond-application count: k-1 for a tree arrangement. -/
def bondCount : ∀ {k : Kd}, Term k -> ℕ
  | _, Term.astate _ => 0
  | _, Term.astruct _ => 0
  | _, Term.bonded _ x y => bondCount x + bondCount y + 1
  | _, Term.neg x => bondCount x

/-- Negation does not enter the bond count (Operators :77: "negation is not
one of them, so it does not enter that count"). -/
theorem bondCount_neg {k : Kd} (x : Term k) :
    bondCount (Term.neg x) = bondCount x := rfl

/-- The price of an arrangement over library `G` (Operators :64-66 with
`|bonds| = 8` after D5-D, `Bond.all_len`; |atoms| = the primitives' record
length). -/
def priceOf (G : Library) (t : TSig) : BitPrice :=
  ⟨operandCount t.2 + 1, (G : List Atom6).length + 1, bondCount t.2, 8⟩

theorem priceOf_X_pos (G : Library) (t : TSig) :
    0 < (priceOf G t).X := by
  simp only [priceOf, BitPrice.X]
  exact Nat.mul_pos (Nat.pow_pos (Nat.zero_lt_succ _))
    (Nat.pow_pos (by decide))

/-! ## The choice-free log2 spec (L2-C; the D5-D count face's arithmetic) -/

/-- A choice-free floor-of-log2 over the naturals, re-derived from core Nat
lemmas (L2-C; this Mathlib's Nat.Log module is choiceful end to end, Run
1268's probed finding). `myLog2 0 = 0` by convention; the price never
evaluates it at 0 (`priceOf_X_pos`). Fuel-recursive so the termination is
structural: `myLog2 X = myLog2Aux X X`, and the fuel is sufficient for
every X (`myLog2Aux_spec`'s hypothesis). -/
def myLog2Aux : ℕ -> ℕ -> ℕ
  | 0, _ => 0
  | (f + 1), X => if X < 2 then 0 else myLog2Aux f (X / 2) + 1

def myLog2 (X : ℕ) : ℕ := myLog2Aux X X

/-- The spec: `2 ^ (myLog2 X) ≤ X < 2 ^ (myLog2 X + 1)` for `0 < X`. -/
theorem myLog2Aux_spec : ∀ (f X : ℕ), 0 < X -> X ≤ f ->
    2 ^ myLog2Aux f X ≤ X ∧ X < 2 ^ (myLog2Aux f X + 1) := by
  intro f
  induction f with
  | zero =>
    intro X hX hf
    exact absurd hX (by rw [Nat.eq_zero_of_le_zero hf]; exact Nat.not_lt_zero 0)
  | succ f ih =>
    intro X hX hf
    cases Nat.lt_or_ge X 2 with
    | inl h2 =>
      simp only [myLog2Aux, if_pos h2]
      refine ⟨Nat.one_le_iff_ne_zero.mpr (Nat.ne_of_gt hX), ?_⟩
      show X < 2
      exact h2
    | inr h2 =>
      have hX2 : 0 < X / 2 := Nat.one_le_div_iff (by decide) |>.mpr h2
      have hXf : X / 2 ≤ f :=
        Nat.le_of_lt_succ (Nat.lt_of_lt_of_le (Nat.div_lt_self hX (by decide)) hf)
      have hrec : myLog2Aux (f + 1) X = myLog2Aux f (X / 2) + 1 := by
        simp only [myLog2Aux]
        rw [if_neg (Nat.not_lt.mpr h2)]
      have ihm := ih (X / 2) hX2 hXf
      rw [hrec]
      constructor
      · have hdm : 2 * (X / 2) ≤ X := by
          rw [Nat.mul_comm]
          exact Nat.div_mul_le_self X 2
        rw [Nat.pow_succ, Nat.mul_comm (2 ^ myLog2Aux f (X / 2)) 2]
        exact Nat.le_trans (Nat.mul_le_mul_left 2 ihm.1) hdm
      · have hmod : X < 2 * (X / 2) + 2 := by
          calc X = 2 * (X / 2) + X % 2 := (Nat.div_add_mod X 2).symm
            _ < 2 * (X / 2) + 2 := Nat.add_lt_add_left (Nat.mod_lt X (by decide)) _
        calc X < 2 * (X / 2) + 2 := hmod
          _ = 2 * (X / 2 + 1) := (Nat.mul_add 2 (X / 2) 1).symm
          _ ≤ 2 * 2 ^ (myLog2Aux f (X / 2) + 1) :=
              Nat.mul_le_mul_left 2 (Nat.succ_le_of_lt ihm.2)
          _ = 2 ^ (myLog2Aux f (X / 2) + 1) * 2 := Nat.mul_comm _ _

theorem myLog2_spec (hX : 0 < X) :
    2 ^ myLog2 X ≤ X ∧ X < 2 ^ (myLog2 X + 1) :=
  myLog2Aux_spec X X hX (Nat.le_refl X)

/-- The D2 log-agreement iff, BANKED choice-free: the integer-power
bridge's ordering IS the exact-log ordering. -/
theorem myLog2_lt_iff_lt_pow (hX : 0 < X) (c : ℕ) :
    myLog2 X < c ↔ X < 2 ^ c := by
  constructor
  · intro h
    exact Nat.lt_of_lt_of_le (myLog2_spec hX).2
      (Nat.pow_le_pow_right (by decide) (Nat.add_one_le_iff.mpr h))
  · intro h
    rcases Nat.lt_or_ge (myLog2 X) c with hlt | hge
    · exact hlt
    · exact absurd h (Nat.not_lt.mpr
        (Nat.le_trans (Nat.pow_le_pow_right (by decide) hge) (myLog2_spec hX).1))

theorem ltNat_iff_mylog (p : BitPrice) (c : ℕ) (hX : 0 < p.X) :
    p.ltNat c ↔ myLog2 p.X < c := (myLog2_lt_iff_lt_pow hX c).symm

/-- THE D5-D COUNT FACE'S ARITHMETIC, EXACT: with `|bonds| = 8` the
price's bond term is an integer - log2(8) = 3, so a k-operand
arrangement's bond term is 3*(k-1) bits. The corpus's own arithmetic at
Operators :43 ("seven cost 2.8 bits each") becomes EIGHT COST 3 BITS EACH
under the EQUIV split, and the 2.8-bit irrationality the merged set
carried is gone: the split maximizes expression AND lands the bond term
on the exact integer grid. -/
theorem myLog2_eight_pow (kb : ℕ) : myLog2 (8 ^ kb) = 3 * kb := by
  have h8 : (8:ℕ) ^ kb = 2 ^ (3 * kb) := by rw [Nat.pow_mul]
  have hX : 0 < 8 ^ kb := Nat.pow_pos (by decide : 0 < (8:ℕ))
  have hX2 : 0 < 2 ^ (3 * kb) := Nat.pow_pos (by decide : 0 < (2:ℕ))
  rw [h8]
  rcases Nat.lt_or_ge (myLog2 (2 ^ (3 * kb))) (3 * kb) with hlt | hge
  · exact absurd hlt
      ((myLog2_lt_iff_lt_pow hX2 (3 * kb)).not.mpr (Nat.lt_irrefl _))
  · exact Nat.le_antisymm (Nat.le_of_lt_succ
      ((myLog2_lt_iff_lt_pow hX2 (3 * kb + 1)).mpr
        (by rw [Nat.pow_succ, Nat.mul_comm (2 ^ (3 * kb)) 2, Nat.two_mul (2 ^ (3 * kb))];
            exact Nat.lt_add_of_pos_right hX2)))
      hge

/-- Fig 12 :125-130: two currencies, bits and actions, which do not add.
"Summing them into one figure is the error this names, not the fix for it."
D1 (corpus-fixed, Run 1265): the Mint bargain's units are BITS (Rissanen
MDL, Fig 5 :45); the actions currency prices finding out whether it holds
and is carried, never summed. -/
structure Currencies where
  bits : ℕ    -- the description's price: the Mint bargain's units
  actions : ℕ -- the finding-out's price: never consumed by the bargain

/-! ## The per-slot residual (O1.7; Fig 1 :19; Symbols :36-48) -/

/-- The residual as a finite slot map: slot s's reading is the s-th entry
(Fig 1 :19: "The residual is indexed by object slot, not aggregated";
Symbols :41-44: one object, region or entity being tracked). -/
abbrev Residual := List ℤ

/-- The per-slot reading: slot s's entry, 0 beyond the tracked slots. Kept
as a plain structural match so every equation is rfl-computable (List.getD
unfolds through Option.getD and is not simp-stable here). -/
def slotRead (R : Residual) (s : ℕ) : ℤ :=
  match R, s with
  | [], _ => 0
  | v :: _, 0 => v
  | _ :: t, s + 1 => slotRead t s

/-- `R+_s`, the live mass: the positive part of the residual on slot s
(Symbols :45-48). -/
def liveMass (R : Residual) (s : ℕ) : ℤ :=
  if 0 < slotRead R s then slotRead R s else 0

theorem liveMass_lt_iff (R : Residual) (s : ℕ) :
    0 < liveMass R s ↔ 0 < slotRead R s := by
  unfold liveMass
  split
  · next => exact Iff.rfl
  · next h => exact iff_of_false (lt_irrefl 0) h

/-- SUPPORT (Fig 5 :29; Fig 1 :20: "Support is satisfied when some slot
carries positive mass"): existential over slots, NEVER a global reading. -/
def Support (R : Residual) : Prop := ∃ s : ℕ, 0 < liveMass R s

theorem support_cons (v : ℤ) (t : Residual) :
    Support (v :: t) ↔ 0 < liveMass (v :: t) 0 ∨ Support t := by
  constructor
  · rintro ⟨s, hs⟩
    cases s with
    | zero => exact Or.inl hs
    | succ s' => exact Or.inr ⟨s', hs⟩
  · rintro (h | ⟨s, hs⟩)
    · exact ⟨0, h⟩
    · exact ⟨s + 1, hs⟩

/-- The bounded search for a live slot is exact: beyond the tracked slots
the reading is 0, so the existential is decidable (O1.5's support face). -/
def supportB (R : Residual) : Bool := R.any fun v => decide (0 < v)

theorem supportB_cons (v : ℤ) (t : Residual) :
    supportB (v :: t) = (decide (0 < v) || supportB t) := by
  simp only [supportB, List.any_cons]

theorem live0_cons (v : ℤ) (t : Residual) :
    0 < liveMass (v :: t) 0 ↔ 0 < v :=
  Iff.trans (liveMass_lt_iff (v :: t) 0) Iff.rfl

theorem supportB_cons_true_of_dec (v : ℤ) (t : Residual) (h : decide (0 < v) = true) :
    supportB (v :: t) = true := by
  rw [supportB_cons, h, Bool.true_or]

theorem supportB_cons_true_of_sup (v : ℤ) (t : Residual) (h : supportB t = true) :
    supportB (v :: t) = true := by
  rw [supportB_cons, h, Bool.or_true]

theorem support_dec_or_of_supportB_cons (v : ℤ) (t : Residual)
    (h : supportB (v :: t) = true) : decide (0 < v) = true ∨ supportB t = true := by
  rw [supportB_cons, Bool.or_eq_true] at h
  exact h

theorem support_iff (R : Residual) : Support R ↔ supportB R = true := by
  induction R with
  | nil =>
    constructor
    · rintro ⟨s, hs⟩
      rw [liveMass_lt_iff] at hs
      simp only [slotRead] at hs
      exact absurd hs (lt_irrefl 0)
    · rintro h
      simp [supportB, List.any] at h
  | cons v t ih =>
    rw [support_cons, ih]
    constructor
    · rintro (h | h)
      · exact supportB_cons_true_of_dec v t
          ((decide_eq_true_eq (p := 0 < v)).mpr ((live0_cons v t).mp h))
      · exact supportB_cons_true_of_sup v t h
    · intro h
      rcases support_dec_or_of_supportB_cons v t h with h' | h'
      · exact Or.inl ((live0_cons v t).mpr (of_decide_eq_true h'))
      · exact Or.inr h'

instance (R : Residual) : Decidable (Support R) :=
  decidable_of_iff _ (support_iff R).symm

/-- Fig 1 :13, :20-22: "a global R near zero with one live slot residual is
a legal state" and "Aggregating across slots is how a live signal
disappears into an average". The witness: the aggregate is 0 while slot 0
is live - the aggregate CANNOT be the support signal. -/
theorem legal_state :
    ∃ R : Residual, R.sum = 0 ∧ Support R :=
  ⟨[1, -1], by decide, ⟨0, by decide⟩⟩

/-! ## The closure (O1.4; Fig 6 :21; Fig 8 :32) -/

-- The closure's base is the library declared above, `List Atom6`.

/-- `closure(Γ)` as an inductive predicate (Symbols :14-17: everything
expressible by combining the primitives, at any depth). -/
inductive InClosure (G : Library) : (k : Kd) -> Term k -> Prop
  | stIn (s : StateKind) (h : Sum.inl s ∈ G) : InClosure G .st (Term.astate s)
  | srIn (r : StructKind) (h : Sum.inr r ∈ G) : InClosure G .sr (Term.astruct r)
  | bondedIn (b : Bond) {k : Kd} {x : Term k} {y : Term (Kd.other k)}
      (hx : InClosure G k x) (hy : InClosure G (Kd.other k) y) :
      InClosure G (Kd.other k) (Term.bonded b x y)
  | negIn {k : Kd} {x : Term k} (hx : InClosure G k x) : InClosure G k (Term.neg x)

/-- THE CLOSURE WALL (T2.6 / O1.4; Fig 6 :21 "MINT composes inside the
closure and can never add an atom"; Fig 8 :32 "no search, however long,
adds an atom"): every term in the closure has its atoms drawn from `G`. -/
theorem closure_wall (G : Library) {k : Kd} {t : Term k} (h : InClosure G k t) :
    ∀ a ∈ atomsOf t, a ∈ G := by
  induction h with
  | stIn s h =>
      intro a ha
      simp only [atomsOf, List.mem_singleton] at ha
      rw [ha]; exact h
  | srIn r h =>
      intro a ha
      simp only [atomsOf, List.mem_singleton] at ha
      rw [ha]; exact h
  | bondedIn b hx hy ihx ihy =>
      intro a ha
      simp only [atomsOf, List.mem_append] at ha
      rcases ha with ha | ha
      · exact ihx a ha
      · exact ihy a ha
  | negIn hx ih =>
      exact ih

/-- The closure's characterization: membership IS the atoms-subset. This
is Fig 8 :32's "This one is definitional: it is what closure means", and it
makes the REACHABILITY guard decidable. -/
theorem in_closure_iff (G : Library) {k : Kd} (t : Term k) :
    InClosure G k t ↔ (∀ a ∈ atomsOf t, a ∈ G) := by
  constructor
  · exact closure_wall G
  · intro h
    induction t with
    | astate s => exact InClosure.stIn s (h (Sum.inl s) (by simp [atomsOf]))
    | astruct r => exact InClosure.srIn r (h (Sum.inr r) (by simp [atomsOf]))
    | bonded b x y ihx ihy =>
        refine InClosure.bondedIn b ?_ ?_
        · exact ihx fun a ha => h a (List.mem_append_left _ ha)
        · exact ihy fun a ha => h a (List.mem_append_right _ ha)
    | neg x ih => exact InClosure.negIn (ih h)

/-- Fig 8 :32's definitional face: composing inside the closure never
leaves it. -/
theorem compose_inside (G : Library) {k : Kd} (b : Bond) (x : Term k)
    (y : Term (Kd.other k)) (hx : InClosure G k x) (hy : InClosure G (Kd.other k) y) :
    InClosure G (Kd.other k) (Term.bonded b x y) := InClosure.bondedIn b hx hy

/-- IMPORT is the only operator that moves the wall (Fig 6 :21-22): adding
the atom `a` makes `a` itself reachable, which was impossible before. -/
def insertAtom (G : Library) (a : Atom6) : Library := a :: G

theorem import_reaches_new (G : Library) (a : Atom6) (ha : a ∉ G) :
    (∀ b ∈ atomsOf (atomTerm a).2, b ∈ insertAtom G a) ∧
    ¬(∀ b ∈ atomsOf (atomTerm a).2, b ∈ G) := by
  constructor
  · intro b hb
    rw [atomsOf_atomTerm, List.mem_singleton] at hb
    rw [hb]
    exact List.mem_cons_self
  · intro hall
    exact ha (hall a (by rw [atomsOf_atomTerm]; exact List.mem_singleton_self a))

/-- The reachability guard (Fig 5 :30) as the closure's face. -/
def Reachable (G : Library) (t : TSig) : Prop := ∀ a ∈ atomsOf t.2, a ∈ G

theorem reachable_iff_in_closure (G : Library) (t : TSig) :
    Reachable G t ↔ InClosure G t.1 t.2 := by
  rw [Reachable, in_closure_iff]

/-- The bounded check for the reachability guard, exact by
`List.all_eq_true`. -/
def reachableB (G : Library) (t : TSig) : Bool :=
  (atomsOf t.2).all fun a => decide (a ∈ G)

theorem reachable_iff_bool (G : Library) (t : TSig) :
    Reachable G t ↔ reachableB G t = true := by
  rw [Reachable, reachableB, List.all_eq_true]
  constructor
  · intro h x hx
    exact decide_eq_true_eq.mpr (h x hx)
  · intro h a ha
    exact of_decide_eq_true (h a ha)

instance (G : Library) (t : TSig) : Decidable (Reachable G t) :=
  decidable_of_iff _ (reachable_iff_bool G t).symm

/-! ## NOVELTY (O1.5; Fig 5 :31; Fig 6 :22) -/

/-- `phi ∉ atoms(Γ)`: novel relative to atoms, not to the world (Fig 6
:22). An atom term is novel iff its atom is not a primitive; a composed
term is never an atom, so it is always novel. -/
def Term.atomCode : ∀ {k : Kd}, Term k -> Option Atom6
  | _, Term.astate s => some (Sum.inl s)
  | _, Term.astruct r => some (Sum.inr r)
  | _, Term.bonded _ _ _ => none
  | _, Term.neg _ => none

def novelB (G : Library) {k : Kd} (t : Term k) : Bool :=
  match Term.atomCode t with
  | some a => !(decide (a ∈ G))
  | none => true

def Novel (G : Library) (t : TSig) : Prop := novelB G t.2 = true

instance (G : Library) (t : TSig) : Decidable (Novel G t) :=
  inferInstanceAs (Decidable (novelB G t.2 = true))

/-! ## The Mint model and the bargain (O1.5; Formula step 3; Run 1258) -/

/-- The per-instance model (DB3, D4): the library, the residual, the
re-scoring `left(R,phi)` supplied per instance, the measured incumbent cost
`budget` in bits, and negation's price carried UNRESOLVED (Operators
:77-78: "What a unary operator costs is open: an atom slot, nothing, or the
choice of what to negate" - never silently zero; see
`negPrice_carried_open`). -/
structure MintModel where
  G : Library
  R : Residual
  left : TSig -> ℕ
  budget : ℕ
  negPrice : ℕ

/-- THE MINT BARGAIN at the corpus form (Fig 5 :42-44; Formula step 3;
Run 1258: the bill's formal home): `cost(phi) + left(R,phi) < cost(R)`.
`cost(phi)` enters through its closed form's ordering (DB5): `X < 2^c` is
the exact-log content of `cost(phi) < c`, so the existential pins
`c = budget - left`. -/
def bargainAt (M : MintModel) (budget : ℕ) (t : TSig) : Prop :=
  ∃ d : ℕ, budget = M.left t + d ∧ BitPrice.ltNat (priceOf M.G t) d

theorem bargainAt_iff (M : MintModel) (budget : ℕ) (t : TSig) :
    bargainAt M budget t ↔ (M.left t ≤ budget ∧ BitPrice.ltNat (priceOf M.G t) (budget - M.left t)) := by
  constructor
  · rintro ⟨d, hd, hlt⟩
    refine ⟨?_, ?_⟩
    · rw [hd]; exact Nat.le_add_right _ _
    · rw [hd, Nat.add_sub_cancel_left]; exact hlt
  · rintro ⟨hle, hlt⟩
    exact ⟨budget - M.left t, (Nat.add_sub_cancel' hle).symm, hlt⟩

instance (M : MintModel) (budget : ℕ) (t : TSig) : Decidable (bargainAt M budget t) :=
  decidable_of_iff _ (bargainAt_iff M budget t).symm

/-- D4's open row, stated so it cannot be silent: the unresolved negation
price is carried in the model and the current bridge provably does not
consume it. Any resolution is a D4 decision, not a default. -/
theorem negPrice_carried_open (M : MintModel) (t : TSig) :
    bargainAt M M.budget t =
      bargainAt { M with negPrice := M.negPrice + 1 } M.budget t := rfl

/-- THE MINT PREDICATE: the three guards AND the bargain - a product, not a
checklist (Fig 5 :33, :41: "Any one of them at zero stops the mint
entirely"). Guard order is when each becomes checkable (Fig 5 :34-39):
SUPPORT before the search, REACHABILITY during, NOVELTY after. -/
def mintOK (M : MintModel) (cur : Currencies) (t : TSig) : Prop :=
  Support M.R ∧ Reachable M.G t ∧ Novel M.G t ∧ bargainAt M cur.bits t

theorem mintOK_faces (M : MintModel) (cur : Currencies) (t : TSig) :
    mintOK M cur t ↔
      (Support M.R ∧ Reachable M.G t ∧ Novel M.G t ∧ bargainAt M cur.bits t) :=
  Iff.rfl

instance (M : MintModel) (cur : Currencies) (t : TSig) : Decidable (mintOK M cur t) := by
  unfold mintOK
  infer_instance

/-- Fig 5 :41's inertness faces: any one guard at zero stops the mint
entirely, "which is why a system that is minting nothing may have nothing
wrong with its minting". -/
theorem mint_inert_without_support (M : MintModel) (cur : Currencies) (t : TSig)
    (h : ¬ Support M.R) : ¬ mintOK M cur t := fun hm => h hm.1

theorem mint_inert_unreachable (M : MintModel) (cur : Currencies) (t : TSig)
    (h : ¬ Reachable M.G t) : ¬ mintOK M cur t := fun hm => h hm.2.1

theorem mint_inert_without_novelty (M : MintModel) (cur : Currencies) (t : TSig)
    (h : ¬ Novel M.G t) : ¬ mintOK M cur t := fun hm => h hm.2.2.1

theorem mint_inert_without_bargain (M : MintModel) (cur : Currencies) (t : TSig)
    (h : ¬ bargainAt M cur.bits t) : ¬ mintOK M cur t := fun hm => h hm.2.2.2

/-- D1's enforcement, the no-summing type rule (Fig 12 :130): the mint
verdict is a function of the BITS currency alone; the actions currency is
carried and never consumed. No comparison between the currencies
type-checks through the predicate. -/
theorem mint_bits_only (M : MintModel) (c c' : Currencies) (h : c.bits = c'.bits)
    (t : TSig) : mintOK M c t ↔ mintOK M c' t := by
  unfold mintOK bargainAt
  rw [h]

/-! ## The append-only transition (O1.6; Formula step 4; Fig 6 :42-46) -/

/-- The origin stamp (Formula step 4: "stamped with origin and seq"). A
refusal is an entry too: the term it refuses is APPENDED, never deleted
(Fig 5 :53-55; Fig 6 :42-43). -/
inductive Origin
  | minted
  | imported
  | refused
  deriving DecidableEq

structure Entry where
  term : TSig
  origin : Origin
  seq : ℕ

abbrev Record := List Entry

/-- ACCEPT: append a stamped entry. -/
def acceptEntry (r : Record) (e : Entry) : Record := r ++ [e]

/-- REFUSE: append a refusal entry; nothing leaves the record; what falls
is the reach (Fig 5 :54-55; Fig 6 :42-46; Seat Map :188). -/
def refuseEntry (r : Record) (e : Entry) : Record :=
  r ++ [{ e with origin := Origin.refused }]

/-- T2.1 NON-DELETION, the record's core face: an entry in the history
remains in the history under BOTH operations. -/
theorem non_deletion (r : Record) (e e' : Entry) (h : e ∈ r) :
    e ∈ acceptEntry r e' ∧ e ∈ refuseEntry r e' :=
  ⟨List.mem_append_left _ h, List.mem_append_left _ h⟩

theorem accept_len (r : Record) (e : Entry) :
    (acceptEntry r e).length = r.length + 1 := by simp [acceptEntry]

theorem refuse_len (r : Record) (e : Entry) :
    (refuseEntry r e).length = r.length + 1 := by simp [refuseEntry]

/-- The standing to be composed over (Fig 5 :54-55; Fig 6 :44-46; Seat Map
:188): an entry is refused iff a refusal entry bearing the same term is in
the record. Layer-1 form; the reach-falls theorem (T2.9) prices MID and is
NOT built here. -/
def isRefusedEntry (r : Record) (e : Entry) : Prop :=
  ∃ e' ∈ r, e'.origin = Origin.refused ∧ e'.term = e.term

/-- Fig 6 :46: a store that deleted could not tell never-held from
held-and-given-up. The append-only record CAN: after accept-then-refuse the
term is BOTH in the record AND refused. -/
theorem held_then_refused :
    ∃ (r : Record) (e : Entry), e ∈ r ∧ isRefusedEntry r e := by
  refine ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩,
    ⟨⟨.st, Term.astate StateKind.space⟩, .refused, 1⟩],
    ⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩, ?_,
    ⟨⟨.st, Term.astate StateKind.space⟩, .refused, 1⟩, ?_, rfl, rfl⟩
  · simp
  · simp

/-- And a never-held term is neither: the two facts are distinguishable. -/
theorem never_held_distinct :
    ∃ (r : Record) (e : Entry), ¬(e ∈ r) ∧ ¬(isRefusedEntry r e) := by
  refine ⟨[⟨⟨.st, Term.astate StateKind.space⟩, .minted, 0⟩,
    ⟨⟨.st, Term.astate StateKind.space⟩, .refused, 1⟩],
    ⟨⟨.st, Term.astate StateKind.time⟩, .minted, 0⟩, ?_, ?_⟩
  · simp
  · rintro ⟨e', he', horigin, hterm⟩
    simp only [List.mem_cons, List.not_mem_nil] at he'
    rcases he' with rfl | rfl | hnil
    · simp at horigin
    · simp at hterm
    · exact hnil.elim

/-- T2.8's persistence half (Run 1255's V9; Run 1259's T-2): the per-slot
residual's ledger is append-only too. The DECAY half is a measured quantity
of the channel model (Layer 3, D3-F) and prices as a parameter, never a
theorem. -/
abbrev ObsLog := List (ℕ × ℤ)

def appendObs (L : ObsLog) (o : ℕ × ℤ) : ObsLog := L ++ [o]

theorem residual_persistence (L : ObsLog) (o o' : ℕ × ℤ) (h : o ∈ L) :
    o ∈ appendObs L o' := List.mem_append_left _ h

/-! ## The audit probes (TL-B2) -/

#print axioms Kd.other_ne
#print axioms Kd.other_other
#print axioms substrate_six
#print axioms substrate_covers
#print axioms Bond.all_len
#print axioms Bond.isSymm_pequiv
#print axioms myLog2_spec
#print axioms myLog2_lt_iff_lt_pow
#print axioms myLog2_eight_pow
#print axioms ltNat_iff_mylog
#print axioms ltNat_mono
#print axioms swap_alters
#print axioms ltNat_mono
#print axioms bondCount_neg
#print axioms priceOf_X_pos
#print axioms liveMass_lt_iff
#print axioms support_iff
#print axioms legal_state
#print axioms closure_wall
#print axioms in_closure_iff
#print axioms compose_inside
#print axioms import_reaches_new
#print axioms reachable_iff_in_closure
#print axioms bargainAt_iff
#print axioms negPrice_carried_open
#print axioms mintOK_faces
#print axioms mint_inert_without_support
#print axioms mint_inert_unreachable
#print axioms mint_inert_without_novelty
#print axioms mint_inert_without_bargain
#print axioms mint_bits_only
#print axioms non_deletion
#print axioms accept_len
#print axioms refuse_len
#print axioms held_then_refused
#print axioms never_held_distinct
#print axioms residual_persistence

end Tether
