import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/sample_items.dart';
import '../../models/item.dart';
import '../item_details/item_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final bool isFiltering =
        searchQuery.trim().isNotEmpty || selectedCategory != null;

    final List<Item> filteredItems = sampleItems.where((item) {
      final query = searchQuery.toLowerCase().trim();

      final matchesSearch = query.isEmpty ||
          item.title.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query) ||
          item.location.toLowerCase().contains(query);

      final matchesCategory =
          selectedCategory == null || item.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 430),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.volunteer_activism,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bayanihan',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Share. Rent. Trust.',
                            style: TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.notifications_none),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                TextField(
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search cameras, bikes, tools...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  isFiltering ? 'Filters' : 'Explore Categories',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                if (!isFiltering)
                  GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      CategoryCard(
                        icon: Icons.camera_alt_outlined,
                        label: 'Photography',
                        isSelected: selectedCategory == 'Photography',
                        onTap: () {
                          setState(() {
                            selectedCategory =
                                selectedCategory == 'Photography'
                                    ? null
                                    : 'Photography';
                          });
                        },
                      ),
                      CategoryCard(
                        icon: Icons.handyman_outlined,
                        label: 'Tools',
                        isSelected: selectedCategory == 'Tools',
                        onTap: () {
                          setState(() {
                            selectedCategory =
                                selectedCategory == 'Tools' ? null : 'Tools';
                          });
                        },
                      ),
                      CategoryCard(
                        icon: Icons.pedal_bike_outlined,
                        label: 'Bikes',
                        isSelected: selectedCategory == 'Bikes',
                        onTap: () {
                          setState(() {
                            selectedCategory =
                                selectedCategory == 'Bikes' ? null : 'Bikes';
                          });
                        },
                      ),
                      CategoryCard(
                        icon: Icons.hiking_outlined,
                        label: 'Outdoor',
                        isSelected: selectedCategory == 'Outdoor',
                        onTap: () {
                          setState(() {
                            selectedCategory =
                                selectedCategory == 'Outdoor'
                                    ? null
                                    : 'Outdoor';
                          });
                        },
                      ),
                    ],
                  ),
                if (isFiltering)
                  SizedBox(
                    height: 48,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        SmallCategoryCard(
                          icon: Icons.camera_alt_outlined,
                          label: 'Photography',
                          isSelected: selectedCategory == 'Photography',
                          onTap: () {
                            setState(() {
                              selectedCategory =
                                  selectedCategory == 'Photography'
                                      ? null
                                      : 'Photography';
                            });
                          },
                        ),
                        const SizedBox(width: 8),
                        SmallCategoryCard(
                          icon: Icons.handyman_outlined,
                          label: 'Tools',
                          isSelected: selectedCategory == 'Tools',
                          onTap: () {
                            setState(() {
                              selectedCategory =
                                  selectedCategory == 'Tools' ? null : 'Tools';
                            });
                          },
                        ),
                        const SizedBox(width: 8),
                        SmallCategoryCard(
                          icon: Icons.pedal_bike_outlined,
                          label: 'Bikes',
                          isSelected: selectedCategory == 'Bikes',
                          onTap: () {
                            setState(() {
                              selectedCategory =
                                  selectedCategory == 'Bikes' ? null : 'Bikes';
                            });
                          },
                        ),
                        const SizedBox(width: 8),
                        SmallCategoryCard(
                          icon: Icons.hiking_outlined,
                          label: 'Outdoor',
                          isSelected: selectedCategory == 'Outdoor',
                          onTap: () {
                            setState(() {
                              selectedCategory =
                                  selectedCategory == 'Outdoor'
                                      ? null
                                      : 'Outdoor';
                            });
                          },
                        ),
                        const SizedBox(width: 12),
                      ],
                    ),
                  ),
                const SizedBox(height: 24),
                Text(
                  isFiltering ? 'Search Results' : 'Nearby Items',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                if (filteredItems.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Text(
                        'No items found',
                        style: TextStyle(color: Colors.black54),
                      ),
                    ),
                  )
                else
                  Column(
                    children: filteredItems
                        .take(isFiltering ? filteredItems.length : 3)
                        .map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: ItemCard(item: item),
                          ),
                        )
                        .toList(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? const Color(0x140F6A52) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppTheme.primaryGreen : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: AppTheme.primaryGreen),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class SmallCategoryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const SmallCategoryCard({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0x140F6A52) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppTheme.primaryGreen : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppTheme.primaryGreen),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class ItemCard extends StatelessWidget {
  final Item item;

  const ItemCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ItemDetailsScreen(item: item),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0x140F6A52),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.camera_alt,
                size: 36,
                color: AppTheme.primaryGreen,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${item.location} • ${item.category}',
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₱${item.pricePerDay.toStringAsFixed(0)}/day',
                    style: const TextStyle(
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}