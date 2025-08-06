# 🔧 Astacala Rescue System - Troubleshooting Guide

**Version:** 1.0  
**Date:** August 4, 2025  
**System:** Cross-Platform Disaster Response Application

---

## 📋 **TROUBLESHOOTING OVERVIEW**

This guide provides comprehensive solutions for common issues across the Astacala Rescue System's three-tier architecture:

- **Backend API** (Laravel 11 with Sanctum)
- **Mobile App** (Flutter with BLoC)
- **Web Administration** (Laravel)

---

## 🚨 **CRITICAL ISSUES - IMMEDIATE ACTION REQUIRED**

### **🔴 System Down - All Services Offline**

#### **Symptoms:**

- API health check fails
- Mobile app cannot connect
- Web interface shows 500 errors
- Database connection refused

#### **Immediate Response:**

```bash
# 1. Check server status
sudo systemctl status nginx
sudo systemctl status mysql
sudo systemctl status php8.2-fpm

# 2. Restart core services
sudo systemctl restart nginx
sudo systemctl restart mysql
sudo systemctl restart php8.2-fpm

# 3. Check Laravel application
cd /var/www/astacala-rescue-api
php artisan down --message="System maintenance in progress"
php artisan up

# 4. Verify database connectivity
php artisan db:ping
```

#### **Root Cause Investigation:**

```bash
# Check system resources
free -h
df -h
top

# Review error logs
tail -f /var/log/nginx/error.log
tail -f storage/logs/laravel.log
journalctl -u mysql --since "10 minutes ago"
```

---

## 🔐 **AUTHENTICATION ISSUES**

### **Problem: Mobile App Login Fails**

#### **Symptoms:**

- Login button shows loading but never completes
- "Invalid credentials" error for valid users
- Token refresh fails

#### **Diagnosis Steps:**

```bash
# 1. Test API authentication directly
curl -X POST http://localhost:8000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123"}'

# 2. Check user exists in database
php artisan tinker
User::where('email', 'test@example.com')->first();

# 3. Verify Sanctum configuration
cat config/sanctum.php
php artisan config:cache
```

#### **Common Solutions:**

```bash
# Clear authentication cache
php artisan auth:clear-resets
php artisan cache:clear

# Regenerate application key
php artisan key:generate

# Reset user password
php artisan tinker
$user = User::where('email', 'test@example.com')->first();
$user->password = Hash::make('newpassword');
$user->save();
```

### **Problem: Cross-Platform Token Sync Issues**

#### **Symptoms:**

- User logged in on mobile but web shows logged out
- Token works on one platform but not another
- "Unauthenticated" errors after successful login

#### **Solution:**

```bash
# 1. Check token format consistency
php artisan tinker
$user = User::find(1);
$token = $user->createToken('test-token');
echo $token->plainTextToken;

# 2. Verify Sanctum guards configuration
# In config/auth.php
'guards' => [
    'web' => [
        'driver' => 'session',
        'provider' => 'users',
    ],
    'api' => [
        'driver' => 'sanctum',
        'provider' => 'users',
    ],
],

# 3. Update CORS for cross-platform requests
# In config/cors.php
'allowed_origins' => ['http://localhost:3000', 'https://yourdomain.com'],
```

---

## 📱 **MOBILE APP ISSUES**

### **Problem: App Won't Build**

#### **Symptoms:**

- Flutter build fails with dependency errors
- "Package not found" errors
- Gradle build failures on Android

#### **Solutions:**

```bash
# 1. Clean and rebuild
flutter clean
flutter pub get
flutter pub deps

# 2. Clear Flutter cache
flutter pub cache clean
flutter pub cache repair

# 3. Update dependencies
flutter pub upgrade
flutter pub outdated

# 4. Android-specific issues
cd android
./gradlew clean
cd ..
flutter build apk --debug
```

### **Problem: API Connection Issues**

#### **Symptoms:**

- Network errors in app
- Timeout exceptions
- "Connection refused" errors

#### **Debug Steps:**

```dart
// Add to ApiService for debugging
class ApiService {
  static const bool _debugMode = true;

  Future<Response> _makeRequest(String method, String endpoint, {dynamic data}) async {
    if (_debugMode) {
      print('🔍 API Request: $method ${_baseUrl}$endpoint');
      print('📤 Data: $data');
    }

    try {
      final response = await _dio.request(endpoint, data: data);

      if (_debugMode) {
        print('📥 Response: ${response.statusCode} ${response.data}');
      }

      return response;
    } catch (e) {
      if (_debugMode) {
        print('❌ API Error: $e');
      }
      rethrow;
    }
  }
}
```

#### **Configuration Check:**

```dart
// Verify API configuration in lib/services/api_service.dart
class ApiService {
  static const String _baseUrl = 'http://10.0.2.2:8000/api'; // Android emulator
  // static const String _baseUrl = 'http://localhost:8000/api'; // iOS simulator
  // static const String _baseUrl = 'https://yourdomain.com/api'; // Production
}
```

---

## 🌐 **BACKEND API ISSUES**

### **Problem: Database Connection Errors**

#### **Symptoms:**

- "SQLSTATE[HY000] [2002] Connection refused"
- "Access denied for user" errors
- Slow query performance

#### **Solutions:**

```bash
# 1. Check MySQL status
sudo systemctl status mysql
mysql -u root -p

# 2. Verify Laravel database configuration
php artisan config:clear
php artisan migrate:status

# 3. Test connection manually
mysql -h 127.0.0.1 -u astacala_user -p astacala_rescue

# 4. Reset database user permissions
mysql -u root -p
DROP USER 'astacala_user'@'localhost';
CREATE USER 'astacala_user'@'localhost' IDENTIFIED BY 'new_password';
GRANT ALL PRIVILEGES ON astacala_rescue.* TO 'astacala_user'@'localhost';
FLUSH PRIVILEGES;
```

### **Problem: API Routes Not Working**

#### **Symptoms:**

- 404 errors for existing routes
- Routes work in development but not production
- Middleware blocking requests

#### **Debug Process:**

```bash
# 1. List all routes
php artisan route:list

# 2. Clear route cache
php artisan route:clear
php artisan route:cache

# 3. Check middleware configuration
php artisan make:middleware DebugMiddleware

# 4. Test specific endpoint
curl -X GET http://localhost:8000/api/health \
  -H "Accept: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### **Problem: File Upload Failures**

#### **Symptoms:**

- 413 Request Entity Too Large
- Upload timeouts
- File not saved to storage

#### **Solutions:**

```bash
# 1. Increase PHP upload limits
# In php.ini:
upload_max_filesize = 50M
post_max_size = 50M
max_execution_time = 300

# 2. Configure Nginx
# In nginx.conf:
client_max_body_size 50M;

# 3. Check storage permissions
sudo chown -R www-data:www-data storage/app
sudo chmod -R 775 storage/app

# 4. Test upload endpoint
curl -X POST http://localhost:8000/api/v1/files/avatar \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -F "file=@test_image.jpg"
```

---

## 🖥️ **WEB INTERFACE ISSUES**

### **Problem: Admin Dashboard Not Loading**

#### **Symptoms:**

- Blank dashboard page
- JavaScript errors in console
- CSS not loading properly

#### **Solutions:**

```bash
# 1. Rebuild assets
npm install
npm run production

# 2. Clear Laravel caches
php artisan view:clear
php artisan config:clear
php artisan cache:clear

# 3. Check asset compilation
npm run dev
# Or for production:
npm run build
```

### **Problem: API Integration Errors**

#### **Symptoms:**

- Web interface can't fetch data from API
- CORS errors in browser console
- Authentication loops

#### **Debug Steps:**

```javascript
// Add to web app JavaScript for debugging
fetch('/api/test', {
  headers: {
    Authorization: 'Bearer ' + token,
    Accept: 'application/json',
    'Content-Type': 'application/json',
  },
})
  .then(response => {
    console.log('Response status:', response.status);
    return response.json();
  })
  .then(data => console.log('Data:', data))
  .catch(error => console.error('Error:', error));
```

---

## 🔧 **PERFORMANCE ISSUES**

### **Problem: Slow API Response Times**

#### **Symptoms:**

- Response times > 1000ms
- Timeouts on complex queries
- High server load

#### **Optimization Steps:**

```bash
# 1. Enable query logging
# In config/database.php:
'mysql' => [
    'driver' => 'mysql',
    // ... other config
    'options' => [
        PDO::MYSQL_ATTR_INIT_COMMAND => 'SET sql_mode="STRICT_TRANS_TABLES"',
    ],
    'dump' => [
        'dump_binary_path' => '/usr/bin',
    ],
],

# 2. Cache configuration
php artisan config:cache
php artisan route:cache
php artisan view:cache

# 3. Database optimization
php artisan migrate:status
# Add indexes for frequently queried columns

# 4. Enable OPcache
# In php.ini:
opcache.enable=1
opcache.memory_consumption=256
opcache.max_accelerated_files=20000
```

### **Problem: Memory Issues**

#### **Symptoms:**

- "Fatal error: Allowed memory size exhausted"
- Server crashes under load
- Slow response times

#### **Solutions:**

```bash
# 1. Increase PHP memory limit
# In php.ini:
memory_limit = 512M

# 2. Optimize Laravel memory usage
# In large operations, use chunk() method:
User::chunk(100, function ($users) {
    foreach ($users as $user) {
        // Process user
    }
});

# 3. Clear memory caches
php artisan cache:clear
php artisan view:clear
php artisan config:clear
```

---

## 📊 **MONITORING & DIAGNOSTICS**

### **Health Check Script**

```bash
#!/bin/bash
# save as health_check.sh

echo "🏥 Astacala Rescue System Health Check"
echo "======================================"

# API Health
echo "📡 Checking API..."
API_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8000/api/health)
if [ "$API_STATUS" = "200" ]; then
    echo "✅ API: Healthy"
else
    echo "❌ API: Failed (Status: $API_STATUS)"
fi

# Database Health
echo "🗄️ Checking Database..."
DB_STATUS=$(php artisan db:ping 2>&1)
if [[ $DB_STATUS == *"successful"* ]]; then
    echo "✅ Database: Connected"
else
    echo "❌ Database: Connection failed"
fi

# Storage Health
echo "💾 Checking Storage..."
STORAGE_SPACE=$(df -h /var/www | tail -1 | awk '{print $5}' | sed 's/%//')
if [ "$STORAGE_SPACE" -lt 80 ]; then
    echo "✅ Storage: Available (${STORAGE_SPACE}% used)"
else
    echo "⚠️ Storage: Warning (${STORAGE_SPACE}% used)"
fi

# Memory Health
echo "🧠 Checking Memory..."
MEMORY_USAGE=$(free | grep Mem | awk '{printf("%.0f", $3/$2 * 100.0)}')
if [ "$MEMORY_USAGE" -lt 80 ]; then
    echo "✅ Memory: Available (${MEMORY_USAGE}% used)"
else
    echo "⚠️ Memory: High usage (${MEMORY_USAGE}% used)"
fi

echo "======================================"
echo "Health check completed at $(date)"
```

### **Performance Monitoring**

```bash
# Create performance monitoring script
#!/bin/bash
# save as performance_monitor.sh

echo "📊 Performance Metrics"
echo "====================="

# API Response Time
echo "⏱️ API Response Time:"
curl -w "Response time: %{time_total}s\n" -s -o /dev/null http://localhost:8000/api/health

# Server Load
echo "📈 Server Load:"
uptime

# Active Connections
echo "🔗 Active Connections:"
netstat -an | grep :80 | grep ESTABLISHED | wc -l

# Database Connections
echo "🗄️ Database Connections:"
mysql -u root -p -e "SHOW STATUS LIKE 'Threads_connected';"

# Log Growth
echo "📝 Log File Sizes:"
du -sh storage/logs/*.log
```

---

## 🚨 **EMERGENCY PROCEDURES**

### **Complete System Recovery**

#### **When to Use:**

- Multiple critical failures
- Data corruption suspected
- Security breach detected

#### **Recovery Steps:**

```bash
# 1. Put system in maintenance mode
php artisan down --message="Emergency maintenance in progress"

# 2. Create emergency backup
mysqldump -u root -p astacala_rescue > emergency_backup_$(date +%Y%m%d_%H%M%S).sql

# 3. Restore from known good backup
mysql -u root -p astacala_rescue < last_known_good_backup.sql

# 4. Reset all caches
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear

# 5. Regenerate security keys
php artisan key:generate

# 6. Verify system integrity
php artisan migrate:status
php artisan db:ping

# 7. Bring system back online
php artisan up
```

### **Security Incident Response**

#### **Suspected Breach:**

```bash
# 1. Immediately revoke all API tokens
php artisan tinker
PersonalAccessToken::truncate();

# 2. Force all users to re-authenticate
# Update password_reset_tokens table
DB::table('password_reset_tokens')->truncate();

# 3. Review access logs
tail -f /var/log/nginx/access.log | grep -E "(POST|PUT|DELETE)"

# 4. Check for unusual activity
mysql -u root -p astacala_rescue
SELECT * FROM users WHERE created_at > DATE_SUB(NOW(), INTERVAL 1 HOUR);

# 5. Update all secrets
php artisan key:generate
# Update .env with new database passwords
# Regenerate JWT secrets
```

---

## 📞 **ESCALATION PROCEDURES**

### **Level 1: Self-Service (0-30 minutes)**

- Follow this troubleshooting guide
- Check system health scripts
- Review recent changes
- Clear caches and restart services

### **Level 2: Technical Team (30+ minutes)**

- Contact development team
- Provide error logs and system status
- Document steps already taken
- Prepare for remote assistance

### **Level 3: Emergency Response (Critical Issues)**

- Activate emergency procedures
- Notify all stakeholders
- Implement fallback systems
- Begin disaster recovery

---

## 📋 **TROUBLESHOOTING CHECKLIST**

### **Before Calling for Help:**

- [ ] Checked system health dashboard
- [ ] Reviewed error logs (last 30 minutes)
- [ ] Verified recent changes or deployments
- [ ] Tested basic connectivity (ping, curl)
- [ ] Cleared all caches
- [ ] Restarted affected services
- [ ] Documented exact error messages
- [ ] Noted time of first occurrence
- [ ] Identified affected user count/scope

### **Information to Provide:**

- [ ] Exact error messages and codes
- [ ] Screenshots of issues
- [ ] Steps to reproduce
- [ ] System environment details
- [ ] Recent changes made
- [ ] User impact assessment
- [ ] Logs from relevant timeframe
- [ ] Current system status

---

## 🎯 **PREVENTION STRATEGIES**

### **Proactive Monitoring**

```bash
# Set up automated monitoring (add to crontab)
# Every 5 minutes - health check
*/5 * * * * /path/to/health_check.sh >> /var/log/health_check.log

# Every hour - performance check
0 * * * * /path/to/performance_monitor.sh >> /var/log/performance.log

# Daily - comprehensive system check
0 2 * * * /path/to/comprehensive_check.sh
```

### **Regular Maintenance**

```bash
# Weekly maintenance script
#!/bin/bash
echo "🔧 Weekly Maintenance - $(date)"

# Update system packages
sudo apt update && sudo apt upgrade -y

# Clear old logs
find /var/log -name "*.log" -mtime +30 -delete
find storage/logs -name "*.log" -mtime +30 -delete

# Optimize database
mysql -u root -p astacala_rescue -e "OPTIMIZE TABLE users, disaster_reports, personal_access_tokens;"

# Clear expired tokens
php artisan sanctum:prune-expired

# Update composer dependencies
composer update --no-dev

echo "✅ Weekly maintenance completed"
```

---

**Troubleshooting Guide Version:** 1.0  
**Last Updated:** August 4, 2025  
**Emergency Contact:** [Your Emergency Contact Information]  
**Status:** Active
