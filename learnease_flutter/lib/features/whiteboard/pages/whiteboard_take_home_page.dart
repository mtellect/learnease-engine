import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../assessment/providers/session_take_home_provider.dart';
import '../providers/whiteboard_provider.dart';

/// Take-home handoff during live session.
///
/// Students review what was set; tutors assign new work via
/// [SessionTakeHomeProvider] (POC ch.8.1).
@RoutePage()
class WhiteboardTakeHomePage extends StatelessWidget {
  const WhiteboardTakeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SessionTakeHomeProvider>();
    final isTutor = context.select<WhiteboardProvider, bool>(
      (board) => board.isTutor,
    );

    return Container(
      color: AppColors.surface,
      child: ListView(
        padding: EdgeInsets.all(context.pagePadding),
        children: [
          if (isTutor) ...[
            _AssignForm(provider: provider),
            const SizedBox(height: 16),
          ],
          if (provider.loading && provider.takeHomes.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (provider.error != null && provider.takeHomes.isEmpty)
            _ErrorState(
              message: provider.error!,
              onRetry: () => context.read<SessionTakeHomeProvider>().load(),
            )
          else if (provider.takeHomes.isEmpty)
            _EmptyState(isTutor: isTutor)
          else
            ...provider.takeHomes.map(
              (takeHome) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _TakeHomeTile(takeHome: takeHome),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final bool isTutor;

  const _EmptyState({required this.isTutor});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 48),
        Icon(Icons.assignment_outlined, size: 48, color: AppColors.muted),
        const SizedBox(height: 12),
        Text('No take-home work yet', style: AppTextStyles.topBarTitle),
        const SizedBox(height: 8),
        Text(
          isTutor
              ? 'Assign work above — it lands here for the student.'
              : 'Your tutor has not assigned work for this session yet.',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 48),
        Text(message, style: AppTextStyles.body14),
        TextButton(onPressed: onRetry, child: const Text('Retry')),
      ],
    );
  }
}

class _TakeHomeTile extends StatelessWidget {
  final TakeHome takeHome;

  const _TakeHomeTile({required this.takeHome});

  @override
  Widget build(BuildContext context) {
    final due = DateFormat('EEE d MMM').format(takeHome.dueDate);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  takeHome.title,
                  style: AppTextStyles.body14.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _TypeChip(type: takeHome.type),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${takeHome.subject} · Due $due',
            style: AppTextStyles.tileMeta,
          ),
          if (takeHome.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              takeHome.description,
              style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
            ),
          ],
        ],
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  final TakeHomeType type;

  const _TypeChip({required this.type});

  @override
  Widget build(BuildContext context) {
    final label = type == TakeHomeType.objective ? 'Quiz' : 'Theory';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.deepGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyles.label11Bold.copyWith(color: AppColors.deepGreen),
      ),
    );
  }
}

class _AssignForm extends StatefulWidget {
  final SessionTakeHomeProvider provider;

  const _AssignForm({required this.provider});

  @override
  State<_AssignForm> createState() => _AssignFormState();
}

class _AssignFormState extends State<_AssignForm> {
  final _subjectController = TextEditingController();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  TakeHomeType _type = TakeHomeType.theory;
  int _dueInDays = 3;

  @override
  void dispose() {
    _subjectController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _assign() async {
    final ok = await widget.provider.assign(
      subject: _subjectController.text.trim(),
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      dueDate: DateTime.now().add(Duration(days: _dueInDays)),
      type: _type,
    );
    if (!mounted) return;
    if (ok) {
      _titleController.clear();
      _descriptionController.clear();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Take-home assigned.')));
    } else if (widget.provider.error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(widget.provider.error!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final assigning = widget.provider.assigning;
    final canAssign =
        !assigning &&
        _subjectController.text.trim().isNotEmpty &&
        _titleController.text.trim().isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Assign take-home work', style: AppTextStyles.topBarTitle),
          const SizedBox(height: 12),
          TextField(
            controller: _subjectController,
            decoration: const InputDecoration(labelText: 'Subject'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Title'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _descriptionController,
            decoration: const InputDecoration(labelText: 'Description'),
            maxLines: 2,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SegmentedButton<TakeHomeType>(
                  segments: const [
                    ButtonSegment(
                      value: TakeHomeType.theory,
                      label: Text('Theory'),
                    ),
                    ButtonSegment(
                      value: TakeHomeType.objective,
                      label: Text('Quiz'),
                    ),
                  ],
                  selected: {_type},
                  onSelectionChanged: (selection) =>
                      setState(() => _type = selection.first),
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<int>(
                value: _dueInDays,
                items: const [1, 3, 7]
                    .map(
                      (days) => DropdownMenuItem(
                        value: days,
                        child: Text('Due in $days d'),
                      ),
                    )
                    .toList(),
                onChanged: (days) =>
                    setState(() => _dueInDays = days ?? _dueInDays),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: canAssign ? _assign : null,
              child: assigning
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Assign'),
            ),
          ),
        ],
      ),
    );
  }
}
