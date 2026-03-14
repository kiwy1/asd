import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';

class ForecastChart extends StatelessWidget {
  const ForecastChart({
    super.key,
    required this.days,
    this.height = 180,
  });

  final List<ForecastDay> days;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (days.isEmpty) {
      return SizedBox(
        height: height,
        child: Center(
          child: Text(
            'No forecast data',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      );
    }
    return SizedBox(
      height: height,
      child: CustomPaint(
        painter: ForecastChartPainter(
          days: days,
          textStyle: Theme.of(context).textTheme.bodySmall!,
          colorScheme: Theme.of(context).colorScheme,
        ),
        size: Size.infinite,
      ),
    );
  }
}

class ForecastChartPainter extends CustomPainter {
  ForecastChartPainter({
    required this.days,
    required this.textStyle,
    required this.colorScheme,
  });

  final List<ForecastDay> days;
  final TextStyle textStyle;
  final ColorScheme colorScheme;

  @override
  void paint(Canvas canvas, Size size) {
    if (days.isEmpty) return;

    final padding = 40.0;
    final chartWidth = size.width - padding * 2;
    final chartHeight = size.height - padding * 2;
    if (chartWidth <= 0 || chartHeight <= 0) return;

    final temps = days.map((d) => (d.tempMax + d.tempMin) / 2).toList();
    final minTemp = temps.reduce((a, b) => a < b ? a : b);
    final maxTemp = temps.reduce((a, b) => a > b ? a : b);
    final tempRange = (maxTemp - minTemp).clamp(1.0, double.infinity);
    final stepX = chartWidth / (days.length - 1).clamp(1, days.length);

    final path = Path();
    final originY = padding + chartHeight;

    for (var i = 0; i < days.length; i++) {
      final x = padding + i * stepX;
      final normalized = (temps[i] - minTemp) / tempRange;
      final y = originY - normalized * chartHeight;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final paint = Paint()
      ..color = colorScheme.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, paint);

    final labelPaint = TextPainter(
      textDirection: TextDirection.ltr,
    );

    for (var i = 0; i < days.length; i++) {
      final x = padding + i * stepX;
      final day = days[i];
      final label = _dayLabel(day.date);
      labelPaint.text = TextSpan(text: label, style: textStyle);
      labelPaint.layout();
      labelPaint.paint(
        canvas,
        Offset(x - labelPaint.width / 2, size.height - 20),
      );
    }
  }

  String _dayLabel(DateTime date) {
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return weekdays[date.weekday - 1];
  }

  @override
  bool shouldRepaint(covariant ForecastChartPainter oldDelegate) {
    return oldDelegate.days != days ||
        oldDelegate.textStyle != textStyle ||
        oldDelegate.colorScheme != colorScheme;
  }
}
