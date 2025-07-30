# run_comprehensive_tests.ps1 - Comprehensive Testing Suite for Astacala Rescue Mobile
# Usage: .\run_comprehensive_tests.ps1 [test_type]
# Test types: unit, widget, integration, e2e, backend, all

param(
    [string]$TestType = "all"
)

Write-Host "🧪 Astacala Rescue Mobile - Comprehensive Testing Suite" -ForegroundColor Blue
Write-Host "======================================================" -ForegroundColor Blue
Write-Host "Date: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Host "Project: Disaster Response Management Application"
Write-Host "Academic: D3 Sistem Informasi, Universitas Telkom"
Write-Host ""

# Test results tracking
$Script:UnitTestsPassed = $false
$Script:WidgetTestsPassed = $false
$Script:IntegrationTestsPassed = $false
$Script:E2ETestsPassed = $false
$Script:BackendTestsPassed = $false

function Write-Success {
    param([string]$Message)
    Write-Host "✅ $Message" -ForegroundColor Green
}

function Write-Error {
    param([string]$Message)
    Write-Host "❌ $Message" -ForegroundColor Red
}

function Write-Warning {
    param([string]$Message)
    Write-Host "⚠️  $Message" -ForegroundColor Yellow
}

function Write-Header {
    param([string]$Message)
    Write-Host $Message -ForegroundColor Cyan
    Write-Host "----------------------------------------" -ForegroundColor Cyan
}

function Test-BackendServer {
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:8000/api/health" -Method GET -TimeoutSec 5 -ErrorAction Stop
        return $response.StatusCode -eq 200
    }
    catch {
        return $false
    }
}

function Run-UnitTests {
    Write-Header "Running Unit Tests"
    Write-Host "Testing: Models, Services, Cubits, Utilities"
    
    try {
        $result = flutter test test/unit/ --coverage
        if ($LASTEXITCODE -eq 0) {
            $Script:UnitTestsPassed = $true
            Write-Success "Unit tests passed"
        } else {
            Write-Error "Unit tests failed"
        }
    }
    catch {
        Write-Error "Error running unit tests: $_"
    }
    
    Write-Host ""
}

function Run-WidgetTests {
    Write-Header "Running Widget Tests"
    Write-Host "Testing: Screens, Components, Navigation"
    
    try {
        $result = flutter test test/widget/ --coverage
        if ($LASTEXITCODE -eq 0) {
            $Script:WidgetTestsPassed = $true
            Write-Success "Widget tests passed"
        } else {
            Write-Error "Widget tests failed"
        }
    }
    catch {
        Write-Error "Error running widget tests: $_"
    }
    
    Write-Host ""
}

function Run-IntegrationTests {
    Write-Header "Running Integration Tests"
    Write-Host "Testing: API Integration, Device Features"
    
    if (Test-BackendServer) {
        Write-Success "Backend server detected at localhost:8000"
        
        try {
            $result = flutter test test/integration/ --coverage
            if ($LASTEXITCODE -eq 0) {
                $Script:IntegrationTestsPassed = $true
                Write-Success "Integration tests passed"
            } else {
                Write-Error "Integration tests failed"
            }
        }
        catch {
            Write-Error "Error running integration tests: $_"
        }
    } else {
        Write-Warning "Backend server not running at localhost:8000"
        Write-Warning "Skipping integration tests"
        Write-Warning "Start backend with: cd ..\astacala_backend\astacala-rescue-api && php artisan serve"
    }
    
    Write-Host ""
}

function Run-E2ETests {
    Write-Header "Running End-to-End Tests"
    Write-Host "Testing: Complete User Journeys"
    
    if (Test-BackendServer) {
        Write-Success "Backend server detected for E2E tests"
        
        try {
            $result = flutter test integration_test/ --coverage
            if ($LASTEXITCODE -eq 0) {
                $Script:E2ETestsPassed = $true
                Write-Success "E2E tests passed"
            } else {
                Write-Error "E2E tests failed"
            }
        }
        catch {
            Write-Error "Error running E2E tests: $_"
        }
    } else {
        Write-Warning "Backend server required for E2E tests"
        Write-Warning "Start backend with: cd ..\astacala_backend\astacala-rescue-api && php artisan serve"
    }
    
    Write-Host ""
}

function Run-BackendTests {
    Write-Header "Running Backend Tests"
    Write-Host "Testing: Laravel API Endpoints, Database Operations"
    
    $backendPath = "..\astacala_backend\astacala-rescue-api"
    
    if (Test-Path $backendPath) {
        Push-Location $backendPath
        
        try {
            # Check if vendor directory exists
            if (!(Test-Path "vendor")) {
                Write-Warning "Installing Composer dependencies..."
                composer install
            }
            
            # Run Laravel tests
            $result = php artisan test
            if ($LASTEXITCODE -eq 0) {
                $Script:BackendTestsPassed = $true
                Write-Success "Backend tests passed"
            } else {
                Write-Error "Backend tests failed"
            }
        }
        catch {
            Write-Error "Error running backend tests: $_"
        }
        finally {
            Pop-Location
        }
    } else {
        Write-Error "Backend directory not found at $backendPath"
    }
    
    Write-Host ""
}

function Generate-CoverageReport {
    Write-Header "Generating Coverage Report"
    
    if (Test-Path "coverage\lcov.info") {
        # Check if lcov is available (requires WSL or manual installation)
        try {
            $result = lcov --list coverage\lcov.info 2>$null
            if ($LASTEXITCODE -eq 0) {
                genhtml coverage\lcov.info -o coverage\html
                Write-Success "Coverage report generated at coverage\html\index.html"
            } else {
                Write-Warning "LCOV not available - install via WSL or manually"
            }
        }
        catch {
            Write-Warning "LCOV not available for coverage report generation"
        }
    } else {
        Write-Warning "No coverage data found - run tests with --coverage flag"
    }
    
    Write-Host ""
}

function Test-PerformanceBenchmarks {
    Write-Header "Performance Benchmarks"
    
    if (Test-BackendServer) {
        Write-Host "Testing authentication performance..."
        
        try {
            $stopwatch = [System.Diagnostics.Stopwatch]::StartNew()
            $response = Invoke-WebRequest -Uri "http://localhost:8000/api/health" -Method GET -TimeoutSec 5
            $stopwatch.Stop()
            
            $responseTime = $stopwatch.ElapsedMilliseconds
            Write-Host "Health endpoint response time: ${responseTime}ms"
            
            if ($responseTime -lt 1000) {
                Write-Success "API response time within limits"
            } else {
                Write-Warning "API response time slow: ${responseTime}ms"
            }
        }
        catch {
            Write-Warning "Could not measure API performance: $_"
        }
    } else {
        Write-Warning "Backend not available for performance testing"
    }
    
    Write-Host ""
}

function Test-Environment {
    Write-Header "Validating Test Environment"
    
    # Check Flutter
    try {
        $flutterVersion = flutter --version 2>$null | Select-Object -First 1
        if ($LASTEXITCODE -eq 0) {
            Write-Success "Flutter detected: $flutterVersion"
        } else {
            Write-Error "Flutter not found in PATH"
            exit 1
        }
    }
    catch {
        Write-Error "Flutter not found in PATH"
        exit 1
    }
    
    # Check Dart
    try {
        $dartVersion = dart --version 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Success "Dart detected: $dartVersion"
        } else {
            Write-Error "Dart not found in PATH"
            exit 1
        }
    }
    catch {
        Write-Error "Dart not found in PATH"
        exit 1
    }
    
    # Check PHP (for backend tests)
    try {
        $phpVersion = php --version 2>$null | Select-Object -First 1
        if ($LASTEXITCODE -eq 0) {
            Write-Success "PHP detected: $phpVersion"
        } else {
            Write-Warning "PHP not found - backend tests will be skipped"
        }
    }
    catch {
        Write-Warning "PHP not found - backend tests will be skipped"
    }
    
    # Check if this is a Flutter project
    if (Test-Path "pubspec.yaml") {
        Write-Success "Flutter project detected"
        
        # Install dependencies if needed
        if (!(Test-Path ".dart_tool")) {
            Write-Warning "Installing Flutter dependencies..."
            flutter pub get
        }
        
        # Generate mocks if needed
        if (!(Test-Path "test\unit\services\api_service_test.mocks.dart")) {
            Write-Warning "Generating test mocks..."
            dart run build_runner build
        }
    } else {
        Write-Error "pubspec.yaml not found - run from Flutter project root"
        exit 1
    }
    
    Write-Host ""
}

function Generate-TestReport {
    Write-Header "Test Execution Summary"
    
    $totalPassed = 0
    $totalFailed = 0
    
    Write-Host "Test Results:"
    Write-Host "============="
    
    if ($Script:UnitTestsPassed) {
        Write-Success "Unit Tests: PASSED"
        $totalPassed++
    } else {
        Write-Error "Unit Tests: FAILED"
        $totalFailed++
    }
    
    if ($Script:WidgetTestsPassed) {
        Write-Success "Widget Tests: PASSED"
        $totalPassed++
    } else {
        Write-Error "Widget Tests: FAILED"
        $totalFailed++
    }
    
    if ($Script:IntegrationTestsPassed) {
        Write-Success "Integration Tests: PASSED"
        $totalPassed++
    } else {
        Write-Error "Integration Tests: FAILED/SKIPPED"
        $totalFailed++
    }
    
    if ($Script:E2ETestsPassed) {
        Write-Success "E2E Tests: PASSED"
        $totalPassed++
    } else {
        Write-Error "E2E Tests: FAILED/SKIPPED"
        $totalFailed++
    }
    
    if ($Script:BackendTestsPassed) {
        Write-Success "Backend Tests: PASSED"
        $totalPassed++
    } else {
        Write-Error "Backend Tests: FAILED/SKIPPED"
        $totalFailed++
    }
    
    Write-Host ""
    Write-Host "Overall Results:"
    Write-Host "================"
    Write-Host "Tests Passed: $totalPassed"
    Write-Host "Tests Failed: $totalFailed"
    
    if ($totalFailed -eq 0) {
        Write-Success "🎉 ALL TESTS PASSED! Project ready for academic presentation."
    } else {
        Write-Error "❌ Some tests failed. Please review and fix issues before deployment."
    }
    
    Write-Host ""
    Write-Host "Next Steps:"
    Write-Host "==========="
    Write-Host "1. Review coverage report at coverage\html\index.html"
    Write-Host "2. Fix any failing tests"
    Write-Host "3. Ensure backend server is running for integration tests"
    Write-Host "4. Document test results for academic presentation"
    Write-Host ""
}

# Main execution logic
switch ($TestType) {
    "unit" {
        Test-Environment
        Run-UnitTests
        Generate-CoverageReport
    }
    "widget" {
        Test-Environment
        Run-WidgetTests
        Generate-CoverageReport
    }
    "integration" {
        Test-Environment
        Run-IntegrationTests
    }
    "e2e" {
        Test-Environment
        Run-E2ETests
    }
    "backend" {
        Test-Environment
        Run-BackendTests
    }
    "performance" {
        Test-Environment
        Test-PerformanceBenchmarks
    }
    "all" {
        Test-Environment
        Run-UnitTests
        Run-WidgetTests
        Run-IntegrationTests
        Run-E2ETests
        Run-BackendTests
        Generate-CoverageReport
        Test-PerformanceBenchmarks
        Generate-TestReport
    }
    default {
        Write-Host "Usage: .\run_comprehensive_tests.ps1 [unit|widget|integration|e2e|backend|performance|all]"
        Write-Host ""
        Write-Host "Test Types:"
        Write-Host "  unit        - Run unit tests only"
        Write-Host "  widget      - Run widget tests only"
        Write-Host "  integration - Run API integration tests"
        Write-Host "  e2e         - Run end-to-end user journey tests"
        Write-Host "  backend     - Run Laravel backend tests"
        Write-Host "  performance - Run performance benchmarks"
        Write-Host "  all         - Run complete test suite (default)"
        exit 1
    }
}
