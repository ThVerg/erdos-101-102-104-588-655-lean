import Proofs.Erdos98

/-! Statement guard: `OMA.solution` must have exactly the type of the official
Formal Conjectures statement `Erdos98.erdos_98` (pinned commit 9097e2f), and its axioms
must be only the three standard ones. -/

example : type_of% @_root_.Erdos98.erdos_98 := _root_.OMA.solution

#print axioms OMA.solution
