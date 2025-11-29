import 'package:flutter/material.dart';
import 'package:peta_mobile/core/themes/app_shadow.dart';
import 'package:peta_mobile/main.dart';

class AppDefaultCard extends StatefulWidget {
  const AppDefaultCard({
    required this.child,
    this.backgroundCardColor,
    this.borderColor,
    this.padding,
    this.borderRadius,
    this.margin,
    this.shadow,
    this.width,
    this.onTap,
    super.key,
  });

  final Widget child;
  final Color? backgroundCardColor;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final EdgeInsetsGeometry? margin;
  final List<BoxShadow>? shadow;
  final double? width;
  final VoidCallback? onTap;

  @override
  State<AppDefaultCard> createState() => _AppDefaultCardState();
}

class _AppDefaultCardState extends State<AppDefaultCard>
    with SingleTickerProviderStateMixin {
  double _pressScale = 1.0;

  late AnimationController _controller;
  late Animation<double> _appearScale;

  @override
  void initState() {
    super.initState();

    // ANIMASI MUNCUL - SCALE dari kecil ke besar
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );

    _appearScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    // Jalankan animasi ketika widget muncul pertama kali
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Animasi tekan
  void _onTapDown(_) => setState(() => _pressScale = 0.97);
  void _onTapUp(_) => setState(() => _pressScale = 1.0);
  void _onTapCancel() => setState(() => _pressScale = 1.0);

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _appearScale,
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: widget.onTap != null ? _onTapDown : null,
        onTapUp: widget.onTap != null ? _onTapUp : null,
        onTapCancel: widget.onTap != null ? _onTapCancel : null,
        child: AnimatedScale(
          scale: _pressScale,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            margin: widget.margin,
            width: widget.width,
            padding: widget.padding ?? const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(widget.borderRadius ?? 8.0),
              border: widget.borderColor != null
                  ? Border.all(color: widget.borderColor!)
                  : null,
              color: widget.backgroundCardColor ??
                  appColorScheme(context).surface,
              boxShadow: widget.shadow ?? appColorScheme(context).shadow1,
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
