# GitHub Copilot Instructions

## Priority Guidelines

When generating code for this multi-codebase repository (Flutter mobile app, Laravel API backend, Laravel web dashboard):

1. Version compatibility first: detect and strictly adhere to the exact versions declared in project manifests (see Technology Version Detection).
2. Prioritize this file for guidance; if something is unspecified, follow the most common patterns visible in this codebase’s documentation and tests.
3. Maintain architectural boundaries: Mobile (Flutter) consumes the Laravel API; the Laravel web dashboard is a separate app that integrates with the same backend and uses session-based auth.
4. Optimize for maintainability, performance, security, and testability as already practiced here; don’t introduce unfamiliar patterns.
5. Never use language or framework features beyond the versions pinned in manifests below.

## Technology Version Detection (derived from manifests in this repo)

Source of truth files are included inline for each codebase. Respect caret ranges; do not rely on features beyond the minimums implied here.

- Flutter/Dart (mobile app) — `astacala_rescue_mobile/pubspec.yaml`
  - Dart SDK: `^3.6.1` (generate Dart compatible with 3.6)
  - Key runtime dependencies:
    - flutter_bloc `^9.1.1`
    - geolocator `^13.0.1`
    <!-- Deprecated duplicate file. This file is intentionally blank to avoid conflicting instructions. Use the canonical repository instructions at `.github/copilot-instructions.md` and the scoped `.github/instructions/*.instructions.md` files. -->
    - flutter_map `^7.0.2`, latlong2 `^0.9.1`
