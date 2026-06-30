import 'package:finac/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class RoundedRectPainter extends CustomPainter {
  final BuildContext context;

  RoundedRectPainter({super.repaint, required this.context});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Theme.of(context).canvasColor
      ..style = PaintingStyle.fill;

    double radius = 20;
    double holeRadius = 20;
    double centerY = size.height / 2.4;

    final path = Path();

    // Empezamos desde la esquina superior izquierda
    path.moveTo(radius, 0);

    // Borde superior
    path.lineTo(size.width - radius, 0);
    path.quadraticBezierTo(size.width, 0, size.width, radius);

    // Borde derecho hasta antes del hueco
    path.lineTo(size.width, centerY - holeRadius);
    path.arcToPoint(
      Offset(size.width, centerY + holeRadius),
      radius: Radius.circular(holeRadius),
      clockwise: false,
    );

    // Borde derecho hasta esquina inferior
    path.lineTo(size.width, size.height - radius);
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - radius,
      size.height,
    );

    // Borde inferior
    path.lineTo(radius, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - radius);

    // Lado izquierdo hasta antes del hueco
    path.lineTo(0, centerY + holeRadius);
    path.arcToPoint(
      Offset(0, centerY - holeRadius),
      radius: Radius.circular(holeRadius),
      clockwise: false,
    );

    // Borde izquierdo hasta esquina superior
    path.lineTo(0, radius);
    path.quadraticBezierTo(0, 0, radius, 0);

    path.close();

    // Dibuja el fondo
    canvas.drawPath(path, paint);

    // Dibuja línea punteada solo dentro del área azul
    final dashPaint = Paint()
      ..color = AppColors.grey3
      ..strokeWidth = 2;

    double dashWidth = 5;
    double dashSpace = 5;
    double y = centerY;

    double startX = holeRadius;
    double endX = size.width - holeRadius;

    while (startX < endX) {
      double currentEndX = (startX + dashWidth).clamp(0, endX);
      canvas.drawLine(Offset(startX, y), Offset(currentEndX, y), dashPaint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
