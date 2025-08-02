// lib/widgets/enhanced_error_dialog.dart

import 'package:flutter/material.dart';
import '../services/ux_enhancement_service.dart';

/// Enhanced error dialog with recovery actions for Week 7 Day 4-5 UX optimization
class EnhancedErrorDialog extends StatelessWidget {
  final String errorType;
  final VoidCallback? onRetry;
  final VoidCallback? onDismiss;
  final Map<String, String>? customErrorInfo;

  const EnhancedErrorDialog({
    Key? key,
    required this.errorType,
    this.onRetry,
    this.onDismiss,
    this.customErrorInfo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final errorInfo =
        customErrorInfo ?? UXEnhancementService.getErrorInfo(errorType);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Error Icon
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getErrorIcon(errorType),
                size: 32,
                color: Colors.red.shade600,
              ),
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              errorInfo['title']!,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade800,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),

            // Message
            Text(
              errorInfo['message']!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // Suggestion Box
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    size: 20,
                    color: Colors.blue.shade600,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      errorInfo['suggestion']!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.blue.shade800,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Dismiss Button
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      onDismiss?.call();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Dismiss'),
                  ),
                ),
                const SizedBox(width: 12),

                // Retry Button (if available)
                if (onRetry != null)
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        onRetry!();
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: Colors.blue.shade600,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(errorInfo['action']!),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getErrorIcon(String errorType) {
    switch (errorType) {
      case 'connection_failed':
        return Icons.wifi_off;
      case 'timeout':
        return Icons.access_time;
      case 'server_error':
        return Icons.error_outline;
      case 'validation_error':
        return Icons.warning_amber_outlined;
      case 'authentication_error':
        return Icons.lock_outline;
      case 'permission_denied':
        return Icons.block;
      default:
        return Icons.error_outline;
    }
  }

  /// Show enhanced error dialog
  static Future<void> show(
    BuildContext context, {
    required String errorType,
    VoidCallback? onRetry,
    VoidCallback? onDismiss,
    Map<String, String>? customErrorInfo,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => EnhancedErrorDialog(
        errorType: errorType,
        onRetry: onRetry,
        onDismiss: onDismiss,
        customErrorInfo: customErrorInfo,
      ),
    );
  }
}
