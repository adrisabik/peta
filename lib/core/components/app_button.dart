import 'package:flutter/material.dart';

enum AppButtonType { primary, secondary, tertiary, error, transparent, primaryContainer }
enum AppButtonSize { small, medium, large }
enum AppButtonVariant { filled, outlined, text }

class AppButton extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;
  final AppButtonType type;
  final AppButtonSize size;
  final AppButtonVariant variant;
  final bool isDisabled;
  final bool isFullWidth;
  final bool isShadow;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.medium,
    this.variant = AppButtonVariant.filled,
    this.isDisabled = false,
    this.isFullWidth = false,
    this.isShadow = true,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton>
    with SingleTickerProviderStateMixin {
  // Press animation
  double _pressScale = 1.0;

  // Appear animation
  late AnimationController _controller;
  late Animation<double> _appearScale;

  @override
  void initState() {
    super.initState();

    // Animasi muncul dari kecil ke besar
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );

    _appearScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    // Start animation when widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(_) => setState(() => _pressScale = 0.95);
  void _onTapUp(_) => setState(() => _pressScale = 1.0);
  void _onTapCancel() => setState(() => _pressScale = 1.0);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // 🎨 Warna berdasarkan type
    final (background, foreground) = switch (widget.type) {
      AppButtonType.primary => (colorScheme.primary, colorScheme.primaryContainer),
      AppButtonType.secondary => (colorScheme.secondary, colorScheme.onSecondary),
      AppButtonType.tertiary => (colorScheme.tertiary, colorScheme.surface),
      AppButtonType.error => (colorScheme.error, colorScheme.onError),
      AppButtonType.transparent =>
        (colorScheme.surface.withValues(alpha: 0.2), colorScheme.surface),
      AppButtonType.primaryContainer =>
        (colorScheme.primaryContainer, colorScheme.primary),
    };

    // Disabled color
    final disabledBg = colorScheme.outlineVariant;
    final disabledFg = colorScheme.outline;

    // 🔠 Text style
    final textStyle = switch (widget.size) {
      AppButtonSize.small => textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
      AppButtonSize.medium => textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      AppButtonSize.large => textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
    };

    // Padding
    final padding = switch (widget.size) {
      AppButtonSize.small => const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      AppButtonSize.medium => const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      AppButtonSize.large => const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    };

    final borderRadius = BorderRadius.circular(12);
    final effectiveOnTap = widget.isDisabled ? null : widget.onTap;

    // Child with prefix/suffix
    final childContent = Row(
      mainAxisSize: widget.isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.prefixIcon != null) ...[
          widget.prefixIcon!,
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            widget.label,
            style: textStyle?.copyWith(
              color: widget.isDisabled
                  ? disabledFg
                  : (widget.variant == AppButtonVariant.filled
                      ? foreground
                      : background),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (widget.suffixIcon != null) ...[
          const SizedBox(width: 8),
          widget.suffixIcon!,
        ],
      ],
    );

    // Widget builder
    final button = switch (widget.variant) {
      AppButtonVariant.filled => ElevatedButton(
          onPressed: effectiveOnTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.isDisabled ? disabledBg : background,
            foregroundColor: widget.isDisabled ? disabledFg : foreground,
            padding: padding,
            shape: RoundedRectangleBorder(borderRadius: borderRadius),
            textStyle: textStyle,
            minimumSize: Size(widget.isFullWidth ? double.infinity : 0, 0),
            elevation: widget.isShadow ? 2.0 : 0.0,
            shadowColor: widget.isShadow ? colorScheme.shadow : null,
          ),
          child: childContent,
        ),
      AppButtonVariant.outlined => OutlinedButton(
          onPressed: effectiveOnTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: widget.isDisabled ? disabledFg : background,
            side: BorderSide(color: widget.isDisabled ? disabledFg : background, width: 1.5),
            padding: padding,
            shape: RoundedRectangleBorder(borderRadius: borderRadius),
            textStyle: textStyle,
            minimumSize: Size(widget.isFullWidth ? double.infinity : 0, 0),
          ),
          child: childContent,
        ),
      AppButtonVariant.text => TextButton(
          onPressed: effectiveOnTap,
          style: TextButton.styleFrom(
            foregroundColor: widget.isDisabled ? disabledFg : background,
            padding: padding,
            shape: RoundedRectangleBorder(borderRadius: borderRadius),
            textStyle: textStyle,
            minimumSize: Size(widget.isFullWidth ? double.infinity : 0, 0),
          ),
          child: childContent,
        ),
    };

    // 🎉 FINAL: Appear + Press Animation
    return ScaleTransition(
      scale: _appearScale,
      child: GestureDetector(
        onTapDown: effectiveOnTap != null ? _onTapDown : null,
        onTapUp: effectiveOnTap != null ? _onTapUp : null,
        onTapCancel: effectiveOnTap != null ? _onTapCancel : null,
        onTap: effectiveOnTap,
        child: AnimatedScale(
          scale: _pressScale,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: button,
        ),
      ),
    );
  }
}
