import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../../core/startup/startup_service.dart';
import '../../authentication/providers/authentication_provider.dart';

@RoutePage()
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = getIt<AuthenticationProvider>();
    final role = auth.role;
    final name =
        auth.profile?.displayName ?? auth.result?.displayName ?? 'User';
    final email = auth.profile?.email ?? auth.email ?? 'user@example.com';

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        // Avatar + name
        // Center(
        //   child: Column(
        //     children: [
        //       Container(
        //         width: 80,
        //         height: 80,
        //         decoration: BoxDecoration(
        //           color: AppColors.deepGreen,
        //           shape: BoxShape.circle,
        //           boxShadow: [
        //             BoxShadow(
        //               color: AppColors.deepGreen.withValues(alpha: 0.3),
        //               blurRadius: 12,
        //               offset: const Offset(0, 4),
        //             ),
        //           ],
        //         ),
        //         child: Center(
        //           child: Text(
        //             _initial(role),
        //             style: const TextStyle(
        //               color: AppColors.surface,
        //               fontSize: 32,
        //               fontWeight: FontWeight.w700,
        //             ),
        //           ),
        //         ),
        //       ),
        //       const SizedBox(height: 16),
        //       Text(name, style: context.headingLarge),
        //       const SizedBox(height: 4),
        //       Container(
        //         padding: const EdgeInsets.symmetric(
        //           horizontal: 10,
        //           vertical: 4,
        //         ),
        //         decoration: BoxDecoration(
        //           color: AppColors.deepGreen.withValues(alpha: 0.1),
        //           borderRadius: BorderRadius.circular(999),
        //         ),
        //         child: Text(
        //           (role?.name ?? 'user').toUpperCase(),
        //           style: AppTextStyles.label11Bold.copyWith(
        //             color: AppColors.deepGreen,
        //             letterSpacing: 0.5,
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
        // const SizedBox(height: 32),

        // Info cards
        _InfoCard(
          icon: Icons.email_outlined,
          label: 'Email',
          value: email,
        ),
        const SizedBox(height: 12),
        _InfoCard(
          icon: Icons.phone_outlined,
          label: 'Phone',
          value: '+260 97 000 0000',
        ),
        const SizedBox(height: 12),
        _InfoCard(
          icon: Icons.location_on_outlined,
          label: 'Location',
          value: 'Lusaka, Zambia',
        ),
        const SizedBox(height: 32),

        // Edit button
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit_outlined, size: 18),
            label: const Text('Edit Profile'),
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
      ],
    );
  }

  String _initial(UserRole? role) => switch (role) {
    UserRole.student => 'S',
    UserRole.tutor => 'T',
    UserRole.agent => 'A',
    UserRole.admin => 'Ad',
    _ => 'U',
  };
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.surfaceTint,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.deepGreen, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.tileMeta),
                const SizedBox(height: 2),
                Text(value, style: AppTextStyles.label14Bold),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
