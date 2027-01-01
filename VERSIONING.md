# GSCode Versioning

GSCode follows Semantic Versioning 2.0.0 (vX.Y.Z) starting from its first public release.
GSCode's versioning is fully independent from the upstream base editor.

## Scheme

- Format: vX.Y.Z (SemVer 2.0.0)
- X (Major): incompatible changes; reserved for v1.0.0 stability
- Y (Minor): backwards-compatible new features; breaking changes allowed while X == 0
- Z (Patch): backwards-compatible bug fixes and small improvements

## Lineage

- Base editor: upstream version 0.215.3 (see the README's "Based on" section for attribution)
- Starting at the first release, GSCode's vX.Y.Z is independent from the upstream editor

## Tag Immutability

- Once a tag is published, it is never force-pushed
- A new release gets a new version number
- Prior tag v0.215.3 is preserved as historical pre-release

## Version Ordering

- SemVer ordering applies within GSCode's lineage only
- Not comparable with prior v0.215.x tags across the split

## Bump Rules

- Z: bug fixes
- Y: new Go-IDE features (Delve debugger, Test Explorer, gomodifytags, gotests, profiler)
- X: to v1.0.0 when GSCode reaches feature-complete stability for Go development
