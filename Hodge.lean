/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

/-
Core library. This file imports the Hodge library only.
Do not import HodgeAttempt or Hodge.Attempt here.
`Hodge.FermatPlanes` is the library term for the Fermat plane membership.
Not a Clay close.
-/
import Hodge.Basic
import Hodge.Frontier
import Hodge.Integral
import Hodge.Known
import Hodge.Examples
import Hodge.Fourfold
import Hodge.Classical
import Hodge.Klein
import Hodge.Geometry
import Hodge.Construct
import Hodge.Fermat
import Hodge.FermatQuintic
import Hodge.HostSplit
import Hodge.SpecialSextic
import Hodge.PlaneSpanPairing
import Hodge.SpecialSexticMembership
import Hodge.HeadPlane
import Hodge.SpecialSexticJacobian
import Hodge.JacobianGenerators
import Hodge.Hassett
import Hodge.NamedFamilies
import Hodge.SexticModuli
import Hodge.FermatCubicHost
import Hodge.QuinticHost
import Hodge.DeformedQuinticHost
import Hodge.ExplicitCurve
import Hodge.DworkQuinticPsi2
import Hodge.SexticCombinatorics
import Hodge.SexticCertificates
import Hodge.DerivedSurfaces
import Hodge.Clay
import Hodge.Release
import Hodge.ClayTerm
import Hodge.Verify
import Hodge.RealClose
import Hodge.Skeleton
import Hodge.ClayStatement
import Hodge.Chow
import Hodge.ContainerSeparation
import Hodge.Cubic
import Hodge.Islands
import Hodge.JacobianLength
import Hodge.KleinPairing
import Hodge.NoShadow
import Hodge.FermatPlanes
import Hodge.ChainSexticRank
import Hodge.ChainSexticRho
import Hodge.AlgebraicSpanChecks
import Hodge.VacuityAudit
import Hodge.HonestHosts
import Hodge.ChainSexticBridgeAudit
import Hodge.ChainSexticR12
import Hodge.ChainSexticR12Bridge
import Hodge.ChainSexticCharacterCore
import Hodge.ChainSexticCharacterModel
import Hodge.GeometricCycleClass
import Hodge.OpenCase

import Hodge.ExplicitJacobianIndependence
import Hodge.SexticFourfoldDatum
import Hodge.OpenFrontiers
import Hodge.ConditionalRelease

/-!
# Hodge

Machine-checked Lean 4 module.
-/
