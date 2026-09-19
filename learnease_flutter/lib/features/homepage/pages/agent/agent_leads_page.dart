import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class AgentLeadsPage extends StatelessWidget {
  const AgentLeadsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Leads', style: context.headingLarge),
        const SizedBox(height: 4),
        Text(
          'Prospective students and parents',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.person_add_outlined,
                iconBg: AppColors.surfaceTint,
                iconColor: AppColors.deepGreen,
                value: '12',
                label: 'Total Leads',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.fiber_new_outlined,
                iconBg: AppColors.infoBlueSoft,
                iconColor: AppColors.infoBlueDeep,
                value: '3',
                label: 'New Today',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.check_circle_outline,
                iconBg: AppColors.goldSoft,
                iconColor: AppColors.goldInk,
                value: '5',
                label: 'Converted',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _LeadCard(
          name: 'Amina Bello',
          phone: '+234 801 234 5678',
          status: _LeadStatus.newLead,
          onTap: () {},
          onCall: () {},
        ),
        const SizedBox(height: 12),
        _LeadCard(
          name: 'Chidi Okonkwo',
          phone: '+234 703 456 7890',
          status: _LeadStatus.contacted,
          onTap: () {},
          onCall: () {},
        ),
        const SizedBox(height: 12),
        _LeadCard(
          name: 'Fatima Yusuf',
          phone: '+234 812 678 9012',
          status: _LeadStatus.converted,
          onTap: () {},
          onCall: () {},
        ),
        const SizedBox(height: 12),
        _LeadCard(
          name: 'Emeka Nwosu',
          phone: '+234 908 345 6789',
          status: _LeadStatus.newLead,
          onTap: () {},
          onCall: () {},
        ),
        const SizedBox(height: 12),
        _LeadCard(
          name: 'Grace Adeyemi',
          phone: '+234 815 901 2345',
          status: _LeadStatus.contacted,
          onTap: () {},
          onCall: () {},
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            children: [
              Icon(
                Icons.person_add_outlined,
                size: 48,
                color: AppColors.dotInactive,
              ),
              const SizedBox(height: 12),
              Text(
                'No more leads',
                style: AppTextStyles.label14Bold.copyWith(
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Share your booking link to attract more students.',
                style: AppTextStyles.body14.copyWith(
                  color: AppColors.inkSoft,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum _LeadStatus { newLead, contacted, converted }

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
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
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: AppTextStyles.h1Desktop.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.tileMeta),
        ],
      ),
    );
  }
}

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
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.line),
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
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  _statusLabel,
                  style: AppTextStyles.label11Bold.copyWith(
                    color: _statusColor,
                  ),
                ),
              ),
              const SizedBox(width: 12),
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
