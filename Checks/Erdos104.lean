import Proofs.Erdos104

/-! Statement guard: `OMA.solution` must have exactly the type of the official
Formal Conjectures statement `Erdos104.erdos_104` (pinned commit 9097e2f), and its axioms
must be only the three standard ones. -/

example : type_of% @_root_.Erdos104.erdos_104 := _root_.OMA.solution

#print axioms OMA.solution
