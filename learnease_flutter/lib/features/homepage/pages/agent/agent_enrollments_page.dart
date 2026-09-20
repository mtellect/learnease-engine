import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/filter_chips.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../../enrollment/providers/enrollment_provider.dart';
import '../../../enrollment/views/cycle_detail_view.dart';

@RoutePage()
class AgentEnrollmentsPage extends StatefulWidget {
  const AgentEnrollmentsPage({super.key});

  @override
  State<AgentEnrollmentsPage> createState() => _AgentEnrollmentsPageState();
}

class _AgentEnrollmentsPageState extends State<AgentEnrollmentsPage> {
  EnrollmentStatus? _filter;

  /// When set, the tab shows the cycle detail in place of the list, so the
  /// home nav (rail / bottom bar) stays visible.
  String? _selectedCycleId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EnrollmentProvider>().loadEnrollments();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedCycleId != null) {
      return CycleDetailView(
        cycleId: _selectedCycleId!,
        onBack: () => setState(() => _selectedCycleId = null),
      );
    }

    final provider = context.watch<EnrollmentProvider>();
    final enrollments = provider.enrollments;

    int countOf(EnrollmentStatus status) =>
        enrollments.where((e) => e.status == status).length;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '${enrollments.length} enrolled',
              title: 'Enrollments',
              subtitle: 'Active students and their cycles',
              bottom: FilterChips<EnrollmentStatus?>(
                options: const [
                  ('All', null),
                  ('Active', EnrollmentStatus.active),
                  ('Pending', EnrollmentStatus.pending),
                  ('Completed', EnrollmentStatus.completed),
                ],
                selected: _filter,
                onSelected: (v) {
                  setState(() => _filter = v);
                  context.read<EnrollmentProvider>().setStatusFilter(v);
                },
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
                        icon: Icons.check_circle_outline,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: '${countOf(EnrollmentStatus.active)}',
                        label: 'Active',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.hourglass_top_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '${countOf(EnrollmentStatus.pending)}',
                        label: 'Pending',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.event_available_outlined,
                        iconBackground: AppColors.errorBg,
                        iconColor: AppColors.error,
                        value: '${countOf(EnrollmentStatus.completed)}',
                        label: 'Completed',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            if (provider.loading && enrollments.isEmpty)
              const Center(child: CircularProgressIndicator())
            else if (provider.error != null && enrollments.isEmpty)
              EmptyState(
                icon: Icons.error_outline,
                title: 'Failed to load enrollments',
                message: provider.error!,
              )
            else if (enrollments.isEmpty)
              const EmptyState(
                icon: Icons.how_to_reg_outlined,
                title: 'No enrollments',
                message: 'Enrolled students will appear here.',
              )
            else
              ...enrollments.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: HoverLift(
                    child: _EnrollmentCard(
                      enrollment: e,
                      onTap: () => setState(() => _selectedCycleId = e.cycleId),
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

class _EnrollmentCard extends StatelessWidget {
  final Enrollment enrollment;
  final VoidCallback? onTap;

  const _EnrollmentCard({required this.enrollment, this.onTap});

  String get _statusLabel => switch (enrollment.status) {
    EnrollmentStatus.active => 'Active',
    EnrollmentStatus.pending => 'Pending',
    EnrollmentStatus.completed => 'Completed',
    EnrollmentStatus.cancelled => 'Cancelled',
  };

  Color get _statusBg => switch (enrollment.status) {
    EnrollmentStatus.active => AppColors.surfaceTint,
    EnrollmentStatus.pending => AppColors.goldSoft,
    EnrollmentStatus.completed => AppColors.surfaceSoft,
    EnrollmentStatus.cancelled => AppColors.errorBg,
  };

  Color get _statusColor => switch (enrollment.status) {
    EnrollmentStatus.active => AppColors.deepGreen,
    EnrollmentStatus.pending => AppColors.goldInk,
    EnrollmentStatus.completed => AppColors.muted,
    EnrollmentStatus.cancelled => AppColors.error,
  };

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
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
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surfaceTint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.menu_book_outlined,
                  color: AppColors.deepGreen,
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(enrollment.childName, style: AppTextStyles.tileTitle),
                    const SizedBox(height: 2),
                    Text(
                      '₦${enrollment.totalFee.toStringAsFixed(0)} cycle fee',
                      style: AppTextStyles.tileMeta,
                    ),
                  ],
                ),
              ),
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
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('d MMM yyyy').format(enrollment.createdAt),
                    style: AppTextStyles.tileMeta,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
