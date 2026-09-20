import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_label.dart';
import '../providers/enrollment_provider.dart';

/// Step-3 offer: the parent reviews the offer and accepts it, which creates
/// the enrollment + active cycle (POC ch.3.2 / 4.3).
@RoutePage()
class EnrollmentOfferPage extends StatefulWidget {
  final String offerId;

  const EnrollmentOfferPage({super.key, required this.offerId});

  @override
  State<EnrollmentOfferPage> createState() => _EnrollmentOfferPageState();
}

class _EnrollmentOfferPageState extends State<EnrollmentOfferPage> {
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EnrollmentProvider>().loadOffer(widget.offerId);
    });
  }

  Future<void> _accept() async {
    setState(() => _submitting = true);
    try {
      final enrollment = await context.read<EnrollmentProvider>().acceptOffer();
      if (!mounted) return;
      context.router.replace(CycleDetailRoute(cycleId: enrollment.cycleId));
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not accept: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EnrollmentProvider>();
    final offer = provider.offer;

    return Scaffold(
      appBar: AppBar(title: const Text('Offer')),
      body: Builder(
        builder: (context) {
          if (provider.loading && offer == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (offer == null) {
            return EmptyState(
              icon: Icons.error_outline,
              title: 'Offer unavailable',
              message: provider.error ?? 'This offer could not be loaded.',
            );
          }
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'An offer for ${offer.childName}',
                style: AppTextStyles.topBarTitle,
              ),
              const SizedBox(height: 4),
              Text(
                'Accepting starts the next cycle. Expires '
                '${DateFormat('d MMM yyyy').format(offer.expiresAt)}.',
                style: AppTextStyles.tileMeta,
              ),
              const SizedBox(height: 20),
              const SectionLabel('Included subjects'),
              const SizedBox(height: 8),
              ...offer.subjectLines.map(
                (line) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.line),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                line.subject,
                                style: AppTextStyles.tileTitle,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${line.tutorName} · ${line.daysPerWeek}x/week · '
                                '${line.sessionCount} sessions',
                                style: AppTextStyles.tileMeta,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Cycle fee', style: AppTextStyles.tileTitle),
                  Text(
                    '₦${offer.price.toStringAsFixed(0)}',
                    style: AppTextStyles.topBarTitle,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              LearneaseButton(
                label: 'Accept offer',
                isLoading: _submitting,
                onPressed: _submitting ? null : _accept,
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: _submitting
                      ? null
                      : () => context.router.maybePop(),
                  child: const Text('Not now'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
