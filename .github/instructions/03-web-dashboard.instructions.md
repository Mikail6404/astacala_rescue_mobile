---
applyTo: "astacala_resque-main/astacala_rescue_web/**"
---
# Web Dashboard (Laravel) Exemplars and Patterns

- PHP 8.2, Laravel 11.31, Sanctum present but use session-based admin auth.
- Enforce session checks before accessing dashboards.
- Service layer to call Backend API; centralize error handling.
- Views: Blade templates; do not introduce new frontend frameworks.
- Tests: PHPUnit 11; controller/service tests align with backend response shapes.

Examples
- DashboardController injecting a service and guarding by session.
- API client service calling backend endpoints and returning normalized results.
