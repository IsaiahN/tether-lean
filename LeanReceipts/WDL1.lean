import LeanReceipts.Statement
import Mathlib.Tactic

/-!
# WDL1 — P4: THE LOWER-BOUND CLAUSE WD-L1 IN LEAN

THE ONE QUESTION (P4, unblocked by Run 1175's branch (a)): formalize WD-L1, the
binding lemma of the demand K-packing certificate WD-1 (watson_witness_design.md
Run 1171 section 3.2), as an exact theorem at the house's norm: a certificate
`[X, Z, k]` of `k` distinct 1-points of `f` pairwise non-co-coverable with
exhibited 0-point witnesses `z_ij` in the pair's meet subcube IMPLIES every DNF
representing `f` exactly at width `n` has at least `k` terms, hence
`minDNF(f) >= k` and, at the demand registration (Run 1094), `demand >= 2k - 1`.

THE THREE-STEP ARGUMENT (Run 1171 verbatim, formalized):
1. each term of an exact DNF lies inside the 1-set (a 0-point covered by any
   term would flip the output there);
2. each 1-point `x_i` needs a covering term;
3. a term covering two members `x_i`, `x_j` would cover their meet subcube
   `C_ij`, but its subcube lies inside the 1-set, so `C_ij` would contain no
   0-point, contradicting the exhibited `z_ij`. The covering terms are pairwise
   distinct: at least `k` terms.

THE DEFINITIONS (F-L1's answer): no `minDNF` definition exists in the closure
(searched: LeanReceipts carries only prose mentions in Filters.lean). Reused
byte-compatibly from `LeanReceipts.Statement`: `Lit`, `litSat`, `termSat`,
`dnfVal`. Defined explicitly here at the module top, each with its scope:
`InMeet` (the meet-subcube condition at width `n`), `firstCoverIdx` (the
covering-term selector, computable), `WDL1Cert` (the certificate's clauses,
named, nothing discharged silently), `minDNFGe` (the lower-bound form of
minDNF at width `n`: every exact-at-width-`n` DNF has at least `k` terms),
`demandRow` (the demand registration carried as an explicit definition, never
minted as a law: the record's `demand = 2 * minDNF - 1` at the collapse rung).

THE SCOPE (the layer line, named): the representation hypothesis is scoped to
width-`n` strings (the record's own face: an integer cover verified over ALL
`2^n` inputs at collapse, Run 1094). `f` is an arbitrary Boolean predicate on
bit strings: the theorem is a LOWER BOUND ON minDNF AT THE TESTED CERTIFICATE
FORM, never an all-N statement, never a circuit lower bound. The exhibited
certificates of Run 1175 stay Python-side receipts (their truth tables are the
corridor's SAT_n, not the toy `satOfBits`; no instance is instantiated here).
NO P = NP OR P != NP CLAIM ANYWHERE. The kernel is the arbiter: the audit below
is the acceptance test (`propext`-class or cleaner, NO sorryAx). Circle.
-/

set_option maxHeartbeats 100000000
set_option maxRecDepth 5000000

namespace WDL1

/-! ### §0 The meet subcube -/

/-- **THE MEET SUBCUBE** `C_ij` at width `n`: `z` lies in the smallest subcube
containing `x` and `y` — `z` agrees with `x` on every coordinate where `x` and
`y` agree (WD-1's certificate condition, watson_witness_design.md 3.1). -/
def InMeet (n : Nat) (x y z : List Bool) : Prop :=
  ∀ c : Nat, c < n → x[c]! = y[c]! → z[c]! = x[c]!

/-- The meet condition is symmetric in `x`, `y` (the design's per-pair form
`i < j` transfers to the ordered-pair form through this). -/
theorem inmeet_symm {n : Nat} {x y z : List Bool} (h : InMeet n x y z) :
    InMeet n y x z := by
  intro c hc hxy
  exact (h c hc hxy.symm).trans hxy.symm

/-! ### §1 List helpers -/

/-- `Fin` extensionality (local, choice-free). -/
theorem fin_eq_of_val {n : Nat} {i j : Fin n} (h : i.val = j.val) : i = j := by
  cases i with
  | mk iv _ =>
    cases j with
    | mk jv _ =>
      simp only [Fin.mk.injEq]
      exact h

/-- Two width-`n` strings agreeing pointwise (via `getElem!`) are equal. -/
theorem eq_of_len_pointwise : ∀ {n : Nat} {a b : List Bool}, a.length = n →
    b.length = n → (∀ c, c < n → a[c]! = b[c]!) → a = b := by
  intro n
  induction n with
  | zero =>
    intro a b ha hb _
    cases a with
    | nil =>
      cases b with
      | nil => rfl
      | cons _ _ =>
        simp only [List.length_cons] at hb
        exact absurd hb (by omega)
    | cons _ _ =>
      simp only [List.length_cons] at ha
      exact absurd ha (by omega)
  | succ m ih =>
    intro a b ha hb h
    cases a with
    | nil =>
      simp only [List.length_nil] at ha
      exact absurd ha (by omega)
    | cons a0 as =>
      cases b with
      | nil =>
        simp only [List.length_nil] at hb
        exact absurd hb (by omega)
      | cons b0 bs =>
        have hhead : a0 = b0 := by
          have h0 := h 0 (by omega)
          rw [List.getElem!_cons_zero, List.getElem!_cons_zero] at h0
          exact h0
        have htail : as = bs := by
          refine ih ?_ ?_ ?_
          · simp only [List.length_cons] at ha; omega
          · simp only [List.length_cons] at hb; omega
          · intro c hc
            have h1 := h (c + 1) (by omega)
            rw [List.getElem!_cons_succ, List.getElem!_cons_succ] at h1
            exact h1
        rw [htail, hhead]

/-- An in-range `getElem!` lands in the list. -/
theorem getElem!_mem_self {α : Type} [Inhabited α] :
    ∀ (l : List α) (m : Nat), m < l.length → l[m]! ∈ l := by
  intro l
  induction l with
  | nil => intro m hm; exact absurd hm (Nat.not_lt_zero m)
  | cons x rest ih =>
    intro m hm
    cases m with
    | zero => exact List.mem_cons_self
    | succ m' =>
      have hmem : rest[m']! ∈ rest := ih m' (by simp only [List.length_cons] at hm; omega)
      simp only [List.getElem!_cons_succ]
      exact List.mem_cons_of_mem _ hmem

/-! ### §1' The pigeonhole (choice-free) -/

/-- **THE PIGEONHOLE (choice-free):** `k` pairwise-distinct natural values,
each below `m`, force `k <= m`. (Mathlib's `Fintype.card_le_of_injective` is
not used here: its proof chain runs through `classical`, and this module's
audit line is `propext`-class or cleaner.) -/
theorem pigeonhole_nat (m : Nat) : ∀ (k : Nat) (g : Nat → Nat),
    (∀ i, i < k → g i < m) →
    (∀ i j, i < k → j < k → g i = g j → i = j) →
    k ≤ m := by
  induction m with
  | zero =>
    intro k g hbnd _
    rcases Nat.eq_zero_or_pos k with hk | hk
    · omega
    · exact absurd (hbnd 0 (by omega)) (by omega)
  | succ m ih =>
    intro k g hbnd hinj
    rcases Nat.eq_zero_or_pos k with hk | hk
    · omega
    -- k >= 1: remove the value g 0 from the range and shift the tail past it
    have h0 : g 0 < m + 1 := hbnd 0 (by omega)
    have hne0 : ∀ i, 1 ≤ i → i < k → g i ≠ g 0 := by
      intro i h1 hik h
      exact absurd (hinj 0 i (by omega) hik h.symm) (by omega)
    have hpigeon : k - 1 ≤ m := by
      refine ih (k - 1)
        (fun i => if g (i + 1) < g 0 then g (i + 1) else g (i + 1) - 1) ?_ ?_
      · intro i hi
        have hb := hbnd (i + 1) (by omega)
        have hne := hne0 (i + 1) (by omega) (by omega)
        rcases Nat.lt_or_ge (g (i + 1)) (g 0) with hlt | hge
        · show (if g (i + 1) < g 0 then g (i + 1) else g (i + 1) - 1) < m
          rw [if_pos hlt]
          omega
        · show (if g (i + 1) < g 0 then g (i + 1) else g (i + 1) - 1) < m
          rw [if_neg (by omega)]
          omega
      · intro i j hi hj heq
        have hnei := hne0 (i + 1) (by omega) (by omega)
        have hnej := hne0 (j + 1) (by omega) (by omega)
        rcases Nat.lt_or_ge (g (i + 1)) (g 0) with hli | hgi
        · rcases Nat.lt_or_ge (g (j + 1)) (g 0) with hlj | hgj
          · rw [if_pos hli, if_pos hlj] at heq
            have hsame := hinj (i + 1) (j + 1) (by omega) (by omega) heq
            omega
          · rw [if_pos hli, if_neg (by omega)] at heq
            omega
        · rcases Nat.lt_or_ge (g (j + 1)) (g 0) with hlj | hgj
          · rw [if_neg (by omega), if_pos hlj] at heq
            omega
          · rw [if_neg (by omega), if_neg (by omega)] at heq
            have hsame := hinj (i + 1) (j + 1) (by omega) (by omega) (by omega)
            omega
    omega

/-- The pigeonhole at the `Fin` types (choice-free): an injection
`Fin k -> Fin m` forces `k <= m`. -/
theorem pigeonhole_fin (k m : Nat) (g : Fin k → Fin m) (hg : Function.Injective g) :
    k ≤ m := by
  have hval : ∀ i : Nat, i < k →
      (if h : i < k then Fin.val (g ⟨i, h⟩) else 0) < m := by
    intro i hi
    show (if h : i < k then Fin.val (g ⟨i, h⟩) else 0) < m
    rw [dif_pos hi]
    exact (g ⟨i, hi⟩).isLt
  have hinj : ∀ i j : Nat, i < k → j < k →
      (if h : i < k then Fin.val (g ⟨i, h⟩) else 0) =
        (if h : j < k then Fin.val (g ⟨j, h⟩) else 0) → i = j := by
    intro i j hi hj heq
    rw [dif_pos hi, dif_pos hj] at heq
    exact congrArg Fin.val (hg (Fin.val_injective heq))
  exact pigeonhole_nat m k (fun i => if h : i < k then Fin.val (g ⟨i, h⟩) else 0) hval hinj

/-! ### §2 THE MEET-COVERAGE LEMMA (step 3's engine) -/

/-- **A term covering two points covers their meet subcube** (the three-step
argument's step 3): if a term's literals are satisfied at `x` and at `y`, they
are satisfied at every point of the smallest subcube containing both — the
term fixes only coordinates where `x` and `y` agree, and every point of the
meet agrees with `x` there. -/
theorem termSat_meet {t : List Lit} :
    ∀ {n : Nat} {x y z : List Bool}, x.length = n → y.length = n → z.length = n →
      termSat t x = true → termSat t y = true → InMeet n x y z → termSat t z = true := by
  induction t with
  | nil =>
    intro n x y z hx _ hz htx _ _
    cases x with
    | nil =>
      have hn : n = 0 := by simp at hx; omega
      cases z with
      | nil => rfl
      | cons _ _ =>
        simp only [List.length_cons] at hz
        exact absurd hz (by omega)
    | cons _ _ => exact absurd htx (by simp [termSat])
  | cons l ls ih =>
    intro n x y z hx hy hz htx hty hmeet
    cases x with
    | nil => exact absurd htx (by simp [termSat])
    | cons b bs =>
      cases y with
      | nil => exact absurd hty (by simp [termSat])
      | cons b' bs' =>
        cases z with
        | nil =>
          simp only [List.length_cons] at hx
          simp only [List.length_nil] at hz
          exact absurd hz (by omega)
        | cons b'' bs'' =>
          have hx1 : bs.length + 1 = n := by simp only [List.length_cons] at hx; omega
          have hy1 : bs'.length + 1 = n := by simp only [List.length_cons] at hy; omega
          have hz1 : bs''.length + 1 = n := by simp only [List.length_cons] at hz; omega
          have hab : termSat ls bs = true ∧ termSat ls bs' = true ∧
              litSat l b = true ∧ litSat l b' = true := by
            simp only [termSat, Bool.and_eq_true] at htx hty
            exact ⟨htx.2, hty.2, htx.1, hty.1⟩
          -- the head literal is satisfied at z (any: trivially; zero/one: via the meet)
          have hhead : litSat l b'' = true := by
            cases l with
            | any => rfl
            | zero =>
              have hbb : b = b' := by
                have h1 := hab.2.2.1
                have h2 := hab.2.2.2
                cases b <;> cases b' <;> simp [litSat] at h1 h2 ⊢
              have hz0 : b'' = b :=
                hmeet 0 (by omega) (by rw [List.getElem!_cons_zero, List.getElem!_cons_zero, hbb])
              rw [hz0]
              exact hab.2.2.1
            | one =>
              have hbb : b = b' := by
                have h1 := hab.2.2.1
                have h2 := hab.2.2.2
                cases b <;> cases b' <;> simp [litSat] at h1 h2 ⊢
              have hz0 : b'' = b :=
                hmeet 0 (by omega) (by rw [List.getElem!_cons_zero, List.getElem!_cons_zero, hbb])
              rw [hz0]
              exact hab.2.2.1
          -- the tails recurse under the meet condition
          have htail : InMeet (n - 1) bs bs' bs'' := by
            intro c hc hbc
            refine hmeet (c + 1) (by omega) ?_
            rw [List.getElem!_cons_succ, List.getElem!_cons_succ]
            exact hbc
          have htail_val : termSat ls bs'' = true :=
            ih (by omega) (by omega) (by omega) hab.1 hab.2.1 htail
          simp only [termSat, hhead, htail_val, Bool.true_and]

/-! ### §3 THE COVERING TERM (step 2's engine) -/

/-- The first term index covering the point `a` (the covering term's selector;
consumed only under a `dnfVal = true` hypothesis, where the index is in range
and the selected term covers `a`). -/
def firstCoverIdx (terms : List (List Lit)) (a : List Bool) : Nat :=
  match terms with
  | [] => 0
  | t :: rest =>
      match termSat t a with
      | true => 0
      | false => firstCoverIdx rest a + 1

/-- **STEP 2 (the covering term exists and is found):** when a DNF fires on a
point, the first covering term's index is in range and that term covers the
point. -/
theorem firstCoverIdx_spec : ∀ (terms : List (List Lit)) (a : List Bool),
    dnfVal terms a = true →
    firstCoverIdx terms a < terms.length ∧
      termSat terms[firstCoverIdx terms a]! a = true := by
  intro terms
  induction terms with
  | nil => intro a h; simp [dnfVal] at h
  | cons t rest ih =>
    intro a h
    simp only [dnfVal, List.any_cons] at h
    cases ht : termSat t a with
    | true =>
      refine ⟨?_, ?_⟩
      · simp only [firstCoverIdx, ht, List.length_cons]; omega
      · simp only [firstCoverIdx, ht, List.getElem!_cons_zero]
    | false =>
      have hr : rest.any (fun u => termSat u a) = true := by
        rw [ht] at h; exact h
      obtain ⟨hlt2, hsat⟩ := ih a hr
      refine ⟨?_, ?_⟩
      · simp only [firstCoverIdx, ht, List.length_cons]; omega
      · simp only [firstCoverIdx, ht, List.getElem!_cons_succ]
        exact hsat

/-- A member term's firing makes the DNF fire (step 2's other face). -/
theorem dnfVal_of_mem {a : List Bool} {terms : List (List Lit)} {t : List Lit}
    (hmem : t ∈ terms) (hsat : termSat t a = true) : dnfVal terms a = true := by
  induction terms with
  | nil => simp at hmem
  | cons u rest ih =>
    simp only [List.mem_cons] at hmem
    rcases hmem with rfl | hmem'
    · simp only [dnfVal, List.any_cons, hsat, Bool.true_or]
    · have h2 : dnfVal rest a = true := ih hmem'
      simp only [dnfVal, List.any_cons] at h2 ⊢
      rw [h2]
      exact Bool.or_true _

/-! ### §4 THE CERTIFICATE AND THE LOWER-BOUND CLAUSE -/

/-- **THE WD-1 CERTIFICATE (the demand K-packing, watson_witness_design.md
3.1, Run 1171):** `k` DISTINCT 1-points `X i` of `f` at width `n`, pairwise
non-co-coverable, each non-co-coverability carried by an exhibited witness
0-point `Z i j` in the pair's meet subcube. Stated for every ordered pair
`i ≠ j`; the design's own per-pair form (one witness per `i < j`) is the
corollary `wdl1_pairs` below — the meet condition is symmetric, so the two
forms are equivalent. Every clause named; nothing discharged silently. -/
def WDL1Cert (f : List Bool → Bool) (n k : Nat) : Prop :=
  ∃ (X : Fin k → List Bool) (Z : Fin k → Fin k → List Bool),
    (∀ i, (X i).length = n) ∧
    (∀ i j, (Z i j).length = n) ∧
    (∀ i, f (X i) = true) ∧
    (∀ i j, i ≠ j → f (Z i j) = false) ∧
    (∀ i j, i ≠ j → InMeet n (X i) (X j) (Z i j)) ∧
    Function.Injective X

/-- The certificate's distinctness clause is DERIVED by the witness clauses:
two equal 1-points would force their witness 0-point to be a 1-point. (The
check WD-C1 verifies distinctness; the binding below needs only the
witnesses — the distinctness clause is the certificate's own form, kept
byte-faithful to WD-1.) -/
theorem wdl1_cert_distinct {n k : Nat} {f : List Bool → Bool}
    {X : Fin k → List Bool} {Z : Fin k → Fin k → List Bool}
    (hx : ∀ i, (X i).length = n) (hz : ∀ i j, (Z i j).length = n)
    (hones : ∀ i, f (X i) = true)
    (hzeros : ∀ i j, i ≠ j → f (Z i j) = false)
    (hmeet : ∀ i j, i ≠ j → InMeet n (X i) (X j) (Z i j)) :
    Function.Injective X := by
  intro i j hij
  rcases Nat.lt_trichotomy i.val j.val with hlt | heq | hgt
  · have hne : (i : Nat) ≠ (j : Nat) := by omega
    have hneF : i ≠ j := fun h => hne (congrArg Fin.val h)
    have hz0 : Z i j = X i := by
      refine eq_of_len_pointwise (hz i j) (hx i) ?_
      intro c hc
      exact hmeet i j hneF c hc (by rw [hij])
    have hfalse : f (Z i j) = false := hzeros i j hneF
    rw [hz0, hones i] at hfalse
    exact Bool.noConfusion hfalse
  · exact fin_eq_of_val heq
  · have hne : (j : Nat) ≠ (i : Nat) := by omega
    have hneF : j ≠ i := fun h => hne (congrArg Fin.val h)
    have hz0 : Z j i = X j := by
      refine eq_of_len_pointwise (hz j i) (hx j) ?_
      intro c hc
      exact hmeet j i hneF c hc (by rw [hij])
    have hfalse : f (Z j i) = false := hzeros j i hneF
    rw [hz0, hones j] at hfalse
    exact Bool.noConfusion hfalse

/-- **WD-L1 (THE LOWER-BOUND CLAUSE, Run 1171):** a WD-1 certificate of size
`k` for `f` at width `n` forces every DNF representing `f` exactly over the
width-`n` strings to have at least `k` terms. Proof: the three steps verbatim —
step 2 by `firstCoverIdx_spec` (each 1-point needs a covering term), step 3 by
`termSat_meet` against the exhibited witness 0-point (a term covering two
members would cover their meet subcube, contradicting `z_ij`), and step 1 (a
covering term's subcube lies inside the 1-set) is the contradiction's shape
itself. -/
theorem wdl1_lower {n k : Nat} {f : List Bool → Bool}
    (hcert : WDL1Cert f n k) (terms : List (List Lit))
    (hrep : ∀ a : List Bool, a.length = n → dnfVal terms a = f a) :
    k ≤ terms.length := by
  obtain ⟨X, Z, hx, hz, hones, hzeros, hmeet, _hdist⟩ := hcert
  have hon : ∀ i : Fin k, dnfVal terms (X i) = true := fun i => by
    rw [hrep (X i) (hx i)]; exact hones i
  have hidx : ∀ i : Fin k, firstCoverIdx terms (X i) < terms.length ∧
      termSat terms[firstCoverIdx terms (X i)]! (X i) = true := fun i =>
    firstCoverIdx_spec terms (X i) (hon i)
  -- step 3: one term cannot cover two members
  have hcontra : ∀ i j : Fin k, i.val < j.val →
      firstCoverIdx terms (X i) = firstCoverIdx terms (X j) → False := by
    intro i j _ hidx_eq
    have hsat_i : termSat terms[firstCoverIdx terms (X i)]! (X i) = true := (hidx i).2
    have hsat_j : termSat terms[firstCoverIdx terms (X j)]! (X j) = true := (hidx j).2
    rw [← hidx_eq] at hsat_j
    have hneF : i ≠ j := fun h => (by omega : (i : Nat) ≠ (j : Nat)) (congrArg Fin.val h)
    have hzsat : termSat terms[firstCoverIdx terms (X i)]! (Z i j) = true :=
      termSat_meet (hx i) (hx j) (hz i j) hsat_i hsat_j (hmeet i j hneF)
    have hfalse : f (Z i j) = false := hzeros i j hneF
    rw [← hrep (Z i j) (hz i j)] at hfalse
    rw [dnfVal_of_mem (getElem!_mem_self terms _ (hidx i).1) hzsat] at hfalse
    exact Bool.noConfusion hfalse
  have hinj : ∀ i j : Fin k,
      firstCoverIdx terms (X i) = firstCoverIdx terms (X j) → i = j := by
    intro i j hij
    rcases Nat.lt_trichotomy i.val j.val with hlt | heq | hgt
    · exact (hcontra i j hlt hij).elim
    · exact fin_eq_of_val heq
    · exact (hcontra j i hgt hij.symm).elim
  have hginj : Function.Injective
      (fun i : Fin k => (⟨firstCoverIdx terms (X i), (hidx i).1⟩ : Fin terms.length)) := by
    intro i j hij
    exact hinj i j (congrArg Fin.val hij)
  refine pigeonhole_fin k terms.length
    (fun i => ⟨firstCoverIdx terms (X i), (hidx i).1⟩) hginj

/-! ### §5 THE DESIGN'S OWN PER-PAIR FORM -/

/-- **WD-L1 IN THE DESIGN'S FORM (watson_witness_design.md 3.2 verbatim):**
the certificate exhibits ONE witness 0-point per pair `i < j`. The meet
condition is symmetric, so this form implies the ordered-pair form: for
`i > j` the witness is `z_ji` carried over the symmetric meet condition; the
diagonal slot is unused and takes the point itself. -/
theorem wdl1_pairs {n k : Nat} {f : List Bool → Bool}
    (X : Fin k → List Bool)
    (z : (i j : Fin k) → i.val < j.val → List Bool)
    (hx : ∀ i, (X i).length = n)
    (hzlen : ∀ (i j : Fin k) (h : i.val < j.val), (z i j h).length = n)
    (hones : ∀ i, f (X i) = true)
    (hzeros : ∀ (i j : Fin k) (h : i.val < j.val), f (z i j h) = false)
    (hmeet : ∀ (i j : Fin k) (h : i.val < j.val), InMeet n (X i) (X j) (z i j h))
    (hdist : Function.Injective X)
    (terms : List (List Lit))
    (hrep : ∀ a : List Bool, a.length = n → dnfVal terms a = f a) :
    k ≤ terms.length := by
  obtain ⟨Z, hZlen, hZzero, hZmeet⟩ :
      ∃ Z : Fin k → Fin k → List Bool,
        (∀ i j, (Z i j).length = n) ∧
        (∀ i j, i ≠ j → f (Z i j) = false) ∧
        (∀ i j, i ≠ j → InMeet n (X i) (X j) (Z i j)) := by
    refine ⟨fun i j =>
      if h : i.val < j.val then z i j h
      else if h' : j.val < i.val then z j i h'
      else X i, ?_, ?_, ?_⟩
    · intro i j
      show (if h : i.val < j.val then z i j h
        else if h' : j.val < i.val then z j i h' else X i).length = n
      split_ifs with h1 h2
      · exact hzlen i j h1
      · exact hzlen j i h2
      · exact hx i
    · intro i j hne
      have hval : (i : Nat) ≠ (j : Nat) := fun h => hne (fin_eq_of_val h)
      show f (if h : i.val < j.val then z i j h
        else if h' : j.val < i.val then z j i h' else X i) = false
      split_ifs with h1 h2
      · exact hzeros i j h1
      · exact hzeros j i h2
      · exact absurd (by omega : (i : Nat) = (j : Nat)) hval
    · intro i j hne
      have hval : (i : Nat) ≠ (j : Nat) := fun h => hne (fin_eq_of_val h)
      show InMeet n (X i) (X j)
        (if h : i.val < j.val then z i j h
        else if h' : j.val < i.val then z j i h' else X i)
      split_ifs with h1 h2
      · exact hmeet i j h1
      · exact inmeet_symm (hmeet j i h2)
      · exact absurd (by omega : (i : Nat) = (j : Nat)) hval
  exact wdl1_lower ⟨X, Z, hx, hZlen, hones, hZzero, hZmeet, hdist⟩ terms hrep

/-! ### §6 minDNF AND THE DEMAND CLAUSE -/

/-- **minDNF AT WIDTH `n`, LOWER-BOUND FORM (the record's usage, Run 1094):
minDNF is the least term count of a DNF representing the predicate exactly
over the `2^n` width-`n` inputs.** No minDNF definition existed in the closure
(the searched result); this is the explicit definition, stated as the
lower-bound property the demand registration consumes, with the
representation's scope hypothesis explicit (width-`n` strings only). -/
def minDNFGe (f : List Bool → Bool) (n k : Nat) : Prop :=
  ∀ terms : List (List Lit),
    (∀ a : List Bool, a.length = n → dnfVal terms a = f a) → k ≤ terms.length

/-- WD-L1's minDNF face: the certificate of size `k` certifies `minDNF >= k`
at width `n`. -/
theorem wdl1_minDNF_ge {n k : Nat} {f : List Bool → Bool} (hcert : WDL1Cert f n k) :
    minDNFGe f n k := fun terms hrep => wdl1_lower hcert terms hrep

/-- **THE DEMAND REGISTRATION (Run 1094, banked, carried as a definition):
the demand row reads `demand = 2 * s_top + 1` with `s_top = minDNF - 1`, i.e.
`demand = 2 * minDNF - 1` in the TERMS currency at the collapse rung.** -/
def demandRow (s : Nat) : Nat := 2 * s - 1

/-- **WD-L1's DEMAND CLAUSE (Run 1171: "hence demand(n) >= 2k-1 at the
collapse rung's registration"):** the certificate of size `k`, plus an
attained exact minimum `s` (an exact `s`-term DNF exists at width `n` via
`sterms`; no smaller exact DNF exists via `hsmin`, so `s` is minDNF), plus the
demand registration `demand = 2 * s - 1`, give `demand >= 2 * k - 1`. -/
theorem wdl1_demand {n k s demand : Nat} {f : List Bool → Bool}
    (hcert : WDL1Cert f n k)
    (sterms : List (List Lit))
    (hsexact : ∀ a : List Bool, a.length = n → dnfVal sterms a = f a)
    (hslen : sterms.length = s)
    (hsmin : ∀ t : List (List Lit),
      (∀ a : List Bool, a.length = n → dnfVal t a = f a) → s ≤ t.length)
    (hdemand : demand = demandRow s) :
    2 * k - 1 ≤ demand := by
  have hk : k ≤ sterms.length := wdl1_lower hcert sterms hsexact
  have hks : k ≤ s := by rw [hslen] at hk; exact hk
  rw [hdemand]
  simp only [demandRow]
  -- demand = 2 * s - 1 >= 2 * k - 1 from s >= k (omega, Nat-truncation safe)
  omega

/-! ### §7 THE AXIOM AUDIT (the acceptance test: propext-class or cleaner, NO sorryAx) -/

#print axioms wdl1_lower
#print axioms wdl1_cert_distinct
#print axioms wdl1_pairs
#print axioms wdl1_minDNF_ge
#print axioms wdl1_demand
#print axioms termSat_meet
#print axioms firstCoverIdx_spec
#print axioms dnfVal_of_mem
#print axioms eq_of_len_pointwise
#print axioms getElem!_mem_self
#print axioms inmeet_symm
#print axioms fin_eq_of_val
#print axioms pigeonhole_nat
#print axioms pigeonhole_fin

#check @WDL1Cert
#check @InMeet
#check @minDNFGe
#check @demandRow

end WDL1
