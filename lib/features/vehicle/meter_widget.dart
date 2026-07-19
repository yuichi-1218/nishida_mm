import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class MeterWidget extends StatelessWidget {
  const MeterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: const Color(0xFF000510),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildMeterBase(title: "ECO", valueText: "30", label: "POWER"),
            SizedBox(
              width: 300,
              height: 300,
              child: CustomPaint(painter: SpeedmeterPainter(currentSpeed: 50)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMeterBase({
    required String title,
    required String valueText,
    required String label,
  }) {
    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.blueAccent, width: 2),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}

class SpeedmeterPainter extends CustomPainter {
  final double currentSpeed;
  final double maxSpeed = 180.0;

  SpeedmeterPainter({required this.currentSpeed});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final radius = size.width / 2;

    const startAngle = 135 * (pi / 180);
    const sweepAngle = 270 * (pi / 180);

    // ------------------------------------------------
    // 1. ゲージの背景（薄い青い線）を描く
    // ------------------------------------------------

    final bgPaint = Paint()
      ..color = Colors.blue.withOpacity(0.2)
      ..strokeWidth = 15
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      bgPaint,
    );

    // ------------------------------------------------
    // 2. 目盛りを描く
    // ------------------------------------------------

    final tickPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2;

    for (int i = 0; i <= 10; i++) {
      double value = i * 20.0;
      canvas.save();

      double angle = startAngle + (sweepAngle * (i / 10));
      canvas.translate(center.dx, center.dy);

      canvas.rotate(angle);

      canvas.drawLine(Offset(radius - 20.0, 0), Offset(radius, 0), tickPaint);
      canvas.restore();

      double textRadius = radius - 45.0;
      // double textX = center.dx * cos(angle);
      // double textY = center.dy * sin(angle);

      double textX = center.dx + (textRadius * cos(angle));
      double textY = center.dy + (textRadius * sin(angle));

      final textPainter = TextPainter(
        text: TextSpan(
          text: value.toInt().toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(textX - textPainter.width / 2, textY - textPainter.height / 2),
      );
    }

    // ------------------------------------------------
    // 3. 針の描画
    // ------------------------------------------------

    final needlePaint = Paint()
      ..color = Colors.cyanAccent
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    double speedRatio = currentSpeed / maxSpeed;
    double needAngle = startAngle + (sweepAngle * speedRatio);

    canvas.drawLine(
      center,
      Offset(
        center.dx + (radius - 30) * cos(needAngle),
        center.dy + (radius - 30) * sin(needAngle),
      ),
      needlePaint,
    );
  }

  @override
  bool shouldRepaint(SpeedmeterPainter oldDelegate) {
    // スピードが変わった時だけ再描画する
    return oldDelegate.currentSpeed != currentSpeed;
  }
}
