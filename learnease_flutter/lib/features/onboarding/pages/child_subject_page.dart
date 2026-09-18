import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/widgets/empty_state.dart';
import '../providers/demo_wizard_provider.dart';
import '../widgets/wizard_card.dart';
import '../widgets/wizard_choice_chip.dart';
import '../widgets/wizard_eyebrow.dart';

/// Step 1 of the demo journey: pick a child, then a subject.
///
/// State lives in [DemoWizardProvider] (shell-scoped). Enforces the
/// per-subject cap (Q6: max 3/child) inline — capped subjects disable with
/// a message instead of failing at confirm time. On desktop the subject
/// list renders in a 2-column grid; on mobile it stays a single column.
@RoutePage()
class ChildSubjectPage extends StatefulWidget {
  const ChildSubjectPage({super.key});

  @override
  State<ChildSubjectPage> createState() => _ChildSubjectPageState();
}

class _ChildSubjectPageState extends State<ChildSubjectPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DemoWizardProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DemoWizardProvider>();
    if (provider.loading && provider.wards.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.error != null && provider.wards.isEmpty) {
      return EmptyState(
        message: 'Could not load demo options: ${provider.error}',
      );
    }
    final pad = context.pagePadding;
    return ListView(
      padding: EdgeInsets.fromLTRB(pad, 0, pad, 32),
      children: [
        const WizardEyebrow(text: 'Step 1 · Who is this for?'),
        const SizedBox(height: 8),
        Text(
          'Who is the demo for?',
          style: TextStyle(
            fontSize: context.headingLarge,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
            letterSpacing: -0.02,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'One free 30-minute demo per subject, up to 3 per child.',
          style: TextStyle(
            fontSize: context.bodySize,
            color: const Color(0xFF64748B),
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        WizardCard(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final ward in provider.wards)
                WizardChoiceChip(
                  label: ward.name,
                  selected: ward.id == provider.draft.wardId,
                  onTap: () => provider.selectWard(ward),
                  avatar: CircleAvatar(
                    radius: 10,
                    backgroundColor: ward.id == provider.draft.wardId
                        ? Colors.white.withValues(alpha: 0.25)
                        : AppColors.deepGreen.withValues(alpha: 0.1),
                    child: Text(
                      ward.name[0].toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: ward.id == provider.draft.wardId
                            ? Colors.white
                            : AppColors.deepGreen,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const WizardEyebrow(text: 'Step 1 · Pick a subject'),
        const SizedBox(height: 12),
        // Desktop: 2-column grid. Mobile/tablet: single column list.
        if (context.isDesktop)
          _DesktopSubjectGrid(
            subjects: provider.subjects,
            selectedCode: provider.draft.subjectCode,
            onSelect: (subject) {
              if (subject.demosUsed < subject.demosMax) {
                provider.selectSubject(subject);
              }
            },
          )
        else
          WizardCard(
            padding: const EdgeInsets.all(6),
            child: Column(
              children: [
                for (final subject in provider.subjects)
                  _SubjectTile(
                    subject: subject,
                    selected: subject.code == provider.draft.subjectCode,
                    atCap: subject.demosUsed >= subject.demosMax,
                    onTap: subject.demosUsed >= subject.demosMax
                        ? null
                        : () => provider.selectSubject(subject),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 28),
        _ContinueButton(
          enabled: provider.draft.canPickTutor,
          onTap: provider.draft.canPickTutor
              ? () => context.tabsRouter.setActiveIndex(1)
              : null,
        ),
      ],
    );
  }
}

/// Desktop 2-column grid for subjects.
class _DesktopSubjectGrid extends StatelessWidget {
  final List subjects;
  final String? selectedCode;
  final ValueChanged<dynamic> onSelect;

  const _DesktopSubjectGrid({
    required this.subjects,
    required this.selectedCode,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final subject in subjects)
          SizedBox(
            width: (context.maxContentWidth - context.pagePadding * 2 - 12) / 2,
            child: WizardCard(
              padding: EdgeInsets.zero,
              child: _SubjectTile(
                subject: subject,
                selected: subject.code == selectedCode,
                atCap: subject.demosUsed >= subject.demosMax,
                onTap: subject.demosUsed >= subject.demosMax
                    ? null
                    : () => onSelect(subject),
              ),
            ),
          ),
      ],
    );
  }
}

class _SubjectTile extends StatelessWidget {
  final dynamic subject;
  final bool selected;
  final bool atCap;
  final VoidCallback? onTap;

  const _SubjectTile({
    required this.subject,
    required this.selected,
    required this.onTap,
    this.atCap = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? AppColors.deepGreen.withValues(alpha: 0.06)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.deepGreen
                      : AppColors.deepGreen.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    subject.name[0].toUpperCase(),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: selected ? Colors.white : AppColors.deepGreen,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.name,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: selected ? AppColors.deepGreen : AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      atCap
                          ? 'Demo limit reached'
                          : '${subject.demosMax - subject.demosUsed} of ${subject.demosMax} free demos left',
                      style: TextStyle(
                        fontSize: 13,
                        color:
                            atCap ? AppColors.error : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                const Icon(Icons.check_circle_rounded,
                    size: 20, color: AppColors.deepGreen)
              else if (!atCap)
                Icon(Icons.radio_button_unchecked_rounded,
                    size: 20, color: Colors.grey.shade400)
              else
                const Icon(Icons.block_rounded,
                    size: 20, color: AppColors.error),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContinueButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback? onTap;

  const _ContinueButton({required this.enabled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: enabled
              ? const LinearGradient(
                  colors: [Color(0xFF18603F), Color(0xFF0A2F21)],
                )
              : null,
          color: enabled ? null : const Color(0xFFCBD5E1),
          borderRadius: BorderRadius.circular(999),
          boxShadow: enabled
              ? [
                  BoxShadow(
                    color: AppColors.deepGreen.withValues(alpha: 0.5),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: const Center(
          child: Text(
            'Continue',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
