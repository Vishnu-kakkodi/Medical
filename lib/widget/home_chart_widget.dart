import 'package:flutter/material.dart';

class CustomLineChart extends StatelessWidget {
  const CustomLineChart({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, double.infinity),
      painter: LineChartPainter(),
    );
  }
}

class LineChartPainter extends CustomPainter {
  final List<double> dataPoints = [200, 400, 300, 600, 200, 500, 450];
  final List<String> labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.blue.withOpacity(0.3), Colors.blue.withOpacity(0.05)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final gridPaint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 0.5;

    final textStyle = TextStyle(color: Colors.grey[600], fontSize: 10);

    // Calculate positions
    final padding = 40.0;
    final chartWidth = size.width - padding * 2;
    final chartHeight = size.height - padding * 2;
    final maxValue = 800.0;
    final stepX = chartWidth / (dataPoints.length - 1);

    // Draw horizontal grid lines and y-axis labels
    for (int i = 0; i <= 4; i++) {
      final y = padding + chartHeight - (i * chartHeight / 4);
      canvas.drawLine(
        Offset(padding, y),
        Offset(size.width - padding, y),
        gridPaint,
      );

      // Y-axis labels
      final value = (i * maxValue / 4).toInt();
      final textPainter = TextPainter(
        text: TextSpan(text: value.toString(), style: textStyle),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(padding - 30, y - textPainter.height / 2),
      );
    }

    // Create path for line and fill
    final linePath = Path();
    final fillPath = Path();

    // Start fill path from bottom
    fillPath.moveTo(padding, padding + chartHeight);

    for (int i = 0; i < dataPoints.length; i++) {
      final x = padding + (i * stepX);
      final y =
          padding + chartHeight - (dataPoints[i] / maxValue * chartHeight);

      if (i == 0) {
        linePath.moveTo(x, y);
        fillPath.lineTo(x, y);
      } else {
        linePath.lineTo(x, y);
        fillPath.lineTo(x, y);
      }

      // Draw dots
      canvas.drawCircle(Offset(x, y), 4, Paint()..color = Colors.blue);
      canvas.drawCircle(Offset(x, y), 2, Paint()..color = Colors.white);

      // Draw x-axis labels
      if (i < labels.length) {
        final textPainter = TextPainter(
          text: TextSpan(text: labels[i], style: textStyle),
          textDirection: TextDirection.ltr,
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(x - textPainter.width / 2, size.height - 20),
        );
      }
    }

    // Close fill path
    fillPath.lineTo(padding + chartWidth, padding + chartHeight);
    fillPath.close();

    // Draw fill first, then line
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(linePath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
