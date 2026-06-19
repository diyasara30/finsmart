import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class PdfReportsScreen extends StatefulWidget {
  const PdfReportsScreen({super.key});

  @override
  State<PdfReportsScreen> createState() => _PdfReportsScreenState();
}

class _PdfReportsScreenState extends State<PdfReportsScreen> {
  bool _generating = false;

  Future<void> _generateReport() async {
    setState(() => _generating = true);
    await Future.delayed(const Duration(milliseconds: 2000));
    if (mounted) {
      setState(() => _generating = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text('Report generated successfully!', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
          ]),
          backgroundColor: AppColors.accent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('PDF Reports'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGenerateCard(),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Monthly Reports'),
            const SizedBox(height: 12),
            ..._reports.map((r) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildReportCard(r),
            )),
            const SizedBox(height: 8),
            _buildCustomReportCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildGenerateCard() {
    return GradientCard(
      gradient: AppColors.primaryGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.picture_as_pdf_rounded, color: Colors.white, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Generate Report', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white)),
                  Text('December 2024 Summary', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withOpacity(0.75))),
                ]),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildReportStat('Transactions', '87'),
              _buildReportStat('Categories', '6'),
              _buildReportStat('Total Spent', '₹42.8k'),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: _generating ? null : _generateReport,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: _generating
                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary))
                  : const Icon(Icons.auto_awesome, size: 18),
              label: Text(_generating ? 'Generating...' : 'Generate AI Report',
                  style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportStat(String label, String value) {
    return Expanded(
      child: Column(children: [
        Text(value, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white)),
        const SizedBox(height: 2),
        Text(label, style: GoogleFonts.inter(fontSize: 11, color: Colors.white.withOpacity(0.7))),
      ]),
    );
  }

  Widget _buildReportCard(_Report r) {
    return AppCard(
      child: Row(
        children: [
          Container(
            width: 48, height: 56,
            decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(12)),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.picture_as_pdf_rounded, color: AppColors.primary, size: 22),
              const SizedBox(height: 2),
              Text('PDF', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.primary)),
            ]),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(r.title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 3),
              Text('${r.transactions} transactions • ${r.fileSize}',
                  style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(height: 4),
              Text(r.amount, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
            ]),
          ),
          Column(children: [
            _buildIconButton(Icons.download_rounded, AppColors.primary, () {}),
            const SizedBox(height: 8),
            _buildIconButton(Icons.share_rounded, AppColors.secondary, () {}),
          ]),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34, height: 34,
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 17),
      ),
    );
  }

  Widget _buildCustomReportCard() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: AppColors.secondaryLight, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.tune_rounded, color: AppColors.secondary, size: 20),
            ),
            const SizedBox(width: 10),
            Text('Custom Date Range Report', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(color: AppColors.lightGray, borderRadius: BorderRadius.circular(10)),
                child: Row(children: [
                  const Icon(Icons.calendar_today_rounded, size: 14, color: AppColors.mediumGray),
                  const SizedBox(width: 6),
                  Text('Dec 1, 2024', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textPrimary)),
                ]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('→', style: GoogleFonts.inter(fontSize: 16, color: AppColors.mediumGray)),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(color: AppColors.lightGray, borderRadius: BorderRadius.circular(10)),
                child: Row(children: [
                  const Icon(Icons.calendar_today_rounded, size: 14, color: AppColors.mediumGray),
                  const SizedBox(width: 6),
                  Text('Dec 31, 2024', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textPrimary)),
                ]),
              ),
            ),
          ]),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton.icon(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.secondary,
                side: const BorderSide(color: AppColors.secondary),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
              label: Text('Generate Custom Report', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Report {
  final String title, fileSize, amount, transactions;
  _Report(this.title, this.fileSize, this.amount, this.transactions);
}

final _reports = [
  _Report('November 2024', '1.2 MB', '₹53,240', '94'),
  _Report('October 2024', '0.98 MB', '₹67,120', '112'),
  _Report('September 2024', '1.1 MB', '₹41,800', '78'),
  _Report('August 2024', '1.4 MB', '₹58,450', '103'),
  _Report('July 2024', '0.87 MB', '₹44,990', '81'),
];
