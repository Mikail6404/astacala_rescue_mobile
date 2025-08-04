// lib/utils/file_validation.dart

import 'dart:io';
import 'package:flutter/foundation.dart';

class FileValidation {
  // Maximum file size in bytes (10MB to match backend)
  static const int maxFileSizeBytes = 10 * 1024 * 1024; // 10MB

  // Allowed image file extensions
  static const List<String> allowedImageExtensions = [
    '.jpg',
    '.jpeg',
    '.png',
  ];

  // Allowed image MIME types
  static const List<String> allowedImageMimeTypes = [
    'image/jpeg',
    'image/jpg',
    'image/png',
  ];

  /// Validate file size
  static FileValidationResult validateFileSize(File file) {
    try {
      final fileSizeBytes = file.lengthSync();

      if (fileSizeBytes > maxFileSizeBytes) {
        final fileSizeMB = (fileSizeBytes / (1024 * 1024)).toStringAsFixed(1);
        final maxSizeMB = (maxFileSizeBytes / (1024 * 1024)).round();
        return FileValidationResult(
          isValid: false,
          errorMessage:
              'Ukuran file ${fileSizeMB}MB melebihi batas maksimal ${maxSizeMB}MB',
        );
      }

      return FileValidationResult(isValid: true);
    } catch (e) {
      debugPrint('Error checking file size: $e');
      return FileValidationResult(
        isValid: false,
        errorMessage: 'Gagal memeriksa ukuran file',
      );
    }
  }

  /// Validate file extension
  static FileValidationResult validateFileExtension(File file) {
    final fileName = file.path.toLowerCase();
    final hasValidExtension = allowedImageExtensions.any(
      (extension) => fileName.endsWith(extension),
    );

    if (!hasValidExtension) {
      return FileValidationResult(
        isValid: false,
        errorMessage:
            'Format file tidak didukung. Gunakan format: ${allowedImageExtensions.join(', ')}',
      );
    }

    return FileValidationResult(isValid: true);
  }

  /// Validate if file exists and is accessible
  static FileValidationResult validateFileExists(File file) {
    try {
      if (!file.existsSync()) {
        return FileValidationResult(
          isValid: false,
          errorMessage: 'File tidak ditemukan',
        );
      }

      return FileValidationResult(isValid: true);
    } catch (e) {
      debugPrint('Error checking file existence: $e');
      return FileValidationResult(
        isValid: false,
        errorMessage: 'Gagal mengakses file',
      );
    }
  }

  /// Comprehensive file validation for image uploads
  static FileValidationResult validateImageFile(File file) {
    // Check if file exists
    final existsResult = validateFileExists(file);
    if (!existsResult.isValid) {
      return existsResult;
    }

    // Check file extension
    final extensionResult = validateFileExtension(file);
    if (!extensionResult.isValid) {
      return extensionResult;
    }

    // Check file size
    final sizeResult = validateFileSize(file);
    if (!sizeResult.isValid) {
      return sizeResult;
    }

    return FileValidationResult(isValid: true);
  }

  /// Validate multiple files
  static FileValidationResult validateMultipleFiles(List<File> files) {
    if (files.isEmpty) {
      return FileValidationResult(
        isValid: false,
        errorMessage: 'Minimal pilih 1 file',
      );
    }

    // Validate each file
    for (int i = 0; i < files.length; i++) {
      final result = validateImageFile(files[i]);
      if (!result.isValid) {
        return FileValidationResult(
          isValid: false,
          errorMessage: 'File ${i + 1}: ${result.errorMessage}',
        );
      }
    }

    return FileValidationResult(isValid: true);
  }

  /// Get human-readable file size
  static String getReadableFileSize(File file) {
    try {
      final bytes = file.lengthSync();

      if (bytes < 1024) {
        return '$bytes bytes';
      } else if (bytes < 1024 * 1024) {
        final kb = (bytes / 1024).toStringAsFixed(1);
        return '${kb}KB';
      } else {
        final mb = (bytes / (1024 * 1024)).toStringAsFixed(1);
        return '${mb}MB';
      }
    } catch (e) {
      debugPrint('Error getting file size: $e');
      return 'Unknown size';
    }
  }
}

/// Result class for file validation
class FileValidationResult {
  final bool isValid;
  final String? errorMessage;

  FileValidationResult({
    required this.isValid,
    this.errorMessage,
  });
}
