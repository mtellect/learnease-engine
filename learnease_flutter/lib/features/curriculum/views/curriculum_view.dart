import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../providers/curriculum_provider.dart';

/// Shared curriculum browser UI (POC ch.11): topic tree per subject × track.
///
/// Route-agnostic — rendered by [CurriculumPage] (flat/cross-shell) and
/// can be embedded in any role shell directly.
class CurriculumView extends StatefulWidget {
  const CurriculumView({super.key});

  @override
  State<CurriculumView> createState() => _CurriculumViewState();
}

class _CurriculumViewState extends State<CurriculumView> {
  String _selectedSubject = 'maths';
  CurriculumTrack _selectedTrack = CurriculumTrack.nigerian;

  static const _subjects = [
    ('maths', 'Mathematics'),
    ('english', 'English'),
    ('science', 'Science'),
  ];

  static const _tracks = [
    (CurriculumTrack.nigerian, 'Nigerian (WAEC)'),
    (CurriculumTrack.cambridge, 'Cambridge (IGCSE)'),
    (CurriculumTrack.us, 'US (Common Core)'),
    (CurriculumTrack.australian, 'Australian (ACARA)'),
  ];

  @override
  void initState() {
    super.initState();
    _loadTree();
  }

  void _loadTree() {
    context.read<CurriculumProvider>().loadTree(
      subjectCode: _selectedSubject,
      track: _selectedTrack,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CurriculumProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width > 600 ? 80 : 24,
        vertical: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Curriculum',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Browse topics by subject and curriculum track.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 20),
          _buildTrackSelector(),
          const SizedBox(height: 16),
          _buildSubjectTabs(),
          const SizedBox(height: 16),
          Expanded(
            child: provider.loading
                ? const Center(child: CircularProgressIndicator())
                : provider.tree.isEmpty
                ? Center(
                    child: Text(
                      'No topics available.',
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.muted,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: provider.tree.length,
                    itemBuilder: (context, index) =>
                        _buildNodeTile(provider.tree[index], 0),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<CurriculumTrack>(
          value: _selectedTrack,
          isExpanded: true,
          items: _tracks
              .map(
                (t) => DropdownMenuItem(
                  value: t.$1,
                  child: Text(
                    t.$2,
                    style: AppTextStyles.body14.copyWith(
                      color: AppColors.ink,
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: (track) {
            if (track != null) {
              setState(() => _selectedTrack = track);
              _loadTree();
            }
          },
        ),
      ),
    );
  }

  Widget _buildSubjectTabs() {
    return Row(
      children: _subjects.map((s) {
        final selected = s.$1 == _selectedSubject;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() => _selectedSubject = s.$1);
              _loadTree();
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: selected ? AppColors.deepGreen : AppColors.surfaceSoft,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: selected ? AppColors.deepGreen : AppColors.line,
                ),
              ),
              child: Center(
                child: Text(
                  s.$2,
                  style: AppTextStyles.label14Bold.copyWith(
                    color: selected ? Colors.white : AppColors.ink,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildNodeTile(TopicNode node, int depth) {
    final hasChildren = node.children.isNotEmpty;
    return Padding(
      padding: EdgeInsets.only(left: depth * 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 2),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: hasChildren ? AppColors.surfaceSoft : AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: hasChildren ? AppColors.line : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  hasChildren ? Icons.folder_outlined : Icons.article_outlined,
                  size: 18,
                  color: hasChildren ? AppColors.deepGreen : AppColors.muted,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    node.topic.name,
                    style: hasChildren
                        ? AppTextStyles.label14Bold.copyWith(
                            color: AppColors.ink,
                          )
                        : AppTextStyles.body14.copyWith(
                            color: AppColors.ink,
                          ),
                  ),
                ),
              ],
            ),
          ),
          ...node.children.map(
            (child) => _buildNodeTile(child, depth + 1),
          ),
        ],
      ),
    );
  }
}
