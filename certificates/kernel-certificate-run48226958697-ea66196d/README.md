# Official CI kernel certificate: run 48226958697 on commit ea66196d

`kernel-certificate-run48226958697.zip` is the GitHub Actions artifact `kernel-certificate`
(artifact id 16249867798) from the push run of the workflow "Kernel certificate":

- Run: https://github.com/BenFrohman/HODGE/actions/runs/48226958697 (conclusion: success)
- Commit: ea66196dc1002bb3612228fcba00059b721050ab (main, "Merge pull request #64 from BenFrohman/ga50-ci-layout")
- Run date: 2026-12-08 22:14 CT (04:14 UTC)
- Artifact expires on GitHub: 2027-03-09
- Zip SHA-256: eb45145a8eac5017d9d63991747031c4466b7c333b3dc66d478b3586b9f3185c

The zip is committed byte-for-byte as GitHub produced it (downloaded from the artifact API; its
members were checked against `gh run download` of the same artifact). The Lean sources, lakefile,
lake-manifest.json and lean-toolchain at ea66196d are identical to those on `main` when this file was added.

Contents (11 files, unmodified; SHA-256 of each in `SHA256SUMS.txt`):
KernelCertificateAudit.lean, axioms.raw.txt, axioms.txt, build.log, environment.txt, lake-manifest.json, lean-toolchain, leanchecker.txt, modules.txt, pin-hashes.txt, sorry-scan.txt.

Result lines, quoted from the files:
- environment.txt: `lean-toolchain: leanprover/lean4:v4.22.0`
- build.log: `Build completed successfully.`
- sorry-scan.txt: `RESULT: 0 hits`
- axioms.txt: `AUDIT PASS: 1198 theorems in 74 modules depend only on propext, Classical.choice, Quot.sound (or on no axioms)`
- leanchecker.txt: `RESULT: 82 of 82 modules replayed through the kernel, 0 failures`

Why a zip and not the extracted files: the artifact's generated `KernelCertificateAudit.lean`
has no module header and is not a built module, so committing it extracted would put an
unbuilt `.lean` file in the tree. The zip keeps every artifact file exactly as CI produced it.

The older certificate files elsewhere in certificates/ (run 43157359818, run 43929872589, run 43929872675, run 43932188379, run 43937940900) are unchanged and kept as history.
