import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/tutor/tutor_home_provider.dart';
import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';

@RoutePage()
class TutorStudentsPage extends StatefulWidget {
  const TutorStudentsPage({super.key});

  @override
  State<TutorStudentsPage> createState() => _TutorStudentsPageState();
}

class _TutorStudentsPageState extends State<TutorStudentsPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _load();
    });
  }

  void _load() {
    context.read<TutorHomeProvider>().loadAll();
  }

  String _relativeTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inHours < 1) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    return '${diff.inDays} days ago';
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TutorHomeProvider>();
    final all = provider.students;
    final query = _searchQuery.toLowerCase();
    final tutors = query.isEmpty
        ? all
        : all
              .where(
                (s) =>
                    s.name.toLowerCase().contains(query) ||
                    s.subjects.any((sub) => sub.toLowerCase().contains(query)),
              )
              .toList();
    final loading = provider.loading;
    final error = provider.error;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '${tutors.length} enrolled',
              title: 'Students',
              subtitle: 'Everyone learning with you',
              bottom: TextField(
                controller: _searchController,
                onChanged: (v) {
                  setState(() => _searchQuery = v);
                  _load();
                },
                style: AppTextStyles.body14.copyWith(color: AppColors.ink),
                decoration: InputDecoration(
                  hintText: 'Search students or subjects...',
                  hintStyle: AppTextStyles.body14.copyWith(
                    color: AppColors.muted,
                  ),
                  prefixIcon: const Icon(Icons.search, color: AppColors.muted),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                            _load();
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.line),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.line),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.deepGreen,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (loading)
              const Center(child: CircularProgressIndicator())
            else if (error != null)
              EmptyState(
                icon: Icons.error_outline,
                title: 'Failed to load students',
                message: error,
              )
            else if (tutors.isEmpty)
              const EmptyState(
                icon: Icons.people_outlined,
                title: 'No students found',
                message: 'Try a different search.',
              )
            else
              ...tutors.map(
                (t) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: HoverLift(
                    child: _StudentTile(
                      name: t.name,
                      initials: t.name.substring(0, 2).toUpperCase(),
                      subjects: t.subjects,
                      lastActive: _relativeTime(t.lastActiveAt),
                      avatarColor: _avatarColor(t.name),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _avatarColor(String name) {
    const colors = [
      AppColors.deepGreen,
      AppColors.infoBlueDeep,
      AppColors.goldInk,
      AppColors.error,
    ];
    return colors[name.length % colors.length];
  }
}

class _StudentTile extends StatelessWidget {
  final String name;
  final String initials;
  final List<String> subjects;
  final String lastActive;
  final Color avatarColor;

  const _StudentTile({
    required this.name,
    required this.initials,
    required this.subjects,
    required this.lastActive,
    required this.avatarColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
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
              radius: 24,
              backgroundColor: avatarColor.withValues(alpha: 0.12),
              child: Text(
                initials,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: avatarColor,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.tileTitle),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: subjects
                        .map(
                          (s) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceTint,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              s,
                              style: AppTextStyles.label13.copyWith(
                                color: AppColors.deepGreen,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              lastActive,
              style: AppTextStyles.tileMeta,
            ),
          ],
        ),
      ),
    );
  }
}
