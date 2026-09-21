import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/utils/csv_download.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/load_error_views.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../providers/agent/agent_reports_provider.dart';

/// Agent role report: enrollments, revenue, payouts, seats + tutor
/// leaderboard, with CSV export (POC ch.13.1).
@RoutePage()
class AgentReportsPage extends StatefulWidget {
  const AgentReportsPage({super.key});

  @override
  State<AgentReportsPage> createState() => _AgentReportsPageState();
}

class _AgentReportsPageState extends State<AgentReportsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AgentReportsProvider>().load();
    });
  }

  Future<void> _export() async {
    final file = await context.read<AgentReportsProvider>().export();
    if (!mounted || file == null) return;
    await downloadCsv(filename: file.filename, content: file.content);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Exported ${file.filename}.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AgentReportsProvider>();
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
        onRetry: () => context.read<AgentReportsProvider>().load(),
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
              title: 'Reports',
              subtitle: 'Agency performance and analytics',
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
                        icon: Icons.people_outlined,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: '${report?.enrollments ?? 0}',
                        label: 'Enrollments',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.account_balance_wallet_outlined,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: currencyFormat.format(
                          report?.revenue ?? 0,
                        ),
                        label: 'Revenue',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.event_seat_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '${report?.seats ?? 0}',
                        label: 'Seats used',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Text('Tutor leaderboard', style: AppTextStyles.tileTitle),
            const SizedBox(height: 12),
            if (report == null || report.leaderboard.isEmpty)
              const EmptyState(
                icon: Icons.leaderboard_outlined,
                title: 'No leaderboard yet',
                message: 'Tutor activity will appear here.',
              )
            else
              ...report.leaderboard.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: HoverLift(
                    child: _LeaderboardRow(
                      name: entry.displayName,
                      sessions: entry.sessions,
                      earnings: currencyFormat.format(entry.earnings),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LeaderboardRow extends StatelessWidget {
  final String name;
  final int sessions;
  final String earnings;

  const _LeaderboardRow({
    required this.name,
    required this.sessions,
    required this.earnings,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.line),
          boxShadow: AppShadows.shadowSm,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.deepGreen.withValues(alpha: 0.1),
              child: Text(
                name.isNotEmpty ? name[0] : '?',
                style: AppTextStyles.buttonText.copyWith(
                  fontSize: 16,
                  color: AppColors.deepGreen,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.tileTitle),
                  const SizedBox(height: 2),
                  Text(
                    '$sessions sessions · $earnings earned',
                    style: AppTextStyles.tileMeta,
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
