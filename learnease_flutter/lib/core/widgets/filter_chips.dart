import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../resources/app_text_styles.dart';

/// Generic pill filter row in the landing page chip language.
///
/// Example:
/// ```dart
/// FilterChips<TakeHomeStatus?>(
///   options: const [('All', null), ('Pending', TakeHomeStatus.pending)],
///   selected: _filter,
///   onSelected: (v) => setState(() => _filter = v),
/// )
/// ```
class FilterChips<T> extends StatelessWidget {
  final List<(String label, T value)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  const FilterChips({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((option) {
        final isSelected = selected == option.$2;
        return ChoiceChip(
          label: Text(
            option.$1,
            style: AppTextStyles.chipText.copyWith(
              fontSize: 13,
              color: isSelected ? Colors.white : AppColors.ink,
            ),
          ),
          selected: isSelected,
          selectedColor: AppColors.deepGreen,
          backgroundColor: AppColors.surface,
          side: BorderSide(
            color: isSelected ? AppColors.deepGreen : AppColors.line,
          ),
          shape: const StadiumBorder(),
          showCheckmark: false,
          visualDensity: VisualDensity.compact,
          onSelected: (_) => onSelected(option.$2),
        );
      }).toList(),
    );
  }
}
