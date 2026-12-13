import 'package:flutter/material.dart';

class PreparationSummary extends StatelessWidget {
  final int totalCount;
  final int readyCount;

  const PreparationSummary({
    super.key,
    required this.totalCount,
    required this.readyCount,
  });

  int get missingCount => totalCount - readyCount;

  double get progress => totalCount == 0 ? 0.0 : readyCount / totalCount;

  bool get isCompleted => totalCount > 0 && readyCount == totalCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percentage = (progress * 100).round();

    return Card(
      elevation: 0,
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Hazırlık Durumu',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '%$percentage',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isCompleted
                        ? Colors.green.shade700
                        : theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                backgroundColor: theme.colorScheme.surface,
                color: isCompleted
                    ? Colors.green.shade700
                    : theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _SummaryItem(
                    label: 'Toplam',
                    count: totalCount,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                Expanded(
                  child: _SummaryItem(
                    label: 'Hazır',
                    count: readyCount,
                    color: Colors.green.shade700,
                  ),
                ),
                Expanded(
                  child: _SummaryItem(
                    label: 'Eksik',
                    count: missingCount,
                    color: Colors.orange.shade800,
                  ),
                ),
              ],
            ),
            if (isCompleted) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: Colors.green.shade700,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Tüm ekipmanlarınız hazır! '
                        'Projenize başlayabilirsiniz.',
                        style: TextStyle(
                          color: Colors.green.shade800,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _SummaryItem({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$count',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(label),
      ],
    );
  }
}
