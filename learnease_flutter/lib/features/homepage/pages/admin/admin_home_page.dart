import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_assets.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/learnease_text_field.dart';
import '../../../../core/widgets/load_error_views.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../providers/admin/admin_provider.dart';

@RoutePage()
class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AdminProvider>().loadAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AdminProvider>();

    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(AppAssets.logo),
          ),
        ),
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.gold,
              child: const Text(
                'Ad',
                style: TextStyle(
                  color: AppColors.ink,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.maxContentWidth),
          child: Builder(
            builder: (context) {
              if (provider.loading &&
                  provider.settings == null &&
                  provider.users.isEmpty) {
                return const LoadingView();
              }
              if (provider.error != null &&
                  provider.settings == null &&
                  provider.users.isEmpty) {
                return ErrorView(
                  message: provider.error!,
                  onRetry: () => context.read<AdminProvider>().loadAll(),
                );
              }
              return ListView(
                padding: EdgeInsets.all(context.pagePadding),
                children: [
                  const PageHeader(
                    eyebrow: 'Platform',
                    title: 'Overview',
                    subtitle: 'Agents, users, approvals and the audit trail.',
                  ),
                  const SizedBox(height: 20),
                  _OverviewCards(provider: provider),
                  const SizedBox(height: 24),
                  // Curriculum shortcut
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => context.router.push(
                        const AdminCurriculumRoute(),
                      ),
                      icon: const Icon(Icons.school_outlined),
                      label: const Text('Manage Curriculum'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.deepGreen,
                        side: const BorderSide(color: AppColors.deepGreen),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const SectionLabel('Review queue'),
                  const SizedBox(height: 12),
                  _ReviewQueue(provider: provider),
                  const SizedBox(height: 24),
                  const SectionLabel('Platform settings'),
                  const SizedBox(height: 12),
                  _SettingsForm(provider: provider),
                  const SizedBox(height: 24),
                  const SectionLabel('Users'),
                  const SizedBox(height: 12),
                  _UsersList(provider: provider),
                  const SizedBox(height: 24),
                  const SectionLabel('Audit log'),
                  const SizedBox(height: 12),
                  _AuditList(provider: provider),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _OverviewCards extends StatelessWidget {
  final AdminProvider provider;

  const _OverviewCards({required this.provider});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        final cardWidth = (constraints.maxWidth - spacing * 2) / 3;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: cardWidth,
              child: StatCard(
                icon: Icons.people_outline,
                iconBackground: AppColors.surfaceTint,
                iconColor: AppColors.deepGreen,
                value: '${provider.users.length}',
                label: 'Users',
              ),
            ),
            const SizedBox(width: spacing),
            SizedBox(
              width: cardWidth,
              child: StatCard(
                icon: Icons.how_to_reg_outlined,
                iconBackground: AppColors.goldSoft,
                iconColor: AppColors.goldInk,
                value: '${provider.queue.length}',
                label: 'Pending approvals',
              ),
            ),
            const SizedBox(width: spacing),
            SizedBox(
              width: cardWidth,
              child: StatCard(
                icon: Icons.receipt_long_outlined,
                iconBackground: AppColors.infoBlueSoft,
                iconColor: AppColors.infoBlueDeep,
                value: '${provider.audit.length}',
                label: 'Audit events',
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SettingsForm extends StatefulWidget {
  final AdminProvider provider;

  const _SettingsForm({required this.provider});

  @override
  State<_SettingsForm> createState() => _SettingsFormState();
}

class _SettingsFormState extends State<_SettingsForm> {
  late final TextEditingController _cycleController;
  late final TextEditingController _demoController;
  late final TextEditingController _retentionController;
  late final TextEditingController _floorController;
  late final TextEditingController _capController;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final s = widget.provider.settings;
    _cycleController = TextEditingController(
      text: '${s?.cycleLengthWeeks ?? 4}',
    );
    _demoController = TextEditingController(
      text: '${s?.demoDurationMinutes ?? 30}',
    );
    _retentionController = TextEditingController(
      text: '${s?.recordingRetentionDays ?? 90}',
    );
    _floorController = TextEditingController(
      text: '${s?.agentFloorPct ?? 10}',
    );
    _capController = TextEditingController(
      text: '${s?.withdrawalAutoApproveCap ?? 50000}',
    );
  }

  @override
  void dispose() {
    _cycleController.dispose();
    _demoController.dispose();
    _retentionController.dispose();
    _floorController.dispose();
    _capController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await widget.provider.saveSettings(
        PlatformSettings(
          cycleLengthWeeks: int.tryParse(_cycleController.text) ?? 4,
          demoDurationMinutes: int.tryParse(_demoController.text) ?? 30,
          recordingRetentionDays: int.tryParse(_retentionController.text) ?? 90,
          agentFloorPct: double.tryParse(_floorController.text) ?? 10,
          withdrawalAutoApproveCap:
              double.tryParse(_capController.text) ?? 50000,
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Settings saved.')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          LearneaseTextField(
            label: 'Cycle length (weeks)',
            controller: _cycleController,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 8),
          LearneaseTextField(
            label: 'Demo duration (minutes)',
            controller: _demoController,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 8),
          LearneaseTextField(
            label: 'Recording retention (days)',
            controller: _retentionController,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 8),
          LearneaseTextField(
            label: 'Agent floor (%)',
            controller: _floorController,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 8),
          LearneaseTextField(
            label: 'Withdrawal auto-approve cap (₦)',
            controller: _capController,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _saving ? null : _save,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.deepGreen,
                foregroundColor: Colors.white,
              ),
              child: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save settings'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewQueue extends StatelessWidget {
  final AdminProvider provider;

  const _ReviewQueue({required this.provider});

  @override
  Widget build(BuildContext context) {
    if (provider.queue.isEmpty) {
      return const EmptyState(
        icon: Icons.how_to_reg_outlined,
        title: 'Review queue clear',
        message: 'No tutor applications awaiting review.',
      );
    }
    return Column(
      children: [
        ...provider.queue.map(
          (a) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: HoverLift(
              child: _ApprovalCard(
                name: a.fullName,
                meta: a.subjectCodes.join(', '),
                onApprove: () =>
                    context.read<AdminProvider>().approveApplication(a.id),
                onReject: () =>
                    context.read<AdminProvider>().rejectApplication(a.id),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ApprovalCard extends StatelessWidget {
  final String name;
  final String meta;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  const _ApprovalCard({
    required this.name,
    required this.meta,
    required this.onApprove,
    required this.onReject,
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
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: AppTextStyles.tileTitle),
            const SizedBox(height: 2),
            Text(meta, style: AppTextStyles.tileMeta),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onReject,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text('Reject'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: onApprove,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.deepGreen,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Approve'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _UsersList extends StatelessWidget {
  final AdminProvider provider;

  const _UsersList({required this.provider});

  @override
  Widget build(BuildContext context) {
    if (provider.users.isEmpty) {
      return const EmptyState(
        icon: Icons.people_outline,
        title: 'No users',
        message: 'No users match.',
      );
    }
    return Column(
      children: [
        ...provider.users.map(
          (u) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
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
                        Text(
                          u.displayName,
                          style: AppTextStyles.label14Bold,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${u.role.name} · ${u.status.name}',
                          style: AppTextStyles.tileMeta,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () =>
                        context.read<AdminProvider>().setUserStatus(
                          u.identity,
                          u.status == UserStatus.frozen
                              ? UserStatus.active
                              : UserStatus.frozen,
                        ),
                    child: Text(
                      u.status == UserStatus.frozen ? 'Unfreeze' : 'Freeze',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AuditList extends StatelessWidget {
  final AdminProvider provider;

  const _AuditList({required this.provider});

  @override
  Widget build(BuildContext context) {
    if (provider.audit.isEmpty) {
      return const EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'No audit events yet',
        message: 'Admin actions will appear here.',
      );
    }
    return Column(
      children: [
        ...provider.audit
            .take(10)
            .map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e.action, style: AppTextStyles.label14Bold),
                      const SizedBox(height: 2),
                      Text(
                        '${e.actorIdentity}'
                        '${e.targetId != null ? ' → ${e.targetId}' : ''}',
                        style: AppTextStyles.tileMeta,
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ],
    );
  }
}
