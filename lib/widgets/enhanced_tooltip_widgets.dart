// lib/widgets/enhanced_tooltip_widgets.dart

import 'package:flutter/material.dart';
import '../services/ux_enhancement_service.dart';

/// Enhanced tooltip system for Week 7 Day 4-5 UX optimization
class EnhancedTooltip extends StatelessWidget {
  final String elementKey;
  final Widget child;
  final String? customMessage;
  final IconData? icon;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final bool showOnTap;

  const EnhancedTooltip({
    Key? key,
    required this.elementKey,
    required this.child,
    this.customMessage,
    this.icon,
    this.backgroundColor,
    this.textStyle,
    this.showOnTap = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final message =
        customMessage ?? UXEnhancementService.getTooltip(elementKey);

    return Tooltip(
      message: message,
      triggerMode:
          showOnTap ? TooltipTriggerMode.tap : TooltipTriggerMode.longPress,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.grey.shade800,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      textStyle: textStyle ??
          const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.all(8),
      preferBelow: false,
      child: child,
    );
  }
}

/// Help icon with tooltip for form fields
class HelpIconWithTooltip extends StatelessWidget {
  final String elementKey;
  final String? customMessage;
  final double size;
  final Color? color;

  const HelpIconWithTooltip({
    Key? key,
    required this.elementKey,
    this.customMessage,
    this.size = 20,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return EnhancedTooltip(
      elementKey: elementKey,
      customMessage: customMessage,
      showOnTap: true,
      child: Icon(
        Icons.help_outline,
        size: size,
        color: color ?? Colors.grey.shade600,
      ),
    );
  }
}

/// Form field with integrated help tooltip
class EnhancedFormField extends StatelessWidget {
  final String label;
  final String elementKey;
  final TextEditingController? controller;
  final String? hintText;
  final String? errorText;
  final bool required;
  final TextInputType? keyboardType;
  final int? maxLines;
  final Function(String)? onChanged;
  final Function(String)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const EnhancedFormField({
    Key? key,
    required this.label,
    required this.elementKey,
    this.controller,
    this.hintText,
    this.errorText,
    this.required = false,
    this.keyboardType,
    this.maxLines = 1,
    this.onChanged,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with help icon
        Row(
          children: [
            Text(
              label + (required ? ' *' : ''),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
            ),
            const SizedBox(width: 4),
            HelpIconWithTooltip(elementKey: elementKey),
          ],
        ),
        const SizedBox(height: 8),

        // Text field
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hintText,
            errorText: errorText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Theme.of(context).primaryColor),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.red.shade400),
            ),
            filled: true,
            fillColor: Colors.grey.shade50,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ],
    );
  }
}

/// Guided form section with progressive disclosure
class GuidedFormSection extends StatefulWidget {
  final String title;
  final String description;
  final List<Widget> children;
  final bool initiallyExpanded;
  final IconData? icon;
  final bool required;

  const GuidedFormSection({
    Key? key,
    required this.title,
    required this.description,
    required this.children,
    this.initiallyExpanded = true,
    this.icon,
    this.required = false,
  }) : super(key: key);

  @override
  State<GuidedFormSection> createState() => _GuidedFormSectionState();
}

class _GuidedFormSectionState extends State<GuidedFormSection> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ExpansionTile(
        initiallyExpanded: _isExpanded,
        onExpansionChanged: (expanded) {
          setState(() {
            _isExpanded = expanded;
          });
        },
        leading: widget.icon != null
            ? Icon(widget.icon, color: Theme.of(context).primaryColor)
            : null,
        title: Row(
          children: [
            Expanded(
              child: Text(
                widget.title + (widget.required ? ' *' : ''),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            if (!_isExpanded)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Tap to expand',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).primaryColor,
                      ),
                ),
              ),
          ],
        ),
        subtitle: _isExpanded
            ? Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  widget.description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                ),
              )
            : null,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: widget.children,
            ),
          ),
        ],
      ),
    );
  }
}

/// Progress indicator for multi-step forms
class FormProgressIndicator extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final List<String> stepTitles;
  final Color? activeColor;
  final Color? inactiveColor;

  const FormProgressIndicator({
    Key? key,
    required this.totalSteps,
    required this.currentStep,
    required this.stepTitles,
    this.activeColor,
    this.inactiveColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final active = activeColor ?? Theme.of(context).primaryColor;
    final inactive = inactiveColor ?? Colors.grey.shade300;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Progress bar
          Row(
            children: List.generate(totalSteps, (index) {
              final isActive = index <= currentStep;
              final isCompleted = index < currentStep;

              return Expanded(
                child: Row(
                  children: [
                    // Step circle
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isActive ? active : inactive,
                        border: Border.all(
                          color: isActive ? active : inactive,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: isCompleted
                            ? Icon(Icons.check, color: Colors.white, size: 16)
                            : Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: isActive
                                      ? Colors.white
                                      : Colors.grey.shade600,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                      ),
                    ),

                    // Connecting line (except for last step)
                    if (index < totalSteps - 1)
                      Expanded(
                        child: Container(
                          height: 2,
                          color: index < currentStep ? active : inactive,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),

          const SizedBox(height: 12),

          // Step titles
          Row(
            children: List.generate(totalSteps, (index) {
              final isActive = index == currentStep;

              return Expanded(
                child: Text(
                  stepTitles[index],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight:
                            isActive ? FontWeight.bold : FontWeight.normal,
                        color: isActive ? active : Colors.grey.shade600,
                      ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

/// Contextual help banner
class ContextualHelpBanner extends StatelessWidget {
  final String title;
  final String message;
  final IconData? icon;
  final Color? backgroundColor;
  final VoidCallback? onDismiss;
  final VoidCallback? onAction;
  final String? actionText;

  const ContextualHelpBanner({
    Key? key,
    required this.title,
    required this.message,
    this.icon,
    this.backgroundColor,
    this.onDismiss,
    this.onAction,
    this.actionText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Row(
        children: [
          // Icon
          if (icon != null)
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: Colors.blue.shade600,
                size: 20,
              ),
            ),

          if (icon != null) const SizedBox(width: 12),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.blue.shade700,
                      ),
                ),
              ],
            ),
          ),

          // Actions
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (onAction != null && actionText != null)
                TextButton(
                  onPressed: onAction,
                  child: Text(actionText!),
                ),
              if (onDismiss != null)
                IconButton(
                  onPressed: onDismiss,
                  icon: const Icon(Icons.close),
                  iconSize: 18,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
