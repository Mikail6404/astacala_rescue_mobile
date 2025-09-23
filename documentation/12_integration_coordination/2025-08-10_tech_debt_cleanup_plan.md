# Technical Debt Cleanup Plan — Astacala Multi-Codebase (2025-08-10)

Scope

- Reorganize and declutter the three codebases (mobile, backend API, web) by removing empty/obsolete files, consolidating docs, and aligning tooling.

Phases

- Phase 1 (now): Remove zero-byte files (docs/logs/helpers), exclude vendors/builds/placeholders.
- Phase 2: Archive or remove ad-hoc scripts (test*\*.php, validate*\*.php) superseded by PHPUnit; keep any referenced by docs.
- Phase 3: Normalize documentation (indexes, cross-references, prune duplicates, add README per folder with summary). Status: Completed link normalization; canonicalized API doc references.
- Phase 4: Tooling and quality: enable format/lint tasks (Dart analyze, Pint/PHPCS, Prettier/ESLint), run tests, fix red.
- Phase 5: Module-by-module refactor tickets (auth, reports, forum) with success criteria and regression tests.

Guardrails

- No deletions in vendor/node_modules/build/.gradle/.cxx/.dart_tool.
- Keep .gitkeep/.keep/.placeholder/.empty/.gitignore/.gitattributes.
- Prefer archiving to documentation when content is historically useful.

Today’s actions

- Batch-delete zero-byte markdown, text, and PHP files across the three codebases (see deletion logs in mobile docs).
- Phase 2 progress (2025-08-10): Archived ad-hoc PHP scripts from web and backend roots into scripts/archive/2025-08-10_ad_hoc with logs written under astacala_rescue_mobile/documentation/02_development_logs/.
- Next: Phase 4 — lint/format/test and fix any failures (Phase 3 link normalization done; see coordination notes).
