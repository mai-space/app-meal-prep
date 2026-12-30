import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/repositories/profile_repository.dart';
import '../../domain/planner/family_planner.dart';
import '../../l10n/l10n.dart';
import '../../services/planner_service.dart';
import '../../widgets/common.dart';
import '../../widgets/diet_labels.dart';
import 'eater_chips.dart';

/// Familienplan ohne KI: freie Tage der Woche mit passenden Rezepten füllen.
class FamilyPlanSheet extends StatefulWidget {
  const FamilyPlanSheet({super.key, required this.start, this.days = 7});

  final DateTime start;
  final int days;

  @override
  State<FamilyPlanSheet> createState() => _FamilyPlanSheetState();
}

class _FamilyPlanSheetState extends State<FamilyPlanSheet> {
  List<ProfileWithDiet> _family = const [];
  Set<String> _eaters = {};
  PlanResult? _plan;
  int _seed = DateTime.now().millisecondsSinceEpoch;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final family = await context.services.profiles.family();
    if (!mounted) return;
    setState(() {
      _family = family;
      _eaters = {for (final p in PlannerService.defaultEaters(family)) p.id};
    });
    await _propose();
  }

  /// Leere Auswahl = Standard (alle, die mitessen) — dann nichts speichern.
  List<String> get _eaterIds {
    final defaults = {
      for (final p in PlannerService.defaultEaters(_family)) p.id,
    };
    return _eaters.length == defaults.length && _eaters.containsAll(defaults)
        ? const []
        : _eaters.toList();
  }

  Future<void> _propose() async {
    setState(() => _busy = true);
    final plan = await context.services.planner.propose(
      start: widget.start,
      days: widget.days,
      eaterIds: _eaters.toList(),
      seed: _seed,
    );
    if (mounted) {
      setState(() {
        _plan = plan;
        _busy = false;
      });
    }
  }

  Future<void> _apply() async {
    final l10n = context.l10n;
    final plan = _plan;
    if (plan == null) return;
    final n = await context.services.planner.apply(plan, eaterIds: _eaterIds);
    if (!mounted) return;
    Navigator.pop(context);
    showMessage(context, l10n.planApplied(n));
  }

  String _name(String id) =>
      _family.where((p) => p.id == id).firstOrNull?.profile.name ?? '?';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final fmt = MaterialLocalizations.of(context);
    final plan = _plan;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.85,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Text(l10n.planFamily, style: theme.textTheme.titleLarge),
            Text(l10n.planFamilyHint, style: theme.textTheme.bodySmall),
            const SizedBox(height: 16),
            Text(l10n.planEaters, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            EaterChips(
              family: _family,
              selected: _eaters,
              onChanged: (s) {
                setState(() => _eaters = s);
                _propose();
              },
            ),
            const SizedBox(height: 16),
            if (_busy && plan == null)
              const Center(child: CircularProgressIndicator())
            else if (plan != null) ...[
              if (plan.meals.isEmpty && plan.unfilled.isEmpty)
                Text(l10n.planNothingFree)
              else if (plan.meals.isEmpty)
                Text(l10n.planNoRecipes),
              for (final m in plan.meals)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: SizedBox(
                    width: 48,
                    child: Text(
                      fmt.formatShortMonthDay(m.day),
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                  title: Text(m.title),
                  subtitle: m.softConflicts.isEmpty
                      ? null
                      : Text(
                          m.softConflicts
                              .map(
                                (c) => l10n.conflictFor(
                                  _name(c.profileId),
                                  l10n.conflictWhat(c),
                                ),
                              )
                              .join('\n'),
                        ),
                ),
              if (plan.unfilled.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(l10n.planUnfilled(plan.unfilled.length)),
                ),
              if (plan.excluded.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    l10n.planExcluded(plan.excluded.length),
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              const SizedBox(height: 16),
              OverflowBar(
                alignment: MainAxisAlignment.spaceBetween,
                overflowAlignment: OverflowBarAlignment.end,
                spacing: 8,
                overflowSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: _busy
                        ? null
                        : () {
                            _seed++;
                            _propose();
                          },
                    icon: const Icon(Icons.casino_outlined),
                    label: Text(l10n.planReroll),
                  ),
                  FilledButton(
                    onPressed: _busy || plan.meals.isEmpty ? null : _apply,
                    child: Text(l10n.planApply),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
