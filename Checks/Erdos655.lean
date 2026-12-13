import Proofs.Erdos655

/-! Statement guard: `OMA.solution` must have exactly the type of the official
Formal Conjectures statement `Erdos655.erdos_655.variants.general_position` (pinned commit 9097e2f),
and its axioms must be only the three standard ones. -/

example : type_of% @_root_.Erdos655.erdos_655.variants.general_position := _root_.OMA.solution

#print axioms OMA.solution
