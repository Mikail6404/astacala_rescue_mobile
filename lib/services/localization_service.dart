// lib/services/localization_service.dart

import 'package:flutter/material.dart';

/// Indonesian localization service for Week 7 Day 6-7 Final UI/UX Polish
/// Provides comprehensive Indonesian translations for all user-facing text
class LocalizationService {
  static const String defaultLocale = 'id'; // Indonesian as default
  static String _currentLocale = 'id';

  static String get currentLocale => _currentLocale;

  static void setLocale(String locale) {
    if (_supportedLocales.contains(locale)) {
      _currentLocale = locale;
    }
  }

  static const List<String> _supportedLocales = ['id', 'en'];

  // --- CORE APP TRANSLATIONS ---

  static const Map<String, Map<String, String>> _coreTranslations = {
    'app_name': {
      'id': 'Astacala Rescue',
      'en': 'Astacala Rescue',
    },
    'app_tagline': {
      'id': 'Sistem Pelaporan Bencana',
      'en': 'Disaster Reporting System',
    },

    // Navigation
    'nav_home': {
      'id': 'Beranda',
      'en': 'Home',
    },
    'nav_report': {
      'id': 'Lapor',
      'en': 'Report',
    },
    'nav_history': {
      'id': 'Riwayat',
      'en': 'History',
    },
    'nav_forum': {
      'id': 'Forum',
      'en': 'Forum',
    },
    'nav_profile': {
      'id': 'Profil',
      'en': 'Profile',
    },

    // Common Actions
    'action_submit': {
      'id': 'Kirim',
      'en': 'Submit',
    },
    'action_cancel': {
      'id': 'Batal',
      'en': 'Cancel',
    },
    'action_retry': {
      'id': 'Coba Lagi',
      'en': 'Retry',
    },
    'action_save': {
      'id': 'Simpan',
      'en': 'Save',
    },
    'action_edit': {
      'id': 'Edit',
      'en': 'Edit',
    },
    'action_delete': {
      'id': 'Hapus',
      'en': 'Delete',
    },
    'action_share': {
      'id': 'Bagikan',
      'en': 'Share',
    },
    'action_back': {
      'id': 'Kembali',
      'en': 'Back',
    },
    'action_next': {
      'id': 'Selanjutnya',
      'en': 'Next',
    },
    'action_previous': {
      'id': 'Sebelumnya',
      'en': 'Previous',
    },
    'action_close': {
      'id': 'Tutup',
      'en': 'Close',
    },
    'action_ok': {
      'id': 'OK',
      'en': 'OK',
    },
    'action_yes': {
      'id': 'Ya',
      'en': 'Yes',
    },
    'action_no': {
      'id': 'Tidak',
      'en': 'No',
    },
  };

  // --- DISASTER REPORTING TRANSLATIONS ---

  static const Map<String, Map<String, String>> _disasterTranslations = {
    // Disaster Types
    'disaster_earthquake': {
      'id': 'Gempa Bumi',
      'en': 'Earthquake',
    },
    'disaster_flood': {
      'id': 'Banjir',
      'en': 'Flood',
    },
    'disaster_fire': {
      'id': 'Kebakaran',
      'en': 'Fire',
    },
    'disaster_hurricane': {
      'id': 'Badai',
      'en': 'Hurricane',
    },
    'disaster_tsunami': {
      'id': 'Tsunami',
      'en': 'Tsunami',
    },
    'disaster_landslide': {
      'id': 'Tanah Longsor',
      'en': 'Landslide',
    },
    'disaster_volcano': {
      'id': 'Gunung Meletus',
      'en': 'Volcanic Eruption',
    },
    'disaster_drought': {
      'id': 'Kekeringan',
      'en': 'Drought',
    },
    'disaster_other': {
      'id': 'Lainnya',
      'en': 'Other',
    },

    // Severity Levels
    'severity_low': {
      'id': 'Rendah',
      'en': 'Low',
    },
    'severity_medium': {
      'id': 'Sedang',
      'en': 'Medium',
    },
    'severity_high': {
      'id': 'Tinggi',
      'en': 'High',
    },
    'severity_critical': {
      'id': 'Kritis',
      'en': 'Critical',
    },

    // Form Fields
    'form_disaster_type': {
      'id': 'Jenis Bencana',
      'en': 'Disaster Type',
    },
    'form_severity_level': {
      'id': 'Tingkat Keparahan',
      'en': 'Severity Level',
    },
    'form_title': {
      'id': 'Judul Laporan',
      'en': 'Report Title',
    },
    'form_description': {
      'id': 'Deskripsi',
      'en': 'Description',
    },
    'form_location': {
      'id': 'Lokasi',
      'en': 'Location',
    },
    'form_affected_people': {
      'id': 'Jumlah Orang Terdampak',
      'en': 'Number of Affected People',
    },
    'form_photos': {
      'id': 'Foto',
      'en': 'Photos',
    },

    // Form Hints
    'hint_title': {
      'id': 'Masukkan judul laporan yang jelas',
      'en': 'Enter a clear report title',
    },
    'hint_description': {
      'id': 'Jelaskan kondisi bencana secara detail',
      'en': 'Describe the disaster condition in detail',
    },
    'hint_location': {
      'id': 'Masukkan nama lokasi atau alamat',
      'en': 'Enter location name or address',
    },
    'hint_affected_people': {
      'id': 'Perkiraan jumlah orang yang terdampak',
      'en': 'Estimated number of affected people',
    },

    // Status
    'status_pending': {
      'id': 'Menunggu Verifikasi',
      'en': 'Pending Verification',
    },
    'status_verified': {
      'id': 'Terverifikasi',
      'en': 'Verified',
    },
    'status_resolved': {
      'id': 'Selesai',
      'en': 'Resolved',
    },
    'status_rejected': {
      'id': 'Ditolak',
      'en': 'Rejected',
    },
  };

  // --- ERROR AND SUCCESS MESSAGES ---

  static const Map<String, Map<String, String>> _messageTranslations = {
    // Success Messages
    'success_report_submitted': {
      'id': 'Laporan berhasil dikirim',
      'en': 'Report submitted successfully',
    },
    'success_profile_updated': {
      'id': 'Profil berhasil diperbarui',
      'en': 'Profile updated successfully',
    },
    'success_login': {
      'id': 'Berhasil masuk',
      'en': 'Login successful',
    },
    'success_logout': {
      'id': 'Berhasil keluar',
      'en': 'Logout successful',
    },

    // Error Messages
    'error_connection_failed': {
      'id': 'Koneksi gagal. Periksa koneksi internet Anda.',
      'en': 'Connection failed. Check your internet connection.',
    },
    'error_timeout': {
      'id': 'Permintaan timeout. Coba lagi.',
      'en': 'Request timeout. Please try again.',
    },
    'error_server_error': {
      'id': 'Terjadi kesalahan server. Coba lagi nanti.',
      'en': 'Server error occurred. Please try again later.',
    },
    'error_validation': {
      'id': 'Periksa input Anda dan coba lagi.',
      'en': 'Check your input and try again.',
    },
    'error_authentication': {
      'id': 'Sesi Anda telah berakhir. Silakan masuk kembali.',
      'en': 'Your session has expired. Please login again.',
    },
    'error_permission_denied': {
      'id': 'Anda tidak memiliki izin untuk melakukan tindakan ini.',
      'en': 'You don\'t have permission to perform this action.',
    },

    // Validation Messages
    'validation_required': {
      'id': 'Kolom ini wajib diisi',
      'en': 'This field is required',
    },
    'validation_min_length': {
      'id': 'Minimal {count} karakter',
      'en': 'Minimum {count} characters',
    },
    'validation_max_length': {
      'id': 'Maksimal {count} karakter',
      'en': 'Maximum {count} characters',
    },
    'validation_invalid_email': {
      'id': 'Format email tidak valid',
      'en': 'Invalid email format',
    },
    'validation_invalid_phone': {
      'id': 'Format nomor telepon tidak valid',
      'en': 'Invalid phone number format',
    },
  };

  // --- LOADING AND STATUS MESSAGES ---

  static const Map<String, Map<String, String>> _statusTranslations = {
    // Loading Messages
    'loading_submitting_report': {
      'id': 'Mengirim laporan...',
      'en': 'Submitting report...',
    },
    'loading_uploading_images': {
      'id': 'Mengunggah gambar...',
      'en': 'Uploading images...',
    },
    'loading_authenticating': {
      'id': 'Memverifikasi kredensial...',
      'en': 'Authenticating...',
    },
    'loading_loading_data': {
      'id': 'Memuat data...',
      'en': 'Loading data...',
    },
    'loading_processing': {
      'id': 'Memproses...',
      'en': 'Processing...',
    },

    // Info Messages
    'info_no_reports': {
      'id': 'Belum ada laporan',
      'en': 'No reports yet',
    },
    'info_no_connection': {
      'id': 'Tidak ada koneksi internet',
      'en': 'No internet connection',
    },
    'info_location_disabled': {
      'id': 'Layanan lokasi dinonaktifkan',
      'en': 'Location services disabled',
    },
    'info_camera_permission_required': {
      'id': 'Izin kamera diperlukan',
      'en': 'Camera permission required',
    },
  };

  // --- GUIDANCE AND HELP TEXTS ---

  static const Map<String, Map<String, String>> _guidanceTranslations = {
    // Tooltips
    'tooltip_disaster_type': {
      'id': 'Pilih jenis bencana yang sesuai dengan kondisi yang Anda laporkan',
      'en':
          'Select the disaster type that matches the condition you\'re reporting',
    },
    'tooltip_severity_level': {
      'id': 'Pilih tingkat keparahan berdasarkan dampak dan risiko yang ada',
      'en': 'Choose severity level based on impact and existing risk',
    },
    'tooltip_location': {
      'id':
          'Tap untuk menggunakan lokasi saat ini atau masukkan lokasi secara manual',
      'en': 'Tap to use current location or enter location manually',
    },
    'tooltip_photos': {
      'id': 'Tambahkan foto untuk memperkuat laporan Anda (maksimal 5 foto)',
      'en': 'Add photos to strengthen your report (maximum 5 photos)',
    },

    // Help Messages
    'help_how_to_report': {
      'id':
          'Cara melaporkan bencana: 1) Pilih jenis bencana, 2) Isi detail laporan, 3) Tambahkan foto, 4) Kirim laporan',
      'en':
          'How to report disaster: 1) Select disaster type, 2) Fill report details, 3) Add photos, 4) Submit report',
    },
    'help_emergency_contacts': {
      'id':
          'Kontak darurat: Polisi (110), Pemadam Kebakaran (113), Ambulans (118), SAR (115)',
      'en':
          'Emergency contacts: Police (110), Fire Department (113), Ambulance (118), SAR (115)',
    },
    'help_safety_tips': {
      'id':
          'Tips keselamatan: Tetap tenang, jauhi area berbahaya, ikuti instruksi petugas',
      'en':
          'Safety tips: Stay calm, avoid dangerous areas, follow official instructions',
    },
  };

  // --- MAIN TRANSLATION FUNCTION ---

  /// Get translated text for a given key
  static String getText(String key, {String? locale}) {
    final targetLocale = locale ?? _currentLocale;

    // Search in all translation maps
    final allTranslations = <String, Map<String, String>>{
      ..._coreTranslations,
      ..._disasterTranslations,
      ..._messageTranslations,
      ..._statusTranslations,
      ..._guidanceTranslations,
    };

    final translation = allTranslations[key];
    if (translation != null) {
      return translation[targetLocale] ?? translation['en'] ?? key;
    }

    return key; // Return key as fallback
  }

  /// Get translated text with parameters
  static String getTextWithParams(String key, Map<String, dynamic> params,
      {String? locale}) {
    String text = getText(key, locale: locale);

    params.forEach((paramKey, paramValue) {
      text = text.replaceAll('{$paramKey}', paramValue.toString());
    });

    return text;
  }

  /// Get all disaster types in current locale
  static List<Map<String, String>> getDisasterTypes({String? locale}) {
    final targetLocale = locale ?? _currentLocale;
    return [
      {
        'key': 'earthquake',
        'label': getText('disaster_earthquake', locale: targetLocale)
      },
      {
        'key': 'flood',
        'label': getText('disaster_flood', locale: targetLocale)
      },
      {'key': 'fire', 'label': getText('disaster_fire', locale: targetLocale)},
      {
        'key': 'hurricane',
        'label': getText('disaster_hurricane', locale: targetLocale)
      },
      {
        'key': 'tsunami',
        'label': getText('disaster_tsunami', locale: targetLocale)
      },
      {
        'key': 'landslide',
        'label': getText('disaster_landslide', locale: targetLocale)
      },
      {
        'key': 'volcano',
        'label': getText('disaster_volcano', locale: targetLocale)
      },
      {
        'key': 'drought',
        'label': getText('disaster_drought', locale: targetLocale)
      },
      {
        'key': 'other',
        'label': getText('disaster_other', locale: targetLocale)
      },
    ];
  }

  /// Get all severity levels in current locale
  static List<Map<String, String>> getSeverityLevels({String? locale}) {
    final targetLocale = locale ?? _currentLocale;
    return [
      {'key': 'low', 'label': getText('severity_low', locale: targetLocale)},
      {
        'key': 'medium',
        'label': getText('severity_medium', locale: targetLocale)
      },
      {'key': 'high', 'label': getText('severity_high', locale: targetLocale)},
      {
        'key': 'critical',
        'label': getText('severity_critical', locale: targetLocale)
      },
    ];
  }

  /// Check if locale is supported
  static bool isLocaleSupported(String locale) {
    return _supportedLocales.contains(locale);
  }

  /// Get list of supported locales
  static List<String> getSupportedLocales() {
    return List.from(_supportedLocales);
  }

  /// Get locale display name
  static String getLocaleDisplayName(String locale) {
    switch (locale) {
      case 'id':
        return 'Bahasa Indonesia';
      case 'en':
        return 'English';
      default:
        return locale;
    }
  }

  // --- UTILITY METHODS ---

  /// Format number for display (Indonesian uses dot as thousand separator)
  static String formatNumber(int number, {String? locale}) {
    final targetLocale = locale ?? _currentLocale;
    if (targetLocale == 'id') {
      // Indonesian number format: 1.000.000
      return number.toString().replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match match) => '${match[1]}.',
          );
    } else {
      // English number format: 1,000,000
      return number.toString().replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match match) => '${match[1]},',
          );
    }
  }

  /// Format date for display
  static String formatDate(DateTime date, {String? locale}) {
    final targetLocale = locale ?? _currentLocale;
    if (targetLocale == 'id') {
      // Indonesian date format: 15 Agustus 2025
      final months = [
        'Januari',
        'Februari',
        'Maret',
        'April',
        'Mei',
        'Juni',
        'Juli',
        'Agustus',
        'September',
        'Oktober',
        'November',
        'Desember'
      ];
      return '${date.day} ${months[date.month - 1]} ${date.year}';
    } else {
      // English date format: August 15, 2025
      final months = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December'
      ];
      return '${months[date.month - 1]} ${date.day}, ${date.year}';
    }
  }

  /// Format time for display
  static String formatTime(DateTime time, {String? locale}) {
    final targetLocale = locale ?? _currentLocale;
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');

    if (targetLocale == 'id') {
      return '$hour:$minute WIB';
    } else {
      final period = time.hour >= 12 ? 'PM' : 'AM';
      final displayHour = time.hour > 12 ? time.hour - 12 : time.hour;
      return '${displayHour.toString().padLeft(2, '0')}:$minute $period';
    }
  }

  /// Get direction text for text direction
  static TextDirection getTextDirection(String? locale) {
    // Indonesian and English both use left-to-right
    return TextDirection.ltr;
  }
}
