import 'package:flutter/material.dart';
import '../../data/sample_items.dart';
import '../../models/item.dart';
import '../home/home_screen.dart'; // for ItemCard

class CategoryScreen extends StatelessWidget {
  final String category;

  const CategoryScreen({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    // 👉 Filter items
    final List<Item> filteredItems = sampleItems
        .where((item) => item.category == category)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: filteredItems.isEmpty
            ? const Center(
                child: Text('No items found'),
              )
            : ListView.builder(
                itemCount: filteredItems.length,
                itemBuilder: (context, index) {
                  final item = filteredItems[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ItemCard(item: item),
                  );
                },
              ),
      ),
    );
  }
}