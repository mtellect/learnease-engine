import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/utils/csv_download.dart';
import '../../../../core/widgets/load_error_views.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../providers/reports_provider.dart';

/// Student progress report: child progress, attendance, grades, payments
/// with CSV export (POC ch.13.1). Backed by the parent report endpoint.
@RoutePage()
class StudentProgressPage extends StatefulWidget {
  const StudentProgressPage({super.key});

  @override
  State<StudentProgressPage> createState() => _StudentProgressPageState();
}

class _StudentProgressPageState extends State<StudentProgressPage> {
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
              eyebrow: 'Progress',
              title: 'My Progress',
              subtitle: 'Progress, attendance, grades and payments',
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
                        icon: Icons.trending_up_outlined,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value:
                            '${(report?.progressPct ?? 0).toStringAsFixed(0)}%',
                        label: 'Progress',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.event_available_outlined,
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
                        icon: Icons.star_outline,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '${report?.averageGrade ?? 0}',
                        label: 'Avg grade',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Text('Payments', style: AppTextStyles.tileTitle),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.line),
                boxShadow: AppShadows.shadowSm,
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.deepGreen.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.receipt_long_outlined,
                      color: AppColors.deepGreen,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Total paid', style: AppTextStyles.tileTitle),
                        const SizedBox(height: 2),
                        Text(
                          'Cycle fees for this child',
                          style: AppTextStyles.tileMeta,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    currencyFormat.format(report?.payments ?? 0),
                    style: AppTextStyles.label14Bold.copyWith(
                      color: AppColors.deepGreen,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
