import 'package:flutter/material.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';

class ForecastList extends StatelessWidget {
  const ForecastList({super.key, required this.days});

  final List<ForecastDay> days;

  @override
  Widget build(BuildContext context) {
    if (days.isEmpty) {
      return const SizedBox.shrink();
    }
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: days.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final day = days[index];
        return _ForecastRow(day: day);
      },
    );
  }
}

class _ForecastRow extends StatelessWidget {
  const _ForecastRow({required this.day});

  final ForecastDay day;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final weekday = _weekday(day.date);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 48,
            child: Text(
              weekday,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          Text(
            '${day.tempMin.round()}° / ${day.tempMax.round()}°',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _weekday(DateTime date) {
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return weekdays[date.weekday - 1];
  }
}
