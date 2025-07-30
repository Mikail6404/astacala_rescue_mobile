#!/bin/bash
# run_comprehensive_tests.sh - Comprehensive Testing Suite for Astacala Rescue Mobile
# Usage: ./run_comprehensive_tests.sh [test_type]
# Test types: unit, widget, integration, e2e, backend, all

echo "🧪 Astacala Rescue Mobile - Comprehensive Testing Suite"
echo "======================================================"
echo "Date: $(date)"
echo "Project: Disaster Response Management Application"
echo "Academic: D3 Sistem Informasi, Universitas Telkom"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Test results tracking
UNIT_TESTS_PASSED=0
WIDGET_TESTS_PASSED=0
INTEGRATION_TESTS_PASSED=0
E2E_TESTS_PASSED=0
BACKEND_TESTS_PASSED=0
TOTAL_TESTS_PASSED=0
TOTAL_TESTS_FAILED=0

# Helper functions
print_header() {
    echo -e "${BLUE}$1${NC}"
    echo "----------------------------------------"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

run_unit_tests() {
    print_header "Running Unit Tests"
    echo "Testing: Models, Services, Cubits, Utilities"
    
    cd "$(dirname "$0")"
    
    # Run Flutter unit tests
    if flutter test test/unit/ --coverage; then
        UNIT_TESTS_PASSED=1
        print_success "Unit tests passed"
    else
        print_error "Unit tests failed"
    fi
    
    echo ""
}

run_widget_tests() {
    print_header "Running Widget Tests"
    echo "Testing: Screens, Components, Navigation"
    
    cd "$(dirname "$0")"
    
    # Run Flutter widget tests
    if flutter test test/widget/ --coverage; then
        WIDGET_TESTS_PASSED=1
        print_success "Widget tests passed"
    else
        print_error "Widget tests failed"
    fi
    
    echo ""
}

run_integration_tests() {
    print_header "Running Integration Tests"
    echo "Testing: API Integration, Device Features"
    
    cd "$(dirname "$0")"
    
    # Check if backend is running
    if curl -s http://localhost:8000/api/health > /dev/null; then
        print_success "Backend server detected at localhost:8000"
        
        # Run integration tests
        if flutter test test/integration/ --coverage; then
            INTEGRATION_TESTS_PASSED=1
            print_success "Integration tests passed"
        else
            print_error "Integration tests failed"
        fi
    else
        print_warning "Backend server not running at localhost:8000"
        print_warning "Skipping integration tests"
        print_warning "Start backend with: cd ../astacala_backend/astacala-rescue-api && php artisan serve"
    fi
    
    echo ""
}

run_e2e_tests() {
    print_header "Running End-to-End Tests"
    echo "Testing: Complete User Journeys"
    
    cd "$(dirname "$0")"
    
    # Check if backend is running
    if curl -s http://localhost:8000/api/health > /dev/null; then
        print_success "Backend server detected for E2E tests"
        
        # Run E2E tests
        if flutter test integration_test/ --coverage; then
            E2E_TESTS_PASSED=1
            print_success "E2E tests passed"
        else
            print_error "E2E tests failed"
        fi
    else
        print_warning "Backend server required for E2E tests"
        print_warning "Start backend with: cd ../astacala_backend/astacala-rescue-api && php artisan serve"
    fi
    
    echo ""
}

run_backend_tests() {
    print_header "Running Backend Tests"
    echo "Testing: Laravel API Endpoints, Database Operations"
    
    # Check if we can access the backend directory
    if [ -d "../astacala_backend/astacala-rescue-api" ]; then
        cd "../astacala_backend/astacala-rescue-api"
        
        # Check if composer dependencies are installed
        if [ ! -d "vendor" ]; then
            print_warning "Installing Composer dependencies..."
            composer install
        fi
        
        # Run Laravel tests
        if php artisan test; then
            BACKEND_TESTS_PASSED=1
            print_success "Backend tests passed"
        else
            print_error "Backend tests failed"
        fi
        
        cd "$(dirname "$0")"
    else
        print_error "Backend directory not found at ../astacala_backend/astacala-rescue-api"
    fi
    
    echo ""
}

generate_coverage_report() {
    print_header "Generating Coverage Report"
    
    cd "$(dirname "$0")"
    
    # Generate LCOV coverage report
    if command -v lcov &> /dev/null; then
        lcov --list coverage/lcov.info
        genhtml coverage/lcov.info -o coverage/html
        print_success "Coverage report generated at coverage/html/index.html"
    else
        print_warning "LCOV not installed - install with: brew install lcov (macOS) or apt-get install lcov (Ubuntu)"
    fi
    
    echo ""
}

performance_benchmarks() {
    print_header "Performance Benchmarks"
    
    cd "$(dirname "$0")"
    
    # Test authentication performance
    echo "Testing authentication performance..."
    if curl -s http://localhost:8000/api/health > /dev/null; then
        # Measure API response times
        AUTH_TIME=$(curl -s -w "%{time_total}" -o /dev/null http://localhost:8000/api/health)
        echo "Health endpoint response time: ${AUTH_TIME}s"
        
        if (( $(echo "$AUTH_TIME < 1.0" | bc -l) )); then
            print_success "API response time within limits"
        else
            print_warning "API response time slow: ${AUTH_TIME}s"
        fi
    else
        print_warning "Backend not available for performance testing"
    fi
    
    echo ""
}

validate_test_setup() {
    print_header "Validating Test Environment"
    
    # Check Flutter
    if command -v flutter &> /dev/null; then
        FLUTTER_VERSION=$(flutter --version | head -n 1)
        print_success "Flutter detected: $FLUTTER_VERSION"
    else
        print_error "Flutter not found in PATH"
        exit 1
    fi
    
    # Check Dart
    if command -v dart &> /dev/null; then
        DART_VERSION=$(dart --version)
        print_success "Dart detected: $DART_VERSION"
    else
        print_error "Dart not found in PATH"
        exit 1
    fi
    
    # Check PHP (for backend tests)
    if command -v php &> /dev/null; then
        PHP_VERSION=$(php --version | head -n 1)
        print_success "PHP detected: $PHP_VERSION"
    else
        print_warning "PHP not found - backend tests will be skipped"
    fi
    
    # Check if dependencies are installed
    cd "$(dirname "$0")"
    if [ -f "pubspec.yaml" ]; then
        print_success "Flutter project detected"
        
        # Install dependencies if needed
        if [ ! -d ".dart_tool" ]; then
            print_warning "Installing Flutter dependencies..."
            flutter pub get
        fi
        
        # Generate mocks if needed
        if [ ! -f "test/unit/services/api_service_test.mocks.dart" ]; then
            print_warning "Generating test mocks..."
            dart run build_runner build
        fi
    else
        print_error "pubspec.yaml not found - run from Flutter project root"
        exit 1
    fi
    
    echo ""
}

generate_test_report() {
    print_header "Test Execution Summary"
    
    echo "Test Results:"
    echo "============="
    
    if [ $UNIT_TESTS_PASSED -eq 1 ]; then
        print_success "Unit Tests: PASSED"
        TOTAL_TESTS_PASSED=$((TOTAL_TESTS_PASSED + 1))
    else
        print_error "Unit Tests: FAILED"
        TOTAL_TESTS_FAILED=$((TOTAL_TESTS_FAILED + 1))
    fi
    
    if [ $WIDGET_TESTS_PASSED -eq 1 ]; then
        print_success "Widget Tests: PASSED"
        TOTAL_TESTS_PASSED=$((TOTAL_TESTS_PASSED + 1))
    else
        print_error "Widget Tests: FAILED"
        TOTAL_TESTS_FAILED=$((TOTAL_TESTS_FAILED + 1))
    fi
    
    if [ $INTEGRATION_TESTS_PASSED -eq 1 ]; then
        print_success "Integration Tests: PASSED"
        TOTAL_TESTS_PASSED=$((TOTAL_TESTS_PASSED + 1))
    else
        print_error "Integration Tests: FAILED/SKIPPED"
        TOTAL_TESTS_FAILED=$((TOTAL_TESTS_FAILED + 1))
    fi
    
    if [ $E2E_TESTS_PASSED -eq 1 ]; then
        print_success "E2E Tests: PASSED"
        TOTAL_TESTS_PASSED=$((TOTAL_TESTS_PASSED + 1))
    else
        print_error "E2E Tests: FAILED/SKIPPED"
        TOTAL_TESTS_FAILED=$((TOTAL_TESTS_FAILED + 1))
    fi
    
    if [ $BACKEND_TESTS_PASSED -eq 1 ]; then
        print_success "Backend Tests: PASSED"
        TOTAL_TESTS_PASSED=$((TOTAL_TESTS_PASSED + 1))
    else
        print_error "Backend Tests: FAILED/SKIPPED"
        TOTAL_TESTS_FAILED=$((TOTAL_TESTS_FAILED + 1))
    fi
    
    echo ""
    echo "Overall Results:"
    echo "================"
    echo "Tests Passed: $TOTAL_TESTS_PASSED"
    echo "Tests Failed: $TOTAL_TESTS_FAILED"
    
    if [ $TOTAL_TESTS_FAILED -eq 0 ]; then
        print_success "🎉 ALL TESTS PASSED! Project ready for academic presentation."
    else
        print_error "❌ Some tests failed. Please review and fix issues before deployment."
    fi
    
    echo ""
    echo "Next Steps:"
    echo "==========="
    echo "1. Review coverage report at coverage/html/index.html"
    echo "2. Fix any failing tests"
    echo "3. Ensure backend server is running for integration tests"
    echo "4. Document test results for academic presentation"
    echo ""
}

# Main execution logic
case "${1:-all}" in
    "unit")
        validate_test_setup
        run_unit_tests
        generate_coverage_report
        ;;
    "widget")
        validate_test_setup
        run_widget_tests
        generate_coverage_report
        ;;
    "integration")
        validate_test_setup
        run_integration_tests
        ;;
    "e2e")
        validate_test_setup
        run_e2e_tests
        ;;
    "backend")
        validate_test_setup
        run_backend_tests
        ;;
    "performance")
        validate_test_setup
        performance_benchmarks
        ;;
    "all")
        validate_test_setup
        run_unit_tests
        run_widget_tests
        run_integration_tests
        run_e2e_tests
        run_backend_tests
        generate_coverage_report
        performance_benchmarks
        generate_test_report
        ;;
    *)
        echo "Usage: $0 [unit|widget|integration|e2e|backend|performance|all]"
        echo ""
        echo "Test Types:"
        echo "  unit        - Run unit tests only"
        echo "  widget      - Run widget tests only"
        echo "  integration - Run API integration tests"
        echo "  e2e         - Run end-to-end user journey tests"
        echo "  backend     - Run Laravel backend tests"
        echo "  performance - Run performance benchmarks"
        echo "  all         - Run complete test suite (default)"
        exit 1
        ;;
esac
