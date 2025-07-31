# 📚 Cross-Platform Variable Definitions & Mapping Reference

**Version:** 1.2  
**Last Updated:** July 30, 2025  
**Project:** Astacala Rescue Mobile & Web Integration  

---

## 🎯 **OVERVIEW**

This document provides comprehensive definitions for all variables, fields, and data structures used in the cross-platform integration between Astacala Rescue Mobile application and Gibran's web dashboard system.

---

## 📱 **CORE SYSTEM VARIABLES**

### **1. User Authentication Variables**

| Variable | Type | Definition | Mobile Usage | Web Usage | Required |
|----------|------|------------|--------------|-----------|----------|
| `user_id` | Integer | Unique identifier for registered user | Primary key for user authentication | Admin/user identification | ✅ |
| `email` | String | User email address for login | Login credential and notifications | Web dashboard login | ✅ |
| `password` | String (Hashed) | Encrypted user password | Mobile app authentication | Web form authentication | ✅ |
| `name` | String | Full name of the user | Profile display in mobile | Admin dashboard display | ✅ |
| `phone` | String | User contact phone number | Emergency contact and notifications | Contact information display | ❌ |
| `role` | Enum | User access level (user/admin/superadmin) | Feature access control | Dashboard permission levels | ✅ |
| `remember_token` | String | Token for "remember me" functionality | Auto-login on mobile | Web session persistence | ❌ |
| `email_verified_at` | Timestamp | Email verification confirmation time | Account activation status | Admin user verification | ❌ |
| `created_at` | Timestamp | Account creation date | User registration tracking | Admin user management | ✅ |
| `updated_at` | Timestamp | Last account modification | Profile update tracking | Admin modification logs | ✅ |

### **2. Disaster Report Core Variables**

| Variable | Type | Definition | Mobile Usage | Web Usage | Required |
|----------|------|------------|--------------|-----------|----------|
| `id` | Integer | Unique disaster report identifier | Report tracking and updates | Dashboard report management | ✅ |
| `user_id` | Integer | Foreign key to reporting user | Report ownership and notifications | Admin user association | ✅ |
| `disaster_type` | String | Category of disaster (flood, earthquake, etc.) | Report categorization | Dashboard filtering | ✅ |
| `title` | String | Brief report title/summary | Report identification | Dashboard listing display | ✅ |
| `description` | Text | Detailed disaster description | Full report content | Web dashboard details | ✅ |
| `location` | String | Human-readable location name | User-friendly location display | Dashboard location display | ✅ |
| `latitude` | Decimal | GPS latitude coordinate | Mobile GPS integration | Map visualization | ✅ |
| `longitude` | Decimal | GPS longitude coordinate | Mobile GPS integration | Map visualization | ✅ |
| `severity` | Enum | Impact level (LOW/MEDIUM/HIGH/CRITICAL) | Priority indication | Dashboard prioritization | ✅ |
| `status` | Enum | Report status (PENDING/VERIFIED/ACTIVE/RESOLVED/REJECTED) | Report lifecycle tracking | Admin workflow management | ✅ |
| `estimated_affected` | Integer | Number of people affected | Impact assessment | Statistical reporting | ❌ |
| `verification_status` | Enum | Admin verification state | Report credibility indicator | Admin verification workflow | ✅ |
| `verified_by` | Integer | Admin user who verified report | Verification accountability | Admin action tracking | ❌ |
| `verified_at` | Timestamp | Verification completion time | Verification timeline | Admin workflow logs | ❌ |
| `reported_at` | Timestamp | Initial report submission time | Report chronology | Dashboard timeline | ✅ |
| `created_at` | Timestamp | Database record creation | System logging | Database management | ✅ |
| `updated_at` | Timestamp | Last record modification | Change tracking | Admin modification logs | ✅ |

### **3. Cross-Platform Data Mapping Variables**

| Variable | Type | Definition | Mobile Format | Gibran Web Format | Transformation |
|----------|------|------------|---------------|-------------------|----------------|
| `disaster_category` | String | Standardized disaster classification | `disaster_type` | `jenis_bencana` | Direct mapping with Indonesian translation |
| `impact_level` | String | Severity assessment | `severity` (LOW/MEDIUM/HIGH/CRITICAL) | `tingkat_dampak` (RENDAH/SEDANG/TINGGI/KRITIS) | Enum translation |
| `report_status` | String | Current report state | `status` (PENDING/VERIFIED/ACTIVE/RESOLVED/REJECTED) | `status_laporan` (MENUNGGU/TERVERIFIKASI/AKTIF/SELESAI/DITOLAK) | Status mapping |
| `coordinates` | Object | Geographic positioning | `{latitude: decimal, longitude: decimal}` | `{lat: decimal, lng: decimal}` | Key transformation |
| `affected_count` | Integer | People impact estimation | `estimated_affected` | `jumlah_terdampak` | Direct value mapping |
| `report_timestamp` | DateTime | Report submission time | `reported_at` (ISO 8601) | `waktu_laporan` (Y-m-d H:i:s) | Format conversion |
| `location_description` | String | Location identification | `location` | `lokasi_kejadian` | Direct string mapping |
| `incident_description` | Text | Detailed incident report | `description` | `deskripsi_kejadian` | Direct content mapping |

---

## 🌐 **GIBRAN WEB APPLICATION VARIABLES**

### **4. Pelaporan (Reporting) System Variables**

| Variable | Type | Definition | Purpose | Data Source | Validation |
|----------|------|------------|---------|-------------|------------|
| `judul_laporan` | String | Report title in Indonesian | Web form title field | User input via web form | Required, max 255 chars |
| `jenis_bencana` | Enum | Disaster type in Indonesian | Categorization for web dashboard | Dropdown selection | Required from predefined list |
| `deskripsi_kejadian` | Text | Incident description in Indonesian | Detailed report content | Textarea input | Required, min 50 chars |
| `lokasi_kejadian` | String | Location in Indonesian format | Geographic reference | Address input or map selection | Required, max 500 chars |
| `lat` | Decimal(10,8) | Latitude coordinate | Map integration | GPS or map picker | Required for mapping |
| `lng` | Decimal(11,8) | Longitude coordinate | Map integration | GPS or map picker | Required for mapping |
| `tingkat_dampak` | Enum | Impact severity in Indonesian | Priority assessment | Radio button selection | Required (RENDAH/SEDANG/TINGGI/KRITIS) |
| `jumlah_terdampak` | Integer | Affected people count | Impact quantification | Numeric input | Optional, positive integer |
| `foto_kejadian` | File | Incident photo upload | Visual documentation | File upload field | Optional, image types only |
| `kontak_pelapor` | String | Reporter contact information | Communication channel | Phone/email input | Optional, format validation |
| `waktu_kejadian` | DateTime | Incident occurrence time | Timeline establishment | DateTime picker | Required, not future date |
| `status_laporan` | Enum | Current report status | Workflow management | System-generated | Auto-set to MENUNGGU |

### **5. Dashboard Management Variables**

| Variable | Type | Definition | Purpose | Usage | Access Level |
|----------|------|------------|---------|--------|--------------|
| `total_laporan` | Integer | Total report count | Dashboard statistics | Count aggregation | Admin only |
| `laporan_aktif` | Integer | Active reports count | Current incidents tracking | Status-based count | Admin/Viewer |
| `laporan_terverifikasi` | Integer | Verified reports count | Quality metrics | Verification status count | Admin only |
| `laporan_menunggu` | Integer | Pending reports count | Workflow management | Pending status count | Admin only |
| `pelapor_terdaftar` | Integer | Registered users count | User engagement metrics | User count | Admin only |
| `bencana_bulan_ini` | Integer | Current month disasters | Trend analysis | Date-filtered count | Admin/Viewer |
| `daerah_terdampak` | Array | Affected regions list | Geographic overview | Location aggregation | Admin/Viewer |
| `jenis_bencana_aktif` | Array | Active disaster types | Category analysis | Type-based grouping | Admin/Viewer |
| `update_terakhir` | Timestamp | Last data update time | Data freshness indicator | System timestamp | All users |
| `admin_online` | Integer | Online admin count | Support availability | Session count | Admin only |

---

## 🔄 **DATA TRANSFORMATION MAPPINGS**

### **6. Mobile to Web Transformation**

```php
// Mobile ReportData → Gibran Pelaporan Format
$mobile_to_web = [
    'title' => 'judul_laporan',
    'disaster_type' => 'jenis_bencana',
    'description' => 'deskripsi_kejadian', 
    'location' => 'lokasi_kejadian',
    'latitude' => 'lat',
    'longitude' => 'lng',
    'severity' => 'tingkat_dampak',
    'estimated_affected' => 'jumlah_terdampak',
    'reported_at' => 'waktu_kejadian',
    'status' => 'status_laporan',
    'images' => 'foto_kejadian'
];
```

### **7. Web to Mobile Transformation**

```php
// Gibran Pelaporan → Mobile ReportData Format
$web_to_mobile = [
    'judul_laporan' => 'title',
    'jenis_bencana' => 'disaster_type',
    'deskripsi_kejadian' => 'description',
    'lokasi_kejadian' => 'location', 
    'lat' => 'latitude',
    'lng' => 'longitude',
    'tingkat_dampak' => 'severity',
    'jumlah_terdampak' => 'estimated_affected',
    'waktu_kejadian' => 'reported_at',
    'status_laporan' => 'status',
    'foto_kejadian' => 'images'
];
```

---

## 🏷️ **ENUMERATION DEFINITIONS**

### **8. Status Enumerations**

#### **Mobile App Status Values**
```php
enum ReportStatus: string {
    case PENDING = 'PENDING';        // Awaiting verification
    case VERIFIED = 'VERIFIED';      // Admin verified
    case ACTIVE = 'ACTIVE';          // Currently ongoing
    case RESOLVED = 'RESOLVED';      // Issue resolved
    case REJECTED = 'REJECTED';      // Invalid/rejected
}
```

#### **Gibran Web App Status Values**
```php
enum StatusLaporan: string {
    case MENUNGGU = 'MENUNGGU';           // Waiting for verification
    case TERVERIFIKASI = 'TERVERIFIKASI'; // Admin verified
    case AKTIF = 'AKTIF';                 // Currently active
    case SELESAI = 'SELESAI';             // Completed/resolved
    case DITOLAK = 'DITOLAK';             // Rejected by admin
}
```

#### **Cross-Platform Status Mapping**
```php
$status_mapping = [
    'PENDING' => 'MENUNGGU',
    'VERIFIED' => 'TERVERIFIKASI', 
    'ACTIVE' => 'AKTIF',
    'RESOLVED' => 'SELESAI',
    'REJECTED' => 'DITOLAK'
];
```

### **9. Severity Level Definitions**

#### **Mobile App Severity Levels**
```php
enum SeverityLevel: string {
    case LOW = 'LOW';            // Minor impact, localized
    case MEDIUM = 'MEDIUM';      // Moderate impact, some evacuation
    case HIGH = 'HIGH';          // Significant impact, widespread
    case CRITICAL = 'CRITICAL';  // Life-threatening, emergency response
}
```

#### **Gibran Web App Severity Levels**
```php
enum TingkatDampak: string {
    case RENDAH = 'RENDAH';      // Low impact level
    case SEDANG = 'SEDANG';      // Medium impact level  
    case TINGGI = 'TINGGI';      // High impact level
    case KRITIS = 'KRITIS';      // Critical impact level
}
```

#### **Cross-Platform Severity Mapping**
```php
$severity_mapping = [
    'LOW' => 'RENDAH',
    'MEDIUM' => 'SEDANG',
    'HIGH' => 'TINGGI', 
    'CRITICAL' => 'KRITIS'
];
```

### **10. Disaster Type Categories**

#### **Standardized Disaster Types (Indonesian/English)**
```php
$disaster_types = [
    'BANJIR' => 'FLOOD',
    'GEMPA_BUMI' => 'EARTHQUAKE',
    'TSUNAMI' => 'TSUNAMI',
    'GUNUNG_BERAPI' => 'VOLCANIC_ERUPTION',
    'TANAH_LONGSOR' => 'LANDSLIDE',
    'KEBAKARAN' => 'FIRE',
    'ANGIN_TOPAN' => 'HURRICANE',
    'KEKERINGAN' => 'DROUGHT',
    'WABAH_PENYAKIT' => 'DISEASE_OUTBREAK',
    'KECELAKAAN_INDUSTRI' => 'INDUSTRIAL_ACCIDENT'
];
```

---

## 🔧 **API VARIABLE DEFINITIONS**

### **11. Request Variables**

#### **Mobile API Request Structure**
```json
{
    "title": "string (required, max:255)",
    "disaster_type": "enum (required)",
    "description": "text (required, min:50)",
    "location": "string (required, max:500)",
    "latitude": "decimal (required, -90 to 90)",
    "longitude": "decimal (required, -180 to 180)", 
    "severity": "enum (required)",
    "estimated_affected": "integer (optional, min:0)",
    "images": "array (optional, max:5 files)"
}
```

#### **Gibran Web API Request Structure**
```json
{
    "judul_laporan": "string (required, max:255)",
    "jenis_bencana": "enum (required)",
    "deskripsi_kejadian": "text (required, min:50)",
    "lokasi_kejadian": "string (required, max:500)",
    "lat": "decimal (required, -90 to 90)",
    "lng": "decimal (required, -180 to 180)",
    "tingkat_dampak": "enum (required)",
    "jumlah_terdampak": "integer (optional, min:0)",
    "foto_kejadian": "file (optional, image types)"
}
```

### **12. Response Variables**

#### **Success Response Structure**
```json
{
    "success": "boolean (always true for success)",
    "message": "string (human-readable success message)",
    "data": "object (response payload)",
    "meta": {
        "timestamp": "ISO 8601 datetime",
        "version": "string (API version)",
        "request_id": "string (unique identifier)"
    }
}
```

#### **Error Response Structure**
```json
{
    "success": "boolean (always false for errors)",
    "message": "string (error description)",
    "error": {
        "code": "string (error code)",
        "type": "string (error type)",
        "details": "object (detailed error info)",
        "field_errors": "object (validation errors)"
    },
    "meta": {
        "timestamp": "ISO 8601 datetime",
        "request_id": "string (unique identifier)"
    }
}
```

---

## 📊 **DATABASE SCHEMA VARIABLES**

### **13. Enhanced disaster_reports Table**

```sql
CREATE TABLE disaster_reports (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    disaster_type VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(500) NOT NULL,
    latitude DECIMAL(10,8) NOT NULL,
    longitude DECIMAL(11,8) NOT NULL,
    severity ENUM('LOW','MEDIUM','HIGH','CRITICAL') NOT NULL,
    status ENUM('PENDING','VERIFIED','ACTIVE','RESOLVED','REJECTED') DEFAULT 'PENDING',
    estimated_affected INT DEFAULT NULL,
    verification_status ENUM('UNVERIFIED','VERIFIED','REJECTED') DEFAULT 'UNVERIFIED',
    verified_by BIGINT DEFAULT NULL,
    verified_at TIMESTAMP NULL,
    images JSON DEFAULT NULL,
    metadata JSON DEFAULT NULL,
    reported_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_user_id (user_id),
    INDEX idx_disaster_type (disaster_type),
    INDEX idx_status (status),
    INDEX idx_severity (severity),
    INDEX idx_location (latitude, longitude),
    INDEX idx_reported_at (reported_at),
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (verified_by) REFERENCES users(id) ON DELETE SET NULL
);
```

### **14. Cross-Platform Metadata Variables**

```json
{
    "source": "string (mobile|web|api)",
    "platform_specific": {
        "mobile": {
            "app_version": "string",
            "device_info": "object",
            "gps_accuracy": "decimal"
        },
        "web": {
            "browser": "string", 
            "ip_address": "string",
            "session_id": "string"
        }
    },
    "transformation_log": [
        {
            "timestamp": "ISO 8601",
            "from_format": "string",
            "to_format": "string",
            "transformer": "string"
        }
    ],
    "compatibility_flags": {
        "gibran_compatible": "boolean",
        "mobile_compatible": "boolean",
        "requires_translation": "boolean"
    }
}
```

---

## ✅ **VALIDATION RULES**

### **15. Input Validation Variables**

#### **Universal Validation Rules**
```php
$validation_rules = [
    'title' => 'required|string|max:255|min:10',
    'description' => 'required|string|min:50|max:2000',
    'location' => 'required|string|max:500',
    'latitude' => 'required|numeric|between:-90,90',
    'longitude' => 'required|numeric|between:-180,180',
    'disaster_type' => 'required|in:FLOOD,EARTHQUAKE,TSUNAMI,VOLCANIC_ERUPTION,LANDSLIDE,FIRE,HURRICANE,DROUGHT,DISEASE_OUTBREAK,INDUSTRIAL_ACCIDENT',
    'severity' => 'required|in:LOW,MEDIUM,HIGH,CRITICAL',
    'estimated_affected' => 'nullable|integer|min:0|max:1000000',
    'images' => 'nullable|array|max:5',
    'images.*' => 'image|mimes:jpeg,png,jpg,gif|max:5120'
];
```

#### **Cross-Platform Validation Mapping**
```php
$cross_platform_rules = [
    'coordinate_precision' => 8, // Decimal places for lat/lng
    'max_description_length' => 2000,
    'max_location_length' => 500,
    'max_title_length' => 255,
    'max_image_size' => '5MB',
    'max_images_count' => 5,
    'supported_image_types' => ['jpeg', 'png', 'jpg', 'gif'],
    'required_fields' => ['title', 'description', 'location', 'coordinates', 'disaster_type', 'severity'],
    'optional_fields' => ['estimated_affected', 'images', 'contact_info']
];
```

---

## 🚀 **IMPLEMENTATION NOTES**

### **Variable Usage Guidelines**

1. **Naming Conventions**: Use snake_case for database fields, camelCase for mobile API, Indonesian names for web interface
2. **Data Types**: Maintain consistent types across platforms (String→VARCHAR, Integer→INT, Decimal→DECIMAL)
3. **Null Handling**: Optional fields should have proper null handling in transformations
4. **Validation**: Apply validation rules consistently across both mobile and web platforms
5. **Localization**: Support both English (mobile) and Indonesian (web) field names and values

### **Cross-Platform Considerations**

1. **Field Mapping**: Always use the transformation arrays for consistent data mapping
2. **Status Synchronization**: Ensure status changes propagate correctly between platforms
3. **Data Integrity**: Validate data consistency during transformations
4. **Error Handling**: Provide clear error messages in appropriate language (EN/ID)
5. **Backward Compatibility**: Maintain support for existing mobile app and web dashboard functionality

---

**📝 This document serves as the definitive reference for all variable definitions, data mappings, and cross-platform integration specifications for the Astacala Rescue project.**

---

*Last Updated: July 30, 2025 | Version: 1.2 | Status: Production Ready*
