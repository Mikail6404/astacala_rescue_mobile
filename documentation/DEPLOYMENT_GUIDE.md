# 🚀 Astacala Rescue System - Deployment Guide

**Version:** 1.0  
**Date:** August 4, 2025  
**Environment:** Production Ready

---

## 📋 **DEPLOYMENT OVERVIEW**

The Astacala Rescue System is a comprehensive cross-platform disaster response management system consisting of three integrated components:

1. **Backend API** (Laravel 11) - Unified data and authentication service
2. **Mobile App** (Flutter) - Volunteer field operations
3. **Web Administration** (Laravel) - Command center management

---

## 🛠️ **SYSTEM REQUIREMENTS**

### **Server Requirements**

- **Operating System:** Ubuntu 20.04+ / CentOS 8+ / Windows Server 2019+
- **PHP:** Version 8.2 or higher
- **Database:** MySQL 8.0+ or PostgreSQL 13+
- **Web Server:** Apache 2.4+ / Nginx 1.18+
- **Node.js:** Version 18+ (for build tools)
- **Memory:** Minimum 4GB RAM, Recommended 8GB+
- **Storage:** Minimum 20GB, Recommended 50GB+

### **Development Tools**

- **Flutter SDK:** Version 3.10+
- **Dart SDK:** Version 3.0+
- **Composer:** Latest version
- **Git:** Latest version

---

## 📦 **BACKEND API DEPLOYMENT**

### **Step 1: Server Preparation**

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install PHP 8.2 and extensions
sudo apt install php8.2 php8.2-fpm php8.2-mysql php8.2-xml php8.2-curl php8.2-mbstring php8.2-zip php8.2-gd

# Install Composer
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer

# Install MySQL
sudo apt install mysql-server-8.0
```

### **Step 2: Application Setup**

```bash
# Clone repository
git clone <repository-url> astacala-rescue-api
cd astacala-rescue-api

# Install dependencies
composer install --optimize-autoloader --no-dev

# Environment configuration
cp .env.example .env
php artisan key:generate
```

### **Step 3: Database Configuration**

```bash
# Create database
mysql -u root -p
CREATE DATABASE astacala_rescue;
CREATE USER 'astacala_user'@'localhost' IDENTIFIED BY 'secure_password';
GRANT ALL PRIVILEGES ON astacala_rescue.* TO 'astacala_user'@'localhost';
FLUSH PRIVILEGES;
EXIT;

# Configure .env file
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=astacala_rescue
DB_USERNAME=astacala_user
DB_PASSWORD=secure_password

# Run migrations
php artisan migrate
php artisan db:seed
```

### **Step 4: Laravel Optimization**

```bash
# Cache configuration
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Set permissions
sudo chown -R www-data:www-data storage bootstrap/cache
sudo chmod -R 775 storage bootstrap/cache
```

### **Step 5: Web Server Configuration**

#### **Nginx Configuration**

```nginx
server {
    listen 80;
    server_name yourdomain.com;
    root /var/www/astacala-rescue-api/public;

    add_header X-Frame-Options "SAMEORIGIN";
    add_header X-Content-Type-Options "nosniff";

    index index.php;

    charset utf-8;

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    location = /favicon.ico { access_log off; log_not_found off; }
    location = /robots.txt  { access_log off; log_not_found off; }

    error_page 404 /index.php;

    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php8.2-fpm.sock;
        fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.(?!well-known).* {
        deny all;
    }
}
```

---

## 📱 **MOBILE APP DEPLOYMENT**

### **Step 1: Flutter Setup**

```bash
# Install Flutter
git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:`pwd`/flutter/bin"

# Verify installation
flutter doctor
```

### **Step 2: App Configuration**

```bash
# Clone mobile app
git clone <mobile-repository-url> astacala-rescue-mobile
cd astacala-rescue-mobile

# Install dependencies
flutter pub get

# Configure API endpoint
# Edit lib/services/api_service.dart
# Update baseUrl to point to production server
```

### **Step 3: Build for Production**

#### **Android APK**

```bash
# Build release APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

#### **iOS App**

```bash
# Build for iOS (requires macOS and Xcode)
flutter build ios --release
```

---

## 🌐 **WEB ADMINISTRATION DEPLOYMENT**

### **Step 1: Web App Setup**

```bash
# Clone web application
git clone <web-repository-url> astacala-rescue-web
cd astacala-rescue-web

# Install dependencies
composer install --optimize-autoloader --no-dev
npm install && npm run production

# Environment configuration
cp .env.example .env
php artisan key:generate
```

### **Step 2: Configure API Integration**

```php
// .env configuration
API_BASE_URL=https://yourdomain.com/api
API_TIMEOUT=30
```

---

## 🔒 **SECURITY CONFIGURATION**

### **SSL/HTTPS Setup**

```bash
# Install Certbot for Let's Encrypt
sudo apt install certbot python3-certbot-nginx

# Obtain SSL certificate
sudo certbot --nginx -d yourdomain.com

# Auto-renewal
sudo crontab -e
# Add: 0 12 * * * /usr/bin/certbot renew --quiet
```

### **Firewall Configuration**

```bash
# Configure UFW
sudo ufw allow 22    # SSH
sudo ufw allow 80    # HTTP
sudo ufw allow 443   # HTTPS
sudo ufw enable
```

### **Laravel Security**

```bash
# Generate application key
php artisan key:generate

# Configure session security
SESSION_SECURE_COOKIE=true
SESSION_HTTP_ONLY=true
SESSION_SAME_SITE=strict
```

---

## 📊 **MONITORING & MAINTENANCE**

### **Health Checks**

```bash
# API health check
curl https://yourdomain.com/api/health

# Database connection test
php artisan db:ping

# Cache status
php artisan cache:clear
php artisan config:clear
```

### **Log Management**

```bash
# Laravel logs
tail -f storage/logs/laravel.log

# Nginx logs
tail -f /var/log/nginx/access.log
tail -f /var/log/nginx/error.log

# System logs
journalctl -u nginx
journalctl -u mysql
```

### **Backup Procedures**

```bash
# Database backup
mysqldump -u astacala_user -p astacala_rescue > backup_$(date +%Y%m%d).sql

# File backup
tar -czf app_backup_$(date +%Y%m%d).tar.gz /var/www/astacala-rescue-api

# Automated backup script
# Add to crontab: 0 2 * * * /path/to/backup_script.sh
```

---

## 🚀 **PRODUCTION DEPLOYMENT CHECKLIST**

### **Pre-Deployment**

- [ ] Server requirements verified
- [ ] Domain and SSL configured
- [ ] Database credentials secured
- [ ] API endpoints tested
- [ ] Mobile app configured for production API
- [ ] Web admin interface configured

### **Deployment Steps**

- [ ] Backend API deployed and tested
- [ ] Database migrated and seeded
- [ ] Mobile app built and distributed
- [ ] Web interface deployed
- [ ] Cross-platform authentication verified
- [ ] All endpoints secured with authentication

### **Post-Deployment**

- [ ] Health checks passing
- [ ] Monitoring configured
- [ ] Backup procedures in place
- [ ] Documentation updated
- [ ] Team access configured
- [ ] Performance optimized

---

## 📞 **SUPPORT & TROUBLESHOOTING**

### **Common Issues**

#### **Database Connection Errors**

```bash
# Check MySQL status
sudo systemctl status mysql

# Test connection
mysql -u astacala_user -p astacala_rescue

# Check Laravel configuration
php artisan config:cache
```

#### **Permission Issues**

```bash
# Fix Laravel permissions
sudo chown -R www-data:www-data storage bootstrap/cache
sudo chmod -R 775 storage bootstrap/cache
```

#### **API Authentication Issues**

```bash
# Clear authentication cache
php artisan auth:clear-resets
php artisan cache:clear

# Regenerate application key
php artisan key:generate
```

### **Performance Optimization**

```bash
# Enable OPcache
echo "opcache.enable=1" >> /etc/php/8.2/fpm/php.ini

# Optimize Composer autoloader
composer dump-autoload --optimize

# Laravel optimizations
php artisan optimize
```

---

## 📋 **MAINTENANCE SCHEDULE**

### **Daily**

- Monitor system health and logs
- Check API response times
- Verify backup completion

### **Weekly**

- Review security logs
- Update system packages
- Performance analysis

### **Monthly**

- Security audit
- Database optimization
- Backup verification
- Documentation updates

---

## 🎯 **DEPLOYMENT SUCCESS CRITERIA**

✅ **API Backend**

- Health endpoint responding (200 OK)
- Authentication working across platforms
- Database connectivity verified
- All routes secured and functional

✅ **Mobile Application**

- App connects to production API
- Authentication flow working
- Core features operational
- Performance meets targets

✅ **Web Administration**

- Admin interface accessible
- API integration functional
- User management working
- Reports and analytics available

✅ **Cross-Platform Integration**

- Data synchronization working
- Real-time features operational
- Security standards met
- Performance benchmarks achieved

---

**Deployment Guide Version:** 1.0  
**Last Updated:** August 4, 2025  
**Status:** Production Ready
