# Archived: Copilot Instructions Draft

This file archives the earlier draft of repository Copilot instructions. The canonical instructions now live at `.github/copilot-instructions.md` with scoped exemplars in `.github/instructions/*.instructions.md`.

The original draft content has been retained here for historical reference.

````instructions
# AI Agent Copilot Instructions - Astacala Rescue Multi-Platform System

## Overview
You are working with a comprehensive disaster rescue management system consisting of three integrated codebases:

1. **Mobile App** (`astacala_rescue_mobile/`) - Flutter application for field disaster reporting
2. **Backend API** (`astacala_backend/astacala-rescue-api/`) - Laravel API serving both mobile and web clients
3. **Web Dashboard** (`astacala_resque-main/astacala_rescue_web/`) - Laravel web interface for admin management

## Core Architecture

### Multi-Codebase Structure
- **Flutter Mobile**: Real-time disaster reporting with location services, authentication, and forum functionality
- **Laravel Backend API**: RESTful API with Laravel Sanctum authentication, disaster report management, user management
- **Laravel Web Dashboard**: Admin interface with session-based authentication, statistics dashboard, report management

### Flutter Architecture Patterns (Discovered in Codebase)

#### BLoC State Management Pattern
```dart
// main.dart - MultiBlocProvider setup
MultiBlocProvider(
  providers: [
    BlocProvider<AuthCubit>(create: (context) => AuthCubit()),
    BlocProvider<StatisticsCubit>(create: (context) => StatisticsCubit()),
    BlocProvider<UserAccountCubit>(create: (context) => UserAccountCubit()),
  ],
  child: MaterialApp(...)
)
````

#### API Service Pattern

```dart
// lib/services/api_service.dart - Platform-aware base URLs
static String get baseUrl {
  if (kIsWeb) return 'http://127.0.0.1:8000/api';
  else if (Platform.isAndroid) return 'http://10.0.2.2:8000/api';
  else return 'http://127.0.0.1:8000/api';
}

// Authentication token management
static Future<String?> getAuthToken() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(_tokenKey);
}
```

#### Authentication Flow Pattern

```dart
// lib/cubits/auth/auth_cubit.dart - Laravel Sanctum integration
Future<void> login(String emailOrUsername, String password) async {
  emit(AuthLoading());
  try {
    final response = await ApiService.login(
      email: emailOrUsername,
      password: password,
    ).timeout(const Duration(seconds: 30));

    // Handle Laravel Sanctum nested response structure
    if (response['user'] != null ||
        (response['data'] != null && response['data']['user'] != null)) {
      emit(AuthSuccess());
    }
  } catch (e) {
    emit(AuthFailure('Login failed: ${e.toString()}'));
  }
}
```

#### Screen Navigation Pattern

```dart
// lib/screens/main_screen.dart - Bottom navigation with BLoC providers
final List<Widget> _pages = <Widget>[
  const HomeScreen(),
  BlocProvider(
    create: (context) => ProfileCubit(),
    child: const AccountScreen(),
  ),
];
```

### Laravel Backend Patterns (Discovered in Codebase)

#### API Controller Pattern

```php
// app/Http/Controllers/API/AuthController.php - Sanctum authentication
public function register(Request $request) {
    $validator = Validator::make($request->all(), [
        'name' => 'required|string|max:255',
        'email' => 'required|string|email|max:255|unique:users',
        'password' => 'required|string|min:8|confirmed',
    ]);

    $user = User::create([...]);
    $token = $user->createToken('astacala-app')->plainTextToken;

    return response()->json([
        'success' => true,
        'data' => ['user' => [...], 'token' => $token],
    ]);
}
```

#### Model Pattern with Relationships

```php
// app/Models/DisasterReport.php - Fillable fields and casts
protected $fillable = [
    'title', 'description', 'disaster_type', 'severity_level',
    'latitude', 'longitude', 'reported_by', 'assigned_to',
    'metadata', 'incident_timestamp',
];

protected function casts(): array {
    return [
        'metadata' => 'array',
        'incident_timestamp' => 'datetime',
    ];
}
```

### Laravel Web Dashboard Patterns (Discovered in Codebase)

#### Service-Oriented Architecture

```php
// app/Http/Controllers/DashboardController.php - Service injection
public function __construct(GibranDashboardService $dashboardService) {
    $this->dashboardService = $dashboardService;
}

public function index() {
    if (! session()->has('admin_id')) {
        return redirect('/login')->with('error', 'Silakan login terlebih dahulu.');
    }

    $statisticsResult = $this->dashboardService->getStatistics();
    $statistics = $statisticsResult['success'] ? $statisticsResult['data'] : [];
}
```

#### API Client Service Pattern

```php
// app/Services/GibranDashboardService.php - Backend API integration
public function getStatistics($filters = []) {
    try {
        $endpoint = $this->apiClient->getEndpoint('gibran', 'dashboard_statistics');
        $response = $this->apiClient->authenticatedRequest('GET', $endpoint, $filters);
        return $response;
    } catch (Exception $e) {
        return ['success' => false, 'error' => $e->getMessage()];
    }
}
```

### Data Model Consistency Pattern

#### Flutter Model

```dart
// lib/models/disaster_report.dart
class DisasterReport {
  final int id;
  final String title;
  final String description;
  final String disasterType;
  final double latitude;
  final double longitude;
  final DateTime incidentTimestamp;

  DisasterReport.fromJson(Map<String, dynamic> json) : ...
}
```

#### Laravel Model (Backend)

```php
// app/Models/DisasterReport.php
protected $fillable = [
    'title', 'description', 'disaster_type',
    'latitude', 'longitude', 'incident_timestamp',
];
```

## Development Workflow

### Documentation System

All work must be documented using our multi-codebase documentation system. Reference: `astacala_rescue_mobile/documentation/AI_AGENT_DOCUMENTATION_SYSTEM_V2.md`

#### Context Detection for Documentation:

```
IF working on files in "astacala_rescue_mobile/**":
    → Document in: astacala_rescue_mobile/documentation/

ELSE IF working on files in "astacala_backend/**":
    → Document in: astacala_backend/astacala-rescue-api/documentation/

ELSE IF working on files in "astacala_resque-main/**":
    → Document in: astacala_resque-main/astacala_rescue_web/documentation/
```

### Ticket System

Follow systematic ticket-driven development. Reference: `astacala_resque-main/astacala_rescue_web/documentation/90_reference_materials/TICKET_SYSTEM_STANDARD.md`

1. Create detailed session log in appropriate documentation folder
2. Define clear success criteria
3. Implement incrementally with testing
4. Validate comprehensively before marking complete

## Flutter Development Patterns

### Key Dependencies (from pubspec.yaml)

```yaml
dependencies:
  flutter_bloc: ^9.1.1 # State management
  geolocator: ^13.0.1 # Location services
  http: ^1.1.0 # API communication
  flutter_secure_storage: ^9.2.2 # Secure token storage
  shared_preferences: ^2.2.2 # Local storage
```

### State Management Flow

1. **AuthCubit**: Handles login, logout, registration
2. **StatisticsCubit**: Manages dashboard statistics
3. **UserAccountCubit**: User profile management
4. **ReportCubit**: Disaster report creation/management

### Screen Structure

- `main_screen.dart`: Bottom navigation with HomeScreen and AccountScreen
- `auth/`: Login and registration screens
- `report/`: Disaster report wizard and management
- `home/`: Dashboard and main interface
- `account/`: User profile and settings

## Laravel Development Patterns

### API Response Structure

```php
// Consistent response format across all endpoints
return response()->json([
    'success' => true|false,
    'message' => 'Descriptive message',
    'data' => [...],            // Optional
    'errors' => [...],          // Optional for validation errors
]);
```

### Authentication Patterns

- **Backend API**: Laravel Sanctum with `createToken()`
- **Web Dashboard**: Session-based with `session()->has('admin_id')`

### Service Layer Pattern

- Controllers inject service classes
- Services handle business logic and API communication
- Consistent error handling with try-catch blocks

## Testing Strategy

### Flutter Testing

- Run tests using `flutter test`
- Key test files include authentication, API integration, and UI components
- Use `test_complete_auth.dart` for authentication validation

### Laravel Testing

- Backend: `php artisan test` in `astacala_backend/astacala-rescue-api/`
- Web: `php artisan test` in `astacala_resque-main/astacala_rescue_web/`
- Comprehensive integration testing available

### Cross-Platform Integration Testing

- Use `test_cross_platform_integration.dart` for mobile-backend validation
- Validate authentication flow across all three platforms
- Test data consistency between mobile and web interfaces

## Common Issues & Solutions

### Authentication Issues

- Mobile token storage may fail in test environments - check SharedPreferences availability in ApiService
- Backend authentication requires proper header formatting with Bearer tokens
- Web session management uses different patterns than API tokens

### Cross-Platform Data Sync

- Ensure consistent field names between Flutter models and Laravel models
- Validate API response structures match mobile app expectations (check nested 'data' objects)
- Handle Laravel Sanctum response format in Flutter auth flow

### Development Environment URLs

- Backend runs on `http://localhost:8000`
- Mobile uses platform-specific URLs (10.0.2.2 for Android emulator, 127.0.0.1 for iOS)
- Web dashboard typically runs on `http://localhost:8080`

## Key File References

### Mobile App Architecture Files

- `lib/main.dart` - MultiBlocProvider setup with AuthCubit, StatisticsCubit, UserAccountCubit
- `lib/services/api_service.dart` - Platform-aware API communication with token management
- `lib/cubits/auth/auth_cubit.dart` - Authentication state management with Laravel Sanctum integration
- `lib/models/disaster_report.dart` - Core data models matching Laravel backend structure

### Backend API Architecture Files

- `app/Http/Controllers/Api/AuthController.php` - Sanctum authentication with consistent JSON responses
- `app/Models/DisasterReport.php` - Eloquent model with fillable fields and JSON casting
- `routes/api.php` - RESTful API route definitions

### Web Dashboard Architecture Files

- `app/Http/Controllers/DashboardController.php` - Session-based admin authentication
- `app/Services/GibranDashboardService.php` - Backend API integration service
- `resources/views/dashboard.blade.php` - Admin interface views

Remember: Always validate changes across all three platforms when modifying shared functionality like authentication or data models. Use the discovered patterns above as templates for consistent implementation.

```

```
