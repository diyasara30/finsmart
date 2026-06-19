import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _selectedFilter = 0;
  final _filters = ['All', 'Alerts', 'Savings', 'Summary'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Smart Notifications'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text('Mark all read', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) => CategoryBadge(
                  label: _filters[i],
                  color: _filterColors[i],
                  selected: _selectedFilter == i,
                  onTap: () => setState(() => _selectedFilter = i),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildSection('🚨 Budget Alerts', _budgetAlerts),
                const SizedBox(height: 20),
                _buildSection('📈 Spending Alerts', _spendingAlerts),
                const SizedBox(height: 20),
                _buildSection('💡 Savings Recommendations', _savingsRecs),
                const SizedBox(height: 20),
                _buildSection('📊 Monthly Summary', _monthlySummary),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<_Notif> notifs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 10),
        ...notifs.map((n) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _buildNotifCard(n),
        )),
      ],
    );
  }

  Widget _buildNotifCard(_Notif n) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: n.unread ? n.color.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: n.unread ? n.color.withOpacity(0.2) : Colors.transparent),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(color: n.color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                child: Icon(n.icon, color: n.color, size: 22),
              ),
              if (n.unread)
                Positioned(
                  top: 0, right: 0,
                  child: Container(
                    width: 10, height: 10,
                    decoration: BoxDecoration(color: n.color, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(n.title,
                        style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  Text(n.time, style: GoogleFonts.inter(fontSize: 11, color: AppColors.mediumGray)),
                ],
              ),
              const SizedBox(height: 4),
              Text(n.message,
                  style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary, height: 1.45),
                  maxLines: 2, overflow: TextOverflow.ellipsis),
              if (n.action != null) ...[
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () {},
                  child: Text(n.action!, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: n.color)),
                ),
              ],
            ]),
          ),
        ],
      ),
    );
  }
}

const _filterColors = [AppColors.primary, AppColors.error, AppColors.accent, AppColors.secondary];

class _Notif {
  final String title, message, time;
  final String? action;
  final IconData icon;
  final Color color;
  final bool unread;
  _Notif(this.title, this.message, this.time, this.icon, this.color, {this.action, this.unread = false});
}

final _budgetAlerts = [
  _Notif(
    'Transport Budget Exceeded!',
    'You have spent ₹5,120 on Transport — ₹120 over your ₹5,000 budget.',
    '2h ago', Icons.directions_car_rounded, AppColors.error,
    action: 'Adjust Budget →', unread: true,
  ),
  _Notif(
    'Food Budget at 83%',
    'You\'ve used ₹12,450 of your ₹15,000 food budget. Only ₹2,550 remaining.',
    '5h ago', Icons.restaurant_rounded, AppColors.warning,
    action: 'View Details →', unread: true,
  ),
];

final _spendingAlerts = [
  _Notif(
    'Spending Up 23% vs Last Month',
    'Your food expenses increased significantly this month. Consider reducing restaurant visits.',
    'Yesterday', Icons.trending_up_rounded, AppColors.warning,
    action: 'See Analysis →',
  ),
  _Notif(
    'Large Transaction Detected',
    'A ₹3,499 purchase at Decathlon was recorded on Dec 14.',
    'Dec 14', Icons.payments_rounded, AppColors.primary,
    unread: true,
  ),
];

final _savingsRecs = [
  _Notif(
    'Save ₹3,200 Monthly',
    'Reducing restaurant orders from 14 to 5 per month could save you ₹3,200 each month.',
    'Today', Icons.lightbulb_rounded, AppColors.accent,
    action: 'Learn More →', unread: true,
  ),
  _Notif(
    'Switch to Annual Netflix Plan',
    'Switching to an annual Netflix plan saves ₹1,600 yearly compared to monthly billing.',
    'Dec 13', Icons.savings_rounded, AppColors.accent,
    action: 'View Tip →',
  ),
  _Notif(
    'Grocery Bulk Buy Opportunity',
    'Buying staples in bulk from Big Bazaar could reduce grocery costs by up to 18%.',
    'Dec 10', Icons.shopping_cart_rounded, AppColors.secondary,
  ),
];

final _monthlySummary = [
  _Notif(
    'November Summary Ready',
    'Your November expense report is ready. Total spent: ₹53,240 across 94 transactions.',
    'Dec 1', Icons.summarize_rounded, AppColors.primary,
    action: 'View Report →',
  ),
  _Notif(
    'You Saved ₹6,760 in November',
    'Great job! You stayed under budget by ₹6,760 last month. Keep it up!',
    'Dec 1', Icons.emoji_events_rounded, AppColors.accent,
  ),
];
