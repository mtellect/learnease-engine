import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';

@RoutePage()
class AgentLeadsPage extends StatelessWidget {
  const AgentLeadsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            const PageHeader(
              eyebrow: 'Pipeline',
              title: 'Leads',
              subtitle: 'Prospective students and parents',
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
                      child: const StatCard(
                        icon: Icons.person_add_outlined,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: '12',
                        label: 'Total Leads',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: const StatCard(
                        icon: Icons.fiber_new_outlined,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: '3',
                        label: 'New Today',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: const StatCard(
                        icon: Icons.check_circle_outline,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '5',
                        label: 'Converted',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            HoverLift(
              child: _LeadCard(
                name: 'Amina Bello',
                phone: '+234 801 234 5678',
                status: _LeadStatus.newLead,
                onTap: () {},
                onCall: () {},
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: _LeadCard(
                name: 'Chidi Okonkwo',
                phone: '+234 703 456 7890',
                status: _LeadStatus.contacted,
                onTap: () {},
                onCall: () {},
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: _LeadCard(
                name: 'Fatima Yusuf',
                phone: '+234 812 678 9012',
                status: _LeadStatus.converted,
                onTap: () {},
                onCall: () {},
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: _LeadCard(
                name: 'Emeka Nwosu',
                phone: '+234 908 345 6789',
                status: _LeadStatus.newLead,
                onTap: () {},
                onCall: () {},
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: _LeadCard(
                name: 'Grace Adeyemi',
                phone: '+234 815 901 2345',
                status: _LeadStatus.contacted,
                onTap: () {},
                onCall: () {},
              ),
            ),
            const SizedBox(height: 16),
            const EmptyState(
              icon: Icons.person_add_outlined,
              title: 'No more leads',
              message: 'Share your booking link to attract more students.',
            ),
          ],
        ),
      ),
    );
  }
}

enum _LeadStatus { newLead, contacted, converted }

class _LeadCard extends StatelessWidget {
  final String name;
  final String phone;
  final _LeadStatus status;
  final VoidCallback onTap;
  final VoidCallback onCall;

  const _LeadCard({
    required this.name,
    required this.phone,
    required this.status,
    required this.onTap,
    required this.onCall,
  });

  String get _initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}';
    }
    return parts[0][0];
  }

  Color get _avatarColor {
    switch (status) {
      case _LeadStatus.newLead:
        return AppColors.infoBlueDeep;
      case _LeadStatus.contacted:
        return AppColors.goldInk;
      case _LeadStatus.converted:
        return AppColors.deepGreen;
    }
  }

  String get _statusLabel {
    switch (status) {
      case _LeadStatus.newLead:
        return 'New';
      case _LeadStatus.contacted:
        return 'Contacted';
      case _LeadStatus.converted:
        return 'Converted';
    }
  }

  Color get _statusBg {
    switch (status) {
      case _LeadStatus.newLead:
        return AppColors.infoBlueSoft;
      case _LeadStatus.contacted:
        return AppColors.goldSoft;
      case _LeadStatus.converted:
        return AppColors.surfaceTint;
    }
  }

  Color get _statusColor {
    switch (status) {
      case _LeadStatus.newLead:
        return AppColors.infoBlueDeep;
      case _LeadStatus.contacted:
        return AppColors.goldInk;
      case _LeadStatus.converted:
        return AppColors.deepGreen;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Material(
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
                radius: 22,
                backgroundColor: _avatarColor.withValues(alpha: 0.12),
                child: Text(
                  _initials,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _avatarColor,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTextStyles.tileTitle),
                    const SizedBox(height: 2),
                    Text(
                      phone,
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
              const SizedBox(width: 4),
              IconButton(
                onPressed: onCall,
                icon: const Icon(Icons.phone_outlined, size: 20),
                color: AppColors.deepGreen,
                tooltip: 'Call',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
