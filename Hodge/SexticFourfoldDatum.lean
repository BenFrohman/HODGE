/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Hodge.Basic
import Hodge.Fourfold

/-!
# SexticFourfoldDatum

Refines `Datum` with a symmetric pairing and a hyperplane square cycle
whose self-intersection is 6. The non-vanishing of the hyperplane class is
derived from the pairing. The orthogonal decomposition
`V = ℚ·ω ⊕ ω⊥` is proved, and
`HodgeConjecture.general_fourfold` is shown to be equivalent to the numerical
condition that the primitive algebraic image has rank 1751.

This file records pure module theory on an abstract datum. It does not
construct a cycle from an arbitrary primitive Hodge class, and it does not
inhabit the geometric inclusion for an unspecified fourfold.
-/

namespace Hodge

variable {Z V N : Type*}
    [AddCommGroup Z] [Module ℚ Z]
    [AddCommGroup V] [Module ℚ V]
    [AddCommGroup N] [Module ℚ N]

structure SexticFourfoldDatum (Z V N : Type*)
    [AddCommGroup Z] [Module ℚ Z]
    [AddCommGroup V] [Module ℚ V]
    [AddCommGroup N] [Module ℚ N]
    extends Datum Z V N where
  pairing : V →ₗ[ℚ] V →ₗ[ℚ] ℚ
  pairing_symm : ∀ u v, pairing u v = pairing v u
  hSq : Z
  hSq_self_intersection : pairing (cl hSq) (cl hSq) = 6

namespace SexticFourfoldDatum

/-- The hyperplane square class `ω = cl(h²)`. -/
def hyperplaneClass (S : SexticFourfoldDatum Z V N) : V := S.cl S.hSq

theorem pairing_hyperplaneClass (S : SexticFourfoldDatum Z V N) :
    S.pairing S.hyperplaneClass S.hyperplaneClass = 6 :=
  S.hSq_self_intersection

theorem hyperplaneClass_ne_zero (S : SexticFourfoldDatum Z V N) : S.hyperplaneClass ≠ 0 := by
  intro h0
  have h := S.pairing_hyperplaneClass
  rw [h0] at h
  simp at h

def ambientLine (S : SexticFourfoldDatum Z V N) : Submodule ℚ V :=
  Submodule.span ℚ {S.hyperplaneClass}

def primSubmodule (S : SexticFourfoldDatum Z V N) : Submodule ℚ V where
  carrier := {v : V | S.pairing S.hyperplaneClass v = 0}
  zero_mem' := by
    show S.pairing S.hyperplaneClass 0 = 0
    exact map_zero _
  add_mem' {u v} hu hv := by
    have hu' : S.pairing S.hyperplaneClass u = 0 := hu
    have hv' : S.pairing S.hyperplaneClass v = 0 := hv
    show S.pairing S.hyperplaneClass (u + v) = 0
    rw [map_add, hu', hv', add_zero]
  smul_mem' c {v} hv := by
    have hv' : S.pairing S.hyperplaneClass v = 0 := hv
    show S.pairing S.hyperplaneClass (c • v) = 0
    rw [map_smul, hv', smul_zero]

/-- Subtracting the `ω`-component leaves a primitive class. -/
theorem sub_component_mem_prim (S : SexticFourfoldDatum Z V N) (v : V) :
    v - (S.pairing S.hyperplaneClass v / 6) • S.hyperplaneClass ∈ S.primSubmodule := by
  show S.pairing S.hyperplaneClass
    (v - (S.pairing S.hyperplaneClass v / 6) • S.hyperplaneClass) = 0
  rw [map_sub, map_smul, smul_eq_mul, S.pairing_hyperplaneClass]
  ring

theorem component_mem_ambientLine (S : SexticFourfoldDatum Z V N) (v : V) :
    (S.pairing S.hyperplaneClass v / 6) • S.hyperplaneClass ∈ S.ambientLine :=
  Submodule.mem_span_singleton.mpr ⟨_, rfl⟩

theorem ambientLine_le_algebraicClasses (S : SexticFourfoldDatum Z V N) :
    S.ambientLine ≤ S.algebraicClasses := by
  rw [ambientLine, Submodule.span_singleton_le_iff_mem]
  exact LinearMap.mem_range.mpr ⟨S.hSq, rfl⟩

theorem algebraicClasses_le_hodgeClasses (S : SexticFourfoldDatum Z V N) :
    S.algebraicClasses ≤ S.hodgeClasses :=
  S.toDatum.algebraicClasses_le_hodgeClasses

theorem ambientLine_le_hodgeClasses (S : SexticFourfoldDatum Z V N) :
    S.ambientLine ≤ S.hodgeClasses :=
  le_trans S.ambientLine_le_algebraicClasses S.algebraicClasses_le_hodgeClasses

theorem ambientLine_isCompl_primSubmodule (S : SexticFourfoldDatum Z V N) :
    IsCompl S.ambientLine S.primSubmodule := by
  rw [isCompl_iff]
  constructor
  · rw [disjoint_iff, eq_bot_iff]
    rintro v ⟨hv_line, hv_prim⟩
    rcases Submodule.mem_span_singleton.mp hv_line with ⟨c, rfl⟩
    have hp : S.pairing S.hyperplaneClass (c • S.hyperplaneClass) = 0 := hv_prim
    rw [map_smul, smul_eq_mul, S.pairing_hyperplaneClass] at hp
    have hc : c = 0 := by linarith
    rw [hc, zero_smul]
    exact Submodule.zero_mem _
  · rw [codisjoint_iff, eq_top_iff]
    intro v _
    refine Submodule.mem_sup.mpr ⟨_, S.component_mem_ambientLine v, _,
      S.sub_component_mem_prim v, ?_⟩
    abel

theorem finrank_ambientLine (S : SexticFourfoldDatum Z V N) :
    Module.finrank ℚ S.ambientLine = 1 :=
  finrank_span_singleton S.hyperplaneClass_ne_zero

theorem algebraicClasses_eq_sup_prim (S : SexticFourfoldDatum Z V N) :
    S.algebraicClasses = S.ambientLine ⊔ (S.algebraicClasses ⊓ S.primSubmodule) := by
  apply le_antisymm
  · intro v hv
    have hc_mem := S.component_mem_ambientLine v
    have hp_mem : v - (S.pairing S.hyperplaneClass v / 6) • S.hyperplaneClass ∈
        S.algebraicClasses ⊓ S.primSubmodule :=
      ⟨Submodule.sub_mem _ hv (S.ambientLine_le_algebraicClasses hc_mem),
        S.sub_component_mem_prim v⟩
    refine Submodule.mem_sup.mpr ⟨_, hc_mem, _, hp_mem, ?_⟩
    abel
  · exact sup_le S.ambientLine_le_algebraicClasses inf_le_left

theorem general_fourfold_iff_prim_cycle_rank_1751
    [FiniteDimensional ℚ V]
    (S : SexticFourfoldDatum Z V N)
    (h : S.codim = 2)
    (hb4 : Module.finrank ℚ V = 2606)
    (hobs : Module.finrank ℚ (LinearMap.range S.obstruction) = 854) :
    HodgeConjecture.general_fourfold S.toDatum h ↔
      Module.finrank ℚ (↑(S.algebraicClasses ⊓ S.primSubmodule)) = 1751 := by
  have hle : S.algebraicClasses ≤ S.hodgeClasses := S.algebraicClasses_le_hodgeClasses
  have hrn : Module.finrank ℚ (LinearMap.range S.obstruction) +
      Module.finrank ℚ S.hodgeClasses = Module.finrank ℚ V :=
    LinearMap.finrank_range_add_finrank_ker S.obstruction
  have hdisj : Disjoint S.ambientLine (S.algebraicClasses ⊓ S.primSubmodule) :=
    Disjoint.mono_right inf_le_right S.ambientLine_isCompl_primSubmodule.disjoint
  have hdim_alg :
      Module.finrank ℚ S.algebraicClasses =
        1 + Module.finrank ℚ (↑(S.algebraicClasses ⊓ S.primSubmodule)) := by
    have hsup := Submodule.finrank_sup_add_finrank_inf_eq
      S.ambientLine (S.algebraicClasses ⊓ S.primSubmodule)
    rw [hdisj.eq_bot, finrank_bot, add_zero, S.finrank_ambientLine,
      ← S.algebraicClasses_eq_sup_prim] at hsup
    exact hsup
  show S.hodgeClasses ≤ S.algebraicClasses ↔ _
  constructor
  · intro hsub
    have heq : S.algebraicClasses = S.hodgeClasses := le_antisymm hle hsub
    have hdim_eq : Module.finrank ℚ S.algebraicClasses = Module.finrank ℚ S.hodgeClasses := by
      rw [heq]
    omega
  · intro hprim
    have hdim_eq : Module.finrank ℚ S.algebraicClasses = Module.finrank ℚ S.hodgeClasses := by
      omega
    exact le_of_eq (Submodule.eq_of_le_of_finrank_eq hle hdim_eq).symm

end SexticFourfoldDatum

end Hodge
