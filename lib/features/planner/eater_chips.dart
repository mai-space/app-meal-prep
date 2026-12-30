import 'package:flutter/material.dart';

import '../../data/repositories/profile_repository.dart';
import '../../widgets/common.dart';

/// Auswahl, wer mitisst.
class EaterChips extends StatelessWidget {
  const EaterChips({
    super.key,
    required this.family,
    required this.selected,
    required this.onChanged,
  });

  final List<ProfileWithDiet> family;
  final Set<String> selected;
  final ValueChanged<Set<String>> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final p in family)
          FilterChip(
            avatar: MemberAvatar(p.profile, size: 22),
            label: Text(p.profile.name),
            selected: selected.contains(p.id),
            onSelected: (on) => onChanged(
              on ? {...selected, p.id} : ({...selected}..remove(p.id)),
            ),
          ),
      ],
    );
  }
}
