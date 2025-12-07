import 'package:flutter/material.dart';
import 'dart:math' as math;

class RadarChartWidget extends StatelessWidget {
  final List<double> values; // ex: [6, 7, 8, 5, 4]
  final List<String> labels;

  RadarChartWidget({
    required this.values,
    this.labels = const [
      "Humeur",
      "Sommeil",
      "Stress",
      "Symptômes",
      "Activité"
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: CustomPaint(
        painter: _RadarChartPainter(values, labels),
        child: Container(),
      ),
    );
  }
}

class _RadarChartPainter extends CustomPainter {
  final List<double> values;
  final List<String> labels;

  _RadarChartPainter(this.values, this.labels);

  @override
  void paint(Canvas canvas, Size size) {
    final int count = values.length;
    final double maxValue = 10;
    final Offset center = Offset(size.width / 2, size.height / 2 + 20);
    final double radius = math.min(size.width, size.height) / 2.5;

    final Paint gridPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke;

    final Paint dataPaint = Paint()
      ..color = Colors.blueAccent.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    final Paint dataLine = Paint()
      ..color = Colors.blueAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    // Draw circles ( grid )
    for (int i = 1; i <= 5; i++) {
      canvas.drawCircle(center, radius * (i / 5), gridPaint);
    }

    // Draw data points
    Path dataPath = Path();
    for (int i = 0; i < count; i++) {
      double angle = (math.pi * 2 / count) * i - math.pi / 2;
      double valueRadius = (values[i] / maxValue) * radius;

      final x = center.dx + math.cos(angle) * valueRadius;
      final y = center.dy + math.sin(angle) * valueRadius;

      if (i == 0) {
        dataPath.moveTo(x, y);
      } else {
        dataPath.lineTo(x, y);
      }

      // Draw labels outside
      final lx = center.dx + math.cos(angle) * (radius + 20);
      final ly = center.dy + math.sin(angle) * (radius + 20);

      final textPainter = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(fontSize: 12, color: Colors.black87),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      canvas.save();
      canvas.translate(lx - textPainter.width / 2, ly - textPainter.height / 2);
      textPainter.paint(canvas, Offset.zero);
      canvas.restore();
    }

    dataPath.close();

    // Fill area
    canvas.drawPath(dataPath, dataPaint);

    // Outline
    canvas.drawPath(dataPath, dataLine);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
