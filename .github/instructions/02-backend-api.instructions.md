---
applyTo: "astacala_backend/astacala-rescue-api/**"
---
# Backend API (Laravel) Exemplars and Patterns

- PHP 8.2, Laravel 11.9, Sanctum 4.1.
- Controllers: validate requests, delegate to services, return JSON with keys: success, message, optional data/errors.
- Models: define $fillable and $casts (array, datetime) as needed.
- Realtime: align with Reverb; don’t introduce other broadcasting systems.
- Tests: PHPUnit 11; assert response shapes and service interactions.

Examples
- AuthController register/login using Sanctum createToken.
- DisasterReport model with fillable and casts for metadata and incident_timestamp.
- Service class pattern for business logic; controller remains thin.
