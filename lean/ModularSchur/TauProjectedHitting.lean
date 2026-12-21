/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# The definition `Hits`

This file is written for this repository. It contains only the definition `Hits` of the
module `ModularSchur.TauProjectedHitting` of the source project. In the source project that
module also proves projection results for hitting-set lower bounds, which belong to another
note; they are not published here. `TauHornFormal` and `TauHornReduction` use nothing else from
that module.

The docstring and the body of the definition below are those of the source project, character
for character (the assembly of this repository checks this). The variable declaration omits the
type `Image` of the source project, which `Hits` does not use.
-/

namespace ModularSchur.TauProjectedHitting

variable {Row Col : Type*}

/-- A set of columns hits each indexed row. -/
def Hits (rows : Row → Finset Col) (X : Finset Col) : Prop :=
  ∀ i, ∃ x ∈ rows i, x ∈ X

end ModularSchur.TauProjectedHitting
