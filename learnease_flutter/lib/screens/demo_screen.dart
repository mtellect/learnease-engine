import 'package:flutter/material.dart';

/// Phase-0 stub for the Step-1 demo picker (F0).
/// Sprint 1 replaces this with: subject/child picker > scheduler >
/// ranked tutor queue > recorded demo room booking.
class DemoScreen extends StatelessWidget {
  const DemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book a free demo')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'One free 30-minute demo per subject, up to 3 per child.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 12),
            Text(
              'Subject picker, tutor choice and scheduling land here in Sprint 1 (F0).',
            ),
          ],
        ),
      ),
    );
  }
}
