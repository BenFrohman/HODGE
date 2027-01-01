/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

/-
Sandbox root. Not imported by Hodge.lean.
`Hodge.FermatPlanes` is now a library file. `Hodge.Attempt.FermatPlanes` is
its re-export shim, built here so `AxiomAudit.lean` can import it.
-/
import Hodge.Attempt.FermatIdentities
import Hodge.FermatPlanes
import Hodge.Attempt.FermatPlanes
import Hodge.Attempt.ClayStatement
import Hodge.Attempt.ParameterLocus
import Hodge.Attempt.GenericObstructed
import Hodge.Attempt.Grading
import Hodge.Attempt.IntersectionInvariants
import Hodge.Attempt.SpecialSexticMembership
import Hodge.Attempt.NamedSexticMembership
import Hodge.Attempt.VacuityAudit
import Hodge.Attempt.FermatRecipeScope

/-!
# HodgeAttempt

Machine-checked Lean 4 module.
-/
