import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../../core/widgets/detail_back_button.dart';
import '../../../core/widgets/load_error_views.dart';
import '../../../core/widgets/page_header.dart';
import '../../../core/widgets/section_label.dart';
import '../providers/ledger_provider.dart';

/// Four-wallet double-entry ledger (POC ch.8.1): projected balances, recent
/// entries and the core money movements.
@RoutePage()
class LedgerPage extends StatefulWidget {
  const LedgerPage({super.key});

  @override
  State<LedgerPage> createState() => _LedgerPageState();
}

class _LedgerPageState extends State<LedgerPage> {
  static const _parent = 'acct-parent-adaeze';
  static const _agentHouse = 'acct-agent-house';
  static const _agentBright = 'acct-agent-bright';
  static const _tutorJane = 'acct-tutor-jane';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LedgerProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LedgerProvider>();

    if (provider.loading && provider.summary == null) {
      return const LoadingView();
    }
    if (provider.error != null && provider.summary == null) {
      return ErrorView(
        message: provider.error!,
        onRetry: () => context.read<LedgerProvider>().load(),
      );
    }

    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        padding: EdgeInsets.all(context.pagePadding),
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: Column(
          children: [
            PageHeader(
              leading: DetailBackButton(
                onBack: () => AutoTabsRouter.of(context).setActiveIndex(0),
              ),
              eyebrow: 'Money',
              title: 'Ledger',
              subtitle: 'Four-wallet double-entry · wallets are projections',
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  const SectionLabel('Balances'),
                  const SizedBox(height: 8),
                  ...provider.balances.map(
                    (b) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _BalanceRow(balance: b),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const SectionLabel('Movements'),
                  const SizedBox(height: 8),
                  _Actions(provider: provider),
                  const SizedBox(height: 16),
                  const SectionLabel('Recent entries'),
                  const SizedBox(height: 8),
                  ...provider.entries.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _EntryCard(entry: e),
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

class _BalanceRow extends StatelessWidget {
  final WalletBalance balance;

  const _BalanceRow({required this.balance});

  @override
  Widget build(BuildContext context) {
    final account = balance.account;
    final isExternal = account.kind == WalletKind.gateway;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(account.name, style: AppTextStyles.tileTitle),
                const SizedBox(height: 2),
                Text(
                  '${account.kind.name}'
                  '${account.subledger != null ? ' · ${account.subledger}' : ''}',
                  style: AppTextStyles.tileMeta,
                ),
              ],
            ),
          ),
          Text(
            '₦${balance.balance.toStringAsFixed(0)}',
            style: AppTextStyles.tileTitle.copyWith(
              color: isExternal ? AppColors.muted : AppColors.deepGreen,
            ),
          ),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  final LedgerProvider provider;

  const _Actions({required this.provider});

  @override
  Widget build(BuildContext context) {
    final p = context.read<LedgerProvider>();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        OutlinedButton(
          onPressed: () => p.topUp(_LedgerPageState._parent, 5000),
          child: const Text('Top up parent'),
        ),
        OutlinedButton(
          onPressed: () => p.chargeCycleFee(
            _LedgerPageState._parent,
            _LedgerPageState._agentHouse,
            6000,
          ),
          child: const Text('Charge cycle fee'),
        ),
        OutlinedButton(
          onPressed: () => p.postTutorEarning(
            _LedgerPageState._agentHouse,
            _LedgerPageState._tutorJane,
            3000,
            'sess-new',
          ),
          child: const Text('Post tutor earning'),
        ),
        OutlinedButton(
          onPressed: () =>
              p.chargeSeat(_LedgerPageState._agentBright, 'starter', 10),
          child: const Text('Charge seat'),
        ),
        OutlinedButton(
          onPressed: () => p.withdraw(_LedgerPageState._tutorJane, 2000),
          child: const Text('Withdraw tutor'),
        ),
      ],
    );
  }
}

class _EntryCard extends StatelessWidget {
  final LedgerEntry entry;

  const _EntryCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    final total = entry.postings.fold<double>(
      0,
      (sum, p) => sum + p.amount,
    );
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(entry.description, style: AppTextStyles.tileTitle),
              ),
              Text(
                '₦${total.toStringAsFixed(0)}',
                style: AppTextStyles.tileTitle,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${entry.sourceTag ?? 'transfer'} · ${entry.postings.length} postings',
            style: AppTextStyles.tileMeta,
          ),
          const SizedBox(height: 8),
          ...entry.postings.map(
            (p) => Text(
              '${p.direction.name} · ${p.accountId} · '
              '₦${p.amount.toStringAsFixed(0)}',
              style: AppTextStyles.label11Bold.copyWith(color: AppColors.muted),
            ),
          ),
        ],
      ),
    );
  }
}
