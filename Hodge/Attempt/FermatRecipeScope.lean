/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Data.Nat.Notation

/-!
# The Fermat recipe is not a global constructor

This file records the *true* universal that failed:
the ζ-plane identity does not hold for every gadget of codimension 2.

It does not assert ¬ HodgeConjecture on an `IsVariety`.
Not imported by `Hodge.lean`.
-/

namespace Hodge
namespace Attempt

structure RecipeDatum where
  codim : ℕ
  hasFermatFactorization : Bool

def FermatRecipe (D : RecipeDatum) : Prop :=
  D.hasFermatFactorization = true

def GlobalFermatRecipeConstructor : Prop :=
  ∀ D : RecipeDatum, 2 ≤ D.codim → FermatRecipe D

def offLocusGadget : RecipeDatum where
  codim := 2
  hasFermatFactorization := false

theorem not_globalFermatRecipeConstructor :
    ¬ GlobalFermatRecipeConstructor := by
  intro hGlobal
  have hSpec := hGlobal offLocusGadget (Nat.le_refl 2)
  unfold FermatRecipe at hSpec
  exact Bool.noConfusion hSpec

end Attempt
end Hodge
