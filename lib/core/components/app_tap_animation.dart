import 'package:flutter/material.dart';

class AppTapAnimation extends StatefulWidget {
  const AppTapAnimation({
    super.key,
    required this.child,
    this.onTap,
    this.pressScale = 0.95,
    this.duration = const Duration(milliseconds: 120),
  });

  final Widget child;
  final VoidCallback? onTap;
  final double pressScale;
  final Duration duration;

  @override
  State<AppTapAnimation> createState() => _AppTapAnimationState();
}

class _AppTapAnimationState extends State<AppTapAnimation>
    with SingleTickerProviderStateMixin {
  
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      lowerBound: widget.pressScale,
      upperBound: 1.0,
      duration: widget.duration,
      reverseDuration: widget.duration,
    );

    _scale = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _controller.value = 1.0;
  }

  void _onTapDown(TapDownDetails _) {
    _controller.reverse();
  }

  void _onTapUp(TapUpDetails _) {
    _controller.forward();
  }

  void _onTapCancel() {
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: widget.onTap != null ? _onTapDown : null,
      onTapUp: widget.onTap != null ? _onTapUp : null,
      onTapCancel: widget.onTap != null ? _onTapCancel : null,
      behavior: HitTestBehavior.translucent,
      child: ScaleTransition(
        scale: _scale,
        child: widget.child,
      ),
    );
  }
}
