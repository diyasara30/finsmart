import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class SpendingPredictionScreen extends StatefulWidget {
  const SpendingPredictionScreen({super.key});

  @override
  State<SpendingPredictionScreen> createState() => _SpendingPredictionScreenState();
}

class _SpendingPredictionScreenState extends State<SpendingPredictionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.9, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Spending Prediction'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildPredictionCard(),
            const SizedBox(height: 20),
            _buildConfidenceIndicator(),
            const SizedBox(height: 20),
            _buildForecastChart(),
            const SizedBox(height: 20),
            _buildCategoryPredictions(),
            const SizedBox(height: 20),
            _buildTrendAnalysis(),
            const SizedBox(height: 20),
            const AIInsightCard(
              insight: 'Based on 6 months of data, your January spending will likely be 8% higher due to seasonal shopping patterns. Setting a ₹65,000 budget is recommended.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPredictionCard() {
    return GradientCard(
      gradient: const LinearGradient(
        colors: [Color(0xFF1E40AF), Color(0xFF0EA5E9)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 10),
              Text('AI Spending Forecast', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.9))),
            ],
          ),
          const SizedBox(height: 20),
          Text('Next Month Prediction', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withOpacity(0.7))),
          const SizedBox(height: 6),
          ScaleTransition(
            scale: _pulseAnim,
            child: Text('₹46,200', style: GoogleFonts.inter(fontSize: 42, fontWeight: FontWeight.w900, color: Colors.white)),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.trending_up_rounded, color: Color(0xFF86EFAC), size: 16),
              const SizedBox(width: 4),
              Text('+7.8% vs this month', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF86EFAC))),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildPredStat('This Month', '₹42,850', Icons.arrow_back_rounded),
              Container(width: 1, height: 36, color: Colors.white.withOpacity(0.2)),
              _buildPredStat('Predicted', '₹46,200', Icons.auto_awesome),
              Container(width: 1, height: 36, color: Colors.white.withOpacity(0.2)),
              _buildPredStat('Budget Rec.', '₹65,000', Icons.recommend_rounded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPredStat(String label, String value, IconData icon) {
    return Expanded(
      child: Column(children: [
        Icon(icon, color: Colors.white.withOpacity(0.7), size: 14),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
        const SizedBox(height: 2),
        Text(label, style: GoogleFonts.inter(fontSize: 10, color: Colors.white.withOpacity(0.65)), textAlign: TextAlign.center),
      ]),
    );
  }

  Widget _buildConfidenceIndicator() {
    const confidence = 0.87;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.accentLight, borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.psychology_rounded, color: AppColors.accent, size: 22),
              ),
              const SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('AI Confidence Score', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                Text('Based on 6 months of data', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
              ]),
              const Spacer(),
              Text('${(confidence * 100).toInt()}%',
                  style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.accent)),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: confidence,
              backgroundColor: AppColors.lightGray,
              valueColor: const AlwaysStoppedAnimation(AppColors.accent),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 10),
          Row(children: [
            _buildConfidenceLabel('Low', 0.0),
            _buildConfidenceLabel('Medium', 0.33),
            _buildConfidenceLabel('High', 0.66),
            _buildConfidenceLabel('Very High', 0.85),
          ]),
        ],
      ),
    );
  }

  Widget _buildConfidenceLabel(String label, double threshold) {
    const conf = 0.87;
    final active = conf >= threshold;
    return Expanded(
      child: Text(label,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(fontSize: 10, fontWeight: active ? FontWeight.w700 : FontWeight.w400,
              color: active ? AppColors.accent : AppColors.mediumGray)),
    );
  }

  Widget _buildForecastChart() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('6-Month Forecast', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(8)),
                child: Text('AI Predicted', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primary)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => FlLine(color: AppColors.lightGray, strokeWidth: 1),
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (v, _) {
                      const labels = ['Oct', 'Nov', 'Dec', 'Jan', 'Feb', 'Mar'];
                      final i = v.toInt();
                      if (i >= 0 && i < labels.length) {
                        final isPredicted = i >= 3;
                        return Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(labels[i],
                              style: GoogleFonts.inter(fontSize: 11,
                                  color: isPredicted ? AppColors.secondary : AppColors.mediumGray,
                                  fontWeight: isPredicted ? FontWeight.w700 : FontWeight.w400)),
                        );
                      }
                      return const SizedBox();
                    },
                  )),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                minX: 0, maxX: 5, minY: 30000, maxY: 80000,
                lineBarsData: [
                  // Actual
                  LineChartBarData(
                    spots: const [FlSpot(0, 67000), FlSpot(1, 53000), FlSpot(2, 42850)],
                    isCurved: true,
                    color: AppColors.primary,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(getDotPainter: (_, __, ___, ____) =>
                        FlDotCirclePainter(radius: 4, color: Colors.white, strokeWidth: 2, strokeColor: AppColors.primary)),
                    belowBarData: BarAreaData(show: true, gradient: LinearGradient(
                      colors: [AppColors.primary.withOpacity(0.15), Colors.transparent],
                      begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    )),
                  ),
                  // Predicted (dashed)
                  LineChartBarData(
                    spots: const [FlSpot(2, 42850), FlSpot(3, 46200), FlSpot(4, 49800), FlSpot(5, 52400)],
                    isCurved: true,
                    color: AppColors.secondary,
                    barWidth: 3,
                    dashArray: [6, 4],
                    isStrokeCapRound: true,
                    dotData: FlDotData(getDotPainter: (_, __, ___, i) => i == 0
                        ? FlDotCirclePainter(radius: 0, color: Colors.transparent, strokeWidth: 0, strokeColor: Colors.transparent)
                        : FlDotCirclePainter(radius: 4, color: Colors.white, strokeWidth: 2, strokeColor: AppColors.secondary)),
                    belowBarData: BarAreaData(show: true, gradient: LinearGradient(
                      colors: [AppColors.secondary.withOpacity(0.12), Colors.transparent],
                      begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    )),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(children: [
            _buildLegend('Actual', AppColors.primary, false),
            const SizedBox(width: 16),
            _buildLegend('AI Predicted', AppColors.secondary, true),
          ]),
        ],
      ),
    );
  }

  Widget _buildLegend(String label, Color color, bool dashed) {
    return Row(children: [
      dashed
          ? Row(children: List.generate(3, (i) => Container(
              width: 5, height: 2.5, margin: const EdgeInsets.symmetric(horizontal: 1),
              color: i.isEven ? color : Colors.transparent)))
          : Container(width: 18, height: 3, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 6),
      Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
    ]);
  }

  Widget _buildCategoryPredictions() {
    final cats = [
      _CatPred('Food & Dining', '₹12,450', '₹13,200', 0.06, AppColors.secondary, Icons.restaurant_rounded),
      _CatPred('Groceries', '₹9,840', '₹10,500', 0.07, AppColors.accent, Icons.shopping_cart_rounded),
      _CatPred('Transport', '₹5,120', '₹5,800', 0.13, AppColors.warning, Icons.directions_car_rounded),
      _CatPred('Shopping', '₹8,650', '₹10,200', 0.18, const Color(0xFF8B5CF6), Icons.shopping_bag_rounded),
    ];

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Category Predictions'),
          const SizedBox(height: 14),
          ...cats.map((c) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              children: [
                Container(
                  width: 38, height: 38,
                  decoration: BoxDecoration(color: c.color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                  child: Icon(c.icon, color: c.color, size: 19),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(c.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      Row(children: [
                        Text(c.current, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                        const Icon(Icons.arrow_forward_rounded, size: 12, color: AppColors.mediumGray),
                        Text(c.predicted, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: c.color)),
                      ]),
                    ]),
                    const SizedBox(height: 5),
                    Row(children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: (c.change + 0.3).clamp(0.0, 1.0),
                            backgroundColor: AppColors.lightGray,
                            valueColor: AlwaysStoppedAnimation(c.color),
                            minHeight: 5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('+${(c.change * 100).toInt()}%',
                          style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: c.color)),
                    ]),
                  ],
                )),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildTrendAnalysis() {
    final trends = [
      _Trend('Seasonal Spike', 'January typically shows 12-18% higher spending due to New Year shopping.', Icons.event_rounded, AppColors.warning),
      _Trend('Food Trend Rising', 'Restaurant spending has increased 3 months in a row. AI recommends meal prepping.', Icons.trending_up_rounded, AppColors.error),
      _Trend('Transport Stable', 'Commute costs are consistent. No significant change predicted.', Icons.check_circle_rounded, AppColors.accent),
    ];

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Trend Analysis'),
          const SizedBox(height: 14),
          ...trends.map((t) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AlertCard(title: t.title, message: t.message, icon: t.icon, color: t.color),
          )),
        ],
      ),
    );
  }
}

class _CatPred {
  final String name, current, predicted;
  final double change;
  final Color color;
  final IconData icon;
  _CatPred(this.name, this.current, this.predicted, this.change, this.color, this.icon);
}

class _Trend {
  final String title, message;
  final IconData icon;
  final Color color;
  _Trend(this.title, this.message, this.icon, this.color);
}
