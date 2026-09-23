import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/utils/csv_download.dart';
import '../../../../core/widgets/load_error_views.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../providers/reports_provider.dart';

/// Tutor role report: sessions, attendance, take-homes, earnings,
/// conversion %, with CSV export (POC ch.13.1).
@RoutePage()
class TutorReportsPage extends StatefulWidget {
  const TutorReportsPage({super.key});

  @override
  State<TutorReportsPage> createState() => _TutorReportsPageState();
}

class _TutorReportsPageState extends State<TutorReportsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ReportsProvider>().load();
    });
  }

  Future<void> _export() async {
    final file = await context.read<ReportsProvider>().export();
    if (!mounted || file == null) return;
    await downloadCsv(filename: file.filename, content: file.content);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Exported ${file.filename}.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReportsProvider>();
    final report = provider.report;
    final currencyFormat = NumberFormat.currency(
      symbol: '₦',
      decimalDigits: 0,
    );

    if (provider.loading && report == null) {
      return const LoadingView();
    }
    if (provider.error != null && report == null) {
      return ErrorView(
        message: provider.error!,
        onRetry: provider.load,
      );
    }

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: 'Analytics',
              title: 'My Report',
              subtitle: 'Sessions, earnings and performance',
              bottom: Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: _export,
                  icon: const Icon(Icons.download_outlined, size: 18),
                  label: const Text('Export CSV'),
                ),
              ),
            ),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                const spacing = 12.0;
                final cardWidth = (constraints.maxWidth - spacing * 2) / 3;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.video_library_outlined,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: '${report?.sessions ?? 0}',
                        label: 'Sessions',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.trending_up_outlined,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value:
                            '${(report?.attendancePct ?? 0).toStringAsFixed(0)}%',
                        label: 'Attendance',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.account_balance_wallet_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: currencyFormat.format(report?.earnings ?? 0),
                        label: 'Earnings',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Text('Performance', style: AppTextStyles.tileTitle),
            const SizedBox(height: 12),
            _PerformanceRow(
              label: 'Take-homes assigned',
              value: '${report?.takeHomes ?? 0}',
            ),
            const Divider(height: 24, color: AppColors.line),
            _PerformanceRow(
              label: 'Conversion rate',
              value: '${(report?.conversionPct ?? 0).toStringAsFixed(0)}%',
            ),
            const Divider(height: 24, color: AppColors.line),
            _PerformanceRow(
              label: 'Total earnings',
              value: currencyFormat.format(report?.earnings ?? 0),
            ),
          ],
        ),
      ),
    );
  }
}

class _PerformanceRow extends StatelessWidget {
  final String label;
  final String value;

  const _PerformanceRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppTextStyles.tileMeta)),
          Text(value, style: AppTextStyles.label14Bold),
        ],
      ),
    );
  }
}
