# HODGE

[![Lean certificate](https://github.com/BenFrohman/HODGE/actions/workflows/certify.yml/badge.svg)](https://github.com/BenFrohman/HODGE/actions/workflows/certify.yml)
[![Lean](https://github.com/BenFrohman/HODGE/actions/workflows/lean.yml/badge.svg)](https://github.com/BenFrohman/HODGE/actions/workflows/lean.yml)

<!-- ZENODO-PROVENANCE-HEADER -->
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25882044.svg)](https://doi.org/10.5281/zenodo.25882044)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
[![ORCID](https://img.shields.io/badge/ORCID-0009--0006--7068--3718-brightgreen.svg)](https://orcid.org/0009-0006-7068-3718)

## Current official CI kernel certificate

On main `9142f1a0682540a2a7420392dc4e359601cadb83` (merge of PR #68), the official CI runs passed:
[Lean certificate run 53139560926](https://github.com/BenFrohman/HODGE/actions/runs/53139560926) and
[Kernel certificate run 53139560913](https://github.com/BenFrohman/HODGE/actions/runs/53139560913). Quoted from their logs:
- `leanprover/lean4:v4.22.0`
- `Build completed successfully.`
- `audited 782 declarations, 782 with standard axioms only` (`AxiomAudit.lean`)
- `RESULT: 0 hits`
- `AUDIT PASS: 1225 theorems in 76 modules depend only on propext, Classical.choice, Quot.sound (or on no axioms)`
- `RESULT: 85 of 85 modules replayed through the kernel, 0 failures`

`Hodge.Attempt.FermatRecipeScope` and `Hodge.JacobianGenerators` compile on this commit. `Hodge.JacobianGenerators` is a re-export of `Hodge.SpecialSexticJacobian`, and the Fermat recipe theorem is `not_globalFermatRecipeConstructor`.

[certificates/kernel-certificate-run48226958697-ea66196d/](certificates/kernel-certificate-run48226958697-ea66196d/) holds the unmodified CI artifact from the earlier [run 48226958697](https://github.com/BenFrohman/HODGE/actions/runs/48226958697) on commit `ea66196d`, before PR #68 changed the Lean sources. It records `AUDIT PASS: 1198 theorems in 74 modules ...` and `RESULT: 82 of 82 modules replayed through the kernel, 0 failures`.

The earlier certificate files in `certificates/` (run 43157359818, run 43929872589, run 43929872675, run 43932188379, run 43937940900) are kept unchanged as history.

## Kernel certificate

[certificates/CERTIFICATE.md](certificates/CERTIFICATE.md): commit `2265e39`, `leanprover/lean4:v4.22.0`. `lake build` passes; the sorry/axiom scan finds 0 hits; **1154 theorems depend only on `propext`, `Classical.choice`, `Quot.sound`**; 78 of 78 modules replayed through the kernel, 0 failures ([CI run](https://github.com/BenFrohman/HODGE/actions/runs/43937940900)).

> **Author:** Frohman, Benjamin Stanley ([ORCID: 0009-0006-7068-3718](https://orcid.org/0009-0006-7068-3718))
> **Origin Provenance:** `2026-09-19 16:56:32 CDT (Git Initial Commit)`
> **Zenodo Archive & DOI:** [`10.5281/zenodo.25882044`](https://doi.org/10.5281/zenodo.25882044) ([Zenodo Record `25882044`](https://zenodo.org/records/25882044))
> **Primary Manuscript PDF:** [`docs/CYCLE_CLASS_AND_CONSTRUCTOR.pdf`](./docs/CYCLE_CLASS_AND_CONSTRUCTOR.pdf)
> **Copyright & License:** Copyright (c) 2026 Benjamin Stanley Frohman. Licensed under the Apache License, Version 2.0 ([`LICENSE`](./LICENSE), [`NOTICE`](./NOTICE)).
<!-- /ZENODO-PROVENANCE-HEADER -->


**Status:** Draft (finished skeleton, not a Clay close).
**Author:** Frohman, Benjamin Stanley (@BenFrohman)

Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved under the Apache License, Version 2.0.
See `LICENSE`, `NOTICE.md`, `AUTHORS.md`, and `docs/BRANCH_RULES.md`.

The Lean library does **not** yet contain a full geometric proof of the Hodge conjecture for the sextic, and the repository contains no counterexample or proof of the general Hodge conjecture. The separate classical manuscript and the incremental Lean algebra have different verification boundaries, described below.
See `docs/TRICHOTOMY.md`, `docs/CLAY_TAG.md`, `docs/CLAIM_VS_PROOF.md`, `docs/UNIVERSAL_INSTANCE.md`, and `docs/FROHMAN_SPANS.md`.

## Current sextic proof and incremental formalization

The manuscript in `paper/hodge_sextic/hodge_sextic.tex` gives a classical
explicit-cycle argument for one complex sextic fourfold, using the cited
complete-intersection residue theorem and exact support calculations. This is
not a full Lean formalization, an integral/general HC result, a claim that the
individual cycles are Q-defined, or external peer review. The conditional
Fermat-HC descent remains a separate route. Historical DOI/PDF links above
identify the existing archive/source note, not a newly submitted formalization.

The Delsarte working paper is at v1.5. Lean now proves `dim_Q R_12 = 1751` for the formalized Jacobian module of this sextic (`Hodge.ChainSexticR12.jacobianDeg12_finrank_eq`; upper bound by reduction, lower bound by an explicit normal-form map that kills the Jacobian ideal and fixes the 1751 standard monomials; see `docs/R12_EQUALITY.md`). This is a statement about the Jacobian ring. The Griffiths identification `H^{2,2}_prim ≅ R_12`, the Hodge-theoretic inputs, and the explicit-cycle projection step remain cited or pen-and-paper and are not Lean-formalized; `ρ = 786` is still conditional, but two of those hypotheses (`hdg_split`, `orbit_simple`) are now theorems of a smaller bundle (`Hodge/ChainSexticCharacterCore.lean`); the remaining geometric fields and the cycle class map are listed in `docs/CHAIN_SEXTIC_BRIDGE_TABLE.md`.

`Hodge/ExplicitResidueAlgebra.lean` proves determinant and formal-derivative
identities. `Hodge/ExplicitResidueCertificates.lean` proves exact rational
polynomial reduction/Bezout identities and actual section-coefficient
nonvanishing under the original modulus-root hypothesis. These modules do not
supply the missing geometric cycle-class, Betti/Hodge, or residue-theorem bridge.
See `docs/FULL_FORMALIZATION_STAGE1.md` for the dependency inventory.

`Hodge/ExplicitJacobianQuotient.lean` additionally identifies the actual `W`
and `H*W` representatives modulo the partial derivatives of `k*x^5*y+y^6`.
It proves that the actual section `H,G` have no common homogeneous zero except
the origin, by differentiating the checked section identity. This does not yet
prove a monomial basis, nonzero quotient classes, or the geometric comparison.
See `docs/FULL_FORMALIZATION_STAGE3.md` for exact statements and limitations.

### Reproduce

Use the toolchain pinned by `lean-toolchain` (Lean 4.22.0) and the exact
`lake-manifest.json` dependency revisions; do not replace them with latest.
After installing Lean's standard `elan` toolchain manager:

```sh
lake exe cache get
lake build
python3 scripts/check_no_sorry.py
lake build Hodge.ExplicitResidueAlgebra Hodge.ExplicitResidueCertificates Hodge.ExplicitJacobianQuotient
python3 scripts/check_residue_axioms.py
```

The incremental modules are explicit build targets, not silently included in
an older release-root audit. For the separate exact Python certificate and
reproducible Lean witness generation (Python 3.12 or newer):

```sh
python3 -m venv .venv
. .venv/bin/activate
python3 -m pip install sympy==1.14.0
python3 scripts/explicit_projection_certificate.py
python3 scripts/generate_residue_certificates.py
# Regeneration should leave the generated Lean file unchanged.
git diff --exit-code -- Hodge/ExplicitResidueCertificates.lean
lake build Hodge.ExplicitResidueCertificates
```

SymPy generates candidate witnesses; Lean checks the polynomial identities.
Python success or a clean axiom audit does not by itself formalize geometry.
See `CONTRIBUTING.md`, `SECURITY.md`, `LICENSE`, and `NOTICE.md` for review,
reporting, license, and third-party provenance boundaries.

## Vacuity audit (2026-11-10)

The identity-shadow theorems in the earlier ledger are true for a trivial reason. Each named
host (`P⁴`, Klein quadric, `P²×P²`, Fermat quartic, Hassett cubic, very general cubic, chain
sextic spans, K3) is the datum `cl := LinearMap.id`, `obstruction := 0`, so every vector
counts as both "Hodge" and "algebraic". `named_fourfolds` and the `*_hodgeConjecture` theorems
are therefore statements about identity maps, not about varieties. The audit proves this and
the other vacuities in Lean. It also adds honest, conditional replacements, with a named
spanning hypothesis that is cited, not proved. See `docs/VACUITY_AUDIT.md`. Earlier files are
unchanged because Zenodo records snapshot them; old names are tied to the new names in
`Hodge.HonestHosts.Legacy`. Several declarations are `True`-typed or numeral placeholders, so
the earlier "no `True` gadget" sentence below is inaccurate. Nothing here proves the Hodge
conjecture.

## Earlier abstract-interface ledger

Abstract-interface theorem name: **Named (2,2) spans** (not a geometric HC theorem).
Lean: `HodgeConjecture.named_fourfolds`.
`FrohmanTwoTwoSpans` is an encoding alias of the same finite list.
Not Lefschetz. Lefschetz stops at `k = 1`.

Released terms:

- `HodgeConjecture.named_fourfolds`
- `HodgeConjecture.frohman_two_two_spans` (same term)
- `Fermat.contains_two_planes`

Not released: a term of `HodgeConjecture.general_fourfold` for unspecified `D`.
That `def` is the name of the open sentence

```text
∀ X⁴, ∀ γ ∈ Hdg²(X),  γ = ∑ a_i [Z_i].
```

The holes `?z_of` and `?cl_z_eq` in `docs/UNIVERSAL_INSTANCE.md` stay empty.
No axiom, `sorry`, or `True` gadget.

Live construction details: `docs/CYCLESECTION_BODIES.md`.
Named-span pairing: `docs/HODGE_RIEMANN.md`, `docs/GRAM_VALUES.md`.
`#print axioms` on `named_fourfolds`: `propext`, `Quot.sound` (`docs/PRINT_AXIOMS.md`).

## Derived surfaces (`Hodge/DerivedSurfaces.lean`)

Copyright (c) 2026 Benjamin Stanley Frohman. Apache-2.0. No `sorry`.

Named library surfaces as objects `O_Z`. Closed numeral facts:

```lean
theorem inventory_card : inventory.length = 8
theorem residual_is_surface : residualQuintic.objectDim = 2
theorem residual_host_is_fourfold : residualQuintic.hostDim = 4
theorem residual_not_partner :
    residualQuintic.objectDim = 2 ∧ residualQuintic.objectDim ≠ 4
theorem every_listed_object_is_a_surface :
    inventory.all (fun s => s.objectDim == 2) = true
theorem every_listed_host_is_a_fourfold :
    inventory.all (fun s => s.hostDim == 4) = true
```

`S` is dimension 2 on the fourfold `V(F)`. It is not the partner `Y`.
`Y` and Term B stay named and empty in `docs/Y_AND_MISS.md`.
This file does not inhabit `general_fourfold` or ClayDisproofTerm.

## Two sentences

**Claim** (no term for unspecified `D`):

```lean
def HodgeConjecture.general_fourfold (D) (_h : D.codim = 2) : Prop :=
  ∀ v ∈ D.hodgeClasses, ∃ z : Z, D.cl z = v
```

**Three-host release:**

```lean
theorem HodgeConjecture.classical_fourfolds :
    HodgeConjecture.ClassicalFourfolds
```

**Longer finite release** (`Hodge/NamedFamilies.lean`):

```lean
def HodgeConjecture.NamedFourfolds : Prop :=
  ClassicalFourfolds ∧
    Fermat.twoPlanes.HodgeConjecture ∧
      SpecialSextic.planeSpan.HodgeConjecture ∧
        Hassett.planeSpan.HodgeConjecture

theorem HodgeConjecture.named_fourfolds : NamedFourfolds
```

That list is six specified hosts:

1. `P^4` — `constructP4`
2. `Q^4` — `construct`
3. `P^2 × P^2` — `constructProduct`
4. Fermat quartic, planes `Z1`, `Z2`
5. Special sextic plane span
6. Hassett `C_8` plane span

`named_fourfolds` is a bigger release than `classical_fourfolds` (3 hosts → 6 hosts).
It is not a bigger statement than Hodge: Hodge is `∀ D`, a list is not `∀`.

`contains_two_planes` is the easy arrow on `V(F)`: `Π, Π_{-1} ⊂ V(F)`.
It is not the reverse arrow on every class of `V(F)`.
**Conditional release hypotheses** (`Hodge/ConditionalRelease.lean`): the named `Prop` hypotheses `CycleClassSurjectiveOnHodge`, `CycleClassMapSurjectiveOnHodge`, and `OfAlgebraicSurjective` are explicit assumptions, not proved theorems; concrete releases cover only the certified hosts and degenerate `PUnit` data, `PUnit`/`ℚ` counterexamples show the hypotheses cannot be dropped for unspecified data, and the Clay Hodge conjecture remains open.


## License

Apache License 2.0. Copyright (c) 2026 Benjamin Stanley Frohman.

Any use, reproduction, or redistribution, in whole or in part, must retain the [NOTICE](NOTICE) file and credit Benjamin Stanley Frohman as the author. If you use this work in a publication, please cite it (see [CITATION.cff](CITATION.cff) / the Zenodo DOI).

## Zenodo records: current versions

Zenodo records cited above or linking to this repository, with their concept DOI and the current version on Zenodo. Version DOIs cited elsewhere in this README for a specific earlier version are left as they were.

- Exact Bézout Certificates and Coefficient Nonvanishing at Section Roots: Lean Stage 2 Algebraic Certificates: concept DOI (all versions) [10.5281/zenodo.24025149](https://doi.org/10.5281/zenodo.24025149); current version 3 (2026-12-03) [10.5281/zenodo.24810477](https://doi.org/10.5281/zenodo.24810477).
- Polynomial, Determinant, and Formal-Derivative Identities for an Explicit Sextic Section: Lean Stage 1 Algebraic Certificates: concept DOI (all versions) [10.5281/zenodo.24025147](https://doi.org/10.5281/zenodo.24025147); current version 3 (2026-12-03) [10.5281/zenodo.24810476](https://doi.org/10.5281/zenodo.24810476).
- Classical Quadratic Residues: Summary and Connections to Residue Algebra Certificates and Sieve Barriers: concept DOI (all versions) [10.5281/zenodo.24483572](https://doi.org/10.5281/zenodo.24483572); current version 1.1.1 (2026-12-03) [10.5281/zenodo.24810595](https://doi.org/10.5281/zenodo.24810595).
- Two Distinct Uses of the Word Residue: Classical Quadratic Residues versus Algebraic Residue Certificates: concept DOI (all versions) [10.5281/zenodo.24191783](https://doi.org/10.5281/zenodo.24191783); current version 1.2 (2026-12-03) [10.5281/zenodo.24797340](https://doi.org/10.5281/zenodo.24797340).
- Degree-five Independence and a Nonzero Explicit Jacobian Class: concept DOI (all versions) [10.5281/zenodo.24145348](https://doi.org/10.5281/zenodo.24145348); current version 1.1 (2026-11-11) [10.5281/zenodo.24145349](https://doi.org/10.5281/zenodo.24145349).
- Binary Jacobian Quotient Representatives and H/G Common-Zero Exclusion: Lean Stage 3 Algebraic Certificates: concept DOI (all versions) [10.5281/zenodo.24145346](https://doi.org/10.5281/zenodo.24145346); current version 1.1 (2026-11-11) [10.5281/zenodo.24145347](https://doi.org/10.5281/zenodo.24145347).
- The Hodge conjecture for a Delsarte sextic fourfold: concept DOI (all versions) [10.5281/zenodo.23935907](https://doi.org/10.5281/zenodo.23935907); current version 1.5 (2026-11-10) [10.5281/zenodo.24119724](https://doi.org/10.5281/zenodo.24119724).
- FermatQuinticJacobian: Lean 4 Jacobian-Ring Certificates for the Fermat Quintic Fourfold - Smoothness, Hilbert Series (1+t+t^2+t^3)^6, and Primitive Hodge Numbers (0, 120, 580, 120): concept DOI (all versions) [10.5281/zenodo.23867529](https://doi.org/10.5281/zenodo.23867529); current version 1.3.0 (2026-11-04) [10.5281/zenodo.23942893](https://doi.org/10.5281/zenodo.23942893).
- FermatQuinticHost: Lean 4 Certificates for the Fermat Quintic Fourfold in P^5 - Smoothness, Jacobian-Ring Hodge Numbers (0, 120, 580, 120), and the Dwork Members psi = 1 (singular) and psi = 2 (smooth): concept DOI (all versions) [10.5281/zenodo.23652989](https://doi.org/10.5281/zenodo.23652989); current version 1.2.0 (2026-11-04) [10.5281/zenodo.23942892](https://doi.org/10.5281/zenodo.23942892).
- The Cycle Class Map, the Reverse Arrow, and a Classical Constructor on Three Fourfolds: Lean 4 Formalization and Hodge Ledger: concept DOI (all versions) [10.5281/zenodo.23867495](https://doi.org/10.5281/zenodo.23867495); current version 1.1.2.1 (2026-11-03) [10.5281/zenodo.23932891](https://doi.org/10.5281/zenodo.23932891).
