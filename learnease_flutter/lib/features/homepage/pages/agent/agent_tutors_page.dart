import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../providers/agent/agent_home_provider.dart';
import '../../../tutor_management/providers/tutor_management_provider.dart';
import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';

@RoutePage()
class AgentTutorsPage extends StatefulWidget {
  const AgentTutorsPage({super.key});

  @override
  State<AgentTutorsPage> createState() => _AgentTutorsPageState();
}

class _AgentTutorsPageState extends State<AgentTutorsPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _load();
      context.read<TutorManagementProvider>().loadApplications(
        status: 'pending',
      );
    });
  }

  void _load() {
    context.read<AgentHomeProvider>().loadAll(search: _searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AgentHomeProvider>();
    final tutors = provider.tutors;
    final loading = provider.loading;
    final error = provider.error;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '${tutors.length} tutors',
              title: 'Tutors',
              subtitle: 'Manage your assigned tutors',
              bottom: TextField(
                controller: _searchController,
                onChanged: (v) {
                  setState(() => _searchQuery = v);
                  _load();
                },
                style: AppTextStyles.body14.copyWith(color: AppColors.ink),
                decoration: InputDecoration(
                  hintText: 'Search tutors or subjects...',
                  hintStyle: AppTextStyles.body14.copyWith(
                    color: AppColors.muted,
                  ),
                  prefixIcon: const Icon(Icons.search, color: AppColors.muted),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                            _load();
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.line),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.line),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.deepGreen,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _PendingApprovals(
              applications: context
                  .watch<TutorManagementProvider>()
                  .applications,
            ),
            if (loading)
              const Center(child: CircularProgressIndicator())
            else if (error != null)
              EmptyState(
                icon: Icons.error_outline,
                title: 'Failed to load tutors',
                message: error,
              )
            else if (tutors.isEmpty)
              const EmptyState(
                icon: Icons.school_outlined,
                title: 'No tutors found',
                message: 'Try a different search.',
              )
            else
              ...tutors.map(
                (t) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: HoverLift(
                    child: _TutorCard(
                      name: t.name,
                      initials: t.name.substring(0, 2).toUpperCase(),
                      subjects: t.subjects,
                      rating: 4.5,
                      avatarColor: _avatarColor(t.name),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _avatarColor(String name) {
    const colors = [
      AppColors.deepGreen,
      AppColors.infoBlueDeep,
      AppColors.goldInk,
      AppColors.error,
    ];
    return colors[name.length % colors.length];
  }
}

class _TutorCard extends StatelessWidget {
  final String name;
  final String initials;
  final List<String> subjects;
  final double rating;
  final Color avatarColor;

  const _TutorCard({
    required this.name,
    required this.initials,
    required this.subjects,
    required this.rating,
    required this.avatarColor,
  });

  String get _statusLabel => 'Active';
  Color get _statusBg => AppColors.surfaceTint;
  Color get _statusColor => AppColors.deepGreen;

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
              radius: 24,
              backgroundColor: avatarColor.withValues(alpha: 0.12),
              child: Text(
                initials,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: avatarColor,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.tileTitle),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: subjects
                        .map(
                          (s) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceTint,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              s,
                              style: AppTextStyles.label13.copyWith(
                                color: AppColors.deepGreen,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _statusLabel,
                    style: AppTextStyles.label11Bold.copyWith(
                      color: _statusColor,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 16,
                      color: AppColors.gold,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      rating.toStringAsFixed(1),
                      style: AppTextStyles.label13Bold.copyWith(
                        color: AppColors.goldInk,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Pending tutor applications awaiting agent approval (POC ch.5.1).
class _PendingApprovals extends StatelessWidget {
  final List<TutorApplication> applications;

  const _PendingApprovals({required this.applications});

  @override
  Widget build(BuildContext context) {
    if (applications.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pending approvals (${applications.length})',
          style: AppTextStyles.tileTitle,
        ),
        const SizedBox(height: 12),
        ...applications.map(
          (a) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: HoverLift(child: _ApprovalCard(application: a)),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class _ApprovalCard extends StatelessWidget {
  final TutorApplication application;

  const _ApprovalCard({required this.application});

  @override
  Widget build(BuildContext context) {
    final kycOk = application.kycStatus == KycStatus.verified;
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        application.fullName,
                        style: AppTextStyles.tileTitle,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${application.subjectCodes.join(', ')} · '
                        '${application.email}',
                        style: AppTextStyles.tileMeta,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: kycOk ? AppColors.surfaceTint : AppColors.goldSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    kycOk ? 'KYC verified' : 'KYC pending',
                    style: AppTextStyles.label11Bold.copyWith(
                      color: kycOk ? AppColors.deepGreen : AppColors.goldInk,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => context
                        .read<TutorManagementProvider>()
                        .rejectApplication(application.id),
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
                    onPressed: () => context
                        .read<TutorManagementProvider>()
                        .approveApplication(application.id),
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
