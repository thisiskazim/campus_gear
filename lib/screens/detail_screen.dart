import 'package:flutter/material.dart';

import '../widgets/equipment_image.dart';
import '../models/equipment_item.dart';

class DetailScreen extends StatelessWidget {
  final ValueNotifier<Map<int, bool>> preparationStatus;
  final ValueChanged<int> onToggleSelection;

  const DetailScreen({
    super.key,
    required this.preparationStatus,
    required this.onToggleSelection,
  });

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;

    if (arguments is! EquipmentItem) {
      return Scaffold(
        appBar: AppBar(title: const Text('Ekipman Detayı')),
        body: const Center(child: Text('Ekipman bilgisi bulunamadı.')),
      );
    }

    final item = arguments;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Ekipman Detayı')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              height: 240,
              child: EquipmentImage(imagePath: item.imagePath),
            ),

            const SizedBox(height: 20),

            Chip(label: Text(item.category)),

            const SizedBox(height: 8),

            Text(
              item.name,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            Text('Ekipman Hakkında', style: theme.textTheme.titleLarge),

            const SizedBox(height: 10),

            Text(
              item.description,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
            ),

            const SizedBox(height: 24),

            Text('Teknik Özellikler', style: theme.textTheme.titleLarge),

            const SizedBox(height: 12),

            Card(
              elevation: 0,
              child: Column(
                children: item.specifications.entries.map((entry) {
                  return ListTile(
                    title: Text(entry.key),
                    subtitle: Text(entry.value),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ValueListenableBuilder<Map<int, bool>>(
            valueListenable: preparationStatus,
            builder: (context, status, child) {
              final isSelected = status.containsKey(item.id);

              return FilledButton.icon(
                onPressed: () => onToggleSelection(item.id),
                icon: Icon(
                  isSelected
                      ? Icons.remove_circle_outline
                      : Icons.add_circle_outline,
                ),
                label: Text(
                  isSelected
                      ? 'Hazırlık Listesinden Çıkar'
                      : 'Hazırlık Listesine Ekle',
                ),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  backgroundColor: isSelected
                      ? theme.colorScheme.error
                      : theme.colorScheme.primary,
                  foregroundColor: isSelected
                      ? theme.colorScheme.onError
                      : theme.colorScheme.onPrimary,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
