import Proofs.Erdos102

/-! Statement guard: `OMA.solution` must have exactly the type of the official
Formal Conjectures statement `Erdos102.erdos_102` (pinned commit 9097e2f), and its axioms
must be only the three standard ones. -/

example : type_of% @_root_.Erdos102.erdos_102 := _root_.OMA.solution

#print axioms OMA.solution
