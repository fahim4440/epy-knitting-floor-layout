import 'package:flutter/material.dart';

class BubblePainter extends CustomPainter {
  final double tailTipX;
  const BubblePainter({required this.tailTipX});

  static const double _r = 18;
  static const double _tailH = 34;
  static const double _tailHalfW = 30.0;

  @override
  void paint(Canvas canvas, Size size) {
    final bodyH = size.height - _tailH;
    final tipX = tailTipX.clamp(24.0, size.width - 24.0);
    final tailLeft = (tipX - _tailHalfW).clamp(8.0, size.width - 68.0);
    final tailRight = tailLeft + _tailHalfW * 2;

    final fill = Paint()
      ..color = const Color(0xFFFFFDE7)
      ..style = PaintingStyle.fill;

    final stroke = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(_r, 0)
      ..lineTo(size.width - _r, 0)
      ..arcToPoint(
        Offset(size.width, _r),
        radius: const Radius.circular(_r),
        clockwise: true,
      )
      ..lineTo(size.width, bodyH - _r)
      ..arcToPoint(
        Offset(size.width - _r, bodyH),
        radius: const Radius.circular(_r),
        clockwise: true,
      )
      ..lineTo(tailRight, bodyH)
      ..lineTo(tipX, size.height)
      ..lineTo(tailLeft, bodyH)
      ..lineTo(_r, bodyH)
      ..arcToPoint(
        Offset(0, bodyH - _r),
        radius: const Radius.circular(_r),
        clockwise: true,
      )
      ..lineTo(0, _r)
      ..arcToPoint(
        Offset(_r, 0),
        radius: const Radius.circular(_r),
        clockwise: true,
      )
      ..close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(BubblePainter old) => old.tailTipX != tailTipX;
}