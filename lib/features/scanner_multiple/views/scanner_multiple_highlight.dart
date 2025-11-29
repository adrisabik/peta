import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// =============================================================
///  PAINTER — hanya untuk menggambar highlight
/// =============================================================
class ScannerMultipleHighlightPainter extends CustomPainter {
  final List<Barcode> barcodes;
  final Size? imageSize;

  ScannerMultipleHighlightPainter({
    required this.barcodes,
    required this.imageSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (barcodes.isEmpty || imageSize == null) return;

    final scaleX = size.width / imageSize!.width;
    final scaleY = size.height / imageSize!.height;

    final paintFill = Paint()
      ..color = Colors.teal.withOpacity(0.25)
      ..style = PaintingStyle.fill;

    final paintStroke = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (final barcode in barcodes) {
      if (barcode.corners.isEmpty) continue;

      final pts = barcode.corners;

      final left = pts.map((p) => p.dx).reduce((a, b) => a < b ? a : b);
      final top = pts.map((p) => p.dy).reduce((a, b) => a < b ? a : b);
      final right = pts.map((p) => p.dx).reduce((a, b) => a > b ? a : b);
      final bottom = pts.map((p) => p.dy).reduce((a, b) => a > b ? a : b);

      final rect = Rect.fromLTRB(
        left * scaleX,
        top * scaleY,
        right * scaleX,
        bottom * scaleY,
      );

      // Gambar fill + stroke
      canvas.drawRect(rect, paintFill);
      canvas.drawRect(rect, paintStroke);

      // Tampilkan rawValue
      final raw = barcode.rawValue ?? "";
      if (raw.isNotEmpty) {
        final tp = TextPainter(
          text: TextSpan(
            text: raw.length > 40 ? raw.substring(0, 40) + "..." : raw,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              backgroundColor: Color.fromARGB(150, 0, 0, 0),
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: rect.width - 4);

        tp.paint(canvas, Offset(rect.left + 4, rect.top + 4));
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// =============================================================
///  WIDGET — stack painter + gesture detector per barcode
/// =============================================================
class ScannerMultipleHighlight extends StatelessWidget {
  final List<Barcode> barcodes;
  final Size? imageSize;
  final Function(Barcode barcode) onTap;

  const ScannerMultipleHighlight({
    super.key,
    required this.barcodes,
    required this.imageSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (barcodes.isEmpty || imageSize == null) {
      return const SizedBox.shrink();
    }

    final screenW = MediaQuery.of(context).size.width;
    final screenH = MediaQuery.of(context).size.height;

    final scaleX = screenW / imageSize!.width;
    final scaleY = screenH / imageSize!.height;

    return Stack(
      children: [
        /// LAYER PAINTER
        Positioned.fill(
          child: CustomPaint(
            painter: ScannerMultipleHighlightPainter(
              barcodes: barcodes,
              imageSize: imageSize,
            ),
          ),
        ),

        /// Hitbox onTap per barcode
        ...barcodes.map((barcode) {
          if (barcode.corners.isEmpty) return const SizedBox();

          final pts = barcode.corners;

          final left = pts.map((p) => p.dx).reduce((a, b) => a < b ? a : b);
          final top = pts.map((p) => p.dy).reduce((a, b) => a < b ? a : b);
          final right = pts.map((p) => p.dx).reduce((a, b) => a > b ? a : b);
          final bottom = pts.map((p) => p.dy).reduce((a, b) => a > b ? a : b);

          final rect = Rect.fromLTRB(
            left * scaleX,
            top * scaleY,
            right * scaleX,
            bottom * scaleY,
          );

          return Positioned(
            left: rect.left,
            top: rect.top,
            width: rect.width,
            height: rect.height,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () => onTap(barcode),
              child: Container(), // transparan
            ),
          );
        }).toList()
      ],
    );
  }
}
