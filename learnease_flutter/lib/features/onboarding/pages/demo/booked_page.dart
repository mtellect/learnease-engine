import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../../../core/widgets/section_title.dart';
import '../../widgets/status_timeline.dart';

/// Step 5: booking confirmation with timetable entry, class-link
/// placeholder, and the road to the post-demo outcome.
@RoutePage()
class BookedPage extends StatelessWidget {
  final DemoBooking booking;

  const BookedPage({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo booked')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SectionTitle(
            title: 'You’re in!',
            subtitle: 'The tutor has 4 hours to accept — we’ll notify you.',
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${booking.subject.name} demo for ${booking.ward.name}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${booking.tutor.name} · ${booking.slot.label} · 30 min, recorded',
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: null,
                    icon: const Icon(Icons.videocam_outlined),
                    label: const Text('Class link appears here before start'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const SectionTitle(title: 'What happens next'),
          const StatusTimeline(),
          const SizedBox(height: 16),
          LearneaseButton(
            label: 'View demo outcome',
            onPressed: () => context.router.push(
              StrengthsRoute(bookingId: booking.id),
            ),
          ),
        ],
      ),
    );
  }
}
