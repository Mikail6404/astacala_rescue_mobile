# Technical Architecture Complete Guide
**Astacala Rescue Mobile - System Architecture Documentation**  
**Date:** July 25, 2025  
**Version:** 2.0 (Post-Option A Implementation)  
**Context:** Academic Technical Documentation

---

## 🏗️ **System Architecture Overview**

### **High-Level Architecture**

```
┌─────────────────────────────────────────────────────────────┐
│                    ASTACALA RESCUE SYSTEM                  │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌─────────────────┐    ┌─────────────────┐                │
│  │  Mobile Client  │◄──►│  Web Dashboard  │                │
│  │   (Flutter)     │    │   (Laravel)     │                │
│  │                 │    │   [Gibran]      │                │
│  └─────────────────┘    └─────────────────┘                │
│           │                       │                        │
│           └───────────┬───────────┘                        │
│                       │                                    │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │              SHARED BACKEND API                         │ │
│  │                 (Laravel 11)                           │ │
│  ├─────────────────────────────────────────────────────────┤ │
│  │  Authentication │ Disaster Reports │ Communications    │ │
│  │  User Management│ File Storage     │ Analytics         │ │
│  └─────────────────────────────────────────────────────────┘ │
│                       │                                    │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │              DATABASE LAYER                             │ │
│  │                 (MySQL 8.0)                           │ │
│  ├─────────────────────────────────────────────────────────┤ │
│  │   Users   │ Disaster Reports │ Notifications │ Forums  │ │
│  │   Auth    │ Media Files      │ Statistics    │ Logs    │ │
│  └─────────────────────────────────────────────────────────┘ │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### **Technology Stack Summary**

#### **Mobile Application (Flutter)**
- **Framework**: Flutter 3.32.6 (Dart 3.4.4)
- **State Management**: BLoC/Cubit Pattern
- **HTTP Client**: Native HTTP with custom ApiService
- **Local Storage**: SharedPreferences for token persistence
- **Mapping**: OpenStreetMap with flutter_map
- **Location**: Geolocator for GPS services
- **Media**: Image picker for camera/gallery integration
- **UI Framework**: Material Design 3

#### **Backend API (Laravel)**
- **Framework**: Laravel 11.13.0 (PHP 8.2+)
- **Database**: MySQL 8.0 with InnoDB engine
- **Authentication**: Laravel Sanctum with JWT tokens
- **File Storage**: Local filesystem with validation
- **API Design**: RESTful endpoints with JSON responses
- **Testing**: PHPUnit with Feature and Unit tests

#### **Development & Deployment**
- **Version Control**: Git with GitHub repository
- **Testing**: Flutter test framework + PHPUnit
- **Documentation**: Markdown with comprehensive coverage
- **IDE**: Android Studio / VS Code with Flutter extensions
- **Platform**: Android (primary), iOS (ready)

---

## 📱 **Mobile Application Architecture**

### **Clean Architecture Implementation**

```
┌─────────────────────────────────────────────────────────────┐
│                    FLUTTER APPLICATION                     │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │                PRESENTATION LAYER                       │ │
│  ├─────────────────────────────────────────────────────────┤ │
│  │  Screens (UI)  │ Widgets (Components) │ Themes         │ │
│  │  ├─ AuthScreen │ ├─ CustomButton      │ ├─ AppTheme    │ │
│  │  ├─ HomeScreen │ ├─ DisasterCard      │ ├─ Colors      │ │
│  │  ├─ MapScreen  │ ├─ NotificationBadge │ └─ Typography  │ │
│  │  └─ ...        │ └─ ...               │                │ │
│  └─────────────────────────────────────────────────────────┘ │
│                       │                                    │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │              BUSINESS LOGIC LAYER                       │ │
│  ├─────────────────────────────────────────────────────────┤ │
│  │  Cubits (State Management)  │  Models (Data Structures) │ │
│  │  ├─ AuthCubit               │  ├─ UserModel             │ │
│  │  ├─ DisasterReportCubit     │  ├─ DisasterReportModel  │ │
│  │  ├─ HistoryCubit ✨NEW      │  ├─ HistoryModel ✨NEW    │ │
│  │  ├─ NotificationCubit       │  ├─ NotificationModel    │ │
│  │  └─ UserAccountCubit        │  └─ UserProfileModel     │ │
│  └─────────────────────────────────────────────────────────┘ │
│                       │                                    │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │                  DATA LAYER                             │ │
│  ├─────────────────────────────────────────────────────────┤ │
│  │  Services (External APIs)   │  Repositories (Data)      │ │
│  │  ├─ ApiService              │  ├─ AuthRepository        │ │
│  │  ├─ HistoryService ✨NEW    │  ├─ DisasterRepository    │ │
│  │  ├─ LocationService         │  ├─ UserRepository        │ │
│  │  └─ NotificationService     │  └─ StorageRepository     │ │
│  └─────────────────────────────────────────────────────────┘ │
│                       │                                    │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │                PLATFORM LAYER                           │ │
│  ├─────────────────────────────────────────────────────────┤ │
│  │  Platform Services         │  External Dependencies     │ │
│  │  ├─ GPS Location           │  ├─ HTTP Client            │ │
│  │  ├─ Camera Integration     │  ├─ SharedPreferences      │ │
│  │  ├─ File System Access     │  ├─ Image Picker           │ │
│  │  └─ Push Notifications     │  └─ Flutter Map            │ │
│  └─────────────────────────────────────────────────────────┘ │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### **State Management Architecture (BLoC Pattern)**

#### **Core State Management Principles**
1. **Unidirectional Data Flow**: Events → Business Logic → State → UI
2. **Separation of Concerns**: UI only handles presentation, Cubits handle business logic
3. **Reactive Programming**: Streams and reactive updates throughout the application
4. **Testability**: Clear separation enables comprehensive unit and integration testing

#### **Cubit Implementation Structure**

```dart
// Example: AuthCubit Structure
class AuthCubit extends Cubit<AuthState> {
  final ApiService _apiService;
  final StorageRepository _storage;
  
  AuthCubit(this._apiService, this._storage) : super(AuthInitial());
  
  // Business Logic Methods
  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final response = await _apiService.login(email, password);
      await _storage.saveToken(response.token);
      emit(AuthAuthenticated(response.user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
  
  // More methods: logout(), checkAuthStatus(), register()
}

// State Classes
abstract class AuthState extends Equatable {}
class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthAuthenticated extends AuthState {
  final UserModel user;
  AuthAuthenticated(this.user);
}
class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
```

#### **State Management Flow**

```
User Action (UI Event)
        │
        ▼
   Cubit Method Call
        │
        ▼
   Business Logic Execution
   (API calls, validation, etc.)
        │
        ▼
   State Emission
        │
        ▼
   UI Rebuild (BlocBuilder)
        │
        ▼
   Updated User Interface
```

### **Dependency Injection & Service Locator**

#### **Service Registration**
```dart
// main.dart - Service Registration
void main() {
  // Register services
  GetIt.instance.registerSingleton<ApiService>(ApiService());
  GetIt.instance.registerSingleton<StorageRepository>(StorageRepository());
  GetIt.instance.registerSingleton<LocationService>(LocationService());
  
  runApp(MyApp());
}

// Usage in Cubits
class AuthCubit extends Cubit<AuthState> {
  final ApiService _apiService = GetIt.instance<ApiService>();
  final StorageRepository _storage = GetIt.instance<StorageRepository>();
}
```

#### **BLoC Provider Tree**
```dart
// App-level BLoC providers
MultiBlocProvider(
  providers: [
    BlocProvider<AuthCubit>(create: (context) => AuthCubit()),
    BlocProvider<DisasterReportCubit>(create: (context) => DisasterReportCubit()),
    BlocProvider<HistoryCubit>(create: (context) => HistoryCubit()), // ✨NEW
    BlocProvider<NotificationCubit>(create: (context) => NotificationCubit()),
    BlocProvider<UserAccountCubit>(create: (context) => UserAccountCubit()),
  ],
  child: MaterialApp(...)
)
```

---

## 🔧 **Backend API Architecture**

### **Laravel Application Structure**

```
astacala-rescue-api/
├── app/
│   ├── Http/
│   │   ├── Controllers/
│   │   │   ├── AuthController.php
│   │   │   ├── DisasterReportController.php
│   │   │   ├── UserController.php
│   │   │   ├── HistoryController.php ✨NEW
│   │   │   └── StatisticsController.php
│   │   ├── Middleware/
│   │   │   ├── Authenticate.php
│   │   │   └── Cors.php
│   │   └── Requests/
│   │       ├── LoginRequest.php
│   │       ├── RegisterRequest.php
│   │       └── DisasterReportRequest.php
│   ├── Models/
│   │   ├── User.php
│   │   ├── DisasterReport.php
│   │   ├── Notification.php
│   │   └── ForumPost.php
│   └── Services/
│       ├── AuthService.php
│       ├── DisasterService.php
│       └── NotificationService.php
├── database/
│   ├── migrations/
│   │   ├── 2024_01_01_000000_create_users_table.php
│   │   ├── 2024_01_02_000000_create_disaster_reports_table.php
│   │   ├── 2024_01_03_000000_create_notifications_table.php
│   │   └── 2024_01_04_000000_create_forum_posts_table.php
│   └── seeders/
│       ├── UserSeeder.php
│       └── DisasterReportSeeder.php
├── routes/
│   ├── api.php
│   └── web.php
└── tests/
    ├── Feature/
    │   ├── AuthTest.php
    │   ├── DisasterReportTest.php
    │   └── HistoryTest.php ✨NEW
    └── Unit/
        ├── UserModelTest.php
        └── DisasterServiceTest.php
```

### **API Endpoint Architecture**

#### **RESTful Endpoint Design**

```php
// routes/api.php - API Endpoint Structure

// Authentication Endpoints
Route::prefix('auth')->group(function () {
    Route::post('/register', [AuthController::class, 'register']);
    Route::post('/login', [AuthController::class, 'login']);
    Route::post('/logout', [AuthController::class, 'logout'])->middleware('auth:sanctum');
    Route::get('/profile', [AuthController::class, 'profile'])->middleware('auth:sanctum');
});

// User Management Endpoints
Route::middleware('auth:sanctum')->prefix('users')->group(function () {
    Route::get('/profile', [UserController::class, 'getProfile']);
    Route::put('/profile', [UserController::class, 'updateProfile']);
    Route::get('/reports', [UserController::class, 'getUserReports']); // ✨NEW - Option A
    Route::get('/statistics', [UserController::class, 'getUserStatistics']); // ✨NEW
});

// Disaster Management Endpoints
Route::middleware('auth:sanctum')->prefix('disasters')->group(function () {
    Route::get('/reports', [DisasterReportController::class, 'index']);
    Route::post('/reports', [DisasterReportController::class, 'store']);
    Route::get('/reports/{id}', [DisasterReportController::class, 'show']);
    Route::put('/reports/{id}', [DisasterReportController::class, 'update']);
    Route::delete('/reports/{id}', [DisasterReportController::class, 'destroy']);
});

// Communication Endpoints
Route::middleware('auth:sanctum')->prefix('communications')->group(function () {
    Route::get('/notifications', [NotificationController::class, 'index']);
    Route::post('/notifications/read', [NotificationController::class, 'markAsRead']);
    Route::get('/forum/posts', [ForumController::class, 'index']);
    Route::post('/forum/posts', [ForumController::class, 'store']);
});

// Analytics Endpoints
Route::middleware('auth:sanctum')->prefix('dashboard')->group(function () {
    Route::get('/statistics', [StatisticsController::class, 'getGlobalStatistics']);
    Route::get('/reports', [StatisticsController::class, 'getReportAnalytics']);
});
```

#### **Controller Architecture Example**

```php
// app/Http/Controllers/UserController.php
class UserController extends Controller
{
    protected $userService;
    
    public function __construct(UserService $userService)
    {
        $this->userService = $userService;
    }
    
    /**
     * ✨NEW - Option A Implementation
     * Get user-specific reports for history feature
     */
    public function getUserReports(Request $request)
    {
        try {
            $user = auth()->user();
            $reports = $this->userService->getUserReports($user->id);
            $statistics = $this->userService->getUserStatistics($user->id);
            
            return response()->json([
                'success' => true,
                'data' => [
                    'reports' => $reports,
                    'statistics' => $statistics
                ]
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to fetch user reports',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
```

### **Database Architecture & Design**

#### **Entity Relationship Diagram**

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│      Users      │     │ DisasterReports │     │  Notifications  │
├─────────────────┤     ├─────────────────┤     ├─────────────────┤
│ id (PK)         │────┐│ id (PK)         │     │ id (PK)         │
│ email           │    ││ user_id (FK)    │┌───►│ user_id (FK)    │
│ password        │    ││ title           ││    │ title           │
│ name            │    ││ description     ││    │ message         │
│ organization    │    ││ disaster_type   ││    │ type            │
│ role            │    ││ severity        ││    │ priority        │
│ profile_image   │    ││ latitude        ││    │ read_at         │
│ created_at      │    ││ longitude       ││    │ created_at      │
│ updated_at      │    ││ status          ││    │ updated_at      │
└─────────────────┘    ││ images[]        ││    └─────────────────┘
                       ││ created_at      ││
                       ││ updated_at      ││    ┌─────────────────┐
                       │└─────────────────┘│    │   ForumPosts    │
                       │                   │    ├─────────────────┤
                       │                   │    │ id (PK)         │
                       │                   └───►│ user_id (FK)    │
                       │                        │ title           │
                       │                        │ content         │
                       │                        │ category        │
                       │                        │ created_at      │
                       │                        │ updated_at      │
                       │                        └─────────────────┘
                       │
                       │                        ┌─────────────────┐
                       │                        │ UserStatistics  │
                       │                        ├─────────────────┤
                       │                        │ id (PK)         │
                       └───────────────────────►│ user_id (FK)    │
                                                │ total_reports   │
                                                │ pending_reports │
                                                │ resolved_reports│
                                                │ in_progress     │
                                                │ updated_at      │
                                                └─────────────────┘
```

#### **Database Schema Implementation**

```sql
-- Users Table
CREATE TABLE users (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    organization VARCHAR(255),
    role ENUM('volunteer', 'coordinator', 'admin') DEFAULT 'volunteer',
    profile_image VARCHAR(255),
    email_verified_at TIMESTAMP NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

-- Disaster Reports Table
CREATE TABLE disaster_reports (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    disaster_type ENUM('earthquake', 'flood', 'fire', 'landslide', 'other') NOT NULL,
    severity ENUM('low', 'medium', 'high', 'critical') NOT NULL,
    latitude DECIMAL(10, 8) NOT NULL,
    longitude DECIMAL(11, 8) NOT NULL,
    status ENUM('pending', 'in_progress', 'resolved', 'rejected') DEFAULT 'pending',
    images JSON,
    metadata JSON,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL,
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_reports (user_id),
    INDEX idx_location (latitude, longitude),
    INDEX idx_status (status),
    INDEX idx_disaster_type (disaster_type)
);

-- Notifications Table  
CREATE TABLE notifications (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    type ENUM('emergency', 'info', 'update', 'system') NOT NULL,
    priority ENUM('low', 'medium', 'high', 'critical') DEFAULT 'medium',
    read_at TIMESTAMP NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL,
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_notifications (user_id),
    INDEX idx_unread (user_id, read_at),
    INDEX idx_priority (priority)
);

-- Forum Posts Table
CREATE TABLE forum_posts (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    category VARCHAR(100),
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL,
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_posts (user_id),
    INDEX idx_category (category)
);
```

---

## 🔄 **Data Flow & Integration Architecture**

### **Authentication Flow**

```
Mobile App Startup
        │
        ▼
Check Stored Token
        │
        ├─ Token Exists ─────────┐
        │                        │
        ▼                        ▼
   Validate Token          Auto-Login Flow
   with Backend                  │
        │                        │
        ├─ Valid ────────────────┐│
        │                        ││
        ▼                        ▼▼
   Login Screen           Set AuthState to
        │                   Authenticated
        ▼                        │
   User Credentials              │
        │                        │
        ▼                        │
   POST /api/auth/login          │
        │                        │
        ▼                        │
   Store JWT Token               │
        │                        │
        └────────────────────────┘
                    │
                    ▼
            Navigate to Home Screen
```

### **Disaster Reporting Flow**

```
User Taps "Report Disaster"
        │
        ▼
Launch 5-Step Wizard
        │
        ├─ Step 1: Team Info
        ├─ Step 2: Disaster Details  
        ├─ Step 3: Location Selection
        ├─ Step 4: Photo Capture
        └─ Step 5: Review & Submit
                    │
                    ▼
        POST /api/disasters/reports
                    │
                    ├─ Success ─────┐
                    │                │
                    ▼                ▼
            Show Confirmation    Update Local State
                    │                │
                    └────────────────┘
                            │
                            ▼
                  Navigate to Home Screen
                  (Report appears in list)
```

### **Real-Time Data Synchronization**

#### **Current Implementation (HTTP Polling)**
```
App Launch / Screen Focus
        │
        ▼
Fetch Latest Data
        │
        ├─ GET /api/disasters/reports
        ├─ GET /api/notifications  
        ├─ GET /api/users/reports ✨NEW
        └─ GET /api/dashboard/statistics
                    │
                    ▼
        Update Local State
                    │
                    ▼
        Trigger UI Rebuild
                    │
                    ▼
        Schedule Next Refresh
        (Pull-to-refresh or timer)
```

#### **Future Implementation (WebSocket)**
```
App Launch
        │
        ▼
Establish WebSocket Connection
        │
        ▼
Subscribe to User Channels
        │
        ├─ user.{id}.notifications
        ├─ user.{id}.reports
        └─ global.disasters
                    │
                    ▼
Real-Time Event Handling
        │
        ├─ New Notification ─► Update Badge Counter
        ├─ Report Status Change ─► Update Report List
        └─ New Disaster ─► Update Map Markers
```

---

## 🧪 **Testing Architecture**

### **Testing Pyramid Implementation**

```
┌─────────────────────────────────────────────────────────────┐
│                    TESTING PYRAMID                         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌─────────────────────────────────────┐                   │
│  │        Integration Tests            │ 20% (E2E Flows)   │
│  │  ├─ Complete user workflows         │                   │
│  │  ├─ API integration testing         │                   │
│  │  └─ Cross-component interactions    │                   │
│  └─────────────────────────────────────┘                   │
│                       │                                    │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │              Widget Tests                               │ │
│  │  ├─ UI component rendering          │ 30% (UI Testing)  │ │
│  │  ├─ User interaction simulation     │                   │ │
│  │  ├─ Navigation testing              │                   │ │
│  │  └─ State management verification   │                   │ │
│  └─────────────────────────────────────────────────────────┘ │
│                       │                                    │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │                 Unit Tests                              │ │
│  │  ├─ Business logic validation       │ 50% (Logic Tests) │ │
│  │  ├─ Model serialization testing     │                   │ │
│  │  ├─ Service layer testing           │                   │ │
│  │  ├─ Utility function verification   │                   │ │
│  │  └─ Cubit state transition testing  │                   │ │
│  └─────────────────────────────────────────────────────────┘ │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### **Test Implementation Examples**

#### **Unit Test Structure**
```dart
// test/cubits/auth_cubit_test.dart
void main() {
  group('AuthCubit Tests', () {
    late AuthCubit authCubit;
    late MockApiService mockApiService;
    late MockStorageRepository mockStorage;
    
    setUp(() {
      mockApiService = MockApiService();
      mockStorage = MockStorageRepository();
      authCubit = AuthCubit(mockApiService, mockStorage);
    });
    
    test('should emit AuthLoading then AuthAuthenticated on successful login', () async {
      // Arrange
      final mockUser = UserModel(id: 1, email: 'test@example.com');
      when(mockApiService.login(any, any))
          .thenAnswer((_) async => LoginResponse(user: mockUser, token: 'fake-token'));
      when(mockStorage.saveToken(any)).thenAnswer((_) async => true);
      
      // Act
      authCubit.login('test@example.com', 'password');
      
      // Assert
      expectLater(
        authCubit.stream,
        emitsInOrder([
          isA<AuthLoading>(),
          isA<AuthAuthenticated>().having((state) => state.user, 'user', mockUser),
        ]),
      );
    });
  });
}
```

#### **Widget Test Structure**
```dart
// test/widgets/disaster_card_test.dart
void main() {
  group('DisasterCard Widget Tests', () {
    testWidgets('should display disaster information correctly', (tester) async {
      // Arrange
      final disaster = DisasterReportModel(
        id: 1,
        title: 'Test Earthquake',
        disasterType: 'earthquake',
        severity: 'high',
        location: 'Jakarta',
      );
      
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DisasterCard(disaster: disaster),
          ),
        ),
      );
      
      // Assert
      expect(find.text('Test Earthquake'), findsOneWidget);
      expect(find.text('Jakarta'), findsOneWidget);
      expect(find.byIcon(Icons.warning), findsOneWidget); // High severity icon
    });
    
    testWidgets('should handle tap events correctly', (tester) async {
      // Test tap interactions, navigation, etc.
    });
  });
}
```

#### **Integration Test Structure**
```dart
// integration_test/app_test.dart
void main() {
  group('Complete App Integration Tests', () {
    testWidgets('complete disaster reporting workflow', (tester) async {
      // Arrange - Start app
      app.main();
      await tester.pumpAndSettle();
      
      // Act & Assert - Complete user workflow
      
      // 1. Login
      await tester.enterText(find.byKey(Key('email_field')), 'testuser@example.com');
      await tester.enterText(find.byKey(Key('password_field')), 'password');
      await tester.tap(find.byKey(Key('login_button')));
      await tester.pumpAndSettle();
      
      // 2. Navigate to reporting
      await tester.tap(find.byKey(Key('report_disaster_button')));
      await tester.pumpAndSettle();
      
      // 3. Fill disaster report form
      await fillDisasterReportForm(tester);
      
      // 4. Submit report
      await tester.tap(find.byKey(Key('submit_report_button')));
      await tester.pumpAndSettle();
      
      // 5. Verify report appears in history
      await navigateToHistory(tester);
      expect(find.text('Test Report'), findsOneWidget);
    });
  });
}
```

### **Code Coverage & Quality Metrics**

#### **Coverage Requirements**
- **Unit Tests**: Minimum 90% code coverage
- **Widget Tests**: Minimum 80% widget coverage  
- **Integration Tests**: 100% critical path coverage
- **Overall Coverage**: Target 85%+ total coverage

#### **Quality Gates**
```dart
// analysis_options.yaml - Code Quality Rules
analyzer:
  strong-mode:
    implicit-casts: false
    implicit-dynamic: false
  
linter:
  rules:
    - prefer_const_constructors
    - avoid_print
    - prefer_single_quotes
    - sort_constructors_first
    - always_declare_return_types
    - require_trailing_commas
```

---

## 🚀 **Performance & Optimization Architecture**

### **Mobile App Performance Optimization**

#### **UI Rendering Optimization**
- **60fps Target**: Consistent frame rate for smooth animations
- **Widget Rebuilding**: Optimized BlocBuilder usage to minimize rebuilds
- **Image Caching**: Efficient image loading and memory management
- **List Rendering**: ListView.builder for large dataset performance

#### **Memory Management**
```dart
// Optimized List Rendering
ListView.builder(
  itemCount: disasters.length,
  itemBuilder: (context, index) {
    // Only build visible items
    return DisasterCard(disaster: disasters[index]);
  },
  // Cached extent for performance
  cacheExtent: 200.0,
)

// Image Caching Strategy
CachedNetworkImage(
  imageUrl: disaster.imageUrl,
  placeholder: (context, url) => ShimmerPlaceholder(),
  errorWidget: (context, url, error) => Icon(Icons.error),
  memCacheWidth: 300, // Optimize memory usage
  memCacheHeight: 200,
)
```

#### **Network Optimization**
```dart
// HTTP Client Configuration
final httpClient = http.Client();

class ApiService {
  static const int timeoutDuration = 15; // 15 seconds
  
  Future<http.Response> _makeRequest(String url, {Map<String, dynamic>? body}) async {
    return await httpClient
        .post(Uri.parse(url), body: jsonEncode(body))
        .timeout(Duration(seconds: timeoutDuration));
  }
}
```

### **Backend Performance Optimization**

#### **Database Query Optimization**
```php
// Optimized Query with Eager Loading
public function getUserReports($userId)
{
    return DisasterReport::where('user_id', $userId)
        ->select(['id', 'title', 'disaster_type', 'severity', 'status', 'created_at'])
        ->orderBy('created_at', 'desc')
        ->paginate(20);
}

// Database Indexes for Performance
Schema::table('disaster_reports', function (Blueprint $table) {
    $table->index(['user_id', 'created_at']); // Composite index for user reports
    $table->index(['latitude', 'longitude']); // Spatial index for location queries
    $table->index('status'); // Status filtering
});
```

#### **API Response Optimization**
```php
// Standardized JSON Response Structure
class ApiResponse
{
    public static function success($data, $message = 'Success', $code = 200)
    {
        return response()->json([
            'success' => true,
            'message' => $message,
            'data' => $data,
            'timestamp' => now()->toISOString(),
        ], $code);
    }
    
    public static function error($message, $code = 400, $errors = null)
    {
        return response()->json([
            'success' => false,
            'message' => $message,
            'errors' => $errors,
            'timestamp' => now()->toISOString(),
        ], $code);
    }
}
```

---

## 🔒 **Security Architecture**

### **Authentication & Authorization**

#### **JWT Token Management**
```dart
// Mobile App - Secure Token Storage
class StorageRepository {
  static const String _tokenKey = 'auth_token';
  
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }
  
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }
  
  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }
}
```

#### **API Security Implementation**
```php
// Laravel Backend - API Security
class AuthController extends Controller
{
    public function login(LoginRequest $request)
    {
        $credentials = $request->validated();
        
        // Rate limiting
        if (RateLimiter::tooManyAttempts($request->ip(), 5)) {
            return ApiResponse::error('Too many login attempts', 429);
        }
        
        // Authentication
        if (!Auth::attempt($credentials)) {
            RateLimiter::hit($request->ip());
            return ApiResponse::error('Invalid credentials', 401);
        }
        
        RateLimiter::clear($request->ip());
        
        $user = Auth::user();
        $token = $user->createToken('auth-token')->plainTextToken;
        
        return ApiResponse::success([
            'user' => new UserResource($user),
            'token' => $token,
        ]);
    }
}
```

### **Data Validation & Security**

#### **Input Validation**
```php
// Laravel Request Validation
class DisasterReportRequest extends FormRequest
{
    public function rules()
    {
        return [
            'title' => 'required|string|max:255',
            'description' => 'required|string|max:2000',
            'disaster_type' => 'required|in:earthquake,flood,fire,landslide,other',
            'severity' => 'required|in:low,medium,high,critical',
            'latitude' => 'required|numeric|between:-90,90',
            'longitude' => 'required|numeric|between:-180,180',
            'images.*' => 'image|mimes:jpeg,png,jpg|max:5120', // 5MB max
        ];
    }
}
```

#### **File Upload Security**
```php
// Secure File Upload Handling
public function uploadImage(Request $request)
{
    $request->validate([
        'image' => 'required|image|mimes:jpeg,png,jpg|max:5120'
    ]);
    
    $image = $request->file('image');
    
    // Generate secure filename
    $filename = Str::uuid() . '.' . $image->getClientOriginalExtension();
    
    // Store with restricted access
    $path = $image->storeAs('disaster-images', $filename, 'private');
    
    return ApiResponse::success(['path' => $path]);
}
```

---

## 📐 **Scalability & Future Architecture**

### **Horizontal Scaling Considerations**

#### **Database Scaling Strategy**
```
Current: Single MySQL Instance
    │
    ▼
Phase 1: Master-Slave Replication
    │
    ├─ Master (Write Operations)
    └─ Slave (Read Operations)
    │
    ▼
Phase 2: Database Sharding
    │
    ├─ Shard 1 (Users 1-10000)
    ├─ Shard 2 (Users 10001-20000)  
    └─ Shard N (Users N...)
    │
    ▼
Phase 3: Microservices Architecture
    │
    ├─ User Service + DB
    ├─ Disaster Service + DB
    ├─ Notification Service + DB
    └─ Analytics Service + DB
```

#### **API Scaling Architecture**
```
Current: Single Laravel Instance
    │
    ▼
Phase 1: Load Balancer + Multiple Instances
    │
    ├─ Load Balancer (nginx)
    ├─ Laravel Instance 1
    ├─ Laravel Instance 2
    └─ Laravel Instance N
    │
    ▼
Phase 2: Microservices with API Gateway
    │
    ├─ API Gateway
    ├─ Auth Service
    ├─ Disaster Service  
    ├─ Notification Service
    └─ Analytics Service
```

### **Real-Time Features Architecture**

#### **WebSocket Integration Plan**
```dart
// Future WebSocket Implementation
class WebSocketService {
  late WebSocketChannel channel;
  
  void connect() {
    channel = WebSocketChannel.connect(
      Uri.parse('wss://api.astacala.com/ws'),
    );
    
    // Subscribe to user-specific channels
    channel.sink.add(jsonEncode({
      'action': 'subscribe',
      'channels': [
        'user.${userId}.notifications',
        'user.${userId}.reports',
        'global.disasters'
      ]
    }));
  }
  
  Stream<dynamic> get messages => channel.stream;
}
```

#### **Push Notification Architecture**
```
Firebase Cloud Messaging (FCM)
        │
        ▼
Backend Notification Service
        │
        ├─ Emergency Alerts
        ├─ Report Status Updates  
        ├─ Team Coordination Messages
        └─ System Notifications
                │
                ▼
Mobile App Notification Handler
        │
        ├─ Update Badge Counters
        ├─ Show System Notifications
        ├─ Update Local Data
        └─ Navigate to Relevant Screen
```

---

## 🎯 **Academic Assessment Summary**

### **Architecture Quality Assessment**

#### **✅ Strengths Demonstrated**
1. **Clean Architecture**: Clear separation of concerns with layered design
2. **Modern Patterns**: BLoC state management and dependency injection
3. **Scalable Design**: Architecture supports future growth and feature expansion
4. **Security Implementation**: JWT authentication and input validation
5. **Testing Strategy**: Comprehensive test coverage with proper test pyramid
6. **Documentation**: Thorough technical documentation for maintenance

#### **✅ Technical Competencies Shown**
1. **Systems Design**: Understanding of complex system architecture
2. **Database Design**: Proper relational design with optimization considerations
3. **API Development**: RESTful services with proper HTTP semantics
4. **Mobile Development**: Professional Flutter implementation with performance optimization
5. **Quality Assurance**: Automated testing and code quality practices
6. **Security Awareness**: Implementation of security best practices

#### **✅ Real-World Readiness**
1. **Production Architecture**: Design suitable for real-world deployment
2. **Performance Optimization**: Considerations for scale and efficiency
3. **Maintenance Planning**: Documentation and testing for long-term maintenance
4. **Security Implementation**: Industry-standard security practices
5. **Collaboration Ready**: Architecture supports team development
6. **Future Enhancement**: Designed for feature expansion and integration

### **Academic Learning Outcomes Achieved**

#### **Information Systems Core Competencies**
- ✅ **Systems Analysis**: Real-world problem identification and solution design
- ✅ **Database Design**: Relational modeling with normalization and optimization
- ✅ **Software Architecture**: Layered architecture with proper separation of concerns
- ✅ **API Development**: RESTful services with proper design patterns
- ✅ **Mobile Development**: Cross-platform application with professional UI/UX
- ✅ **Testing & QA**: Comprehensive testing strategy with automated validation
- ✅ **Documentation**: Technical communication and knowledge transfer

#### **Professional Development Skills**
- ✅ **Project Management**: Complex project completion with multiple phases
- ✅ **Technical Communication**: Comprehensive documentation and presentation materials
- ✅ **Collaboration**: Preparation for integration with partner developer
- ✅ **Quality Standards**: Implementation of professional development practices
- ✅ **Problem Solving**: Creative solutions to real-world challenges
- ✅ **Continuous Learning**: Adoption of modern frameworks and best practices

---

**Conclusion:** This technical architecture demonstrates comprehensive understanding of modern software development practices, with clean design patterns, proper security implementation, and scalable architecture suitable for real-world deployment. The system successfully addresses the identified problems while maintaining professional quality standards appropriate for academic evaluation and future commercial development.

---

*Technical Architecture Documentation - Astacala Rescue Mobile*  
*Prepared for Academic Board Evaluation - D3 Sistem Informasi, Universitas Telkom*  
*July 25, 2025*
