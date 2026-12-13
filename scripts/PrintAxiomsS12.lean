import LeanReceipts.ToyS12

/-!
# The S1₂ toy's axiom audit (piece (d))

The audit targets on the certified norm or stricter: the toy's bounded-arithmetic
theory's pieces must not lean on Classical.choice (the arithmetic-defining equations
are rfl-computable; the structural inductions are axiom-free). Expected: propext-free
or [propext] at most.

No P=NP or P!=NP claim. Circle.
-/

#print axioms aform_sound
#print axioms s12_bind_instance
#print axioms s12_core_chain
#print axioms premise_s12_toy
