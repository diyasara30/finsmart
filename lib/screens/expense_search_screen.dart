import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ExpenseSearchScreen extends StatefulWidget {
  const ExpenseSearchScreen({super.key});

  @override
  State<ExpenseSearchScreen> createState() => _ExpenseSearchScreenState();
}

class _ExpenseSearchScreenState extends State<ExpenseSearchScreen> {
  String _query = '';
  String? _selectedItem;

  final _allItems = [
    _SearchItem('Maggi Noodles', 'Food', 144, 6, AppColors.secondary, Icons.ramen_dining_rounded),
    _SearchItem('Zomato Order', 'Food & Dining', 485, 14, AppColors.secondary, Icons.restaurant_rounded),
    _SearchItem('Amul Butter', 'Dairy', 260, 4, AppColors.accent, Icons.shopping_cart_rounded),
    _SearchItem('Ola Cab', 'Transport', 280, 22, AppColors.warning, Icons.local_taxi_rounded),
    _SearchItem('Netflix', 'Entertainment', 649, 1, const Color(0xFF8B5CF6), Icons.movie_rounded),
    _SearchItem('Aashirvaad Atta', 'Groceries', 285, 3, AppColors.accent, Icons.shopping_bag_rounded),
    _SearchItem('Pizza Hut', 'Food & Dining', 1200, 5, AppColors.secondary, Icons.local_pizza_rounded),
    _SearchItem('Paracetamol', 'Healthcare', 35, 8, AppColors.error, Icons.local_pharmacy_rounded),
    _SearchItem('Tata Salt', 'Groceries', 24, 7, AppColors.accent, Icons.kitchen_rounded),
    _SearchItem('Dove Shampoo', 'Personal Care', 198, 2, const Color(0xFF8B5CF6), Icons.spa_rounded),
  ];

  List<_SearchItem> get _filtered => _query.isEmpty
      ? _allItems
      : _allItems.where((i) => i.name.toLowerCase().contains(_query.toLowerCase()) || i.category.toLowerCase().contains(_query.toLowerCase())).toList();

  @override
  Widget build(BuildContext context) {
    final selected = _selectedItem != null ? _allItems.firstWhere((i) => i.name == _selectedItem) : null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Search Expenses'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Column(
              children: [
                // Search field
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: AppShadows.card,
                  ),
                  child: TextField(
                    onChanged: (v) => setState(() { _query = v; _selectedItem = null; }),
                    style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Search by item name or category...',
                      hintStyle: GoogleFonts.inter(fontSize: 14, color: AppColors.mediumGray),
                      prefixIcon: const Icon(Icons.search_rounded, color: AppColors.primary, size: 22),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(icon: const Icon(Icons.close_rounded, size: 18), onPressed: () => setState(() { _query = ''; _selectedItem = null; }))
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Summary strip when item selected
                if (selected != null)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                          child: Icon(selected.icon, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(selected.name, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                            Text('${selected.count} purchases • ${selected.category}',
                                style: GoogleFonts.inter(fontSize: 12, color: Colors.white.withOpacity(0.8))),
                          ]),
                        ),
                        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                          Text('₹${selected.amount * selected.count}',
                              style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
                          Text('total spent', style: GoogleFonts.inter(fontSize: 11, color: Colors.white.withOpacity(0.7))),
                        ]),
                      ],
                    ),
                  ),
                if (selected != null) const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${_filtered.length} results',
                        style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
                    if (_query.isNotEmpty)
                      Text('Showing matches for "$_query"',
                          style: GoogleFonts.inter(fontSize: 12, color: AppColors.primary)),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),

          // Results list
          Expanded(
            child: _filtered.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final item = _filtered[i];
                      final isSelected = _selectedItem == item.name;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedItem = isSelected ? null : item.name),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primaryLight : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected ? AppColors.primary.withOpacity(0.4) : Colors.transparent,
                              width: 1.5,
                            ),
                            boxShadow: AppShadows.card,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44, height: 44,
                                decoration: BoxDecoration(
                                  color: item.color.withOpacity(isSelected ? 0.2 : 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(item.icon, color: item.color, size: 22),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(item.name,
                                      style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                                  const SizedBox(height: 2),
                                  Row(children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(color: item.color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                                      child: Text(item.category, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: item.color)),
                                    ),
                                    const SizedBox(width: 6),
                                    Text('${item.count}x purchased',
                                        style: GoogleFonts.inter(fontSize: 11, color: AppColors.mediumGray)),
                                  ]),
                                ]),
                              ),
                              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                Text('₹${item.amount}',
                                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                                Text('per unit', style: GoogleFonts.inter(fontSize: 11, color: AppColors.mediumGray)),
                                const SizedBox(height: 2),
                                Text('Total: ₹${item.amount * item.count}',
                                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: item.color)),
                              ]),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
            child: const Icon(Icons.search_off_rounded, color: AppColors.primary, size: 44),
          ),
          const SizedBox(height: 16),
          Text('No results found', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          Text('Try searching with a different keyword', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _SearchItem {
  final String name, category;
  final int amount, count;
  final Color color;
  final IconData icon;
  _SearchItem(this.name, this.category, this.amount, this.count, this.color, this.icon);
}
