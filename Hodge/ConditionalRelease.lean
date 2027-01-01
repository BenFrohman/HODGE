/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Hodge.Basic
import Hodge.Fourfold
import Hodge.NamedFamilies
import Hodge.GeometricCycleClass
import Hodge.Clay

/-!
# Conditional release hypotheses for the three Hodge formulations

This module isolates, as explicit named `Prop`s (never axioms and never
structure fields smuggled into the data), the exact surjectivity hypotheses
under which each of the repository's three Hodge formulations becomes provable:

1. `CycleClassSurjectiveOnHodge` for `Hodge.Datum.HodgeConjecture` /
   `HodgeConjecture.general_fourfold`, together with release lemmas on all six
   certified hosts and a `PUnit`/`ℚ` counterexample showing the hypothesis
   cannot be dropped for unspecified `Datum`.
2. `CycleClassMapSurjectiveOnHodge` for
   `Hodge.GeometricCycleClass.HodgeConjecture`, together with a trivial
   `PUnit` release and a `PUnit`/`ℚ` counterexample showing the hypothesis
   cannot be dropped for unspecified `GeometricCycleClassData`.
3. `OfAlgebraicSurjective` for `Hodge.Clay.RationalHodgeCodimTwo`. Because
   the Clay carriers and `Clay.ofAlgebraic` are `opaque` with no elimination
   principles, this formulation admits no non-trivial concrete release in Lean;
   only the conditional theorem is provided.

None of these results proves the Clay Hodge conjecture, which remains open.
-/

namespace Hodge
namespace ConditionalRelease

/-! ## 1. Abstract `Datum` formulation -/

section DatumFormulation

variable {Z V N : Type*}
    [AddCommGroup Z] [Module ℚ Z]
    [AddCommGroup V] [Module ℚ V]
    [AddCommGroup N] [Module ℚ N]

/-- Surjectivity of `D.cl` onto `D.hodgeClasses`, expressed via the Mathlib
corestriction `D.cl.codRestrict D.hodgeClasses D.cl_isHodge`.
Explicit assumption; not proved for unspecified `D`. -/
def CycleClassSurjectiveOnHodge (D : Datum Z V N) : Prop :=
  Function.Surjective (D.cl.codRestrict D.hodgeClasses D.cl_isHodge)

/-- Conditional theorem: `CycleClassSurjectiveOnHodge D` implies `D.HodgeConjecture`. -/
theorem hodgeConjecture_of_cycleClassSurjectiveOnHodge
    (D : Datum Z V N) (h : CycleClassSurjectiveOnHodge D) :
    D.HodgeConjecture := by
  intro v hv
  obtain ⟨z, hz⟩ := h ⟨v, hv⟩
  exact ⟨z, congrArg Subtype.val hz⟩

/-- Conditional theorem at codimension 2: `CycleClassSurjectiveOnHodge D` implies
`HodgeConjecture.general_fourfold D hcodim`. -/
theorem general_fourfold_of_cycleClassSurjectiveOnHodge
    (D : Datum Z V N) (hcodim : D.codim = 2)
    (h : CycleClassSurjectiveOnHodge D) :
    HodgeConjecture.general_fourfold D hcodim :=
  hodgeConjecture_of_cycleClassSurjectiveOnHodge D h

/-- Release lemma: any datum equipped with a `CycleSection` satisfies
`CycleClassSurjectiveOnHodge`. -/
theorem cycleClassSurjectiveOnHodge_of_section
    (D : Datum Z V N) [CycleSection D] :
    CycleClassSurjectiveOnHodge D := by
  intro ⟨v, hv⟩
  obtain ⟨z, hz⟩ := HodgeConjecture.of_section D hv
  exact ⟨z, Subtype.ext hz⟩

/-- Release lemma: any already-certified `D.HodgeConjecture` discharges
`CycleClassSurjectiveOnHodge D`. -/
theorem cycleClassSurjectiveOnHodge_of_certified
    (D : Datum Z V N) (h : D.HodgeConjecture) :
    CycleClassSurjectiveOnHodge D := by
  intro ⟨v, hv⟩
  obtain ⟨z, hz⟩ := h hv
  exact ⟨z, Subtype.ext hz⟩

end DatumFormulation

/-- Concrete release on `P^4`. -/
theorem cycleClassSurjectiveOnHodge_projectiveFourSpace :
    CycleClassSurjectiveOnHodge Classical.projectiveFourSpace :=
  cycleClassSurjectiveOnHodge_of_section Classical.projectiveFourSpace

/-- Concrete release on the Klein quadric `Q^4`. -/
theorem cycleClassSurjectiveOnHodge_kleinQuadric :
    CycleClassSurjectiveOnHodge Classical.kleinQuadric :=
  cycleClassSurjectiveOnHodge_of_section Classical.kleinQuadric

/-- Concrete release on `P^2 × P^2`. -/
theorem cycleClassSurjectiveOnHodge_productOfPlanes :
    CycleClassSurjectiveOnHodge Classical.productOfPlanes :=
  cycleClassSurjectiveOnHodge_of_section Classical.productOfPlanes

/-- Concrete release on the Fermat quartic two-plane span. -/
theorem cycleClassSurjectiveOnHodge_fermatTwoPlanes :
    CycleClassSurjectiveOnHodge Fermat.twoPlanes :=
  cycleClassSurjectiveOnHodge_of_certified Fermat.twoPlanes Fermat.twoPlanes_hodge

/-- Concrete release on the special sextic plane span. -/
theorem cycleClassSurjectiveOnHodge_specialSexticPlaneSpan :
    CycleClassSurjectiveOnHodge SpecialSextic.planeSpan :=
  cycleClassSurjectiveOnHodge_of_certified SpecialSextic.planeSpan SpecialSextic.planeSpan_hodge

/-- Concrete release on the Hassett `C_8` plane span. -/
theorem cycleClassSurjectiveOnHodge_hassettPlaneSpan :
    CycleClassSurjectiveOnHodge Hassett.planeSpan :=
  cycleClassSurjectiveOnHodge_of_certified Hassett.planeSpan Hassett.planeSpan_hodge

/-- Counterexample `Datum` with zero cycles (`Z = PUnit`), nontrivial rational cohomology
(`V = ℚ`), trivial obstruction (`N = PUnit`), and `codim = 2`. -/
def zeroCycleCounterexampleDatum : Datum PUnit.{1} ℚ PUnit.{1} where
  codim := 2
  obstruction := 0
  cl := 0
  cl_isHodge := fun _ => rfl

theorem zeroCycleCounterexampleDatum_codim :
    zeroCycleCounterexampleDatum.codim = 2 := rfl

theorem not_cycleClassSurjectiveOnHodge_zeroCycleCounterexampleDatum :
    ¬ CycleClassSurjectiveOnHodge zeroCycleCounterexampleDatum := by
  intro h
  have h1 : (1 : ℚ) ∈ zeroCycleCounterexampleDatum.hodgeClasses := rfl
  obtain ⟨_, hz⟩ := h ⟨1, h1⟩
  have h01 : (0 : ℚ) = 1 := congrArg Subtype.val hz
  exact zero_ne_one (α := ℚ) h01

theorem not_hodgeConjecture_zeroCycleCounterexampleDatum :
    ¬ zeroCycleCounterexampleDatum.HodgeConjecture := by
  intro h
  exact not_cycleClassSurjectiveOnHodge_zeroCycleCounterexampleDatum
    (cycleClassSurjectiveOnHodge_of_certified zeroCycleCounterexampleDatum h)

/-- The surjectivity hypothesis cannot be dropped for unspecified `Datum` at codimension 2. -/
theorem not_forall_general_fourfold :
    ¬ ∀ (Z V N : Type)
        [AddCommGroup Z] [Module ℚ Z]
        [AddCommGroup V] [Module ℚ V]
        [AddCommGroup N] [Module ℚ N]
        (D : Datum Z V N) (h : D.codim = 2),
        HodgeConjecture.general_fourfold D h := by
  intro hAll
  exact not_hodgeConjecture_zeroCycleCounterexampleDatum
    (hAll PUnit.{1} ℚ PUnit.{1} zeroCycleCounterexampleDatum zeroCycleCounterexampleDatum_codim)

/-! ## 2. `GeometricCycleClassData` formulation -/

/-- Surjectivity of `cycleClassMap G` onto `hodgeClasses G`, expressed via the Mathlib
corestriction to `hodgeClasses G`. Explicit assumption; not proved for arbitrary `G`. -/
def CycleClassMapSurjectiveOnHodge {n k : ℕ}
    (G : GeometricCycleClass.GeometricCycleClassData n k) : Prop :=
  Function.Surjective
    ((GeometricCycleClass.cycleClassMap G).codRestrict
      (GeometricCycleClass.hodgeClasses G) (fun z => G.fund_isHodge z))

/-- Conditional theorem: `CycleClassMapSurjectiveOnHodge G` implies
`GeometricCycleClass.HodgeConjecture G`. -/
theorem geometricHodgeConjecture_of_cycleClassMapSurjectiveOnHodge {n k : ℕ}
    (G : GeometricCycleClass.GeometricCycleClassData n k)
    (h : CycleClassMapSurjectiveOnHodge G) :
    GeometricCycleClass.HodgeConjecture G := by
  intro v hv
  obtain ⟨z, hz⟩ := h ⟨v, hv⟩
  exact ⟨z, congrArg Subtype.val hz⟩

/-- Degenerate `GeometricCycleClassData` with all carriers `PUnit`. -/
def trivialGeometricData (n k : ℕ) :
    GeometricCycleClass.GeometricCycleClassData n k where
  CH := PUnit
  H_sing := PUnit
  H_coh := PUnit
  fund := 0
  PD := LinearEquiv.refl ℚ PUnit
  OffDiagonal := PUnit
  obstruction := 0
  fund_isHodge := fun _ => rfl

/-- Release lemma on the degenerate `PUnit` geometric package. -/
theorem cycleClassMapSurjectiveOnHodge_trivialGeometricData (n k : ℕ) :
    CycleClassMapSurjectiveOnHodge (trivialGeometricData n k) := by
  intro ⟨v, _⟩
  refine ⟨PUnit.unit, Subtype.ext ?_⟩
  cases v
  rfl

/-- Concrete release of `GeometricCycleClass.HodgeConjecture` on `trivialGeometricData`. -/
theorem geometricHodgeConjecture_trivialGeometricData (n k : ℕ) :
    GeometricCycleClass.HodgeConjecture (trivialGeometricData n k) :=
  geometricHodgeConjecture_of_cycleClassMapSurjectiveOnHodge
    (trivialGeometricData n k)
    (cycleClassMapSurjectiveOnHodge_trivialGeometricData n k)

/-- Counterexample `GeometricCycleClassData` with `CH = PUnit`, `H_sing = H_coh = ℚ`,
`PD = refl`, `fund = 0`, `OffDiagonal = PUnit`, and `obstruction = 0`. -/
def zeroCycleGeometricCounterexample (n k : ℕ) :
    GeometricCycleClass.GeometricCycleClassData n k where
  CH := PUnit
  H_sing := ℚ
  H_coh := ℚ
  fund := 0
  PD := LinearEquiv.refl ℚ ℚ
  OffDiagonal := PUnit
  obstruction := 0
  fund_isHodge := fun _ => rfl

theorem not_cycleClassMapSurjectiveOnHodge_zeroCycleGeometricCounterexample (n k : ℕ) :
    ¬ CycleClassMapSurjectiveOnHodge (zeroCycleGeometricCounterexample n k) := by
  intro h
  have h1 : ((1 : ℚ) : (zeroCycleGeometricCounterexample n k).H_coh) ∈
      GeometricCycleClass.hodgeClasses (zeroCycleGeometricCounterexample n k) := rfl
  obtain ⟨_, hz⟩ := h ⟨(1 : ℚ), h1⟩
  have h01 : (0 : ℚ) = 1 := congrArg Subtype.val hz
  exact zero_ne_one (α := ℚ) h01

theorem not_geometricHodgeConjecture_zeroCycleGeometricCounterexample (n k : ℕ) :
    ¬ GeometricCycleClass.HodgeConjecture (zeroCycleGeometricCounterexample n k) := by
  intro h
  have h1 : ((1 : ℚ) : (zeroCycleGeometricCounterexample n k).H_coh) ∈
      GeometricCycleClass.hodgeClasses (zeroCycleGeometricCounterexample n k) := rfl
  obtain ⟨_, hz⟩ := h h1
  have h01 : (0 : ℚ) = 1 := hz
  exact zero_ne_one (α := ℚ) h01

/-- The surjectivity hypothesis cannot be dropped for arbitrary `GeometricCycleClassData`. -/
theorem not_forall_geometricHodgeConjecture (n k : ℕ) :
    ¬ ∀ G : GeometricCycleClass.GeometricCycleClassData n k,
        GeometricCycleClass.HodgeConjecture G := by
  intro hAll
  exact not_geometricHodgeConjecture_zeroCycleGeometricCounterexample n k
    (hAll (zeroCycleGeometricCounterexample n k))

/-! ## 3. Opaque `Clay.RationalHodgeCodimTwo` formulation -/

/-- Surjectivity of `Clay.ofAlgebraic` on every smooth complex projective fourfold.
Explicit assumption; admits no non-trivial concrete release because the Clay
carriers and `Clay.ofAlgebraic` are `opaque` with no elimination principles. -/
def OfAlgebraicSurjective : Prop :=
  ∀ X : Clay.SmoothComplexProjectiveFourfold, Function.Surjective (@Clay.ofAlgebraic X)

/-- Conditional theorem: `OfAlgebraicSurjective` implies `Clay.RationalHodgeCodimTwo`.
The hypothesis is not discharged anywhere in the repository; the Clay Hodge
conjecture remains open. -/
theorem rationalHodgeCodimTwo_of_ofAlgebraicSurjective
    (h : OfAlgebraicSurjective) :
    Clay.RationalHodgeCodimTwo :=
  fun X γ => h X γ

end ConditionalRelease
end Hodge
