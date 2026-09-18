import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

/// Subject picker card. At the per-subject cap (Q6) the card disables with
/// an explanatory message instead of failing at confirm time.
class SubjectCard extends StatelessWidget {
  final DemoSubject subject;
  final bool selected;
  final VoidCallback? onSelect;

  const SubjectCard({
    super.key,
    required this.subject,
    required this.selected,
    required this.onSelect,
  });

  bool get atCap => subject.demosUsed >= subject.demosMax;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Opacity(
      opacity: atCap ? 0.6 : 1,
      child: Card(
        color: selected ? colors.primaryContainer : null,
        child: ListTile(
          title: Text(subject.name),
          subtitle: atCap
              ? const Text('Demo limit reached — pick another subject')
              : Text(
                  '${subject.demosMax - subject.demosUsed} of ${subject.demosMax} free demos left',
                ),
          trailing: atCap
              ? const Icon(Icons.block)
              : Icon(
                  selected
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                ),
          onTap: atCap ? null : onSelect,
        ),
      ),
    );
  }
}
