# 🔧 Shared Backend Specifications

**Date:** July 30, 2025  
**Status:** TECHNICAL SPECIFICATIONS  
**Project:** Unified Backend API for Cross-Platform Integration  
**Purpose:** Define complete backend API requirements for serving both mobile and web applications  

---

## 🎯 **BACKEND ARCHITECTURE OVERVIEW**

### **Unified API Strategy**
The shared backend will extend the existing, tested mobile backend (Laravel 11) to serve both Flutter mobile application and Laravel web dashboard with a single, consistent API layer.

### **Key Design Principles**
- **Single Source of Truth:** One database, one API, consistent data
- **Backward Compatibility:** Existing mobile app continues working without changes
- **Role-Based Access:** Different endpoints and permissions for different user types
- **API Versioning:** Support for future enhancements without breaking changes
- **Performance Optimized:** Sub-200ms response times with proper caching

---

## 🏗️ **TECHNICAL ARCHITECTURE**

### **Framework & Infrastructure**
```yaml
Backend Framework: Laravel 11 (PHP 8.2+)
Database: MySQL 8.0+
Authentication: Laravel Sanctum (JWT tokens)
File Storage: Local storage with S3 preparation
Caching: Redis for session and query caching
Real-time: Laravel Broadcasting with Pusher/WebSocket
API Documentation: OpenAPI 3.0 (automatically generated)
Rate Limiting: Laravel throttle middleware
Monitoring: Laravel Telescope + custom logging
```

### **Database Architecture**
```sql
-- Unified database schema supporting both platforms
CREATE DATABASE astacala_rescue_unified;

-- Core tables
unified_users              # Unified user management
unified_disaster_reports   # Disaster reports with mapping fields
unified_forum_messages     # Cross-platform communication
unified_notifications      # Notification system
unified_publications       # News/publication system
unified_user_sessions      # Multi-device session management
unified_audit_logs         # System audit trail
```

---

## 🔐 **AUTHENTICATION & AUTHORIZATION**

### **Authentication Strategy**
```php
// Multi-method authentication support
class UnifiedAuthService {
    // JWT for API calls (mobile + web SPA)
    public function authenticateJWT(string $token): ?User;
    
    // Session for traditional web (backward compatibility)
    public function authenticateSession(Request $request): ?User;
    
    // Hybrid authentication (supports both)
    public function authenticate(Request $request): ?User {
        return $this->authenticateJWT($request->bearerToken()) 
            ?? $this->authenticateSession($request);
    }
}
```

### **Role-Based Access Control**
```php
// User roles with hierarchical permissions
enum UserRole: string {
    case FIELD_VOLUNTEER = 'field_volunteer';    // Mobile users
    case TEAM_LEADER = 'team_leader';           // Senior field users
    case ADMIN = 'admin';                       // Web dashboard admins
    case SUPER_ADMIN = 'super_admin';           // System administrators
}

// Permission matrix
class Permissions {
    const SUBMIT_REPORT = 'submit_report';
    const VERIFY_REPORT = 'verify_report';
    const MANAGE_USERS = 'manage_users';
    const ACCESS_DASHBOARD = 'access_dashboard';
    const PUBLISH_NEWS = 'publish_news';
    const VIEW_STATISTICS = 'view_statistics';
    const MANAGE_SYSTEM = 'manage_system';
}

// Role-permission mapping
private array $rolePermissions = [
    UserRole::FIELD_VOLUNTEER => [
        Permissions::SUBMIT_REPORT,
        Permissions::VIEW_STATISTICS,
    ],
    UserRole::TEAM_LEADER => [
        Permissions::SUBMIT_REPORT,
        Permissions::VIEW_STATISTICS,
        Permissions::ACCESS_DASHBOARD,
    ],
    UserRole::ADMIN => [
        Permissions::SUBMIT_REPORT,
        Permissions::VERIFY_REPORT,
        Permissions::MANAGE_USERS,
        Permissions::ACCESS_DASHBOARD,
        Permissions::PUBLISH_NEWS,
        Permissions::VIEW_STATISTICS,
    ],
    UserRole::SUPER_ADMIN => ['*'], // All permissions
];
```

### **Authentication Endpoints**
```php
// Authentication API endpoints
POST   /api/v1/auth/register          # User registration
POST   /api/v1/auth/login             # JWT login  
POST   /api/v1/auth/logout            # Logout (invalidate token)
POST   /api/v1/auth/refresh           # Token refresh
GET    /api/v1/auth/me                # Current user info
POST   /api/v1/auth/forgot-password   # Password reset request
POST   /api/v1/auth/reset-password    # Password reset execution
POST   /api/v1/auth/change-password   # Password change
GET    /api/v1/auth/sessions          # Active sessions list
DELETE /api/v1/auth/sessions/{id}     # Revoke specific session
```

---

## 📊 **UNIFIED DATA MODELS**

### **User Model (Unified)**
```php
// Database schema
CREATE TABLE unified_users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    password VARCHAR(255) NOT NULL,
    role ENUM('field_volunteer', 'team_leader', 'admin', 'super_admin') DEFAULT 'field_volunteer',
    avatar VARCHAR(255),
    emergency_contact VARCHAR(255),
    location VARCHAR(255),
    email_verified_at TIMESTAMP NULL,
    last_login_at TIMESTAMP NULL,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_email (email),
    INDEX idx_role (role),
    INDEX idx_active (is_active)
);

// Laravel Model
class User extends Authenticatable implements HasApiTokens {
    protected $table = 'unified_users';
    
    protected $fillable = [
        'name', 'email', 'phone', 'password', 'role', 
        'avatar', 'emergency_contact', 'location'
    ];
    
    protected $hidden = ['password'];
    
    protected $casts = [
        'email_verified_at' => 'datetime',
        'last_login_at' => 'datetime',
        'is_active' => 'boolean',
        'role' => UserRole::class,
    ];
    
    // Relationships
    public function disasterReports(): HasMany {
        return $this->hasMany(DisasterReport::class);
    }
    
    public function forumMessages(): HasMany {
        return $this->hasMany(ForumMessage::class);
    }
    
    public function notifications(): HasMany {
        return $this->hasMany(Notification::class);
    }
}
```

### **Disaster Report Model (Unified)**
```php
// Database schema with mapping fields for web compatibility
CREATE TABLE unified_disaster_reports (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    
    -- Core mobile app fields
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(255) NOT NULL,
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    disaster_type VARCHAR(50) NOT NULL,
    severity_level VARCHAR(20) NOT NULL,
    casualties INT DEFAULT 0,
    status ENUM('pending', 'verified', 'resolved') DEFAULT 'pending',
    images JSON,                    -- Array of image paths
    evidence_documents JSON,        -- Array of document paths
    user_id BIGINT NOT NULL,
    
    -- Web app compatibility fields (mapped automatically)
    team_name VARCHAR(255),         -- Maps to user team info
    personnel_count INT,            -- Additional team data
    contact_phone VARCHAR(20),      -- Emergency contact
    brief_info TEXT,               -- Summary for dashboard
    coordinate_string VARCHAR(100), -- "lat,lng" format for web
    scale_assessment VARCHAR(50),   -- Web app scale format
    casualty_count INT,            -- Duplicate for web compatibility
    additional_notes TEXT,         -- Extra description field
    
    -- Administrative fields
    verified_by_admin_id BIGINT NULL,
    verification_notes TEXT NULL,
    verification_date TIMESTAMP NULL,
    published BOOLEAN DEFAULT false,
    published_at TIMESTAMP NULL,
    
    -- Notification tracking
    notification_sent BOOLEAN DEFAULT false,
    notification_read BOOLEAN DEFAULT false,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES unified_users(id) ON DELETE CASCADE,
    FOREIGN KEY (verified_by_admin_id) REFERENCES unified_users(id),
    
    INDEX idx_status (status),
    INDEX idx_disaster_type (disaster_type),
    INDEX idx_severity (severity_level),
    INDEX idx_location (location),
    INDEX idx_published (published),
    INDEX idx_created_at (created_at)
);

// Laravel Model with automatic field mapping
class DisasterReport extends Model {
    protected $table = 'unified_disaster_reports';
    
    protected $fillable = [
        'title', 'description', 'location', 'latitude', 'longitude',
        'disaster_type', 'severity_level', 'casualties', 'images', 
        'evidence_documents', 'user_id', 'team_name', 'personnel_count',
        'contact_phone', 'additional_notes'
    ];
    
    protected $casts = [
        'images' => 'array',
        'evidence_documents' => 'array',
        'latitude' => 'float',
        'longitude' => 'float',
        'casualties' => 'integer',
        'personnel_count' => 'integer',
        'published' => 'boolean',
        'notification_sent' => 'boolean',
        'notification_read' => 'boolean',
        'verification_date' => 'datetime',
        'published_at' => 'datetime',
    ];
    
    // Automatic field mapping for web app compatibility
    protected $appends = ['web_format'];
    
    public function getWebFormatAttribute(): array {
        return [
            'nama_team_pelapor' => $this->team_name ?? $this->user->name,
            'jumlah_personel' => $this->personnel_count ?? 1,
            'no_handphone' => $this->contact_phone ?? $this->user->phone,
            'informasi_singkat_bencana' => $this->brief_info ?? $this->title,
            'lokasi_bencana' => $this->location,
            'titik_kordinat_lokasi_bencana' => "{$this->latitude},{$this->longitude}",
            'skala_bencana' => $this->severity_level,
            'jumlah_korban' => $this->casualties,
            'deskripsi_terkait_data_lainya' => $this->additional_notes ?? $this->description,
            'status_notifikasi' => $this->notification_sent,
            'status_verifikasi' => $this->status === 'verified',
        ];
    }
    
    // Relationships
    public function user(): BelongsTo {
        return $this->belongsTo(User::class);
    }
    
    public function verifiedBy(): BelongsTo {
        return $this->belongsTo(User::class, 'verified_by_admin_id');
    }
}
```

---

## 🚀 **API ENDPOINTS SPECIFICATION**

### **Authentication Endpoints**
```php
Route::prefix('api/v1/auth')->group(function () {
    // Public endpoints
    Route::post('register', [AuthController::class, 'register']);
    Route::post('login', [AuthController::class, 'login']);
    Route::post('forgot-password', [AuthController::class, 'forgotPassword']);
    Route::post('reset-password', [AuthController::class, 'resetPassword']);
    
    // Protected endpoints
    Route::middleware('auth:sanctum')->group(function () {
        Route::get('me', [AuthController::class, 'me']);
        Route::post('logout', [AuthController::class, 'logout']);
        Route::post('refresh', [AuthController::class, 'refresh']);
        Route::post('change-password', [AuthController::class, 'changePassword']);
        Route::get('sessions', [AuthController::class, 'sessions']);
        Route::delete('sessions/{id}', [AuthController::class, 'revokeSession']);
    });
});
```

### **Disaster Report Endpoints**
```php
Route::prefix('api/v1/reports')->middleware('auth:sanctum')->group(function () {
    // Core CRUD operations
    Route::get('/', [DisasterReportController::class, 'index']);
    Route::post('/', [DisasterReportController::class, 'store']);
    Route::get('/{id}', [DisasterReportController::class, 'show']);
    Route::put('/{id}', [DisasterReportController::class, 'update']);
    Route::delete('/{id}', [DisasterReportController::class, 'destroy']);
    
    // Admin operations
    Route::middleware('role:admin,super_admin')->group(function () {
        Route::get('/pending', [DisasterReportController::class, 'pending']);
        Route::post('/{id}/verify', [DisasterReportController::class, 'verify']);
        Route::post('/{id}/publish', [DisasterReportController::class, 'publish']);
        Route::get('/admin/dashboard', [DisasterReportController::class, 'adminDashboard']);
    });
    
    // Statistics and analytics
    Route::get('/statistics/overview', [DisasterReportController::class, 'statistics']);
    Route::get('/statistics/trends', [DisasterReportController::class, 'trends']);
    Route::get('/statistics/locations', [DisasterReportController::class, 'locationStats']);
    
    // User-specific endpoints
    Route::get('/my-reports', [DisasterReportController::class, 'userReports']);
    Route::get('/my-statistics', [DisasterReportController::class, 'userStatistics']);
});
```

### **User Management Endpoints**
```php
Route::prefix('api/v1/users')->middleware('auth:sanctum')->group(function () {
    // Profile management
    Route::get('/profile', [UserController::class, 'profile']);
    Route::put('/profile', [UserController::class, 'updateProfile']);
    Route::post('/profile/avatar', [UserController::class, 'uploadAvatar']);
    
    // Admin user management
    Route::middleware('role:admin,super_admin')->group(function () {
        Route::get('/', [UserController::class, 'index']);
        Route::post('/', [UserController::class, 'store']);
        Route::get('/{id}', [UserController::class, 'show']);
        Route::put('/{id}', [UserController::class, 'update']);
        Route::delete('/{id}', [UserController::class, 'destroy']);
        Route::put('/{id}/role', [UserController::class, 'updateRole']);
        Route::put('/{id}/status', [UserController::class, 'updateStatus']);
    });
    
    // User statistics
    Route::get('/statistics', [UserController::class, 'statistics']);
});
```

### **Forum & Communication Endpoints**
```php
Route::prefix('api/v1/forum')->middleware('auth:sanctum')->group(function () {
    // General forum operations
    Route::get('/', [ForumController::class, 'index']);
    Route::post('/', [ForumController::class, 'store']);
    
    // Report-specific discussions
    Route::prefix('reports/{reportId}')->group(function () {
        Route::get('/messages', [ForumController::class, 'reportMessages']);
        Route::post('/messages', [ForumController::class, 'postMessage']);
        Route::put('/messages/{messageId}', [ForumController::class, 'updateMessage']);
        Route::delete('/messages/{messageId}', [ForumController::class, 'deleteMessage']);
        Route::post('/mark-read', [ForumController::class, 'markAsRead']);
    });
    
    // Forum statistics
    Route::get('/statistics', [ForumController::class, 'statistics']);
});
```

### **Notification Endpoints**
```php
Route::prefix('api/v1/notifications')->middleware('auth:sanctum')->group(function () {
    Route::get('/', [NotificationController::class, 'index']);
    Route::post('/mark-read', [NotificationController::class, 'markAsRead']);
    Route::post('/mark-all-read', [NotificationController::class, 'markAllAsRead']);
    Route::delete('/{id}', [NotificationController::class, 'destroy']);
    Route::get('/unread-count', [NotificationController::class, 'unreadCount']);
    
    // Admin notification broadcasting
    Route::middleware('role:admin,super_admin')->group(function () {
        Route::post('/broadcast', [NotificationController::class, 'broadcast']);
        Route::get('/analytics', [NotificationController::class, 'analytics']);
    });
});
```

### **Publication Endpoints**
```php
Route::prefix('api/v1/publications')->group(function () {
    // Public endpoints
    Route::get('/', [PublicationController::class, 'index']);
    Route::get('/{id}', [PublicationController::class, 'show']);
    Route::get('/published', [PublicationController::class, 'published']);
    
    // Admin operations
    Route::middleware(['auth:sanctum', 'role:admin,super_admin'])->group(function () {
        Route::post('/', [PublicationController::class, 'store']);
        Route::put('/{id}', [PublicationController::class, 'update']);
        Route::delete('/{id}', [PublicationController::class, 'destroy']);
        Route::post('/{id}/publish', [PublicationController::class, 'publish']);
        Route::post('/{id}/unpublish', [PublicationController::class, 'unpublish']);
    });
});
```

---

## 📡 **REAL-TIME COMMUNICATION**

### **WebSocket Configuration**
```php
// Laravel Broadcasting setup
'pusher' => [
    'driver' => 'pusher',
    'key' => env('PUSHER_APP_KEY'),
    'secret' => env('PUSHER_APP_SECRET'),
    'app_id' => env('PUSHER_APP_ID'),
    'options' => [
        'cluster' => env('PUSHER_APP_CLUSTER'),
        'useTLS' => true,
        'host' => '127.0.0.1',
        'port' => 6001,
        'scheme' => 'http'
    ],
];

// WebSocket server for local development
php artisan websockets:serve
```

### **Real-Time Events**
```php
// Event classes for real-time updates
class DisasterReportSubmitted implements ShouldBroadcast {
    public function broadcastOn(): array {
        return [
            new Channel('admin-dashboard'),
            new PrivateChannel('user.' . $this->report->user_id),
        ];
    }
    
    public function broadcastWith(): array {
        return [
            'report_id' => $this->report->id,
            'title' => $this->report->title,
            'location' => $this->report->location,
            'severity' => $this->report->severity_level,
            'user' => $this->report->user->name,
            'submitted_at' => $this->report->created_at->toISOString(),
        ];
    }
}

class ReportVerified implements ShouldBroadcast {
    public function broadcastOn(): array {
        return [
            new PrivateChannel('user.' . $this->report->user_id),
            new Channel('public-updates'),
        ];
    }
}

class NewForumMessage implements ShouldBroadcast {
    public function broadcastOn(): array {
        return [
            new PrivateChannel('report.' . $this->message->disaster_report_id),
        ];
    }
}
```

---

## 🔍 **API RESPONSE FORMATS**

### **Standard Response Structure**
```php
// Success response format
{
    "success": true,
    "data": {
        // Response data
    },
    "message": "Operation completed successfully",
    "meta": {
        "timestamp": "2025-07-30T12:00:00Z",
        "version": "1.0",
        "request_id": "req_123456789"
    }
}

// Error response format
{
    "success": false,
    "error": {
        "code": "VALIDATION_ERROR",
        "message": "The given data was invalid.",
        "details": {
            "field_name": ["Field is required"]
        }
    },
    "meta": {
        "timestamp": "2025-07-30T12:00:00Z",
        "version": "1.0",
        "request_id": "req_123456789"
    }
}

// Paginated response format
{
    "success": true,
    "data": [
        // Array of items
    ],
    "pagination": {
        "current_page": 1,
        "last_page": 10,
        "per_page": 20,
        "total": 200,
        "from": 1,
        "to": 20
    },
    "meta": {
        "timestamp": "2025-07-30T12:00:00Z",
        "version": "1.0",
        "request_id": "req_123456789"
    }
}
```

### **Resource Transformers**
```php
class DisasterReportResource extends JsonResource {
    public function toArray($request): array {
        return [
            'id' => $this->id,
            'title' => $this->title,
            'description' => $this->description,
            'location' => $this->location,
            'coordinates' => [
                'latitude' => $this->latitude,
                'longitude' => $this->longitude,
            ],
            'disaster_type' => $this->disaster_type,
            'severity_level' => $this->severity_level,
            'casualties' => $this->casualties,
            'status' => $this->status,
            'images' => $this->images,
            'evidence_documents' => $this->evidence_documents,
            'user' => new UserResource($this->whenLoaded('user')),
            'verified_by' => new UserResource($this->whenLoaded('verifiedBy')),
            'verification_notes' => $this->verification_notes,
            'created_at' => $this->created_at->toISOString(),
            'updated_at' => $this->updated_at->toISOString(),
            
            // Include web format when requested
            'web_format' => $this->when(
                $request->get('include_web_format'), 
                $this->web_format
            ),
        ];
    }
}
```

---

## 🛡️ **SECURITY SPECIFICATIONS**

### **Authentication Security**
```php
// JWT token configuration
'sanctum' => [
    'expiration' => 60 * 24,        // 24 hours
    'token_prefix' => 'Bearer',
    'refresh_expiration' => 60 * 24 * 7, // 7 days
    'personal_access_tokens' => [
        'encrypt' => true,
    ],
];

// Rate limiting
Route::middleware('throttle:60,1')->group(function () {
    // Authentication routes with stricter limits
    Route::middleware('throttle:auth:5,1')->group(function () {
        Route::post('login', [AuthController::class, 'login']);
        Route::post('register', [AuthController::class, 'register']);
    });
});
```

### **Input Validation**
```php
// Comprehensive validation rules
class DisasterReportRequest extends FormRequest {
    public function rules(): array {
        return [
            'title' => 'required|string|max:255|min:10',
            'description' => 'required|string|max:2000|min:20',
            'location' => 'required|string|max:255',
            'latitude' => 'required|numeric|between:-90,90',
            'longitude' => 'required|numeric|between:-180,180',
            'disaster_type' => 'required|in:earthquake,flood,fire,landslide,tsunami,cyclone,drought,other',
            'severity_level' => 'required|in:low,medium,high,critical',
            'casualties' => 'required|integer|min:0|max:10000',
            'images.*' => 'image|mimes:jpeg,png,jpg|max:5120', // 5MB
            'evidence_documents.*' => 'file|mimes:pdf,doc,docx|max:10240', // 10MB
        ];
    }
    
    public function messages(): array {
        return [
            'title.min' => 'Report title must be at least 10 characters',
            'description.min' => 'Description must be at least 20 characters',
            'latitude.between' => 'Invalid latitude coordinate',
            'longitude.between' => 'Invalid longitude coordinate',
            'images.*.max' => 'Each image must be less than 5MB',
            'evidence_documents.*.max' => 'Each document must be less than 10MB',
        ];
    }
}
```

### **Data Encryption**
```php
// Sensitive data encryption
class EncryptedModel extends Model {
    protected $encrypted = [
        'emergency_contact',
        'phone',
        'sensitive_notes',
    ];
    
    public function getAttribute($key) {
        $value = parent::getAttribute($key);
        
        if (in_array($key, $this->encrypted) && $value) {
            return decrypt($value);
        }
        
        return $value;
    }
    
    public function setAttribute($key, $value) {
        if (in_array($key, $this->encrypted) && $value) {
            $value = encrypt($value);
        }
        
        return parent::setAttribute($key, $value);
    }
}
```

---

## 📈 **PERFORMANCE OPTIMIZATION**

### **Database Optimization**
```php
// Query optimization with eager loading
class DisasterReportController extends Controller {
    public function index(Request $request) {
        $query = DisasterReport::with(['user:id,name,avatar', 'verifiedBy:id,name'])
            ->select(['id', 'title', 'location', 'severity_level', 'status', 'created_at', 'user_id']);
        
        // Apply filters efficiently
        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }
        
        if ($request->filled('disaster_type')) {
            $query->where('disaster_type', $request->disaster_type);
        }
        
        // Use database-level pagination
        return DisasterReportResource::collection(
            $query->paginate(20)
        );
    }
}

// Database indexes for performance
CREATE INDEX idx_disaster_reports_composite ON unified_disaster_reports 
    (status, disaster_type, created_at);

CREATE INDEX idx_users_role_active ON unified_users (role, is_active);
```

### **Caching Strategy**
```php
// Redis caching for frequently accessed data
class CacheService {
    public function getUserReports(int $userId): Collection {
        return Cache::tags(['user_reports', "user_{$userId}"])
            ->remember("user_reports_{$userId}", 300, function () use ($userId) {
                return DisasterReport::where('user_id', $userId)
                    ->with('user:id,name')
                    ->get();
            });
    }
    
    public function getStatistics(): array {
        return Cache::tags(['statistics'])
            ->remember('global_statistics', 600, function () {
                return [
                    'total_reports' => DisasterReport::count(),
                    'pending_reports' => DisasterReport::where('status', 'pending')->count(),
                    'verified_reports' => DisasterReport::where('status', 'verified')->count(),
                    'reports_by_type' => DisasterReport::groupBy('disaster_type')
                        ->selectRaw('disaster_type, count(*) as count')
                        ->pluck('count', 'disaster_type'),
                ];
            });
    }
    
    public function invalidateUserCache(int $userId): void {
        Cache::tags(["user_{$userId}"])->flush();
    }
}
```

---

## 📋 **API TESTING SPECIFICATIONS**

### **Automated Testing Structure**
```php
// Integration test example
class CrossPlatformApiTest extends TestCase {
    use RefreshDatabase;
    
    public function test_mobile_user_can_submit_report() {
        $user = User::factory()->create(['role' => 'field_volunteer']);
        $token = $user->createToken('mobile')->plainTextToken;
        
        $reportData = [
            'title' => 'Test Disaster Report',
            'description' => 'This is a test disaster report submission',
            'location' => 'Test Location',
            'latitude' => -6.2088,
            'longitude' => 106.8456,
            'disaster_type' => 'flood',
            'severity_level' => 'medium',
            'casualties' => 0,
        ];
        
        $response = $this->withHeaders([
            'Authorization' => "Bearer {$token}",
            'Accept' => 'application/json',
        ])->postJson('/api/v1/reports', $reportData);
        
        $response->assertStatus(201)
            ->assertJsonStructure([
                'success',
                'data' => [
                    'id', 'title', 'description', 'location',
                    'coordinates' => ['latitude', 'longitude'],
                    'disaster_type', 'severity_level', 'status'
                ],
                'message',
                'meta' => ['timestamp', 'version', 'request_id']
            ]);
    }
    
    public function test_admin_can_verify_report() {
        $admin = User::factory()->create(['role' => 'admin']);
        $report = DisasterReport::factory()->create(['status' => 'pending']);
        $token = $admin->createToken('web')->plainTextToken;
        
        $response = $this->withHeaders([
            'Authorization' => "Bearer {$token}",
        ])->postJson("/api/v1/reports/{$report->id}/verify", [
            'verification_notes' => 'Report verified by admin',
        ]);
        
        $response->assertStatus(200);
        $this->assertEquals('verified', $report->fresh()->status);
    }
}
```

### **Performance Testing Requirements**
```php
// Performance benchmarks
class PerformanceTest extends TestCase {
    public function test_api_response_time_under_200ms() {
        $start = microtime(true);
        
        $response = $this->getJson('/api/v1/reports');
        
        $duration = (microtime(true) - $start) * 1000; // Convert to milliseconds
        
        $response->assertStatus(200);
        $this->assertLessThan(200, $duration, 'API response time should be under 200ms');
    }
    
    public function test_can_handle_concurrent_requests() {
        // Test with 100 concurrent requests
        $promises = [];
        for ($i = 0; $i < 100; $i++) {
            $promises[] = $this->getJsonAsync('/api/v1/reports');
        }
        
        $responses = Promise::all($promises)->wait();
        
        foreach ($responses as $response) {
            $this->assertEquals(200, $response->getStatusCode());
        }
    }
}
```

---

## 🚀 **DEPLOYMENT SPECIFICATIONS**

### **Environment Configuration**
```php
// Production environment variables
APP_ENV=production
APP_DEBUG=false
APP_URL=https://api.astacala-rescue.com

DB_CONNECTION=mysql
DB_HOST=mysql.server.com
DB_PORT=3306
DB_DATABASE=astacala_rescue_unified
DB_USERNAME=app_user
DB_PASSWORD=secure_password

REDIS_HOST=redis.server.com
REDIS_PASSWORD=redis_password
REDIS_PORT=6379

PUSHER_APP_ID=pusher_app_id
PUSHER_APP_KEY=pusher_key
PUSHER_APP_SECRET=pusher_secret
PUSHER_APP_CLUSTER=ap1

MAIL_MAILER=smtp
MAIL_HOST=smtp.server.com
MAIL_PORT=587
MAIL_USERNAME=noreply@astacala-rescue.com
MAIL_PASSWORD=mail_password

SANCTUM_STATEFUL_DOMAINS=dashboard.astacala-rescue.com,app.astacala-rescue.com
SESSION_DOMAIN=.astacala-rescue.com
```

### **Server Requirements**
```yaml
Minimum Server Specifications:
  - PHP: 8.2+
  - Memory: 4GB RAM
  - Storage: 50GB SSD
  - CPU: 2 cores, 2.4GHz
  - MySQL: 8.0+
  - Redis: 6.0+
  - Node.js: 18+ (for WebSocket server)

Recommended Production Specifications:
  - PHP: 8.3
  - Memory: 8GB RAM
  - Storage: 100GB SSD with backup
  - CPU: 4 cores, 3.0GHz
  - Load Balancer: nginx
  - CDN: CloudFlare or AWS CloudFront
  - Monitoring: Laravel Telescope + New Relic
```

---

## 📊 **MONITORING & LOGGING**

### **Application Monitoring**
```php
// Custom monitoring middleware
class ApiMonitoringMiddleware {
    public function handle(Request $request, Closure $next) {
        $start = microtime(true);
        
        $response = $next($request);
        
        $duration = (microtime(true) - $start) * 1000;
        
        Log::info('API Request', [
            'method' => $request->method(),
            'url' => $request->fullUrl(),
            'user_id' => auth()->id(),
            'response_time' => $duration,
            'status_code' => $response->getStatusCode(),
            'user_agent' => $request->userAgent(),
            'ip' => $request->ip(),
        ]);
        
        // Alert if response time > 500ms
        if ($duration > 500) {
            Log::warning('Slow API Response', [
                'url' => $request->fullUrl(),
                'response_time' => $duration,
            ]);
        }
        
        return $response;
    }
}
```

### **Health Check Endpoints**
```php
// System health monitoring
Route::get('/health', function () {
    $checks = [
        'database' => $this->checkDatabase(),
        'redis' => $this->checkRedis(),
        'websocket' => $this->checkWebSocket(),
        'storage' => $this->checkStorage(),
    ];
    
    $healthy = collect($checks)->every(fn($check) => $check['status'] === 'ok');
    
    return response()->json([
        'status' => $healthy ? 'healthy' : 'unhealthy',
        'timestamp' => now()->toISOString(),
        'version' => config('app.version'),
        'checks' => $checks,
    ], $healthy ? 200 : 503);
});

Route::get('/metrics', function () {
    return response()->json([
        'users' => [
            'total' => User::count(),
            'active' => User::where('last_login_at', '>', now()->subDays(30))->count(),
            'by_role' => User::groupBy('role')->selectRaw('role, count(*) as count')->pluck('count', 'role'),
        ],
        'reports' => [
            'total' => DisasterReport::count(),
            'pending' => DisasterReport::where('status', 'pending')->count(),
            'today' => DisasterReport::whereDate('created_at', today())->count(),
        ],
        'performance' => [
            'avg_response_time' => Cache::get('avg_response_time', 0),
            'error_rate' => Cache::get('error_rate', 0),
        ],
    ]);
});
```

---

**📋 Shared Backend Specifications Complete**

*This comprehensive backend specification provides all technical requirements, API definitions, security measures, and performance optimizations needed to successfully implement the unified backend serving both mobile and web applications. The specifications ensure scalability, security, and maintainability while providing a seamless cross-platform experience.*
