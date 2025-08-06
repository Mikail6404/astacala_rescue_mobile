// lib/services/accessibility_service.dart

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

/// Accessibility service for Week 7 Day 6-7 Final UI/UX Polish
/// Provides comprehensive accessibility features for screen readers, keyboard navigation, and assistive technologies
class AccessibilityService {
  // --- SEMANTIC LABELS ---

  /// Semantic labels for disaster types in Indonesian and English
  static const Map<String, Map<String, String>> disasterTypeLabels = {
    'earthquake': {
      'en': 'Earthquake disaster type',
      'id': 'Jenis bencana gempa bumi',
    },
    'flood': {
      'en': 'Flood disaster type',
      'id': 'Jenis bencana banjir',
    },
    'fire': {
      'en': 'Fire disaster type',
      'id': 'Jenis bencana kebakaran',
    },
    'hurricane': {
      'en': 'Hurricane disaster type',
      'id': 'Jenis bencana badai',
    },
    'tsunami': {
      'en': 'Tsunami disaster type',
      'id': 'Jenis bencana tsunami',
    },
    'landslide': {
      'en': 'Landslide disaster type',
      'id': 'Jenis bencana tanah longsor',
    },
    'volcano': {
      'en': 'Volcanic eruption disaster type',
      'id': 'Jenis bencana gunung meletus',
    },
    'drought': {
      'en': 'Drought disaster type',
      'id': 'Jenis bencana kekeringan',
    },
    'other': {
      'en': 'Other disaster type',
      'id': 'Jenis bencana lainnya',
    },
  };

  /// Semantic labels for severity levels
  static const Map<String, Map<String, String>> severityLevelLabels = {
    'low': {
      'en': 'Low severity level',
      'id': 'Tingkat keparahan rendah',
    },
    'medium': {
      'en': 'Medium severity level',
      'id': 'Tingkat keparahan sedang',
    },
    'high': {
      'en': 'High severity level',
      'id': 'Tingkat keparahan tinggi',
    },
    'critical': {
      'en': 'Critical severity level',
      'id': 'Tingkat keparahan kritis',
    },
  };

  /// Action button labels for screen readers
  static const Map<String, Map<String, String>> actionLabels = {
    'submit_report': {
      'en': 'Submit disaster report button',
      'id': 'Tombol kirim laporan bencana',
    },
    'upload_photo': {
      'en': 'Upload photo button',
      'id': 'Tombol unggah foto',
    },
    'current_location': {
      'en': 'Use current location button',
      'id': 'Tombol gunakan lokasi saat ini',
    },
    'emergency_call': {
      'en': 'Emergency call button',
      'id': 'Tombol panggilan darurat',
    },
    'retry_action': {
      'en': 'Retry action button',
      'id': 'Tombol coba lagi',
    },
    'cancel_action': {
      'en': 'Cancel action button',
      'id': 'Tombol batal',
    },
  };

  /// Form field labels for accessibility
  static const Map<String, Map<String, String>> formFieldLabels = {
    'disaster_title': {
      'en': 'Disaster report title field',
      'id': 'Kolom judul laporan bencana',
    },
    'disaster_description': {
      'en': 'Disaster description field',
      'id': 'Kolom deskripsi bencana',
    },
    'location_name': {
      'en': 'Location name field',
      'id': 'Kolom nama lokasi',
    },
    'affected_people': {
      'en': 'Number of affected people field',
      'id': 'Kolom jumlah orang terdampak',
    },
  };

  // --- CONTRAST VALIDATION ---

  /// Validates color contrast ratios for accessibility compliance
  static bool validateContrast(Color foreground, Color background) {
    final foregroundLuminance = foreground.computeLuminance();
    final backgroundLuminance = background.computeLuminance();

    final lighterLuminance = foregroundLuminance > backgroundLuminance
        ? foregroundLuminance
        : backgroundLuminance;
    final darkerLuminance = foregroundLuminance > backgroundLuminance
        ? backgroundLuminance
        : foregroundLuminance;

    final contrastRatio = (lighterLuminance + 0.05) / (darkerLuminance + 0.05);

    // WCAG AA compliance requires 4.5:1 for normal text, 3:1 for large text
    return contrastRatio >= 4.5;
  }

  /// Get accessible color pair that meets contrast requirements
  static Map<String, Color> getAccessibleColorPair(
      Color preferredForeground, Color preferredBackground) {
    if (validateContrast(preferredForeground, preferredBackground)) {
      return {
        'foreground': preferredForeground,
        'background': preferredBackground,
      };
    }

    // If contrast is insufficient, provide high-contrast alternatives
    final backgroundLuminance = preferredBackground.computeLuminance();
    if (backgroundLuminance > 0.5) {
      // Light background, use dark text
      return {
        'foreground': const Color(0xFF1A202C),
        'background': preferredBackground,
      };
    } else {
      // Dark background, use light text
      return {
        'foreground': const Color(0xFFFFFFFF),
        'background': preferredBackground,
      };
    }
  }

  // --- SEMANTIC WIDGETS ---

  /// Creates an accessible button with proper semantics
  static Widget createAccessibleButton({
    required String labelKey,
    required VoidCallback onPressed,
    required Widget child,
    String? hint,
    String locale = 'en',
    bool isEnabled = true,
  }) {
    final label = actionLabels[labelKey]?[locale] ??
        actionLabels[labelKey]?['en'] ??
        'Button';

    return Semantics(
      label: label,
      hint: hint,
      button: true,
      enabled: isEnabled,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        child: child,
      ),
    );
  }

  /// Creates an accessible text field with proper semantics
  static Widget createAccessibleTextField({
    required String labelKey,
    required TextEditingController controller,
    String? hint,
    String locale = 'en',
    TextInputType? keyboardType,
    int? maxLines,
    bool isRequired = false,
    String? errorText,
  }) {
    final label = formFieldLabels[labelKey]?[locale] ??
        formFieldLabels[labelKey]?['en'] ??
        'Input field';
    final accessibilityHint = hint ?? 'Enter ${label.toLowerCase()}';

    return Semantics(
      label: label,
      hint: accessibilityHint,
      textField: true,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          errorText: errorText,
          suffixText: isRequired ? '*' : null,
        ),
        validator: isRequired
            ? (value) {
                if (value == null || value.isEmpty) {
                  return 'This field is required';
                }
                return null;
              }
            : null,
      ),
    );
  }

  /// Creates an accessible dropdown with proper semantics
  static Widget createAccessibleDropdown<T>({
    required String labelKey,
    required T? value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
    required String Function(T) itemLabelBuilder,
    String locale = 'en',
    bool isEnabled = true,
  }) {
    final label = formFieldLabels[labelKey]?[locale] ??
        formFieldLabels[labelKey]?['en'] ??
        'Dropdown';

    return Semantics(
      label: label,
      hint: 'Select from list',
      button: true,
      enabled: isEnabled,
      child: DropdownButtonFormField<T>(
        value: value,
        items: items
            .map((item) => DropdownMenuItem<T>(
                  value: item,
                  child: Text(itemLabelBuilder(item)),
                ))
            .toList(),
        onChanged: isEnabled ? onChanged : null,
        decoration: InputDecoration(
          labelText: label,
        ),
      ),
    );
  }

  // --- SCREEN READER ANNOUNCEMENTS ---

  /// Announces important messages to screen readers
  static void announceToScreenReader(String message, {String locale = 'en'}) {
    SemanticsService.announce(message, TextDirection.ltr);
  }

  /// Announces success actions
  static void announceSuccess(String action, {String locale = 'en'}) {
    final message = locale == 'id' ? 'Berhasil: $action' : 'Success: $action';
    announceToScreenReader(message, locale: locale);
  }

  /// Announces error messages
  static void announceError(String error, {String locale = 'en'}) {
    final message = locale == 'id' ? 'Kesalahan: $error' : 'Error: $error';
    announceToScreenReader(message, locale: locale);
  }

  /// Announces loading states
  static void announceLoading(String action, {String locale = 'en'}) {
    final message = locale == 'id' ? 'Memuat: $action' : 'Loading: $action';
    announceToScreenReader(message, locale: locale);
  }

  // --- KEYBOARD NAVIGATION ---

  /// Focus node management for keyboard navigation
  static final Map<String, FocusNode> _focusNodes = {};

  /// Get or create focus node for widget
  static FocusNode getFocusNode(String key) {
    return _focusNodes.putIfAbsent(key, () => FocusNode());
  }

  /// Move focus to next field in form
  static void focusNext(
      BuildContext context, String currentKey, String nextKey) {
    getFocusNode(currentKey).unfocus();
    FocusScope.of(context).requestFocus(getFocusNode(nextKey));
  }

  /// Clear all focus nodes when disposing
  static void disposeFocusNodes() {
    _focusNodes.forEach((key, node) => node.dispose());
    _focusNodes.clear();
  }

  // --- ACCESSIBILITY TESTING HELPERS ---

  /// Test if widget has proper accessibility labels
  static bool hasAccessibilityLabel(Widget widget) {
    // This would need actual widget tree traversal in a real implementation
    // For now, return true as a placeholder
    return true;
  }

  /// Get accessibility recommendations for widget
  static List<String> getAccessibilityRecommendations(String widgetType) {
    switch (widgetType) {
      case 'button':
        return [
          'Add semantic label describing button action',
          'Ensure button has sufficient touch target size (44x44 minimum)',
          'Provide haptic feedback for button presses',
          'Include keyboard shortcut if applicable',
        ];
      case 'text_field':
        return [
          'Add semantic label describing input purpose',
          'Provide clear error messages',
          'Use appropriate input type for keyboard optimization',
          'Support voice input when available',
        ];
      case 'image':
        return [
          'Add descriptive alt text for images',
          'Use semantic labels for decorative images',
          'Ensure images are not essential for understanding unless described',
        ];
      default:
        return [
          'Add appropriate semantic properties',
          'Test with screen reader',
          'Ensure keyboard navigation works',
          'Validate color contrast',
        ];
    }
  }

  // --- LOCALIZATION HELPERS ---

  /// Get localized accessibility text
  static String getLocalizedText(String key, String locale) {
    // This is a simplified implementation
    // In a real app, this would integrate with the full localization system
    final allLabels = <String, Map<String, String>>{
      ...disasterTypeLabels,
      ...severityLevelLabels,
      ...actionLabels,
      ...formFieldLabels,
    };

    return allLabels[key]?[locale] ?? allLabels[key]?['en'] ?? key;
  }

  /// Set accessibility focus for important announcements
  static void setAccessibilityFocus(GlobalKey key) {
    if (key.currentContext != null) {
      SemanticsService.announce(
        'Focus moved to important content',
        TextDirection.ltr,
      );
    }
  }
}
