import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class BudgetTrackingScreen extends StatelessWidget {
  const BudgetTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const totalBudget = 60000.0;
    const spent = 42850.0;
    const remaining = totalBudget - spent;
    const percent = spent / totalBudget;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Budget Tracking'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildMainBudgetCard(totalBudget, spent, remaining, percent),
            const SizedBox(height: 16),
            if (percent > 0.7) _buildWarningAlert(percent),
            if (percent > 0.7) const SizedBox(height: 16),
            _buildCategoryBudgets(),
            const SizedBox(height: 16),
            _buildSavingsGoal(),
            const SizedBox(height: 20),
            PrimaryButton(label: 'Adjust Budget', icon: Icons.edit_rounded, onTap: () => _showSetBudgetSheet(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildMainBudgetCard(double total, double spent, double remaining, double percent) {
    final Color progressColor = percent > 0.9 ? AppColors.error : percent > 0.7 ? AppColors.warning : AppColors.accent;

    return AppCard(
      child: Column(
        children: [
          Text('December 2024', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          CircularPercentIndicator(
            radius: 80,
            lineWidth: 12,
            percent: percent.clamp(0, 1),
            center: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${(percent * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                Text('used', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
            progressColor: progressColor,
            backgroundColor: AppColors.lightGray,
            circularStrokeCap: CircularStrokeCap.round,
            animation: true,
            animationDuration: 1000,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildBudgetStat('Monthly Budget', '₹${_fmt(total)}', AppColors.primary),
              Container(width: 1, height: 40, color: AppColors.lightGray),
              _buildBudgetStat('Spent', '₹${_fmt(spent)}', progressColor),
              Container(width: 1, height: 40, color: AppColors.lightGray),
              _buildBudgetStat('Remaining', '₹${_fmt(remaining)}', AppColors.accent),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBudgetStat(String label, String value, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(label, style: GoogleFonts.inter(fontSize: 10, color: AppColors.textSecondary), textAlign: TextAlign.center),
          const SizedBox(height: 4),
          Text(value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: color), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildWarningAlert(double percent) {
    return AlertCard(
      title: percent > 0.9 ? 'Budget Almost Exceeded!' : 'Budget Warning',
      message: percent > 0.9
          ? "You've used ${(percent * 100).toInt()}% of your budget. Only ₹8,650 remaining."
          : "You've used ${(percent * 100).toInt()}% of your budget. Consider slowing down spending.",
      icon: Icons.warning_amber_rounded,
      color: percent > 0.9 ? AppColors.error : AppColors.warning,
    );
  }

  Widget _buildCategoryBudgets() {
    final categories = [
      _CatBudget('Food & Dining', 12450, 15000, AppColors.secondary, Icons.restaurant_rounded),
      _CatBudget('Groceries', 9840, 12000, AppColors.accent, Icons.shopping_cart_rounded),
      _CatBudget('Transport', 5120, 5000, AppColors.warning, Icons.directions_car_rounded),
      _CatBudget('Shopping', 8650, 10000, const Color(0xFF8B5CF6), Icons.shopping_bag_rounded),
      _CatBudget('Healthcare', 3280, 5000, AppColors.error, Icons.local_hospital_rounded),
      _CatBudget('Entertainment', 3510, 5000, AppColors.primary, Icons.movie_rounded),
    ];

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Category Budgets', actionLabel: 'Edit'),
          const SizedBox(height: 16),
          ...categories.map((c) {
            final percent = (c.spent / c.budget).clamp(0.0, 1.0);
            final isOver = c.spent > c.budget;
            final color = isOver ? AppColors.error : c.color;
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(color: c.color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                        child: Icon(c.icon, color: c.color, size: 17),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(c.category, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary))),
                      Text('₹${_fmt(c.spent.toDouble())} / ₹${_fmt(c.budget.toDouble())}',
                          style: GoogleFonts.inter(fontSize: 12, color: isOver ? AppColors.error : AppColors.textSecondary, fontWeight: isOver ? FontWeight.w700 : FontWeight.w400)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: percent,
                      backgroundColor: color.withOpacity(0.12),
                      valueColor: AlwaysStoppedAnimation(color),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSavingsGoal() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.accentLight, borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.savings_rounded, color: AppColors.accent, size: 22),
              ),
              const SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Savings Goal', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                Text('Emergency Fund', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
              ]),
              const Spacer(),
              Text('₹5,200 saved', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.accent)),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: 0.26,
              backgroundColor: AppColors.accentLight,
              valueColor: const AlwaysStoppedAnimation(AppColors.accent),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('26% of ₹20,000 goal', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
              Text('₹14,800 to go', style: GoogleFonts.inter(fontSize: 12, color: AppColors.accent, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  void _showSetBudgetSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.lightGray, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 20),
              Text('Set Monthly Budget', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              AppTextField(hint: '₹ Enter budget amount', prefixIcon: Icons.currency_rupee_rounded, keyboardType: TextInputType.number),
              const SizedBox(height: 16),
              PrimaryButton(label: 'Save Budget', onTap: () => Navigator.pop(context)),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  String _fmt(double v) {
    if (v >= 1000) return '${(v / 1000).toStringAsFixed(1)}k';
    return v.toStringAsFixed(0);
  }
}

class _CatBudget {
  final String category;
  final int spent, budget;
  final Color color;
  final IconData icon;
  _CatBudget(this.category, this.spent, this.budget, this.color, this.icon);
}
