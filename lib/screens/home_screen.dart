import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'scan_receipt_screen.dart';
import 'expense_history_screen.dart';
import 'analytics_screen.dart';
import 'budget_tracking_screen.dart';
import 'expense_search_screen.dart';
import 'pdf_reports_screen.dart';
import 'notifications_screen.dart';
import 'spending_prediction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _screens = [
    _HomeBody(onNavTap: (i) => setState(() => _selectedIndex = i)),
    const ScanReceiptScreen(),
    const AnalyticsScreen(),
    const _ProfileBody(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: AppBottomNav(
        selectedIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
      ),
    );
  }
}

// ─── Home Body ───────────────────────────────────────────────────────────────
class _HomeBody extends StatelessWidget {
  final Function(int) onNavTap;
  const _HomeBody({required this.onNavTap});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 24),
            _buildBalanceCard(),
            const SizedBox(height: 24),
            _buildQuickActions(context),
            const SizedBox(height: 24),
            _buildMoreFeatures(context),
            const SizedBox(height: 24),
            SectionHeader(title: 'Recent Expenses', actionLabel: 'See all',
                onAction: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ExpenseHistoryScreen()))),
            const SizedBox(height: 12),
            _buildRecentExpenses(),
            const SizedBox(height: 20),
            const AIInsightCard(
              insight: 'You spent 23% more on Food this month. Consider setting a stricter dining budget to save ₹2,400 monthly.',
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetsween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Good morning,', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
          Text('Barry Allen👋', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        ]),
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen())),
          child: Stack(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.notifications_outlined, color: AppColors.primary, size: 22),
            ),
            Positioned(top: 8, right: 8, child: Container(
              width: 8, height: 8,
              decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
            )),
          ]),
        ),
      ],
    );
  }

  Widget _buildBalanceCard() {
    return GradientCard(
      child: Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Total Expenses', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withOpacity(0.75))),
              const SizedBox(height: 4),
              Text('₹42,850', style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w800, color: Colors.white)),
            ]),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.account_balance_wallet_rounded, color: Colors.white, size: 28),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(height: 1, color: Colors.white.withOpacity(0.2)),
        const SizedBox(height: 16),
        Row(children: [
          _cardStat('Monthly Budget', '₹60,000'),
          Container(width: 1, height: 36, color: Colors.white.withOpacity(0.2)),
          _cardStat('Remaining', '₹17,150'),
          Container(width: 1, height: 36, color: Colors.white.withOpacity(0.2)),
          _cardStat('Saved', '₹5,200'),
        ]),
      ]),
    );
  }

  Widget _cardStat(String label, String value) => Expanded(
    child: Column(children: [
      Text(label, style: GoogleFonts.inter(fontSize: 10, color: Colors.white.withOpacity(0.7)), textAlign: TextAlign.center),
      const SizedBox(height: 4),
      Text(value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white), textAlign: TextAlign.center),
    ]),
  );

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      _QA(Icons.document_scanner_rounded, 'Scan Receipt', AppColors.primary,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanReceiptScreen()))),
      _QA(Icons.receipt_long_rounded, 'History', AppColors.secondary,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ExpenseHistoryScreen()))),
      _QA(Icons.insights_rounded, 'Analytics', const Color(0xFF8B5CF6),
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AnalyticsScreen()))),
      _QA(Icons.savings_rounded, 'Budget', AppColors.accent,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BudgetTrackingScreen()))),
    ];

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SectionHeader(title: 'Quick Actions'),
      const SizedBox(height: 12),
      Row(
        children: actions.map((a) => Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: GestureDetector(
              onTap: a.onTap,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: a.color.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: a.color.withOpacity(0.15)),
                ),
                child: Column(children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(color: a.color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                    child: Icon(a.icon, color: a.color, size: 22),
                  ),
                  const SizedBox(height: 8),
                  Text(a.label,
                      style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: a.color),
                      textAlign: TextAlign.center),
                ]),
              ),
            ),
          ),
        )).toList(),
      ),
    ]);
  }

  Widget _buildMoreFeatures(BuildContext context) {
    final features = [
      _QA(Icons.search_rounded, 'Search Expenses', AppColors.primary,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ExpenseSearchScreen()))),
      _QA(Icons.picture_as_pdf_rounded, 'PDF Reports', AppColors.error,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PdfReportsScreen()))),
      _QA(Icons.notifications_active_rounded, 'Notifications', AppColors.warning,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()))),
      _QA(Icons.auto_graph_rounded, 'Predictions', AppColors.secondary,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SpendingPredictionScreen()))),
    ];

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SectionHeader(title: 'More Features'),
      const SizedBox(height: 12),
      GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.8,
        children: features.map((f) => GestureDetector(
          onTap: f.onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: AppShadows.card,
            ),
            child: Row(children: [
              Container(
                width: 34, height: 34,
                decoration: BoxDecoration(color: f.color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                child: Icon(f.icon, color: f.color, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(f.label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary), maxLines: 2)),
            ]),
          ),
        )).toList(),
      ),
    ]);
  }

  Widget _buildRecentExpenses() {
    final expenses = [
      _Exp('Zomato Order', 'Food', '₹485', 'Today', Icons.restaurant_rounded, AppColors.secondary),
      _Exp('Big Bazaar', 'Groceries', '₹2,340', 'Yesterday', Icons.shopping_cart_rounded, AppColors.accent),
      _Exp('Ola Cab', 'Transport', '₹280', 'Dec 14', Icons.directions_car_rounded, AppColors.warning),
      _Exp('Netflix', 'Entertainment', '₹649', 'Dec 12', Icons.movie_rounded, const Color(0xFF8B5CF6)),
    ];

    return Column(
      children: expenses.map((e) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: ExpenseCard(title: e.title, category: e.category, amount: e.amount, date: e.date, categoryIcon: e.icon, categoryColor: e.color),
      )).toList(),
    );
  }
}

class _QA {
  final IconData icon; final String label; final Color color; final VoidCallback onTap;
  _QA(this.icon, this.label, this.color, this.onTap);
}

class _Exp {
  final String title, category, amount, date; final IconData icon; final Color color;
  _Exp(this.title, this.category, this.amount, this.date, this.icon, this.color);
}

// ─── Profile Body ─────────────────────────────────────────────────────────────
class _ProfileBody extends StatelessWidget {
  const _ProfileBody();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 80, height: 80,
              decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
              child: const Icon(Icons.person_rounded, color: Colors.white, size: 44),
            ),
            const SizedBox(height: 12),
            Text('Barry Allen', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            Text('barry@example.com', style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              StatChip(label: 'Expenses', value: '87', color: AppColors.primary, icon: Icons.receipt_long_rounded),
              const SizedBox(width: 10),
              StatChip(label: 'Saved', value: '₹5.2k', color: AppColors.accent, icon: Icons.savings_rounded),
            ]),
            const SizedBox(height: 28),
            ...[
              ('Edit Profile', Icons.person_outline_rounded, AppColors.primary),
              ('Spending Predictions', Icons.auto_graph_rounded, AppColors.secondary),
              ('PDF Reports', Icons.picture_as_pdf_rounded, AppColors.error),
              ('Notifications', Icons.notifications_outlined, AppColors.warning),
              ('Currency & Language', Icons.language_rounded, const Color(0xFF8B5CF6)),
              ('Privacy & Security', Icons.security_rounded, AppColors.primary),
              ('Help & Support', Icons.help_outline_rounded, AppColors.primary),
              ('Sign Out', Icons.logout_rounded, AppColors.error),
            ].map((item) {
              final isSignOut = item.$1 == 'Sign Out';
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: isSignOut ? AppColors.error.withOpacity(0.06) : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: isSignOut ? [] : AppShadows.card,
                ),
                child: ListTile(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  leading: Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(color: item.$3.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                    child: Icon(item.$2, color: item.$3, size: 18),
                  ),
                  title: Text(item.$1, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600,
                      color: isSignOut ? AppColors.error : AppColors.textPrimary)),
                  trailing: Icon(Icons.chevron_right_rounded, color: isSignOut ? AppColors.error : AppColors.mediumGray, size: 20),
                  onTap: () {
                    if (item.$1 == 'Spending Predictions') {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const SpendingPredictionScreen()));
                    } else if (item.$1 == 'PDF Reports') {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const PdfReportsScreen()));
                    } else if (item.$1 == 'Notifications') {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()));
                    }
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
