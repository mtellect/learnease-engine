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
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../tutor_management/providers/tutor_management_provider.dart';

/// Assignment offer queue (POC ch.5.2): accept/decline within the window.
@RoutePage()
class TutorOffersPage extends StatefulWidget {
  const TutorOffersPage({super.key});

  @override
  State<TutorOffersPage> createState() => _TutorOffersPageState();
}

class _TutorOffersPageState extends State<TutorOffersPage> {
  static const _tutorId = 'tutor-jane';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TutorManagementProvider>().loadOffers(_tutorId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TutorManagementProvider>();
    final offers = provider.offers;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '${offers.length} pending',
              title: 'Offers',
              subtitle: 'Accept or decline new tutoring requests',
            ),
            const SizedBox(height: 20),
            if (provider.loading && offers.isEmpty)
              const Center(child: CircularProgressIndicator())
            else if (provider.error != null && offers.isEmpty)
              EmptyState(
                icon: Icons.error_outline,
                title: 'Failed to load offers',
                message: provider.error!,
              )
            else if (offers.isEmpty)
              const EmptyState(
                icon: Icons.inbox_outlined,
                title: 'No more pending offers',
                message: 'New requests will appear here.',
              )
            else
              ...offers.map(
                (offer) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: HoverLift(
                    child: _OfferCard(
                      offer: offer,
                      onAccept: () => context
                          .read<TutorManagementProvider>()
                          .acceptOffer(offer.id),
                      onDecline: () => context
                          .read<TutorManagementProvider>()
                          .declineOffer(offer.id),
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

class _OfferCard extends StatelessWidget {
  final TutorOffer offer;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  const _OfferCard({
    required this.offer,
    required this.onAccept,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    final time = DateFormat('EEE, d MMM · h:mm a').format(offer.proposedStart);
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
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
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.deepGreen.withValues(alpha: 0.1),
                  child: Text(
                    offer.studentName.isNotEmpty ? offer.studentName[0] : '?',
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
                      Text(offer.studentName, style: AppTextStyles.tileTitle),
                      const SizedBox(height: 2),
                      Text(
                        '${offer.subject} · ${offer.agentName}',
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
                    color: AppColors.goldSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '₦${offer.rate.toStringAsFixed(0)}/session',
                    style: AppTextStyles.label11Bold.copyWith(
                      color: AppColors.goldInk,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: AppColors.surfaceTint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.schedule,
                    size: 16,
                    color: AppColors.deepGreen,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(time, style: AppTextStyles.label13Bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onDecline,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text('Decline'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: onAccept,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.deepGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Accept'),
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
