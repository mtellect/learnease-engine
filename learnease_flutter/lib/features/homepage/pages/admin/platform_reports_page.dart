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

/// Platform role report: agents, users, cycles, saas vs house_agent revenue
/// with CSV export (POC ch.13.1). Admin-only view.
@RoutePage()
class PlatformReportsPage extends StatefulWidget {
  const PlatformReportsPage({super.key});

  @override
  State<PlatformReportsPage> createState() => _PlatformReportsPageState();
}

class _PlatformReportsPageState extends State<PlatformReportsPage> {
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
              eyebrow: 'Platform',
              title: 'Reports',
              subtitle: 'Agents, users, cycles and revenue',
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
                final cardWidth = (constraints.maxWidth - spacing * 3) / 4;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.business_outlined,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: '${report?.agents ?? 0}',
                        label: 'Agents',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.people_outlined,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: '${report?.users ?? 0}',
                        label: 'Users',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.autorenew_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '${report?.cycles ?? 0}',
                        label: 'Cycles',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.account_balance_wallet_outlined,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: currencyFormat.format(
                          report?.saasRevenue ?? 0,
                        ),
                        label: 'SaaS revenue',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Text('Revenue breakdown', style: AppTextStyles.tileTitle),
            const SizedBox(height: 12),
            _RevenueRow(
              label: 'SaaS rent (seat billing)',
              value: currencyFormat.format(report?.saasRevenue ?? 0),
              color: AppColors.deepGreen,
            ),
            const Divider(height: 24, color: AppColors.line),
            _RevenueRow(
              label: 'House agent margin',
              value: currencyFormat.format(report?.houseRevenue ?? 0),
              color: AppColors.infoBlueDeep,
            ),
            const Divider(height: 24, color: AppColors.line),
            _RevenueRow(
              label: 'Total platform revenue',
              value: currencyFormat.format(
                (report?.saasRevenue ?? 0) + (report?.houseRevenue ?? 0),
              ),
              color: AppColors.goldInk,
            ),
          ],
        ),
      ),
    );
  }
}

class _RevenueRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _RevenueRow({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: AppTextStyles.tileMeta)),
          Text(
            value,
            style: AppTextStyles.label14Bold.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
