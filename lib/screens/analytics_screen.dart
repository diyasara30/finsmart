import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _touchedPieIndex = -1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Analytics'),
        leading: Navigator.canPop(context) ? IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)) : null,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.mediumGray,
          indicatorColor: AppColors.primary,
          indicatorWeight: 2.5,
          labelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
          tabs: const [Tab(text: 'Overview'), Tab(text: 'Trends'), Tab(text: 'Categories')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOverviewTab(),
          _buildTrendsTab(),
          _buildCategoriesTab(),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildPieChart(),
          const SizedBox(height: 20),
          _buildTopCategories(),
          const SizedBox(height: 20),
          const AIInsightCard(insight: 'Food spending increased 23% vs last month. Your biggest saving opportunity is reducing restaurant orders by 3x/week — saving up to ₹3,200 monthly.'),
        ],
      ),
    );
  }

  Widget _buildTrendsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildBarChart(),
          const SizedBox(height: 20),
          _buildLineChart(),
        ],
      ),
    );
  }

  Widget _buildCategoriesTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          ..._pieData.map((d) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AppCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: d.color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                        child: Icon(d.icon, color: d.color, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(d.label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                        Text('${d.transactions} transactions', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                      ])),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text(d.amount, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                        Text('${d.percent.toInt()}%', style: GoogleFonts.inter(fontSize: 12, color: d.color, fontWeight: FontWeight.w600)),
                      ]),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: d.percent / 100,
                      backgroundColor: d.color.withOpacity(0.12),
                      valueColor: AlwaysStoppedAnimation(d.color),
                      minHeight: 5,
                    ),
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildPieChart() {
    return AppCard(
      child: Column(
        children: [
          const SectionHeader(title: 'Spending by Category'),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                pieTouchData: PieTouchData(
                  touchCallback: (event, response) {
                    setState(() {
                      if (!event.isInterestedForInteractions || response == null || response.touchedSection == null) {
                        _touchedPieIndex = -1;
                        return;
                      }
                      _touchedPieIndex = response.touchedSection!.touchedSectionIndex;
                    });
                  },
                ),
                sectionsSpace: 3,
                centerSpaceRadius: 52,
                sections: _pieData.asMap().entries.map((e) {
                  final i = e.key;
                  final d = e.value;
                  final isTouched = i == _touchedPieIndex;
                  return PieChartSectionData(
                    color: d.color,
                    value: d.percent,
                    title: '${d.percent.toInt()}%',
                    radius: isTouched ? 70 : 60,
                    titleStyle: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16, runSpacing: 8,
            children: _pieData.map((d) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 10, height: 10, decoration: BoxDecoration(color: d.color, borderRadius: BorderRadius.circular(3))),
                const SizedBox(width: 4),
                Text(d.label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
              ],
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTopCategories() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Top Categories'),
          const SizedBox(height: 14),
          ..._pieData.take(4).map((d) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(color: d.color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                  child: Icon(d.icon, color: d.color, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(d.label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      Text(d.amount, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                    ]),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: d.percent / 100,
                        backgroundColor: d.color.withOpacity(0.1),
                        valueColor: AlwaysStoppedAnimation(d.color),
                        minHeight: 5,
                      ),
                    ),
                  ],
                )),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Monthly Spending'),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 80000,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem('₹${rod.toY.toInt()}', GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600));
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (value, _) {
                    const months = ['J', 'F', 'M', 'A', 'M', 'J', 'J', 'A', 'S', 'O', 'N', 'D'];
                    if (value.toInt() < months.length) {
                      return Text(months[value.toInt()], style: GoogleFonts.inter(fontSize: 11, color: AppColors.mediumGray));
                    }
                    return const SizedBox();
                  })),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => FlLine(color: AppColors.lightGray, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: false),
                barGroups: [35000, 42000, 38000, 55000, 48000, 62000, 45000, 58000, 42000, 67000, 53000, 42850]
                    .asMap()
                    .entries
                    .map((e) => BarChartGroupData(
                          x: e.key,
                          barRods: [
                            BarChartRodData(
                              toY: e.value.toDouble(),
                              color: e.key == 11 ? AppColors.primary : AppColors.primary.withOpacity(0.35),
                              width: 16,
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                            ),
                          ],
                        ))
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLineChart() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Spending Trend'),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => FlLine(color: AppColors.lightGray, strokeWidth: 1),
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
                    const labels = ['Sep', 'Oct', 'Nov', 'Dec'];
                    final i = v.toInt();
                    if (i >= 0 && i < labels.length) {
                      return Text(labels[i], style: GoogleFonts.inter(fontSize: 11, color: AppColors.mediumGray));
                    }
                    return const SizedBox();
                  })),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                minX: 0, maxX: 3, minY: 30000, maxY: 70000,
                lineBarsData: [
                  LineChartBarData(
                    spots: const [FlSpot(0, 42000), FlSpot(1, 67000), FlSpot(2, 53000), FlSpot(3, 42850)],
                    isCurved: true,
                    color: AppColors.primary,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(radius: 4, color: Colors.white, strokeWidth: 2, strokeColor: AppColors.primary)),
                    belowBarData: BarAreaData(show: true, gradient: LinearGradient(
                      colors: [AppColors.primary.withOpacity(0.2), AppColors.primary.withOpacity(0)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    )),
                  ),
                  LineChartBarData(
                    spots: const [FlSpot(0, 50000), FlSpot(1, 55000), FlSpot(2, 58000), FlSpot(3, 60000)],
                    isCurved: true,
                    color: AppColors.secondary.withOpacity(0.5),
                    barWidth: 2,
                    dashArray: [6, 4],
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(show: false),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildLegend('Actual Spend', AppColors.primary),
              const SizedBox(width: 16),
              _buildLegend('Budget Line', AppColors.secondary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(String label, Color color) {
    return Row(
      children: [
        Container(width: 18, height: 3, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 6),
        Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }
}

class _PieData {
  final String label, amount;
  final double percent;
  final Color color;
  final IconData icon;
  final int transactions;
  _PieData(this.label, this.amount, this.percent, this.color, this.icon, this.transactions);
}

final _pieData = [
  _PieData('Food & Dining', '₹12,450', 29, AppColors.secondary, Icons.restaurant_rounded, 24),
  _PieData('Groceries', '₹9,840', 23, AppColors.accent, Icons.shopping_cart_rounded, 8),
  _PieData('Transport', '₹5,120', 12, AppColors.warning, Icons.directions_car_rounded, 31),
  _PieData('Shopping', '₹8,650', 20, const Color(0xFF8B5CF6), Icons.shopping_bag_rounded, 12),
  _PieData('Healthcare', '₹3,280', 8, AppColors.error, Icons.local_hospital_rounded, 5),
  _PieData('Entertainment', '₹3,510', 8, AppColors.primary, Icons.movie_rounded, 7),
];
