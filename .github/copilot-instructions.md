# GitHub Copilot Repository Instructions — Astacala Rescue Multi-Platform System

These repository instructions define general coding practices, preferred technologies, and project requirements that apply to all code-generation tasks for this multi-codebase workspace (Flutter mobile app, Laravel API backend, Laravel web dashboard). Keep them concise, consistent with our manifests, and avoid conflicts with scoped instructions files in `.github/instructions`.

## Priority guidelines

- Respect versions pinned in manifests (see Technology versions). Do not use features beyond the minimum compatible version.
- Maintain architectural boundaries: Flutter mobile consumes the Laravel API; the Laravel web dashboard is a separate app that integrates with the same backend using session auth.
- Prefer consistency with existing patterns in this repo over introducing new frameworks or architectures.
- Optimize for maintainability, security, performance, and testability as already practiced here.
- Use this file for general rules; use `.github/instructions/*.instructions.md` for scoped, contextual exemplars per codebase.

## Technology versions (derived from manifests)

Source of truth files are in-repo; adhere to the minimums implied by caret ranges.

- Flutter/Dart (mobile) — `astacala_rescue_mobile/pubspec.yaml`
  - Dart SDK: `^3.6.1`
  - Key runtime deps: flutter_bloc `^9.1.1`, geolocator `^13.0.1`, image_picker `^1.1.2`, flutter_map `^7.0.2`, latlong2 `^0.9.1`, url_launcher `^6.3.1`, http `^1.1.0`, shared_preferences `^2.2.2`, flutter_secure_storage `^9.2.2`, intl `^0.20.2`, web_socket_channel `^3.0.1`, pusher_channels_flutter `^2.2.1`
  - Test/quality: flutter_test, integration_test, mockito `^5.4.4`, mocktail `^1.0.3`, bloc_test `10.0.0`, build_runner `^2.4.8`, flutter_lints `^6.0.0`, very_good_analysis `^6.0.0`

- Laravel API (backend) — `astacala_backend/astacala-rescue-api/composer.json`
  - PHP `^8.2`, laravel/framework `^11.9`, laravel/sanctum `^4.1`, laravel/reverb `@beta`, phpunit/phpunit `^11.0.1`

- Laravel Web Dashboard — `astacala_resque-main/astacala_rescue_web/composer.json`
  - PHP `^8.2`, laravel/framework `^11.31`, laravel/sanctum `^4.1`, phpunit/phpunit `^11.0.1`

- JS/Tooling — Prettier `^3.6.2`, ESLint `^8.57.1` (where present)

Do not assume additional frameworks or versions not declared above.

## Architecture and boundaries

- Mobile (Flutter): field reporting, auth against Laravel API, location/media/maps, and realtime where needed.
- Backend API (Laravel 11): REST endpoints, Laravel Sanctum token auth, Reverb/WebSockets for realtime.
- Web dashboard (Laravel 11): session-based admin auth, service classes calling the backend API.
- No direct code sharing between mobile and web; only integration via API.

## Development workflow

### Documentation system

All work must be documented using our multi-codebase documentation system (see `astacala_rescue_mobile/documentation/AI_AGENT_DOCUMENTATION_SYSTEM_V2.md`). Context detection for where to write docs:

```
IF working on files in "astacala_rescue_mobile/**":
    → Document in: astacala_rescue_mobile/documentation/

ELSE IF working on files in "astacala_backend/**":
    → Document in: astacala_backend/astacala-rescue-api/documentation/

ELSE IF working on files in "astacala_resque-main/**":
    → Document in: astacala_resque-main/astacala_rescue_web/documentation/
```

### Ticket system

Follow the ticket-driven development standard at `astacala_resque-main/astacala_rescue_web/documentation/90_reference_materials/TICKET_SYSTEM_STANDARD.md`:

1) Create a detailed session log in the appropriate documentation folder
2) Define clear success criteria
3) Implement incrementally with testing
4) Validate comprehensively before marking complete

## Code quality standards

- Maintainability: clear naming, match existing layering (Flutter: Cubits/Services/Models; Laravel: Controllers/Services/Models), keep functions cohesive.
- Performance: reuse existing async patterns and timeouts; do not add caching unless already used for the same concern.
- Security: follow validation patterns (Laravel request validation; basic client-side checks), handle tokens securely (Sanctum), never log secrets.
- Testability: keep code injectable/mockable; mirror bloc_test/mocks in Flutter and PHPUnit service/controller testing in Laravel.

## Testing approach

- Flutter: use `flutter_test`, `integration_test`, `bloc_test`. See tests in the mobile root (e.g., auth and cross-platform integration tests).
- Laravel (backend/web): use PHPUnit aligned with composer. Assert response shapes: `success`, `message`, optional `data` or `errors`.
- Cross-platform: validate auth and data consistency between mobile and web; use `test_cross_platform_integration.dart`.
- Laravel (web): Validate E2E with playwright MCP tools.

## Technology-specific guidance

### Flutter/Dart (mobile)

- Use Dart features compatible with SDK `^3.6.1` only.
- State management: follow BLoC/Cubit conventions (e.g., AuthCubit, StatisticsCubit, UserAccountCubit).
- API calls: centralize through an ApiService-like layer with platform-aware base URLs and token header injection via `shared_preferences` and `flutter_secure_storage`.
- Networking: use `http` 1.x APIs; set timeouts similar to existing flows.
- Location/media/maps: use `geolocator`, `image_picker`, `flutter_map` with `latlong2` types.
- Realtime: use `web_socket_channel` or `pusher_channels_flutter` consistent with backend Reverb.
- Error handling: propagate meaningful messages consistent with current UI flows and tests.

### Laravel/PHP (backend API)

- PHP `^8.2`, Laravel `^11.9`.
- Auth: Laravel Sanctum (`^4.1`) for token creation and validation.
- Controllers: validate requests, delegate to services, return consistent JSON:
  - `success: true|false`, `message: string`, optional `data: {...}` or `errors: {...}`
- Models: define `$fillable` and appropriate `$casts` (arrays, datetimes) where applicable.
- Realtime: align with Reverb; do not introduce alternative broadcasting systems.

### Laravel/PHP (web dashboard)

- PHP `^8.2`, Laravel `^11.31`.
- Admin auth: enforce session checks before dashboard access.
- Services: wrap backend API calls and centralize error handling.
- Views: keep Blade usage consistent; do not add new frontend frameworks here.

### JavaScript/tooling

- Respect Prettier and ESLint configs where present; do not introduce alternative formatters/linters.

## Project-specific guidance (do this before generating code)

1) Inspect the target codebase’s manifest (pubspec/composer.json) in this repo to lock versions
2) Skim nearby files/tests to mirror naming, structure, and error handling
3) Keep changes scoped to the relevant app (mobile/backend/web) — no cross-pollination of code
4) Prefer consistency with existing code over external “best practices” not used here

## Where to find scoped exemplars

To reduce conflicts and keep this file focused on global guidance, language- and app-specific exemplars live under `.github/instructions/*.instructions.md` with `applyTo` scoping:

- Mobile (Flutter): `01-mobile-flutter.instructions.md` → `applyTo: "astacala_rescue_mobile/**"`
- Backend API (Laravel): `02-backend-api.instructions.md` → `applyTo: "astacala_backend/astacala-rescue-api/**"`
- Web dashboard (Laravel): `03-web-dashboard.instructions.md` → `applyTo: "astacala_resque-main/astacala_rescue_web/**"`

These files contain concise code patterns and examples consistent with this repository. Update them as manifests or established patterns evolve.


