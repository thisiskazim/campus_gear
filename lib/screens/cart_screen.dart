import 'package:flutter/material.dart';

import '../widgets/equipment_image.dart';
import '../models/equipment_item.dart';
import '../widgets/preparation_summary.dart';

class CartScreen extends StatelessWidget {
  final List<EquipmentItem> items;
  final ValueNotifier<Map<int, bool>> preparationStatus;
  final ValueChanged<int> onRemove;
  final void Function(int itemId, bool isReady) onReadyChanged;

  const CartScreen({
    super.key,
    required this.items,
    required this.preparationStatus,
    required this.onRemove,
    required this.onReadyChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Hazırlık Listem')),
      body: SafeArea(
        child: ValueListenableBuilder<Map<int, bool>>(
          valueListenable: preparationStatus,
          builder: (context, status, child) {
            final selectedItems = items
                .where((item) => status.containsKey(item.id))
                .toList();

            if (selectedItems.isEmpty) {
              return const _EmptyCart();
            }

            final readyCount = selectedItems
                .where((item) => status[item.id] == true)
                .length;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                PreparationSummary(
                  totalCount: selectedItems.length,
                  readyCount: readyCount,
                ),
                const SizedBox(height: 24),
                Text(
                  'İhtiyaç Duyulan Ekipmanlar',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Temin ettiğiniz ekipmanları işaretleyin.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                ...selectedItems.map((item) {
                  final isReady = status[item.id] ?? false;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      elevation: 0,
                      child: Row(
                        children: [
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 56,
                            height: 56,
                            child: EquipmentImage(imagePath: item.imagePath),
                          ),
                          Expanded(
                            child: CheckboxListTile(
                              value: isReady,
                              controlAffinity: ListTileControlAffinity.leading,
                              title: Text(
                                item.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  decoration: isReady
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                              subtitle: Text(
                                isReady ? 'Hazır' : 'Eksik',
                                style: TextStyle(
                                  color: isReady
                                      ? Colors.green.shade700
                                      : Colors.orange.shade800,
                                ),
                              ),
                              onChanged: (value) {
                                onReadyChanged(item.id, value ?? false);
                              },
                            ),
                          ),
                          IconButton(
                            tooltip: 'Listeden çıkar',
                            onPressed: () => onRemove(item.id),
                            icon: Icon(
                              Icons.delete_outline,
                              color: theme.colorScheme.error,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 80,
              color: theme.colorScheme.outline,
            ),
            const SizedBox(height: 20),
            Text(
              'Hazırlık listeniz henüz boş',
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Projeniz için ihtiyaç duyduğunuz ekipmanları '
              'katalogdan seçerek hazırlık listenizi oluşturun.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.explore_outlined),
              label: const Text('Ekipmanları Keşfet'),
            ),
          ],
        ),
      ),
    );
  }
}
