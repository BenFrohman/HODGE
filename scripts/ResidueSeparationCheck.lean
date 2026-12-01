/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Hodge.ExplicitResidueCertificates
import Mathlib

/-!
# ResidueSeparationCheck

Mechanical check of Section 3 of the note "Two Distinct Uses of the Word Residue".
For every declaration of the modules `Hodge.ExplicitResidueAlgebra` and
`Hodge.ExplicitResidueCertificates`, the elaborator walks the full transitive closure of the
constants occurring in its type and value and fails if any constant of the classical
quadratic-residue theory (a name component `legendreSym`, `jacobiSym`, `quadraticChar`,
`quadraticCharFun` or `qrSign`, or a constant from the Mathlib modules
`Mathlib.NumberTheory.LegendreSymbol.*`) occurs. A positive control runs the same walk on
`legendreSym.quadratic_reciprocity` and fails unless it does find such constants.
The converse direction holds by construction: Mathlib does not import the HODGE modules.
-/

open Lean Elab Command

namespace ResidueSeparationCheck

/-- Name components that mark the classical quadratic-residue theory. -/
def classicalMarkers : List String :=
  ["legendreSym", "jacobiSym", "quadraticChar", "quadraticCharFun", "qrSign"]

/-- Module-name prefix of Mathlib's Legendre/Jacobi library. -/
def classicalModulePrefix : Name := `Mathlib.NumberTheory.LegendreSymbol

def isClassical (env : Environment) (n : Name) : Bool :=
  n.components.any (fun c => classicalMarkers.contains c.toString) ||
  match env.getModuleIdxFor? n with
  | some idx =>
      match env.header.moduleNames[idx.toNat]? with
      | some m => classicalModulePrefix.isPrefixOf m
      | none => false
  | none => false

/-- Transitive closure of used constants, starting from `roots`. -/
def closure (env : Environment) (roots : Array Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut stack : Array Name := roots
  while !stack.isEmpty do
    let some n := stack.back? | break
    stack := stack.pop
    if seen.contains n then continue
    seen := seen.insert n
    if let some ci := env.find? n then
      for m in ci.getUsedConstantsAsSet.toList do
        if !seen.contains m then stack := stack.push m
  return seen

def moduleDecls (env : Environment) (m : Name) : CommandElabM (Array Name) := do
  let some idx := env.getModuleIdx? m | throwError "module {m} is not imported"
  let some md := env.header.moduleData[idx.toNat]? | throwError "no module data for {m}"
  return md.constNames.filter (fun n => !n.isInternal)

elab "#residue_separation_check" : command => do
  let env ← getEnv
  let mods := #[`Hodge.ExplicitResidueAlgebra, `Hodge.ExplicitResidueCertificates]
  let mut roots : Array Name := #[]
  for m in mods do
    let ds ← moduleDecls env m
    logInfo m!"{m}: {ds.size} declarations"
    roots := roots ++ ds
  let cl := closure env roots
  let bad := cl.toList.filter (isClassical env)
  logInfo m!"transitive closure of {roots.size} residue-algebra declarations: {cl.toList.length} constants"
  unless bad.isEmpty do
    throwError "SEPARATION FAIL: classical quadratic-residue constants used: {bad.take 50}"
  logInfo m!"SEPARATION PASS: 0 of {cl.toList.length} constants belong to the classical quadratic-residue theory"
  -- Positive control: the detector must fire on quadratic reciprocity itself.
  let ctl := closure env #[`legendreSym.quadratic_reciprocity, `jacobiSym.quadratic_reciprocity]
  let hits := ctl.toList.filter (isClassical env)
  if hits.isEmpty then
    throwError "CONTROL FAIL: detector found no classical constants in quadratic reciprocity"
  logInfo m!"CONTROL PASS: detector finds {hits.length} classical constants in the closure of quadratic reciprocity"

#residue_separation_check

end ResidueSeparationCheck
