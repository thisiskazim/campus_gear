import 'package:flutter/material.dart';

import '../data/equipment_data.dart';
import '../models/equipment_item.dart';
import '../widgets/equipment_card.dart';
import 'cart_screen.dart';
import 'detail_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final List<EquipmentItem> _items = EquipmentData.getItems();

  final ValueNotifier<Map<int, bool>> _preparationStatus =
      ValueNotifier<Map<int, bool>>(const {});

  String _searchQuery = '';

  String _normalize(String value) {
    return value.trim().replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase();
  }

  List<EquipmentItem> get _filteredItems {
    final query = _normalize(_searchQuery);

    if (query.isEmpty) {
      return _items;
    }

    return _items.where((item) {
      return _normalize(item.name).contains(query) ||
          _normalize(item.category).contains(query);
    }).toList();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
  }

  // Ekipmanı hazırlık listesine ekler veya çıkarır.
  void _toggleSelection(int itemId) {
    final updatedStatus = Map<int, bool>.of(_preparationStatus.value);

    if (updatedStatus.containsKey(itemId)) {
      updatedStatus.remove(itemId);
    } else {
      updatedStatus[itemId] = false;
    }

    _preparationStatus.value = Map.unmodifiable(updatedStatus);
  }

  // Ekipmanın hazır veya eksik durumunu günceller.
  void _setReady(int itemId, bool isReady) {
    if (!_preparationStatus.value.containsKey(itemId)) {
      return;
    }

    final updatedStatus = Map<int, bool>.of(_preparationStatus.value);

    updatedStatus[itemId] = isReady;

    _preparationStatus.value = Map.unmodifiable(updatedStatus);
  }

  // Ekipmanı hazırlık listesinden çıkarır.
  void _removeSelection(int itemId) {
    final updatedStatus = Map<int, bool>.of(_preparationStatus.value);

    updatedStatus.remove(itemId);

    _preparationStatus.value = Map.unmodifiable(updatedStatus);
  }

  void _openDetail(EquipmentItem item) {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        settings: RouteSettings(arguments: item),
        builder: (context) => DetailScreen(
          preparationStatus: _preparationStatus,
          onToggleSelection: _toggleSelection,
        ),
      ),
    );
  }

  void _openCart() {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (context) => CartScreen(
          items: _items,
          preparationStatus: _preparationStatus,
          onRemove: _removeSelection,
          onReadyChanged: _setReady,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _preparationStatus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredItems = _filteredItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CampusGear',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          ValueListenableBuilder<Map<int, bool>>(
            valueListenable: _preparationStatus,
            builder: (context, status, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: IconButton(
                  tooltip: 'Hazırlık listem (${status.length})',
                  onPressed: _openCart,
                  icon: Badge(
                    label: Text('${status.length}'),
                    child: const Icon(Icons.assignment_outlined),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ekipmanları Keşfet',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Atölye ve teknik projelerin için hazırlık yap.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                onChanged: _onSearchChanged,
                decoration: const InputDecoration(
                  hintText: 'Ekipman veya kategori ara...',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '${filteredItems.length} ekipman',
                style: theme.textTheme.titleSmall,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: filteredItems.isEmpty
                    ? const _EmptySearchResult()
                    : GridView.builder(
                        itemCount: filteredItems.length,
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 230,
                              mainAxisExtent: 230,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                        itemBuilder: (context, index) {
                          final item = filteredItems[index];

                          return EquipmentCard(
                            item: item,
                            onTap: () => _openDetail(item),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptySearchResult extends StatelessWidget {
  const _EmptySearchResult();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 64, color: theme.colorScheme.outline),
          const SizedBox(height: 16),
          Text('Ekipman bulunamadı', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          const Text('Farklı bir arama yapmayı deneyin.'),
        ],
      ),
    );
  }
}
