import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:m123/core/utils/result.dart';
import 'package:m123/features/home/presentation/providers/forecast_provider.dart';
import 'package:m123/features/home/presentation/providers/weather_provider.dart';
import 'package:m123/features/home/presentation/widgets/forecast_chart.dart';
import 'package:m123/features/home/presentation/widgets/forecast_list.dart';
import 'package:m123/features/home/presentation/widgets/weather_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherProvider);
    final forecastAsync = ref.watch(forecastProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(weatherProvider);
              ref.invalidate(forecastProvider);
            },
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              MediaQuery.paddingOf(context).left + 16,
              16,
              MediaQuery.paddingOf(context).right + 16,
              16,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  weatherAsync.when(
                    data: (result) => result.when(
                      success: (weather) => WeatherCard(weather: weather),
                      error: (failure) => _ErrorCard(
                        message: failure.message ?? 'Failed to load weather',
                      ),
                    ),
                    loading: () => const _LoadingCard(),
                    error: (e, _) => _ErrorCard(message: e.toString()),
                  ),
                  const SizedBox(height: 24),
                  forecastAsync.when(
                    data: (result) => result.when(
                      success: (days) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 4, bottom: 8),
                            child: Text(
                              '7-day forecast',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          ForecastChart(days: days),
                          const SizedBox(height: 16),
                          Card(
                            child: ForecastList(days: days),
                          ),
                        ],
                      ),
                      error: (failure) => _ErrorCard(
                        message: failure.message ?? 'Failed to load forecast',
                      ),
                    ),
                    loading: () => const _LoadingCard(),
                    error: (e, _) => _ErrorCard(message: e.toString()),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
