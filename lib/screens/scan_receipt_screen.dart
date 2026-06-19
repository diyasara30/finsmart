import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'receipt_results_screen.dart';

class ScanReceiptScreen extends StatelessWidget {
  const ScanReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Scan Receipt'),
        backgroundColor: Colors.white,
        leading: Navigator.canPop(context) ? IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)) : null,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 8),
            _buildScanIllustration(context),
            const SizedBox(height: 32),
            PrimaryButton(
              label: 'Open Camera',
              icon: Icons.camera_alt_rounded,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReceiptResultsScreen())),
            ),
            const SizedBox(height: 12),
            OutlinedAppButton(
              label: 'Upload from Gallery',
              icon: Icons.photo_library_rounded,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReceiptResultsScreen())),
            ),
            const SizedBox(height: 32),
            const SectionHeader(title: 'Recent Scans', actionLabel: 'View all'),
            const SizedBox(height: 14),
            ..._recentScans.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(
                padding: const EdgeInsets.all(14),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReceiptResultsScreen())),
                child: Row(
                  children: [
                    Container(
                      width: 52, height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.receipt_long_rounded, color: AppColors.primary, size: 26),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.store, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                          const SizedBox(height: 3),
                          Row(children: [
                            Icon(Icons.circle, size: 6, color: s.categoryColor),
                            const SizedBox(width: 4),
                            Text(s.category, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                            const SizedBox(width: 8),
                            Text(s.date, style: GoogleFonts.inter(fontSize: 12, color: AppColors.mediumGray)),
                          ]),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(s.amount, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: AppColors.accentLight, borderRadius: BorderRadius.circular(6)),
                          child: Text('Saved', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.accent)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildScanIllustration(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 140, height: 140,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(70),
                ),
              ),
              Container(
                width: 108, height: 108,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(54),
                  boxShadow: AppShadows.elevated,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.document_scanner_rounded, color: Colors.white, size: 44),
                  ],
                ),
              ),
              Positioned(
                top: 10, right: 10,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.auto_awesome, color: Colors.white, size: 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('AI-Powered Scanning', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          Text(
            'Point your camera at any receipt. Our AI will instantly extract all items, prices, and details.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildFeatureChip(Icons.flash_on_rounded, 'Instant', AppColors.warning),
              const SizedBox(width: 8),
              _buildFeatureChip(Icons.verified_rounded, 'Accurate', AppColors.accent),
              const SizedBox(width: 8),
              _buildFeatureChip(Icons.auto_awesome, 'AI-Powered', AppColors.primary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 4),
          Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: color)),
        ],
      ),
    );
  }
}

class _RecentScan {
  final String store, category, amount, date;
  final Color categoryColor;
  _RecentScan(this.store, this.category, this.amount, this.date, this.categoryColor);
}

final _recentScans = [
  _RecentScan('Zomato', 'Food & Dining', '₹485', 'Today, 1:30 PM', AppColors.secondary),
  _RecentScan('Big Bazaar', 'Groceries', '₹2,340', 'Yesterday', AppColors.accent),
  _RecentScan('Ola Cab', 'Transport', '₹280', 'Dec 14', AppColors.warning),
  _RecentScan('Decathlon', 'Shopping', '₹3,499', 'Dec 12', const Color(0xFF8B5CF6)),
];
