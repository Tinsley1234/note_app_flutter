import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoteBookCustomLines extends CustomPainter{

  final Color lineColor;
  final double lineHeight;
  final double horizontalPadding;
  final double topOffset;

  NoteBookCustomLines({
    required this.lineColor,
    required this.lineHeight,
    this.horizontalPadding = 0.0,
    this.topOffset = 28,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    paint.color = lineColor;
    paint.strokeWidth = 1.w;
     final numLines = (size.height / lineHeight).floor();

     for (int i = 0; i < numLines; i++) {
      final y = topOffset + (i * lineHeight);
      canvas.drawLine(
        Offset(horizontalPadding, y),
        Offset(size.width - horizontalPadding, y),
        paint,
      );
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}


