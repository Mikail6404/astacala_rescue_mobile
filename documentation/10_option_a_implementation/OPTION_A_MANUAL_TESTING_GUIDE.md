# Option A Manual Testing Guide
**Date:** July 25, 2025  
**Features:** User Experience Focus Implementation

## Prerequisites ✅
- **Backend:** Laravel server running on `http://localhost:8000`
- **Frontend:** Flutter APK installed on Android device/emulator
- **Test User:** `testuser@example.com` / `password`

## 1. Riwayat (History) Feature Testing

### Backend Verification
```bash
# Test the API endpoint directly
curl -X POST http://localhost:8000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"testuser@example.com","password":"password"}'

# Use returned token to test history endpoint
curl -X GET http://localhost:8000/api/users/reports \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

**Expected Response:** HTTP 200 with user reports and statistics

### Frontend Testing Steps
1. **Login to App**
   - Open Astacala Rescue Mobile app
   - Login with: `testuser@example.com` / `password`

2. **Navigate to Account Screen**
   - Tap on "Account" tab in bottom navigation
   - Verify profile information loads

3. **Access History Feature**
   - Look for "Riwayat" button in account screen
   - Tap "Riwayat" button
   - Should navigate to history screen

4. **Verify History Screen**
   - **Statistics Cards (Top):**
     - Total Reports: Should show actual count (expected: 20)
     - Pending: Should show pending count (expected: 20)
     - Resolved: Should show resolved count (expected: 0)
     - In Progress: Should show in-progress count (expected: 0)
   
   - **Report List:**
     - Should display list of user's disaster reports
     - Each item should show: title, type, date, status, location
     - Expected reports include: "r", "f", "c", "a", "Test Mobile Integration Report", etc.

5. **Test Report Details**
   - Tap on any report in the list
   - Modal should open with full report details
   - Should show: description, coordinates, images (if any), metadata
   - Close modal with close button

6. **Test Pull-to-Refresh**
   - Pull down on the report list
   - Should trigger refresh and reload data

### Expected Behavior
- ✅ Smooth navigation to history screen
- ✅ Statistics display user-specific data (not global)
- ✅ Reports are filtered to current user only
- ✅ All UI text in Indonesian
- ✅ Loading states during API calls
- ✅ Error handling if API fails

## 2. Date Picker Localization Testing

### Registration Screen
1. **Navigate to Registration**
   - From login screen, tap "Register" or "Daftar"
   - Fill in required fields
   - Tap on "Tanggal Lahir" (Birth Date) field

2. **Test Date Picker**
   - Date picker should open
   - Should display in Indonesian locale
   - Labels should be in Indonesian:
     - Help text: "Pilih Tanggal Lahir"
     - Cancel button: "Batal"
     - Confirm button: "Pilih"
   - Date format should follow Indonesian conventions

### Edit Profile Screen  
1. **Navigate to Edit Profile**
   - From account screen, tap "Edit Profile" or similar button
   - Tap on birth date field

2. **Test Date Picker**
   - Same verification as registration screen
   - Should maintain consistent localization

### Expected Behavior
- ✅ No "MaterialLocalizations not found" errors
- ✅ Date picker displays in Indonesian
- ✅ Proper date formatting
- ✅ Consistent UI theme

## 3. User-Specific Statistics Testing

### Account Screen Statistics
1. **Before Testing History Feature**
   - Note the statistics shown in account screen
   - Should initially show global statistics

2. **After Testing History Feature**
   - Return to account screen (back navigation)
   - Statistics should now reflect user-specific data:
     - "Laporan": Should match user's total report count (20)
     - "Selesai": Should match user's resolved report count (0)

3. **Cross-Reference with History**
   - Numbers in account screen should match statistics cards in history screen
   - Both should show the same user-specific data

### Expected Behavior
- ✅ Account statistics show user-specific data (not global)
- ✅ Numbers match between account and history screens
- ✅ Loading states handled properly
- ✅ Graceful error handling

## 4. Indonesian Localization Testing

### Complete App Review
1. **Navigation Elements**
   - Bottom tabs should be in Indonesian
   - Screen titles should be in Indonesian
   - Button labels should be in Indonesian

2. **Key Screens to Check**
   - **Login/Register:** Form labels, buttons, error messages
   - **Account:** Profile fields, action buttons
   - **History:** Screen title "Riwayat Laporan", statistics labels
   - **Settings:** All menu items and options

3. **Error Messages**
   - Trigger various error conditions
   - All error messages should be in Indonesian
   - Network errors, validation errors, etc.

### Expected Behavior
- ✅ Consistent Indonesian text throughout app
- ✅ No English text in user-facing elements
- ✅ Proper Indonesian date/time formatting
- ✅ Error messages localized

## Test Results Template

### Test Execution Log
```markdown
**Date:** [Date]
**Tester:** [Name]
**Device:** [Android Version/Device]

### Feature Test Results

#### ✅ Riwayat (History) Feature
- [ ] Backend API working
- [ ] Navigation to history screen
- [ ] Statistics display correctly
- [ ] Report list shows user data
- [ ] Report details modal works
- [ ] Pull-to-refresh functional

#### ✅ Date Picker Localization  
- [ ] Registration date picker localized
- [ ] Edit profile date picker localized
- [ ] No localization errors
- [ ] Consistent Indonesian labels

#### ✅ User-Specific Statistics
- [ ] Account screen shows user stats
- [ ] Numbers match history screen
- [ ] Loading states work
- [ ] Error handling proper

#### ✅ Indonesian Localization
- [ ] All UI text in Indonesian
- [ ] Error messages localized
- [ ] Date formatting correct
- [ ] Navigation elements translated

### Issues Found
[List any issues, bugs, or unexpected behavior]

### Overall Assessment
[Pass/Fail with notes]
```

## Troubleshooting

### Common Issues
1. **"Cannot connect to API"** - Ensure Laravel backend is running on port 8000
2. **"No MaterialLocalizations found"** - Should be fixed, but restart app if occurs
3. **Statistics not updating** - Check if UserAccountCubit is properly initialized
4. **Empty history list** - Verify user has reports in database

### Verification Commands
```bash
# Check backend status
curl http://localhost:8000/api/health

# Verify user reports exist
# (Run from backend directory)
php test_user_reports.php
```

---

**Summary:** Option A implementation includes Riwayat feature, improved date picker localization, user-specific statistics, and completed Indonesian localization. All code compiles successfully and is ready for manual testing.
