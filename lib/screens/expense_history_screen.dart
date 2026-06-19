import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ExpenseHistoryScreen extends StatefulWidget {
  const ExpenseHistoryScreen({super.key});

  @override
  State<ExpenseHistoryScreen> createState() => _ExpenseHistoryScreenState();
}

class _ExpenseHistoryScreenState extends State<ExpenseHistoryScreen> {
  int _selectedCategory = 0;
  final _categories = ['All', 'Food', 'Groceries', 'Transport', 'Shopping', 'Entertainment'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Expense History'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)),
        actions: [
          IconButton(icon: const Icon(Icons.tune_rounded, color: AppColors.primary), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Column(
              children: [
                // Search bar
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: AppShadows.card,
                  ),
                  child: TextField(
                    style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Search expenses...',
                      hintStyle: GoogleFonts.inter(fontSize: 14, color: AppColors.mediumGray),
                      prefixIcon: const Icon(Icons.search_rounded, color: AppColors.mediumGray, size: 20),
                      suffixIcon: const Icon(Icons.mic_rounded, color: AppColors.primary, size: 20),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                // Category filter
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) => CategoryBadge(
                      label: _categories[i],
                      color: _categoryColors[i % _categoryColors.length],
                      selected: _selectedCategory == i,
                      onTap: () => setState(() => _selectedCategory = i),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _expenseGroups.length,
              itemBuilder: (_, groupIndex) {
                final group = _expenseGroups[groupIndex];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(group.date, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
                          Text(group.total, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
                        ],
                      ),
                    ),
                    ...group.expenses.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ExpenseCard(
                        title: e.title,
                        category: e.category,
                        amount: e.amount,
                        date: e.time,
                        categoryIcon: e.icon,
                        categoryColor: e.color,
                      ),
                    )),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

const _categoryColors = [
  AppColors.primary, AppColors.secondary, AppColors.accent,
  AppColors.warning, Color(0xFF8B5CF6), AppColors.error,
];

class _ExpGroup {
  final String date, total;
  final List<_Exp> expenses;
  _ExpGroup(this.date, this.total, this.expenses);
}

class _Exp {
  final String title, category, amount, time;
  final IconData icon;
  final Color color;
  _Exp(this.title, this.category, this.amount, this.time, this.icon, this.color);
}

final _expenseGroups = [
  _ExpGroup('Today', '₹765', [
    _Exp('Zomato', 'Food & Dining', '₹485', '1:30 PM', Icons.restaurant_rounded, AppColors.secondary),
    _Exp('Auto Rickshaw', 'Transport', '₹80', '9:15 AM', Icons.directions_car_rounded, AppColors.warning),
    _Exp('Tea & Snacks', 'Food', '₹200', '4:00 PM', Icons.coffee_rounded, AppColors.secondary),
  ]),
  _ExpGroup('Yesterday', '₹2,620', [
    _Exp('Big Bazaar', 'Groceries', '₹2,340', '5:00 PM', Icons.shopping_cart_rounded, AppColors.accent),
    _Exp('Ola Cab', 'Transport', '₹280', '8:30 AM', Icons.local_taxi_rounded, AppColors.warning),
  ]),
  _ExpGroup('Dec 14, 2024', '₹5,848', [
    _Exp('Decathlon', 'Shopping', '₹3,499', '2:00 PM', Icons.sports_soccer_rounded, const Color(0xFF8B5CF6)),
    _Exp('Pizza Hut', 'Food', '₹1,200', '7:30 PM', Icons.local_pizza_rounded, AppColors.secondary),
    _Exp('Ola Cab', 'Transport', '₹280', '2:00 PM', Icons.local_taxi_rounded, AppColors.warning),
    _Exp('Netflix', 'Entertainment', '₹649', '11:59 PM', Icons.movie_rounded, const Color(0xFF8B5CF6)),
    _Exp('Medicine', 'Healthcare', '₹220', '10:00 AM', Icons.local_pharmacy_rounded, AppColors.error),
  ]),
];
