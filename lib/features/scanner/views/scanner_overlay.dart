import 'package:flutter/material.dart';

class ScannerOverlay extends StatefulWidget {
  final bool is1D;
  final String helperText;

  const ScannerOverlay({
    super.key,
    required this.is1D,
    required this.helperText,
  });

  @override
  State<ScannerOverlay> createState() => _ScannerOverlayState();
}

class _ScannerOverlayState extends State<ScannerOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  // late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // _animation = CurvedAnimation(
    //   parent: _controller,
    //   curve: Curves.easeInOut,
    // );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final overlayWidth = widget.is1D ? 290.0 : 250.0;
    final overlayHeight = widget.is1D ? 150.0 : 250.0;

    return LayoutBuilder(
      builder: (_, constraints) {
        final screenW = constraints.maxWidth;
        final screenH = constraints.maxHeight;

        final left = (screenW - overlayWidth) / 2;
        final top = (screenH - overlayHeight) / 2;

        return Stack(
          children: [
            /// ============================================================
            ///     HOLE PUNCH OVERLAY (Canvas Layer — versi paling stabil)
            /// ============================================================
            CustomPaint(
              size: Size(screenW, screenH),
              painter: _HolePunchPainter(
                rect: Rect.fromLTWH(left, top, overlayWidth, overlayHeight),
                radius: 18,
                overlayOpacity: 0.65,
              ),
            ),

            /// ============================================================
            ///     CORNER ROUNDED WHITE BORDER (Tokopedia-style)
            /// ============================================================
            Positioned(
              left: left,
              top: top,
              child: CustomPaint(
                size: Size(overlayWidth, overlayHeight),
                painter: _CornerPainter(
                  strokeWidth: 4,
                  radius: 22,
                  color: Colors.white,
                ),
              ),
            ),

            /// ============================================================
            ///     LASER ANIMATION (Only for 1D Barcode)
            /// ============================================================
            // if (widget.is1D)
            //   Positioned(
            //     left: left,
            //     top: top,
            //     child: SizedBox(
            //       width: overlayWidth,
            //       height: overlayHeight,
            //       child: AnimatedBuilder(
            //         animation: _animation,
            //         builder: (_, child) {
            //           final dy = _animation.value * (overlayHeight - 4);
            //           return Transform.translate(
            //             offset: Offset(0, dy),
            //             child: child,
            //           );
            //         },
            //         child: Container(
            //           height: 3,
            //           color: Colors.redAccent,
            //         ),
            //       ),
            //     ),
            //   ),

            /// ============================================================
            ///     HELPER TEXT
            /// ============================================================
            Positioned(
              bottom: screenH * 0.18,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  widget.helperText,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.92),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 6,
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// ===================================================================
///  PAINTER: Hole punch versi paling stabil (Canvas saveLayer)
/// ===================================================================
class _HolePunchPainter extends CustomPainter {
  final Rect rect;
  final double radius;
  final double overlayOpacity;

  _HolePunchPainter({
    required this.rect,
    required this.radius,
    required this.overlayOpacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final overlayPaint = Paint()
      ..color = Colors.black.withOpacity(overlayOpacity);

    final clearPaint = Paint()
      ..blendMode = BlendMode.clear;

    // wajib menggunakan layer
    canvas.saveLayer(Offset.zero & size, Paint());

    // overlay hitam
    canvas.drawRect(Offset.zero & size, overlayPaint);

    // lubang tengah
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius)),
      clearPaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(_) => true;
}

/// ===================================================================
///  PAINTER: Corner ala Tokopedia (tanpa perubahan)
/// ===================================================================
class _CornerPainter extends CustomPainter {
  final double strokeWidth;
  final double radius;
  final Color color;

  _CornerPainter({
    required this.strokeWidth,
    required this.radius,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = strokeWidth
      ..color = color
      ..style = PaintingStyle.stroke;

    final double line = 28;

    // TL
    canvas.drawLine(Offset(0, radius), Offset(0, line), paint);
    canvas.drawLine(Offset(radius, 0), Offset(line, 0), paint);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, radius * 2, radius * 2),
      -3.14,
      1.57,
      false,
      paint,
    );

    // TR
    canvas.drawLine(Offset(size.width, radius),
        Offset(size.width, line), paint);
    canvas.drawLine(Offset(size.width - radius, 0),
        Offset(size.width - line, 0), paint);
    canvas.drawArc(
      Rect.fromLTWH(size.width - 2 * radius, 0, radius * 2, radius * 2),
      -1.57,
      1.57,
      false,
      paint,
    );

    // BL
    canvas.drawLine(
        Offset(0, size.height - radius),
        Offset(0, size.height - line),
        paint);
    canvas.drawLine(
        Offset(radius, size.height),
        Offset(line, size.height),
        paint);
    canvas.drawArc(
      Rect.fromLTWH(
          0, size.height - radius * 2, radius * 2, radius * 2),
      3.14 / 2,
      1.57,
      false,
      paint,
    );

    // BR
    canvas.drawLine(
        Offset(size.width, size.height - radius),
        Offset(size.width, size.height - line),
        paint);
    canvas.drawLine(
        Offset(size.width - radius, size.height),
        Offset(size.width - line, size.height),
        paint);
    canvas.drawArc(
      Rect.fromLTWH(size.width - radius * 2,
          size.height - radius * 2, radius * 2, radius * 2),
      0,
      1.57,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_) => false;
}
