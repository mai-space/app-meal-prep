import 'package:flutter/material.dart';

import '../../domain/diet/diet.dart';
import '../../l10n/l10n.dart';
import '../../widgets/diet_labels.dart';

/// Ernährung bearbeiten: Ernährungsform, Unverträglichkeiten, Allergien,
/// Abneigungen. Antippen statt tippen.
class DietEditor extends StatefulWidget {
  const DietEditor({super.key, required this.value, required this.onChanged});

  final DietProfile value;
  final ValueChanged<DietProfile> onChanged;

  @override
  State<DietEditor> createState() => _DietEditorState();
}

class _DietEditorState extends State<DietEditor> {
  late final _dislikes = TextEditingController(
    text: widget.value.dislikes.join('\n'),
  );

  @override
  void dispose() {
    _dislikes.dispose();
    super.dispose();
  }

  DietProfile get v => widget.value;

  Widget _chips(Set<String> selected, ValueChanged<Set<String>> onChanged, {
    required bool intolerances,
  }) {
    final l10n = context.l10n;
    // Häufige zuerst: bei Unverträglichkeiten die typischen, bei Allergien
    // die EU-14.
    final order = [
      ...Allergen.values.where((a) => a.isIntolerance == intolerances),
      ...Allergen.values.where((a) => a.isIntolerance != intolerances),
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final a in order)
          FilterChip(
            label: Text(l10n.allergenName(a)),
            selected: selected.contains(a.code),
            onSelected: (on) => onChanged(
              on ? {...selected, a.code} : ({...selected}..remove(a.code)),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.dietKind, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final d in DietKind.values)
              ChoiceChip(
                label: Text(l10n.dietName(d)),
                selected: v.diet == d,
                onSelected: (_) => widget.onChanged(v.copyWith(diet: d)),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text(l10n.dietIntolerances, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        _chips(
          v.intolerances,
          (s) => widget.onChanged(v.copyWith(intolerances: s)),
          intolerances: true,
        ),
        const SizedBox(height: 16),
        Text(l10n.dietAllergies, style: theme.textTheme.titleSmall),
        Text(l10n.dietAllergiesHint, style: theme.textTheme.bodySmall),
        const SizedBox(height: 8),
        _chips(
          v.allergies,
          (s) => widget.onChanged(v.copyWith(allergies: s)),
          intolerances: false,
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _dislikes,
          minLines: 1,
          maxLines: 4,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: l10n.dietDislikes,
            helperText: l10n.dietDislikesHint,
          ),
          onChanged: (t) => widget.onChanged(
            v.copyWith(
              dislikes: t
                  .split('\n')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}
