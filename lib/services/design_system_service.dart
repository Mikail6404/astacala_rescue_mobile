// lib/services/design_system_service.dart

import 'package:flutter/material.dart';

/// Design system service for Week 7 Day 6-7 Final UI/UX Polish
/// Ensures consistent design patterns, colors, spacing, and typography
class DesignSystemService {
  // --- DESIGN TOKENS ---

  /// Primary color palette
  static const Map<String, Color> primaryColors = {
    'emergency_red': Color(0xFFE53E3E),
    'emergency_red_light': Color(0xFFFC8181),
    'emergency_red_dark': Color(0xFFC53030),
    'safety_green': Color(0xFF38A169),
    'safety_green_light': Color(0xFF68D391),
    'safety_green_dark': Color(0xFF2F855A),
    'warning_orange': Color(0xFFDD6B20),
    'warning_orange_light': Color(0xFFF6AD55),
    'warning_orange_dark': Color(0xFFD69E2E),
    'info_blue': Color(0xFF3182CE),
    'info_blue_light': Color(0xFF63B3ED),
    'info_blue_dark': Color(0xFF2B6CB0),
  };

  /// Neutral color palette
  static const Map<String, Color> neutralColors = {
    'white': Color(0xFFFFFFFF),
    'gray_50': Color(0xFFF7FAFC),
    'gray_100': Color(0xFFEDF2F7),
    'gray_200': Color(0xFFE2E8F0),
    'gray_300': Color(0xFFCBD5E0),
    'gray_400': Color(0xFFA0AEC0),
    'gray_500': Color(0xFF718096),
    'gray_600': Color(0xFF4A5568),
    'gray_700': Color(0xFF2D3748),
    'gray_800': Color(0xFF1A202C),
    'gray_900': Color(0xFF171923),
  };

  /// Semantic colors for disaster types
  static const Map<String, Color> disasterColors = {
    'earthquake': Color(0xFF8B4513),
    'flood': Color(0xFF1E90FF),
    'fire': Color(0xFFDC143C),
    'hurricane': Color(0xFF6A5ACD),
    'tsunami': Color(0xFF00CED1),
    'landslide': Color(0xFFA0522D),
    'volcano': Color(0xFFFF4500),
    'drought': Color(0xFFDAA520),
    'other': Color(0xFF708090),
  };

  /// Severity level colors
  static const Map<String, Color> severityColors = {
    'low': Color(0xFF38A169), // Green
    'medium': Color(0xFFDD6B20), // Orange
    'high': Color(0xFFE53E3E), // Red
    'critical': Color(0xFF9B2C2C), // Dark red
  };

  // --- SPACING SYSTEM ---

  /// Consistent spacing values based on 8pt grid
  static const Map<String, double> spacing = {
    'xs': 4.0, // Extra small
    'sm': 8.0, // Small
    'md': 16.0, // Medium
    'lg': 24.0, // Large
    'xl': 32.0, // Extra large
    'xxl': 48.0, // Extra extra large
  };

  /// Border radius values
  static const Map<String, double> borderRadius = {
    'sm': 4.0,
    'md': 8.0,
    'lg': 12.0,
    'xl': 16.0,
    'full': 9999.0,
  };

  /// Shadow definitions
  static const List<BoxShadow> elevationShadows = [
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.1),
      offset: Offset(0, 1),
      blurRadius: 3,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.06),
      offset: Offset(0, 1),
      blurRadius: 2,
      spreadRadius: 0,
    ),
  ];

  // --- TYPOGRAPHY SYSTEM ---

  /// Text styles following Material Design principles
  static const Map<String, TextStyle> textStyles = {
    'heading_1': TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      height: 1.25,
      letterSpacing: -0.5,
    ),
    'heading_2': TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      height: 1.33,
      letterSpacing: -0.25,
    ),
    'heading_3': TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      height: 1.4,
    ),
    'body_large': TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      height: 1.5,
    ),
    'body_medium': TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      height: 1.43,
    ),
    'body_small': TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.normal,
      height: 1.33,
    ),
    'button': TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.14,
      letterSpacing: 0.25,
    ),
    'caption': TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.normal,
      height: 1.2,
      letterSpacing: 0.4,
    ),
  };

  // --- COMPONENT CONSISTENCY VALIDATORS ---

  /// Validates if a color follows the design system
  static bool isValidColor(Color color) {
    final allColors = <Color>[
      ...primaryColors.values,
      ...neutralColors.values,
      ...disasterColors.values,
      ...severityColors.values,
    ];
    return allColors.contains(color);
  }

  /// Validates if spacing follows the design system
  static bool isValidSpacing(double value) {
    return spacing.values.contains(value) || value % 4 == 0;
  }

  /// Validates if border radius follows the design system
  static bool isValidBorderRadius(double value) {
    return borderRadius.values.contains(value);
  }

  /// Get color by disaster type
  static Color getDisasterTypeColor(String disasterType) {
    return disasterColors[disasterType.toLowerCase()] ??
        disasterColors['other']!;
  }

  /// Get color by severity level
  static Color getSeverityLevelColor(String severityLevel) {
    return severityColors[severityLevel.toLowerCase()] ??
        severityColors['low']!;
  }

  /// Get consistent icon size based on context
  static double getIconSize(String context) {
    switch (context) {
      case 'button':
        return 16.0;
      case 'list_item':
        return 20.0;
      case 'card':
        return 24.0;
      case 'header':
        return 32.0;
      case 'hero':
        return 48.0;
      default:
        return 24.0;
    }
  }

  /// Get consistent button height
  static double getButtonHeight(String size) {
    switch (size) {
      case 'small':
        return 32.0;
      case 'medium':
        return 40.0;
      case 'large':
        return 48.0;
      default:
        return 40.0;
    }
  }

  // --- THEME GENERATION ---

  /// Generate consistent theme data
  static ThemeData generateTheme({bool isDark = false}) {
    final baseColor =
        isDark ? neutralColors['gray_800']! : neutralColors['white']!;

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColors['emergency_red']!,
        brightness: isDark ? Brightness.dark : Brightness.light,
      ),
      scaffoldBackgroundColor: baseColor,
      appBarTheme: AppBarTheme(
        backgroundColor: primaryColors['emergency_red'],
        foregroundColor: neutralColors['white'],
        elevation: 0,
        titleTextStyle: textStyles['heading_3']!.copyWith(
          color: neutralColors['white'],
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColors['emergency_red'],
          foregroundColor: neutralColors['white'],
          minimumSize: Size.fromHeight(getButtonHeight('medium')),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius['md']!),
          ),
          textStyle: textStyles['button'],
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius['lg']!),
        ),
        margin: EdgeInsets.all(spacing['sm']!),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius['md']!),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: spacing['md']!,
          vertical: spacing['sm']!,
        ),
      ),
    );
  }

  // --- DESIGN VALIDATION METHODS ---

  /// Validates widget design consistency
  static List<String> validateWidgetDesign(Widget widget) {
    final issues = <String>[];

    // Add widget tree analysis here if needed
    // This is a placeholder for future implementation

    return issues;
  }

  /// Gets design recommendations for specific contexts
  static Map<String, dynamic> getDesignRecommendations(String context) {
    switch (context) {
      case 'emergency_button':
        return {
          'backgroundColor': primaryColors['emergency_red'],
          'textColor': neutralColors['white'],
          'borderRadius': borderRadius['md'],
          'height': getButtonHeight('large'),
          'iconSize': getIconSize('button'),
        };
      case 'disaster_card':
        return {
          'backgroundColor': neutralColors['white'],
          'borderRadius': borderRadius['lg'],
          'padding': spacing['md'],
          'elevation': elevationShadows,
        };
      case 'form_field':
        return {
          'borderRadius': borderRadius['md'],
          'padding': spacing['md'],
          'height': getButtonHeight('medium'),
        };
      default:
        return {};
    }
  }
}
