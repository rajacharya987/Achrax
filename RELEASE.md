# Achrax Release Process (Prototype)

## Versioning
- Semantic versioning: MAJOR.MINOR.PATCH

## Artifacts
- Kernel module `.ko`
- achraxd/achraxctl binaries/scripts
- Packages: Arch PKGBUILD build artifacts
- Live ISO (optional)

## Signing
- Sign tarballs and packages with GPG
- Example: `gpg --detach-sign --armor <artifact>`

## SBOM
- Generate SPDX JSON via `syft` (if available)
- Example: `syft dir:/home/dedsec/Downloads/kernel -o spdx-json > sbom.spdx.json`

## Changelog
- Maintain `CHANGELOG.md` with notable changes per version

