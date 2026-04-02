import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:flutter/material.dart';

/// Hava Durumu Bölümü
class WeatherSection extends StatelessWidget {
  final WeatherModel? weather;
  const WeatherSection({super.key, this.weather});

  @override
  Widget build(BuildContext context) {
    // weather null olsa bile tasarımın bozulmaması için bileşen gösterilir.
    // Varsayılan değerler _build metodları içerisinde verilir.
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMainInfo(context),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          _buildDetails(context),
        ],
      ),
    );
  }

  Widget _buildMainInfo(BuildContext context) {
    // Veri null ise "--" placeholder gösterilir.
    final condition = weather?.condition ?? '--';
    final temp = weather?.temp ?? '--';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              condition,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 14,
                  color: Colors.grey,
                ),
                const SizedBox(width: 4),
                const Text(
                  'İstanbul, Türkiye',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        Row(
          children: [
            Icon(
              weather == null
                  ? Icons.cloud_off_rounded
                  : Icons.wb_sunny_rounded,
              color: weather == null ? Colors.grey : Colors.orange,
              size: 32,
            ),
            const SizedBox(width: 8),
            Text(
              weather == null ? temp : '$temp',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: weather == null
                    ? Colors.grey
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetails(BuildContext context) {
    return Row(
      children: [
        _WeatherDetailItem(
          icon: Icons.water_drop_outlined,
          label: 'Nem',
          value: weather == null ? '--' : '${weather?.humidity}',
        ),
        const SizedBox(width: 16),
        _WeatherDetailItem(
          icon: Icons.air_rounded,
          label: 'Rüzgar',
          value: weather == null ? '--' : '${weather?.windSpeed}',
        ),
      ],
    );
  }
}

class _WeatherDetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _WeatherDetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 14,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 10),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
