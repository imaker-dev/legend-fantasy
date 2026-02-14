import 'package:flutter/material.dart';

class CustomDashedBorder extends CustomPainter {
  final double dashWidth;
  final double dashSpace;
  final double strokeWidth;
  final Color color;

  CustomDashedBorder({
    required this.dashWidth,
    required this.dashSpace,
    required this.strokeWidth,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    double currentDashPosition = 0;
    while (currentDashPosition < size.width) {
      canvas.drawLine(
        Offset(currentDashPosition, 0),
        Offset(currentDashPosition + dashWidth, 0),
        paint,
      );
      currentDashPosition += dashWidth + dashSpace;
    }
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}