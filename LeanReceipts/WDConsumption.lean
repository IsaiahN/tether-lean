import LeanReceipts.Statement
import LeanReceipts.Solution
import LeanReceipts.WDL1
import Mathlib.Tactic

/-!
# WDConsumption - TRACK-A STEP-2: THE WD-L1 CONSUMPTION ROW

THE ONE QUESTION (Run 1178's honest residue, the consumption row's gate):
LAND THE CORRIDOR'S SAT_n PREDICATE IN LEAN, then instantiate the Run 1175
per-row certificates against it, so the WD-L1 clause is CONSUMED at corridor
rows - the per-row certificates move from Python-side receipts to
kernel-checked instances.

THE PREDICATE FACE (STEP-1, landed before this module was built): the
corridor's SAT_n predicate IS `satOfBits` (LeanReceipts.Statement), the
run177/180 encoding. Byte gate: three routes (route A: run177_toy_witness.py
exec'd verbatim; route B: wf_v3_attempt.ftab_for; route C: Lean satOfBits
(bitsOf n v)) are THREE-WAY BYTE-IDENTICAL at n = 6, 7, 8, 10 (same SHA256
per width; log track_a_bytegate_20261211.log, out track_a_bytegate_out.json:
n=6 990b29bf.., n=7 6da7a9e0.., n=8 8d0dd8b1.., n=10 73b65a94..; census gates
24/50/105/468 one-points OK). THE CORRECTION BANKED: the Run 1178 honest
residue's premise "the per-row certificates' truth tables are the corridor's
SAT_n (the run177 encoding), NOT the toy `satOfBits`" is REFUTED at the
predicate face by the byte gate: satOfBits is the corridor's SAT_n. The
delta from dnfVal's decode language, named: dnfVal evaluates a DNF (a list
of `List Lit`) on a string; the corridor's SAT_n is decode-then-satisfy (a
prefix-free parse into a `Form`, then satisfiability over the four 2-bit
assignments, failed decodes = 0, trailing bits padding). The consumption row
uses satOfBits as `f` and dnfVal only inside the exactness hypothesis `hrep`
(where it is the right vocabulary: a DNF's classification).

THE OBJECT-COLLAPSE FACE CHECKED (FWD-3's class refused): every certificate
clause below is stated against satOfBits, the corridor's predicate - never
against dnfVal's decode language; dnfVal appears only in the exactness
hypotheses, which is its own office (a DNF exactness check, Run 1094).

THE INSTANCES (the banked Run 1175 certificates, p5_reach_out.json
cert_X / cert_pairs, MSB-first bit indices = Statement.lean's bitsOf):
row 7:  k = 3  (X = 0100000, 1010010, 1000000; 3 pair witnesses)
row 8:  k = 6  (X = 01000000, 10101000, 11100010, 11101100, 10100100,
        10000000; 15 pair witnesses)
row 10: k = 13 (13 points, 78 pair witnesses)
Every clause closed by decide in the kernel against satOfBits. The demand
faces instantiate wdl1_demand with the banked exact minimum s = k per row:
n=7 via dnf7 (3 terms; receipt7 kernel-proven in Solution.lean), n=8 via
dnf8n (6 terms; check8full decided fresh here), n=10 via dnf10 (13 terms;
receipt10 kernel-proven in Solution.lean), concluding 2*k - 1 <= demandRow s:
the demand rows 5 / 11 / 25 kernel-certified end-to-end at the corridor's
own predicate.

THE CONTINUATION (LOOP-2, this module extended in place): rows 9 / 11
instantiated the same way. The exactness faces had NO banked kernel DNF
(the priced extension Run 1220 named); they are kernel-decided DIRECTLY
here from the record's banked COLLAPSE covers (measure_ladder_691113_rungs
.jsonl: n=9 sparse s=10, 10 patterns; n=11 sparse s=21, 21 patterns),
transcribed byte-verified Python-side first (track_a_cont_price: 0 errors
over all 2^9 / 2^11 inputs through the banked parse). The byte gate at the
NEW widths ran BEFORE the build (F-A7's face): routes A/B/C three-way
byte-identical at n=9 (224 one-points, SHA256 2c9cb715231497caa93e484feef4b
930f9df51de6c78c1198ecac6d4d4660407) and n=11 (962 one-points, SHA256
11488a332313e4554134cfb4c8e9440b99c094e3431eecb2c146b47e306d3398), log
track_a_cont_bytegate_*.log. Row 9: k = 10 (10 points, 45 pair witnesses),
demand row 2*10-1 = 19 via sterms9 (the banked 10-term cover, check9full
decided fresh). Row 11: k = 21 (21 points, 210 pair witnesses), demand row
2*21-1 = 41 via sterms11 (the banked 21-term cover, check11full decided
fresh). The demand rows 19 / 41 join 5 / 11 / 25 as kernel-certified
end-to-end.

THE SCOPE (the layer line, named): LOWER BOUNDS ON minDNF AT THE TESTED
CERTIFICATE FORM ONLY, per-width scope (n in {7, 8, 9, 10, 11}), per-instance
predicate (the corridor's SAT_n). Never an all-N statement, never a circuit
lower bound, NOT a P = NP or P != NP claim, NOT an impossibility claim of
any kind. The exactness face rides the banked kernel receipts
(receipt7/receipt10) and one fresh decide (check8full); the all-N face stays
gated on T7. NO P = NP OR P != NP CLAIM ANYWHERE. The kernel is the arbiter:
the audit below is the acceptance test (propext-class or cleaner, NO
sorryAx). T7 stays PRICED and NEVER ATTEMPTED. P VS NP: OPEN. Circle.
-/

set_option maxHeartbeats 100000000
set_option maxRecDepth 5000000

namespace WDConsumption

/-! ### §0 Bool helpers -/

theorem beq_true_of {a b : Bool} (h : (a == b) = true) : a = b := by
  cases a <;> cases b <;> simp_all

theorem beq_mpr {a b : Bool} (h : a = b) : (a == b) = true := by
  cases a <;> cases b
  · rfl
  · exact Bool.noConfusion h
  · exact Bool.noConfusion h
  · rfl

/-! ### §1 The bitsOf bridge (the width-n strings are exactly bitsOf n of a
value; needed to carry the banked truth-table receipts to the quantified
exactness hypothesis) -/

/-- The bit's integer value. -/
def bval (b : Bool) : Nat := if b then 1 else 0

/-- The integer a bit string denotes (MSB-first: the head is the most
significant bit, matching Statement.lean's `bitsOf`). -/
def valOf : List Bool → Nat
  | [] => 0
  | b :: rest => bval b * 2 ^ rest.length + valOf rest

theorem valOf_lt : ∀ (a : List Bool), valOf a < 2 ^ a.length := by
  intro a
  induction a with
  | nil => exact Nat.zero_lt_one
  | cons b rest ih =>
    show bval b * 2 ^ rest.length + valOf rest < 2 ^ (rest.length + 1)
    rw [pow_succ]
    cases b
    · show 0 * 2 ^ rest.length + valOf rest < 2 ^ rest.length * 2
      omega
    · show 1 * 2 ^ rest.length + valOf rest < 2 ^ rest.length * 2
      omega

/-- A pointwise map congruence (local: the closure's `List.map_ext` sits
outside this import set). -/
theorem map_congr {l : List Nat} {f g : Nat → Bool}
    (h : ∀ a ∈ l, f a = g a) : l.map f = l.map g := by
  induction l with
  | nil => rfl
  | cons x rest ih =>
    have hx : f x = g x := h x (List.mem_cons_self ..)
    have hrest : ∀ a ∈ rest, f a = g a := fun a ha =>
      h a (List.mem_cons_of_mem _ ha)
    rw [List.map_cons, List.map_cons, hx, ih hrest]

/-- The map-shift identity over `List.range`. -/
theorem map_range_succ {α : Type} (m : Nat) (F : Nat → α) :
    (List.range (m + 1)).map F = F 0 :: (List.range m).map (fun i => F (i + 1)) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.range_succ, List.map_append, ih, List.cons_append,
      List.range_succ, List.map_append, List.map_cons, List.map_nil]
    rfl

/-- Halving mod-2 idempotence (choice-free). -/
theorem mod2_idem (q : Nat) : q % 2 % 2 = q % 2 :=
  Nat.mod_eq_of_lt (Nat.mod_lt q (by omega))

/-- Peeling one mod-2 off a power-of-two modulus (choice-free). -/
theorem mod2_peel (q k : Nat) (hk : 0 < k) : q % 2 ^ k % 2 = q % 2 := by
  obtain ⟨k', hk'⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  rw [hk']
  have h1 : 2 * (q / 2) + q % 2 = q := Nat.div_add_mod q 2
  have h2 : 2 ^ k' * (q / 2 / 2 ^ k') + q / 2 % 2 ^ k' = q / 2 :=
    Nat.div_add_mod (q / 2) (2 ^ k')
  have hrlt : q % 2 < 2 := Nat.mod_lt q (by omega)
  have hmlt : q / 2 % 2 ^ k' < 2 ^ k' := Nat.mod_lt _ (Nat.two_pow_pos k')
  have hexp : q = 2 ^ (k' + 1) * (q / 2 / 2 ^ k')
      + (2 * (q / 2 % 2 ^ k') + q % 2) := by
    have e := h1
    rw [← h2] at e
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm 2 (2 ^ k'), ← pow_succ,
      Nat.add_assoc] at e
    exact e.symm
  have hUlt : 2 * (q / 2 % 2 ^ k') + q % 2 < 2 ^ (k' + 1) := by
    rw [pow_succ]
    have e1 : 2 * (q / 2 % 2 ^ k') < 2 * 2 ^ k' :=
      Nat.mul_lt_mul_of_pos_left hmlt (by omega)
    omega
  have hvmod : q % 2 ^ (k' + 1) = 2 * (q / 2 % 2 ^ k') + q % 2 := by
    conv_lhs => rw [hexp]
    rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hUlt]
  rw [hvmod, Nat.add_comm, Nat.mul_comm 2 (q / 2 % 2 ^ k'),
    Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hrlt]

/-- For `j < m`, the top-mod-2 bit of `v / 2^j` is unaffected by masking `v`
below `2^m` (choice-free: core's `Nat.mod_mul_right_div_self` carries
`Classical.choice` in its proof and is refused here on audit grounds). -/
theorem divmod_shrink (v j m : Nat) (hj : j < m) :
    (v / 2 ^ j) % 2 = ((v % 2 ^ m) / 2 ^ j) % 2 := by
  have hpow : 2 ^ j * 2 ^ (m - j) = 2 ^ m := by
    rw [← Nat.pow_add]
    congr 1
    omega
  have hpos : 0 < 2 ^ j := Nat.two_pow_pos j
  have hpos2 : 0 < 2 ^ (m - j) := Nat.two_pow_pos (m - j)
  have hv : 2 ^ j * (v / 2 ^ j) + v % 2 ^ j = v := Nat.div_add_mod v (2 ^ j)
  have hrlt : v % 2 ^ j < 2 ^ j := Nat.mod_lt v hpos
  have hq2 : 2 ^ (m - j) * (v / 2 ^ j / 2 ^ (m - j)) + v / 2 ^ j % 2 ^ (m - j)
      = v / 2 ^ j := Nat.div_add_mod (v / 2 ^ j) (2 ^ (m - j))
  have hqlt : v / 2 ^ j % 2 ^ (m - j) < 2 ^ (m - j) := Nat.mod_lt _ hpos2
  have hexp : v = 2 ^ m * (v / 2 ^ j / 2 ^ (m - j))
      + (2 ^ j * (v / 2 ^ j % 2 ^ (m - j)) + v % 2 ^ j) := by
    have e := hv
    rw [← hq2] at e
    rw [Nat.mul_add, ← Nat.mul_assoc, hpow, Nat.add_assoc] at e
    exact e.symm
  have hUlt : 2 ^ j * (v / 2 ^ j % 2 ^ (m - j)) + v % 2 ^ j < 2 ^ m := by
    calc 2 ^ j * (v / 2 ^ j % 2 ^ (m - j)) + v % 2 ^ j
        < 2 ^ j * (v / 2 ^ j % 2 ^ (m - j)) + 2 ^ j := Nat.add_lt_add_left hrlt _
      _ = 2 ^ j * (v / 2 ^ j % 2 ^ (m - j) + 1) := by
            rw [Nat.mul_add, Nat.mul_one]
      _ ≤ 2 ^ j * 2 ^ (m - j) := Nat.mul_le_mul_left _ (Nat.succ_le_of_lt hqlt)
      _ = 2 ^ m := hpow
  have hvmod : v % 2 ^ m
      = 2 ^ j * (v / 2 ^ j % 2 ^ (m - j)) + v % 2 ^ j := by
    conv_lhs => rw [hexp]
    rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hUlt]
  have hstep : (v % 2 ^ m) / 2 ^ j = v / 2 ^ j % 2 ^ (m - j) := by
    rw [hvmod, Nat.mul_comm, Nat.add_comm, Nat.add_mul_div_right _ _ hpos,
      Nat.div_eq_of_lt hrlt, Nat.zero_add]
  rw [hstep, mod2_peel (v / 2 ^ j) (m - j) (by omega)]

/-- `bitsOf`'s successor decomposition (the head is the MSB). -/
theorem bitsOf_succ (m v : Nat) :
    bitsOf (m + 1) v = (v / 2 ^ m % 2 == 1) :: bitsOf m (v % 2 ^ m) := by
  unfold bitsOf
  have hinner : (List.range m).map
      (fun i => (v / 2 ^ (m + 1 - 1 - (i + 1))) % 2 == 1)
      = (List.range m).map
        (fun i => ((v % 2 ^ m) / 2 ^ (m - 1 - i)) % 2 == 1) := by
    refine map_congr (fun i hi => ?_)
    simp only [List.mem_range] at hi
    have hidx : m + 1 - 1 - (i + 1) = m - 1 - i := by omega
    rw [hidx]
    exact congrArg (fun w : Nat => (w == 1))
      (divmod_shrink v (m - 1 - i) m (by omega))
  rw [map_range_succ]
  show ((v / 2 ^ (m + 1 - 1 - 0)) % 2 == 1) ::
      (List.range m).map (fun i => (v / 2 ^ (m + 1 - 1 - (i + 1))) % 2 == 1)
    = (v / 2 ^ m % 2 == 1) ::
      (List.range m).map (fun i => ((v % 2 ^ m) / 2 ^ (m - 1 - i)) % 2 == 1)
  rw [(by omega : m + 1 - 1 - 0 = m), hinner]

/-- The width-`n` string's value decodes back to the string (the bridge's
engine). -/
theorem bitsOf_valOf : ∀ (n : Nat) (a : List Bool), a.length = n →
    bitsOf n (valOf a) = a := by
  intro n
  induction n with
  | zero =>
    intro a ha
    cases a with
    | nil => rfl
    | cons b rest =>
      simp only [List.length_cons] at ha
      omega
  | succ m ih =>
    intro a ha
    cases a with
    | nil =>
      simp only [List.length_nil] at ha
      omega
    | cons b rest =>
      have hrest : rest.length = m := by
        simp only [List.length_cons] at ha
        omega
      have hlt : valOf rest < 2 ^ m :=
        Nat.lt_of_lt_of_eq (valOf_lt rest) (congrArg (fun w : Nat => 2 ^ w) hrest)
      have hveq : valOf (b :: rest) = bval b * 2 ^ rest.length + valOf rest := rfl
      rw [hveq, hrest, bitsOf_succ]
      have hcomm : bval b * 2 ^ m + valOf rest = valOf rest + 2 ^ m * bval b := by
        rw [Nat.add_comm, Nat.mul_comm]
      rw [hcomm]
      have hdiv : (valOf rest + 2 ^ m * bval b) / 2 ^ m = bval b := by
        rw [Nat.add_mul_div_left (valOf rest) (bval b) (Nat.two_pow_pos m),
          Nat.div_eq_of_lt hlt, Nat.zero_add]
      have hmod : (valOf rest + 2 ^ m * bval b) % 2 ^ m = valOf rest := by
        rw [Nat.mul_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hlt]
      rw [hdiv, hmod, ih rest hrest]
      cases b <;> rfl

/-- **THE BRIDGE:** every width-`n` string is `bitsOf n` of a value below
`2^n` (the banked truth-table receipts are stated over `bitsOf n m`; this
carries them to the quantified exactness hypothesis). -/
theorem bitsOf_surj (n : Nat) (a : List Bool) (ha : a.length = n) :
    ∃ v : Nat, v < 2 ^ n ∧ a = bitsOf n v := by
  refine ⟨valOf a, Nat.lt_of_lt_of_eq (valOf_lt a) (congrArg (fun w : Nat => 2 ^ w) ha),
    (bitsOf_valOf n a ha).symm⟩

/-! ### §2 The meet condition's decidability (kernel-consumed by the
certificate clauses below) -/

theorem inmeet_iff_all (n : Nat) (x y z : List Bool) :
    WDL1.InMeet n x y z ↔
      List.all (List.range n)
        (fun c => (!(x[c]! == y[c]!) || (z[c]! == x[c]!))) = true := by
  constructor
  · intro h
    rw [List.all_eq_true]
    intro c hc
    simp only [List.mem_range] at hc
    have hp := h c hc
    cases hxy : x[c]! == y[c]! with
    | false => simp
    | true =>
      have hx' : x[c]! = y[c]! := beq_true_of hxy
      simp only [Bool.not_true, Bool.false_or]
      exact beq_mpr (hp hx')
  · intro h c hc hxy
    have hmem := (List.all_eq_true.mp h) c (List.mem_range.mpr hc)
    rw [beq_mpr hxy] at hmem
    simp only [Bool.not_true, Bool.false_or] at hmem
    exact beq_true_of hmem

instance instDecidableInMeet (n : Nat) (x y z : List Bool) :
    Decidable (WDL1.InMeet n x y z) :=
  decidable_of_decidable_of_iff (inmeet_iff_all n x y z).symm

/-! ### §3 The witness selector (the banked pair table, both orders) -/

/-- The pair-witness selector: at `i < j` the banked table's witness for the
pair `(i, j)`; at `i > j` the transposed lookup; the diagonal is unused. -/
def pairZ (n : Nat) (Ws : List (Nat × Nat × Nat)) {k : Nat} (i j : Fin k) :
    List Bool :=
  if i.val < j.val then
    match Ws.find? (fun p => p.1 == i.val && p.2.1 == j.val) with
    | some (_, _, z) => bitsOf n z
    | none => bitsOf n 0
  else if j.val < i.val then
    match Ws.find? (fun p => p.1 == j.val && p.2.1 == i.val) with
    | some (_, _, z) => bitsOf n z
    | none => bitsOf n 0
  else bitsOf n 0

/-! ### §4 ROW 7 (the banked Run 1175 certificate: k = 3, demand row 5) -/

def X7s : List Nat := [32, 82, 64]

def Ws7 : List (Nat × Nat × Nat) :=
  [(0, 1, 96), (0, 2, 96), (1, 2, 80)]

def X7 : Fin 3 → List Bool := fun i => bitsOf 7 (X7s[i.val]!)

def Z7 : Fin 3 → Fin 3 → List Bool := pairZ 7 Ws7

theorem row7_hx : ∀ i : Fin 3, (X7 i).length = 7 := by decide

theorem row7_hz : ∀ i j : Fin 3, (Z7 i j).length = 7 := by decide

theorem row7_hones : ∀ i : Fin 3, satOfBits (X7 i) = true := by decide

theorem row7_hzeros : ∀ i j : Fin 3, i ≠ j → satOfBits (Z7 i j) = false := by
  decide

theorem row7_hmeet : ∀ i j : Fin 3, i ≠ j →
    WDL1.InMeet 7 (X7 i) (X7 j) (Z7 i j) := by
  decide

theorem row7_hdist : Function.Injective X7 :=
  WDL1.wdl1_cert_distinct row7_hx row7_hz row7_hones row7_hzeros row7_hmeet

/-- **ROW 7's CERTIFICATE, KERNEL-CHECKED** against the corridor's own
predicate. -/
theorem row7_cert : WDL1.WDL1Cert satOfBits 7 3 :=
  ⟨X7, Z7, row7_hx, row7_hz, row7_hones, row7_hzeros, row7_hmeet, row7_hdist⟩

/-- ROW 7's lower face: every DNF exact over the width-7 strings has at
least 3 terms. -/
theorem row7_lower (terms : List (List Lit))
    (hrep : ∀ a : List Bool, a.length = 7 → dnfVal terms a = satOfBits a) :
    3 ≤ terms.length := WDL1.wdl1_lower row7_cert terms hrep

/-- ROW 7's minDNF face. -/
theorem row7_minDNFge : WDL1.minDNFGe satOfBits 7 3 := WDL1.wdl1_minDNF_ge row7_cert

/-- The banked 3-term DNF (dnf7's patterns, verbatim). -/
def sterms7 : List (List Lit) :=
  [[Lit.zero, Lit.one, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.zero, Lit.any, Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.any, Lit.zero, Lit.zero, Lit.one, Lit.any]]

theorem sterms7_dnf (m : Nat) : dnfVal sterms7 (bitsOf 7 m) = dnf7 m := by
  unfold dnfVal dnf7 sterms7
  simp only [List.any_cons, List.any_nil, Bool.or_assoc, Bool.or_false]

/-- The exactness face at width 7 (carried from the banked receipt7). -/
theorem sterms7_exact : ∀ a : List Bool, a.length = 7 →
    dnfVal sterms7 a = satOfBits a := by
  intro a ha
  obtain ⟨m, hm, rfl⟩ := bitsOf_surj 7 a ha
  have hall : (List.range 128).all (fun n => dnf7 n == satOfBits (bitsOf 7 n))
      = true := receipt7
  rw [List.all_eq_true] at hall
  have hmem' : dnf7 m = satOfBits (bitsOf 7 m) := beq_true_of (hall m (List.mem_range.mpr hm))
  rw [sterms7_dnf]
  exact hmem'

/-- **ROW 7's DEMAND FACE:** 2*3 - 1 = 5 <= demandRow 3 = 5. The demand row 5
at width 7, kernel-certified end-to-end (certificate -> minDNF >= 3 ->
exactness -> minDNF = 3 -> demand = 2*3-1). -/
theorem row7_demand : 2 * 3 - 1 ≤ WDL1.demandRow 3 :=
  WDL1.wdl1_demand row7_cert sterms7 sterms7_exact rfl
    (WDL1.wdl1_minDNF_ge row7_cert) rfl

/-! ### §5 ROW 8 (the banked Run 1175 certificate: k = 6, demand row 11) -/

def X8s : List Nat := [64, 168, 226, 236, 164, 128]

def Ws8 : List (Nat × Nat × Nat) :=
  [(0, 1, 192), (0, 2, 192), (0, 3, 192), (0, 4, 192), (0, 5, 192),
   (1, 2, 160), (1, 3, 172), (1, 4, 160), (1, 5, 160), (2, 3, 234),
   (2, 4, 162), (2, 5, 162), (3, 4, 172), (3, 5, 172), (4, 5, 160)]

def X8 : Fin 6 → List Bool := fun i => bitsOf 8 (X8s[i.val]!)

def Z8 : Fin 6 → Fin 6 → List Bool := pairZ 8 Ws8

theorem row8_hx : ∀ i : Fin 6, (X8 i).length = 8 := by decide

theorem row8_hz : ∀ i j : Fin 6, (Z8 i j).length = 8 := by decide

theorem row8_hones : ∀ i : Fin 6, satOfBits (X8 i) = true := by decide

theorem row8_hzeros : ∀ i j : Fin 6, i ≠ j → satOfBits (Z8 i j) = false := by
  decide

theorem row8_hmeet : ∀ i j : Fin 6, i ≠ j →
    WDL1.InMeet 8 (X8 i) (X8 j) (Z8 i j) := by
  decide

theorem row8_hdist : Function.Injective X8 :=
  WDL1.wdl1_cert_distinct row8_hx row8_hz row8_hones row8_hzeros row8_hmeet

/-- **ROW 8's CERTIFICATE, KERNEL-CHECKED.** -/
theorem row8_cert : WDL1.WDL1Cert satOfBits 8 6 :=
  ⟨X8, Z8, row8_hx, row8_hz, row8_hones, row8_hzeros, row8_hmeet, row8_hdist⟩

theorem row8_lower (terms : List (List Lit))
    (hrep : ∀ a : List Bool, a.length = 8 → dnfVal terms a = satOfBits a) :
    6 ≤ terms.length := WDL1.wdl1_lower row8_cert terms hrep

theorem row8_minDNFge : WDL1.minDNFGe satOfBits 8 6 := WDL1.wdl1_minDNF_ge row8_cert

/-- The banked 6-term DNF (dnf8n's patterns, verbatim). -/
def sterms8 : List (List Lit) :=
  [[Lit.zero, Lit.one, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.any, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.zero, Lit.zero],
   [Lit.one, Lit.zero, Lit.any, Lit.zero, Lit.zero, Lit.one, Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.zero, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.zero, Lit.one, Lit.any],
   [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.one, Lit.any, Lit.zero, Lit.zero]]

theorem sterms8_dnf (m : Nat) : dnfVal sterms8 (bitsOf 8 m) = dnf8n m := by
  unfold dnfVal dnf8n sterms8
  simp only [List.any_cons, List.any_nil, Bool.or_assoc, Bool.or_false]

/-- The n=8 collapse receipt, decided fresh here (check8full over all 256
inputs). -/
theorem check8full_true : check8full = true := by rfl

/-- The exactness face at width 8. -/
theorem sterms8_exact : ∀ a : List Bool, a.length = 8 →
    dnfVal sterms8 a = satOfBits a := by
  intro a ha
  obtain ⟨m, hm, rfl⟩ := bitsOf_surj 8 a ha
  have hall : (List.range 256).all (fun n => dnf8n n == satOfBits (bitsOf 8 n))
      = true := check8full_true
  rw [List.all_eq_true] at hall
  have hmem' : dnf8n m = satOfBits (bitsOf 8 m) :=
    beq_true_of (hall m (List.mem_range.mpr hm))
  rw [sterms8_dnf]
  exact hmem'

/-- **ROW 8's DEMAND FACE:** 2*6 - 1 = 11 <= demandRow 6 = 11. -/
theorem row8_demand : 2 * 6 - 1 ≤ WDL1.demandRow 6 :=
  WDL1.wdl1_demand row8_cert sterms8 sterms8_exact rfl
    (WDL1.wdl1_minDNF_ge row8_cert) rfl

/-! ### §6 ROW 10 (the banked Run 1175 certificate: k = 13, demand row 25) -/

def X10s : List Nat := [416, 748, 808, 972, 834, 961, 905, 912, 737, 676,
  660, 820, 512]

def Ws10 : List (Nat × Nat × Nat) :=
  [(0, 1, 160), (0, 2, 800), (0, 3, 992), (0, 4, 800), (0, 5, 992),
   (0, 6, 896), (0, 7, 896), (0, 8, 160), (0, 9, 160), (0, 10, 160),
   (0, 11, 800), (0, 12, 160), (1, 2, 1004), (1, 3, 1004), (1, 4, 1004),
   (1, 5, 1004), (1, 6, 1004), (1, 7, 1004), (1, 8, 740), (1, 9, 684),
   (1, 10, 684), (1, 11, 1004), (1, 12, 684), (2, 3, 872), (2, 4, 872),
   (2, 5, 872), (2, 6, 776), (2, 7, 776), (2, 8, 872), (2, 9, 800),
   (2, 10, 776), (2, 11, 800), (2, 12, 776), (3, 4, 844), (3, 5, 964),
   (3, 6, 973), (3, 7, 988), (3, 8, 1004), (3, 9, 1004), (3, 10, 988),
   (3, 11, 844), (3, 12, 844), (4, 5, 832), (4, 6, 770), (4, 7, 770),
   (4, 8, 866), (4, 9, 770), (4, 10, 770), (4, 11, 770), (4, 12, 770),
   (5, 6, 897), (5, 7, 897), (5, 8, 993), (5, 9, 897), (5, 10, 897),
   (5, 11, 833), (5, 12, 833), (6, 7, 921), (6, 8, 649), (6, 9, 649),
   (6, 10, 649), (6, 11, 777), (6, 12, 649), (7, 8, 976), (7, 9, 896),
   (7, 10, 916), (7, 11, 784), (7, 12, 784), (8, 9, 741), (8, 10, 753),
   (8, 11, 993), (8, 12, 641), (9, 10, 644), (9, 11, 692), (9, 12, 644),
   (10, 11, 916), (10, 12, 644), (11, 12, 788)]

def X10 : Fin 13 → List Bool := fun i => bitsOf 10 (X10s[i.val]!)

def Z10 : Fin 13 → Fin 13 → List Bool := pairZ 10 Ws10

theorem row10_hx : ∀ i : Fin 13, (X10 i).length = 10 := by decide

theorem row10_hz : ∀ i j : Fin 13, (Z10 i j).length = 10 := by decide

theorem row10_hones : ∀ i : Fin 13, satOfBits (X10 i) = true := by decide

theorem row10_hzeros : ∀ i j : Fin 13, i ≠ j → satOfBits (Z10 i j) = false := by
  decide

theorem row10_hmeet : ∀ i j : Fin 13, i ≠ j →
    WDL1.InMeet 10 (X10 i) (X10 j) (Z10 i j) := by
  decide

theorem row10_hdist : Function.Injective X10 :=
  WDL1.wdl1_cert_distinct row10_hx row10_hz row10_hones row10_hzeros row10_hmeet

/-- **ROW 10's CERTIFICATE, KERNEL-CHECKED.** -/
theorem row10_cert : WDL1.WDL1Cert satOfBits 10 13 :=
  ⟨X10, Z10, row10_hx, row10_hz, row10_hones, row10_hzeros, row10_hmeet,
    row10_hdist⟩

theorem row10_lower (terms : List (List Lit))
    (hrep : ∀ a : List Bool, a.length = 10 → dnfVal terms a = satOfBits a) :
    13 ≤ terms.length := WDL1.wdl1_lower row10_cert terms hrep

theorem row10_minDNFge : WDL1.minDNFGe satOfBits 10 13 :=
  WDL1.wdl1_minDNF_ge row10_cert

/-- The banked 13-term DNF (dnf10's patterns, verbatim). -/
def sterms10 : List (List Lit) :=
  [[Lit.zero, Lit.one, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.zero, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.any, Lit.zero, Lit.zero, Lit.one, Lit.any, Lit.any,
    Lit.any, Lit.any],
   [Lit.any, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any, Lit.zero, Lit.one,
    Lit.any, Lit.any],
   [Lit.one, Lit.any, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.zero, Lit.any,
    Lit.any, Lit.any],
   [Lit.one, Lit.any, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.zero, Lit.zero,
    Lit.any, Lit.any],
   [Lit.any, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.zero, Lit.one, Lit.any,
    Lit.any, Lit.any],
   [Lit.any, Lit.one, Lit.one, Lit.zero, Lit.any, Lit.one, Lit.zero, Lit.zero,
    Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.any, Lit.any, Lit.one, Lit.zero, Lit.zero, Lit.zero,
    Lit.any, Lit.any],
   [Lit.any, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any, Lit.one, Lit.zero,
    Lit.zero, Lit.zero],
   [Lit.one, Lit.zero, Lit.any, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any,
    Lit.zero, Lit.zero],
   [Lit.any, Lit.one, Lit.one, Lit.any, Lit.zero, Lit.zero, Lit.one, Lit.any,
    Lit.zero, Lit.zero],
   [Lit.any, Lit.one, Lit.any, Lit.one, Lit.zero, Lit.zero, Lit.zero, Lit.zero,
    Lit.one, Lit.any]]

theorem sterms10_dnf (m : Nat) : dnfVal sterms10 (bitsOf 10 m) = dnf10 m := by
  unfold dnfVal dnf10 sterms10
  simp only [List.any_cons, List.any_nil, Bool.or_assoc, Bool.or_false]

/-- The exactness face at width 10 (carried from the banked receipt10). -/
theorem sterms10_exact : ∀ a : List Bool, a.length = 10 →
    dnfVal sterms10 a = satOfBits a := by
  intro a ha
  obtain ⟨m, hm, rfl⟩ := bitsOf_surj 10 a ha
  have hall : (List.range 1024).all (fun n => dnf10 n == satOfBits (bitsOf 10 n))
      = true := receipt10
  rw [List.all_eq_true] at hall
  have hmem' : dnf10 m = satOfBits (bitsOf 10 m) :=
    beq_true_of (hall m (List.mem_range.mpr hm))
  rw [sterms10_dnf]
  exact hmem'

/-- **ROW 10's DEMAND FACE:** 2*13 - 1 = 25 <= demandRow 13 = 25. -/
theorem row10_demand : 2 * 13 - 1 ≤ WDL1.demandRow 13 :=
  WDL1.wdl1_demand row10_cert sterms10 sterms10_exact rfl
    (WDL1.wdl1_minDNF_ge row10_cert) rfl

/-! ### §7 ROW 9 (the banked Run 1175 certificate: k = 10, demand row 19)

The exactness face is decided FRESH here from the record's banked COLLAPSE
cover at n=9 (measure_ladder_691113_rungs.jsonl, sparse s=10, 10 patterns;
transcription byte-verified Python-side over all 512 inputs, 0 errors,
track_a_cont_price). The byte gate at n=9 ran before this build (three-way
GREEN; see the header). -/

def dnf9 (m : Nat) : Bool :=
  let s := bitsOf 9 m
  termSat [Lit.zero, Lit.one, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.any, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.zero,
    Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.any, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.zero,
    Lit.zero, Lit.zero] s ||
  termSat [Lit.one, Lit.zero, Lit.any, Lit.any, Lit.one, Lit.zero, Lit.zero,
    Lit.zero, Lit.zero] s ||
  termSat [Lit.one, Lit.zero, Lit.any, Lit.zero, Lit.zero, Lit.one, Lit.any,
    Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.zero, Lit.zero, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any, Lit.zero,
    Lit.one, Lit.any] s ||
  termSat [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.any, Lit.one, Lit.zero,
    Lit.zero, Lit.zero] s ||
  termSat [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.zero, Lit.one,
    Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.one, Lit.any, Lit.zero,
    Lit.any, Lit.any] s

/-- The n=9 exactness face, decided fresh over all 512 inputs. -/
def check9full : Bool :=
  (List.range 512).all (fun m => dnf9 m == satOfBits (bitsOf 9 m))

theorem check9full_true : check9full = true := by rfl

def sterms9 : List (List Lit) :=
  [[Lit.zero, Lit.one, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any],
   [Lit.one, Lit.any, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.zero, Lit.any,
    Lit.any],
   [Lit.one, Lit.any, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.zero,
    Lit.zero, Lit.zero],
   [Lit.one, Lit.zero, Lit.any, Lit.any, Lit.one, Lit.zero, Lit.zero,
    Lit.zero, Lit.zero],
   [Lit.one, Lit.zero, Lit.any, Lit.zero, Lit.zero, Lit.one, Lit.any, Lit.any,
    Lit.any],
   [Lit.one, Lit.zero, Lit.zero, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any],
   [Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any, Lit.zero, Lit.one,
    Lit.any],
   [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.any, Lit.one, Lit.zero,
    Lit.zero, Lit.zero],
   [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.zero, Lit.one, Lit.any,
    Lit.any],
   [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.one, Lit.any, Lit.zero, Lit.any,
    Lit.any]]

theorem sterms9_dnf (m : Nat) : dnfVal sterms9 (bitsOf 9 m) = dnf9 m := by
  unfold dnfVal dnf9 sterms9
  simp only [List.any_cons, List.any_nil, Bool.or_assoc, Bool.or_false]

/-- The exactness face at width 9 (decided fresh via check9full). -/
theorem sterms9_exact : ∀ a : List Bool, a.length = 9 →
    dnfVal sterms9 a = satOfBits a := by
  intro a ha
  obtain ⟨m, hm, rfl⟩ := bitsOf_surj 9 a ha
  have hall : (List.range 512).all (fun n => dnf9 n == satOfBits (bitsOf 9 n))
      = true := check9full_true
  rw [List.all_eq_true] at hall
  have hmem' : dnf9 m = satOfBits (bitsOf 9 m) :=
    beq_true_of (hall m (List.mem_range.mpr hm))
  rw [sterms9_dnf]
  exact hmem'

def X9s : List Nat := [143, 480, 456, 368, 452, 337, 329, 473, 410, 256]

def Ws9 : List (Nat × Nat × Nat) :=
  [(0, 1, 399), (0, 2, 399), (0, 3, 399), (0, 4, 399), (0, 5, 399),
   (0, 6, 399), (0, 7, 399), (0, 8, 399), (0, 9, 399), (1, 2, 448),
   (1, 3, 496), (1, 4, 448), (1, 5, 448), (1, 6, 448), (1, 7, 448),
   (1, 8, 416), (1, 9, 416), (2, 3, 488), (2, 4, 448), (2, 5, 448),
   (2, 6, 457), (2, 7, 457), (2, 8, 392), (2, 9, 392), (3, 4, 496),
   (3, 5, 369), (3, 6, 376), (3, 7, 496), (3, 8, 496), (3, 9, 320),
   (4, 5, 324), (4, 6, 324), (4, 7, 468), (4, 8, 388), (4, 9, 324),
   (5, 6, 321), (5, 7, 345), (5, 8, 345), (5, 9, 321), (6, 7, 457),
   (6, 8, 457), (6, 9, 321), (7, 8, 409), (7, 9, 345), (8, 9, 394)]

def X9 : Fin 10 → List Bool := fun i => bitsOf 9 (X9s[i.val]!)

def Z9 : Fin 10 → Fin 10 → List Bool := pairZ 9 Ws9

theorem row9_hx : ∀ i : Fin 10, (X9 i).length = 9 := by decide

theorem row9_hz : ∀ i j : Fin 10, (Z9 i j).length = 9 := by decide

theorem row9_hones : ∀ i : Fin 10, satOfBits (X9 i) = true := by decide

theorem row9_hzeros : ∀ i j : Fin 10, i ≠ j → satOfBits (Z9 i j) = false := by
  decide

theorem row9_hmeet : ∀ i j : Fin 10, i ≠ j →
    WDL1.InMeet 9 (X9 i) (X9 j) (Z9 i j) := by
  decide

theorem row9_hdist : Function.Injective X9 :=
  WDL1.wdl1_cert_distinct row9_hx row9_hz row9_hones row9_hzeros row9_hmeet

/-- **ROW 9's CERTIFICATE, KERNEL-CHECKED.** -/
theorem row9_cert : WDL1.WDL1Cert satOfBits 9 10 :=
  ⟨X9, Z9, row9_hx, row9_hz, row9_hones, row9_hzeros, row9_hmeet, row9_hdist⟩

theorem row9_lower (terms : List (List Lit))
    (hrep : ∀ a : List Bool, a.length = 9 → dnfVal terms a = satOfBits a) :
    10 ≤ terms.length := WDL1.wdl1_lower row9_cert terms hrep

theorem row9_minDNFge : WDL1.minDNFGe satOfBits 9 10 :=
  WDL1.wdl1_minDNF_ge row9_cert

/-- **ROW 9's DEMAND FACE:** 2*10 - 1 = 19 <= demandRow 10 = 19. -/
theorem row9_demand : 2 * 10 - 1 ≤ WDL1.demandRow 10 :=
  WDL1.wdl1_demand row9_cert sterms9 sterms9_exact rfl
    (WDL1.wdl1_minDNF_ge row9_cert) rfl

/-! ### §8 ROW 11 (the banked Run 1175 certificate: k = 21, demand row 41)

The exactness face is decided FRESH here from the record's banked COLLAPSE
cover at n=11 (measure_ladder_691113_rungs.jsonl, sparse s=21, 21 patterns;
transcription byte-verified Python-side over all 2048 inputs, 0 errors,
track_a_cont_price). The byte gate at n=11 ran before this build (three-way
GREEN; see the header). This is the priced risk face (2048 inputs, 21
terms; ~2x the landed check10's input count, ~1.6x its term count). -/

def dnf11 (m : Nat) : Bool :=
  let s := bitsOf 11 m
  termSat [Lit.zero, Lit.one, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any, Lit.any, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.any, Lit.any, Lit.zero, Lit.one, Lit.zero, Lit.one,
    Lit.zero, Lit.zero, Lit.one, Lit.one] s ||
  termSat [Lit.one, Lit.any, Lit.any, Lit.one, Lit.zero, Lit.zero, Lit.zero,
    Lit.zero, Lit.one, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.any, Lit.any, Lit.one, Lit.zero, Lit.zero, Lit.zero,
    Lit.one, Lit.zero, Lit.zero, Lit.zero] s ||
  termSat [Lit.one, Lit.any, Lit.any, Lit.one, Lit.zero, Lit.zero, Lit.one,
    Lit.one, Lit.zero, Lit.one, Lit.zero] s ||
  termSat [Lit.one, Lit.any, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.any,
    Lit.zero, Lit.zero, Lit.one, Lit.any] s ||
  termSat [Lit.one, Lit.any, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.zero,
    Lit.any, Lit.any, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.any, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.any,
    Lit.zero, Lit.zero, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.zero, Lit.any, Lit.zero, Lit.zero, Lit.one, Lit.any,
    Lit.any, Lit.any, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.zero, Lit.any, Lit.one, Lit.any, Lit.zero, Lit.zero,
    Lit.zero, Lit.any, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.zero, Lit.any, Lit.one, Lit.zero, Lit.any, Lit.zero,
    Lit.zero, Lit.zero, Lit.zero, Lit.zero] s ||
  termSat [Lit.one, Lit.zero, Lit.zero, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any, Lit.any, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.zero, Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one,
    Lit.any, Lit.zero, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any, Lit.zero,
    Lit.one, Lit.any, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any, Lit.one,
    Lit.zero, Lit.zero, Lit.zero, Lit.any] s ||
  termSat [Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.one, Lit.one,
    Lit.zero, Lit.zero, Lit.any, Lit.zero] s ||
  termSat [Lit.one, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.zero, Lit.one,
    Lit.zero, Lit.zero, Lit.one, Lit.one] s ||
  termSat [Lit.one, Lit.one, Lit.one, Lit.any, Lit.zero, Lit.zero, Lit.one,
    Lit.any, Lit.zero, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.any, Lit.one, Lit.zero,
    Lit.zero, Lit.any, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.zero, Lit.one,
    Lit.any, Lit.any, Lit.any, Lit.any] s ||
  termSat [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.one, Lit.any, Lit.any,
    Lit.zero, Lit.zero, Lit.any, Lit.any] s

/-- The n=11 exactness face, decided fresh over all 2048 inputs. -/
def check11full : Bool :=
  (List.range 2048).all (fun m => dnf11 m == satOfBits (bitsOf 11 m))

theorem check11full_true : check11full = true := by rfl

def sterms11 : List (List Lit) :=
  [[Lit.zero, Lit.one, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.any, Lit.any, Lit.zero, Lit.one, Lit.zero, Lit.one,
    Lit.zero, Lit.zero, Lit.one, Lit.one],
   [Lit.one, Lit.any, Lit.any, Lit.one, Lit.zero, Lit.zero, Lit.zero,
    Lit.zero, Lit.one, Lit.any, Lit.any],
   [Lit.one, Lit.any, Lit.any, Lit.one, Lit.zero, Lit.zero, Lit.zero,
    Lit.one, Lit.zero, Lit.zero, Lit.zero],
   [Lit.one, Lit.any, Lit.any, Lit.one, Lit.zero, Lit.zero, Lit.one, Lit.one,
    Lit.zero, Lit.one, Lit.zero],
   [Lit.one, Lit.any, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.any,
    Lit.zero, Lit.zero, Lit.one, Lit.any],
   [Lit.one, Lit.any, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.zero,
    Lit.any, Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.any, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.any,
    Lit.zero, Lit.zero, Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.any, Lit.zero, Lit.zero, Lit.one, Lit.any,
    Lit.any, Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.any, Lit.one, Lit.any, Lit.zero, Lit.zero,
    Lit.zero, Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.any, Lit.one, Lit.zero, Lit.any, Lit.zero,
    Lit.zero, Lit.zero, Lit.zero, Lit.zero],
   [Lit.one, Lit.zero, Lit.zero, Lit.any, Lit.any, Lit.any, Lit.any, Lit.any,
    Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.zero, Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any,
    Lit.zero, Lit.any, Lit.any],
   [Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any, Lit.zero, Lit.one,
    Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.any, Lit.one,
    Lit.zero, Lit.zero, Lit.zero, Lit.any],
   [Lit.one, Lit.one, Lit.any, Lit.zero, Lit.one, Lit.one, Lit.one,
    Lit.zero, Lit.zero, Lit.any, Lit.zero],
   [Lit.one, Lit.one, Lit.zero, Lit.one, Lit.zero, Lit.zero, Lit.one,
    Lit.zero, Lit.zero, Lit.one, Lit.one],
   [Lit.one, Lit.one, Lit.one, Lit.any, Lit.zero, Lit.zero, Lit.one, Lit.any,
    Lit.zero, Lit.any, Lit.any],
   [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.any, Lit.one, Lit.zero,
    Lit.zero, Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.zero, Lit.zero, Lit.one,
    Lit.any, Lit.any, Lit.any, Lit.any],
   [Lit.one, Lit.one, Lit.one, Lit.zero, Lit.one, Lit.any, Lit.any,
    Lit.zero, Lit.zero, Lit.any, Lit.any]]

theorem sterms11_dnf (m : Nat) : dnfVal sterms11 (bitsOf 11 m) = dnf11 m := by
  unfold dnfVal dnf11 sterms11
  simp only [List.any_cons, List.any_nil, Bool.or_assoc, Bool.or_false]

/-- The exactness face at width 11 (decided fresh via check11full). -/
theorem sterms11_exact : ∀ a : List Bool, a.length = 11 →
    dnfVal sterms11 a = satOfBits a := by
  intro a ha
  obtain ⟨m, hm, rfl⟩ := bitsOf_surj 11 a ha
  have hall : (List.range 2048).all (fun n => dnf11 n == satOfBits (bitsOf 11 n))
      = true := check11full_true
  rw [List.all_eq_true] at hall
  have hmem' : dnf11 m = satOfBits (bitsOf 11 m) :=
    beq_true_of (hall m (List.mem_range.mpr hm))
  rw [sterms11_dnf]
  exact hmem'

def X11s : List Nat := [836, 1440, 1672, 1683, 1690, 1650, 1619, 1362, 1616,
  1668, 1496, 1812, 1907, 1921, 1824, 1945, 1476, 1352, 1320, 1640, 1024]

def Ws11 : List (Nat × Nat × Nat) :=
  [(0, 1, 324), (0, 2, 1604), (0, 3, 1604), (0, 4, 1604), (0, 5, 1604),
   (0, 6, 1604), (0, 7, 324), (0, 8, 1604), (0, 9, 1604), (0, 10, 324),
   (0, 11, 1796), (0, 12, 1876), (0, 13, 1988), (0, 14, 1796), (0, 15, 1988),
   (0, 16, 324), (0, 17, 324), (0, 18, 324), (0, 19, 1604), (0, 20, 324),
   (1, 2, 1952), (1, 3, 1952), (1, 4, 1952), (1, 5, 1952), (1, 6, 1952),
   (1, 7, 1504), (1, 8, 1952), (1, 9, 1952), (1, 10, 1504), (1, 11, 1952),
   (1, 12, 1952), (1, 13, 1952), (1, 14, 1952), (1, 15, 1952), (1, 16, 1504),
   (1, 17, 1504), (1, 18, 1448), (1, 19, 1952), (1, 20, 1280), (2, 3, 1688),
   (2, 4, 1688), (2, 5, 1544), (2, 6, 1544), (2, 7, 1544), (2, 8, 1544),
   (2, 9, 1664), (2, 10, 1736), (2, 11, 1544), (2, 12, 1544), (2, 13, 1664),
   (2, 14, 1544), (2, 15, 1688), (2, 16, 1736), (2, 17, 1544), (2, 18, 1544),
   (2, 19, 1544), (2, 20, 1544), (3, 4, 1691), (3, 5, 1555), (3, 6, 1555),
   (3, 7, 1555), (3, 8, 1555), (3, 9, 1667), (3, 10, 1747), (3, 11, 1555),
   (3, 12, 1555), (3, 13, 1667), (3, 14, 1555), (3, 15, 1691), (3, 16, 1747),
   (3, 17, 1555), (3, 18, 1555), (3, 19, 1555), (3, 20, 1555), (4, 5, 1562),
   (4, 6, 1562), (4, 7, 1562), (4, 8, 1562), (4, 9, 1674), (4, 10, 1754),
   (4, 11, 1562), (4, 12, 1562), (4, 13, 1674), (4, 14, 1562), (4, 15, 1688),
   (4, 16, 1754), (4, 17, 1562), (4, 18, 1562), (4, 19, 1562), (4, 20, 1562),
   (5, 6, 1618), (5, 7, 1618), (5, 8, 1618), (5, 9, 1778), (5, 10, 1778),
   (5, 11, 1586), (5, 12, 1651), (5, 13, 1778), (5, 14, 1586), (5, 15, 1778),
   (5, 16, 1778), (5, 17, 1618), (5, 18, 1586), (5, 19, 1634), (5, 20, 1586),
   (6, 7, 1618), (6, 8, 1618), (6, 9, 1747), (6, 10, 1747), (6, 11, 1555),
   (6, 12, 1651), (6, 13, 1747), (6, 14, 1555), (6, 15, 1747), (6, 16, 1747),
   (6, 17, 1603), (6, 18, 1555), (6, 19, 1651), (6, 20, 1555), (7, 8, 1360),
   (7, 9, 1298), (7, 10, 1370), (7, 11, 1298), (7, 12, 1394), (7, 13, 1298),
   (7, 14, 1298), (7, 15, 1298), (7, 16, 1366), (7, 17, 1370), (7, 18, 1298),
   (7, 19, 1394), (7, 20, 1298), (8, 9, 1744), (8, 10, 1744), (8, 11, 1552),
   (8, 12, 1618), (8, 13, 1744), (8, 14, 1552), (8, 15, 1744), (8, 16, 1744),
   (8, 17, 1600), (8, 18, 1552), (8, 19, 1600), (8, 20, 1552), (9, 10, 1732),
   (9, 11, 1540), (9, 12, 1540), (9, 13, 1664), (9, 14, 1540), (9, 15, 1684),
   (9, 16, 1732), (9, 17, 1540), (9, 18, 1540), (9, 19, 1540), (9, 20, 1540),
   (10, 11, 2008), (10, 12, 2008), (10, 13, 2008), (10, 14, 2008),
   (10, 15, 2008), (10, 16, 1480), (10, 17, 1368), (10, 18, 1368),
   (10, 19, 2008), (10, 20, 1368), (11, 12, 1876), (11, 13, 1940),
   (11, 14, 1844), (11, 15, 1940), (11, 16, 1300), (11, 17, 1300),
   (11, 18, 1300), (11, 19, 1556), (11, 20, 1300), (12, 13, 2035),
   (12, 14, 1843), (12, 15, 2035), (12, 16, 1395), (12, 17, 1395),
   (12, 18, 1395), (12, 19, 1651), (12, 20, 1395), (13, 14, 1793),
   (13, 15, 1929), (13, 16, 1985), (13, 17, 1793), (13, 18, 1793),
   (13, 19, 1665), (13, 20, 1665), (14, 15, 1952), (14, 16, 1952),
   (14, 17, 1792), (14, 18, 1832), (14, 19, 1568), (14, 20, 1568),
   (15, 16, 2009), (15, 17, 2009), (15, 18, 1977), (15, 19, 1689),
   (15, 20, 1689), (16, 17, 1484), (16, 18, 1508), (16, 19, 1988),
   (16, 20, 1284), (17, 18, 1288), (17, 19, 1384), (17, 20, 1288),
   (18, 19, 1832), (18, 20, 1288), (19, 20, 1576)]

def X11 : Fin 21 → List Bool := fun i => bitsOf 11 (X11s[i.val]!)

def Z11 : Fin 21 → Fin 21 → List Bool := pairZ 11 Ws11

theorem row11_hx : ∀ i : Fin 21, (X11 i).length = 11 := by decide

theorem row11_hz : ∀ i j : Fin 21, (Z11 i j).length = 11 := by decide

theorem row11_hones : ∀ i : Fin 21, satOfBits (X11 i) = true := by decide

theorem row11_hzeros : ∀ i j : Fin 21, i ≠ j → satOfBits (Z11 i j) = false := by
  decide

theorem row11_hmeet : ∀ i j : Fin 21, i ≠ j →
    WDL1.InMeet 11 (X11 i) (X11 j) (Z11 i j) := by
  decide

theorem row11_hdist : Function.Injective X11 :=
  WDL1.wdl1_cert_distinct row11_hx row11_hz row11_hones row11_hzeros
    row11_hmeet

/-- **ROW 11's CERTIFICATE, KERNEL-CHECKED.** -/
theorem row11_cert : WDL1.WDL1Cert satOfBits 11 21 :=
  ⟨X11, Z11, row11_hx, row11_hz, row11_hones, row11_hzeros, row11_hmeet,
    row11_hdist⟩

theorem row11_lower (terms : List (List Lit))
    (hrep : ∀ a : List Bool, a.length = 11 → dnfVal terms a = satOfBits a) :
    21 ≤ terms.length := WDL1.wdl1_lower row11_cert terms hrep

theorem row11_minDNFge : WDL1.minDNFGe satOfBits 11 21 :=
  WDL1.wdl1_minDNF_ge row11_cert

/-- **ROW 11's DEMAND FACE:** 2*21 - 1 = 41 <= demandRow 21 = 41. -/
theorem row11_demand : 2 * 21 - 1 ≤ WDL1.demandRow 21 :=
  WDL1.wdl1_demand row11_cert sterms11 sterms11_exact rfl
    (WDL1.wdl1_minDNF_ge row11_cert) rfl

/-! ### §9 THE AXIOM AUDIT (the acceptance test: propext-class or cleaner,
NO sorryAx) -/

#print axioms row7_cert
#print axioms row7_lower
#print axioms row7_minDNFge
#print axioms sterms7_exact
#print axioms row7_demand
#print axioms row8_cert
#print axioms row8_lower
#print axioms row8_minDNFge
#print axioms check8full_true
#print axioms sterms8_exact
#print axioms row8_demand
#print axioms row10_cert
#print axioms row10_lower
#print axioms row10_minDNFge
#print axioms sterms10_exact
#print axioms row10_demand
#print axioms row9_cert
#print axioms row9_lower
#print axioms row9_minDNFge
#print axioms check9full_true
#print axioms sterms9_exact
#print axioms row9_demand
#print axioms row11_cert
#print axioms row11_lower
#print axioms row11_minDNFge
#print axioms check11full_true
#print axioms sterms11_exact
#print axioms row11_demand
#print axioms inmeet_iff_all
#print axioms bitsOf_surj
#print axioms bitsOf_succ
#print axioms divmod_shrink

end WDConsumption
