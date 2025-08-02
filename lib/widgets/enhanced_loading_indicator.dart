// lib/widgets/enhanced_loading_indicator.dart

import 'package:flutter/material.dart';
import '../services/ux_enhancement_service.dart';

/// Enhanced loading indicator with progress feedback for Week 7 Day 4-5 UX optimization
class EnhancedLoadingIndicator extends StatefulWidget {
  final String operation;
  final String? customMessage;
  final bool showProgress;
  final double? progress; // 0.0 to 1.0
  final Color? primaryColor;
  final bool showIcon;
  final IconData? customIcon;

  const EnhancedLoadingIndicator({
    Key? key,
    required this.operation,
    this.customMessage,
    this.showProgress = false,
    this.progress,
    this.primaryColor,
    this.showIcon = true,
    this.customIcon,
  }) : super(key: key);

  @override
  State<EnhancedLoadingIndicator> createState() =>
      _EnhancedLoadingIndicatorState();
}

class _EnhancedLoadingIndicatorState extends State<EnhancedLoadingIndicator>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _pulseController;
  late Animation<double> _rotationAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _rotationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_rotationController);

    _pulseAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final message = widget.customMessage ??
        UXEnhancementService.getLoadingMessage(widget.operation);
    final color = widget.primaryColor ?? Theme.of(context).primaryColor;

    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Loading Animation
          SizedBox(
            width: 80,
            height: 80,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background Circle
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withOpacity(0.1),
                  ),
                ),

                // Progress Circle (if enabled)
                if (widget.showProgress)
                  SizedBox(
                    width: 80,
                    height: 80,
                    child: CircularProgressIndicator(
                      value: widget.progress,
                      strokeWidth: 3,
                      backgroundColor: color.withOpacity(0.2),
                      valueColor: AlwaysStoppedAnimation<Color>(color),
                    ),
                  ),

                // Rotating Icon or Spinner
                if (widget.showIcon)
                  AnimatedBuilder(
                    animation: _rotationAnimation,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _rotationAnimation.value * 2 * 3.14159,
                        child: AnimatedBuilder(
                          animation: _pulseAnimation,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: _pulseAnimation.value,
                              child: Icon(
                                widget.customIcon ??
                                    _getOperationIcon(widget.operation),
                                size: 32,
                                color: color,
                              ),
                            );
                          },
                        ),
                      );
                    },
                  )
                else
                  CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Loading Message
          Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
            textAlign: TextAlign.center,
          ),

          // Progress Percentage (if enabled)
          if (widget.showProgress && widget.progress != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                '${(widget.progress! * 100).toInt()}%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                    ),
              ),
            ),
        ],
      ),
    );
  }

  IconData _getOperationIcon(String operation) {
    switch (operation) {
      case 'submitting_report':
        return Icons.send_outlined;
      case 'uploading_images':
        return Icons.cloud_upload_outlined;
      case 'authenticating':
        return Icons.login_outlined;
      case 'fetching_reports':
        return Icons.download_outlined;
      case 'fetching_statistics':
        return Icons.analytics_outlined;
      case 'updating_profile':
        return Icons.person_outline;
      case 'loading_history':
        return Icons.history_outlined;
      case 'syncing_data':
        return Icons.sync_outlined;
      case 'processing':
        return Icons.settings_outlined;
      default:
        return Icons.hourglass_empty_outlined;
    }
  }
}

/// Full-screen loading overlay
class EnhancedLoadingOverlay extends StatelessWidget {
  final String operation;
  final String? customMessage;
  final bool showProgress;
  final double? progress;
  final VoidCallback? onCancel;
  final Color? backgroundColor;

  const EnhancedLoadingOverlay({
    Key? key,
    required this.operation,
    this.customMessage,
    this.showProgress = false,
    this.progress,
    this.onCancel,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? Colors.black.withOpacity(0.5),
      child: Center(
        child: Card(
          margin: const EdgeInsets.all(32),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                EnhancedLoadingIndicator(
                  operation: operation,
                  customMessage: customMessage,
                  showProgress: showProgress,
                  progress: progress,
                ),

                // Cancel Button (if provided)
                if (onCancel != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: TextButton(
                      onPressed: onCancel,
                      child: const Text('Cancel'),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Show loading overlay
  static void show(
    BuildContext context, {
    required String operation,
    String? customMessage,
    bool showProgress = false,
    double? progress,
    VoidCallback? onCancel,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => EnhancedLoadingOverlay(
        operation: operation,
        customMessage: customMessage,
        showProgress: showProgress,
        progress: progress,
        onCancel: onCancel,
      ),
    );
  }

  /// Hide loading overlay
  static void hide(BuildContext context) {
    Navigator.of(context).pop();
  }
}

/// Inline loading widget for specific UI sections
class InlineLoadingWidget extends StatelessWidget {
  final String operation;
  final String? customMessage;
  final double height;
  final Color? color;

  const InlineLoadingWidget({
    Key? key,
    required this.operation,
    this.customMessage,
    this.height = 100,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final message =
        customMessage ?? UXEnhancementService.getLoadingMessage(operation);

    return Container(
      height: height,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  color ?? Theme.of(context).primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey.shade600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
