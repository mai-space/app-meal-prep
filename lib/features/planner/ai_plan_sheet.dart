import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/repositories/profile_repository.dart';
import '../../domain/ai/ai_plan.dart';
import '../../domain/time/day_key.dart';
import '../../l10n/l10n.dart';
import '../../services/planner_service.dart';
import '../../widgets/common.dart';
import '../../widgets/diet_labels.dart';
import 'eater_chips.dart';

/// Wochenplan mit KI (Gateway des Familienservers). Jeder Vorschlag wird
/// gegen die Profile geprüft; Unpassendes lässt sich nicht übernehmen.
class AiPlanSheet extends StatefulWidget {
  const AiPlanSheet({super.key, required this.start, this.days = 7});

  final DateTime start;
  final int days;

  @override
  State<AiPlanSheet> createState() => _AiPlanSheetState();
}

class _AiPlanSheetState extends State<AiPlanSheet> {
  final _wish = TextEditingController();
  List<ProfileWithDiet> _family = const [];
  Set<String> _eaters = {};
  Set<String> _plannedDays = {};
  List<AiMeal>? _meals;
  final _chosen = <int>{};
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _wish.dispose();
    super.dispose();
  }

  Future<void> _init() async {
    final s = context.services;
    final family = await s.profiles.family();
    final planned = await s.recipes.planBetween(
      widget.start,
      widget.start.add(Duration(days: widget.days - 1)),
    );
    if (!mounted) return;
    setState(() {
      _family = family;
      _eaters = {for (final p in PlannerService.defaultEaters(family)) p.id};
      _plannedDays = planned.map((e) => e.day).toSet();
    });
  }

  DateTime _day(int i) => widget.start.add(Duration(days: i));

  Future<void> _suggest() async {
    final l10n = context.l10n;
    setState(() {
      _busy = true;
      _error = null;
      _meals = null;
    });
    try {
      final meals = await context.services.ai.suggestWeek(
        days: widget.days,
        eaterIds: _eaters.toList(),
        wish: _wish.text,
      );
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _chosen
          ..clear()
          ..addAll([
            for (final m in meals)
              if (m.safe && !_plannedDays.contains(DayKey.of(_day(m.dayIndex))))
                m.dayIndex,
          ]);
        if (meals.isEmpty) _error = l10n.aiEmpty;
      });
    } catch (e) {
      if (mounted) setState(() => _error = l10n.aiFailed('$e'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _apply() async {
    final l10n = context.l10n;
    final s = context.services;
    final meals = _meals ?? const [];
    var n = 0;
    for (final m in meals) {
      if (!_chosen.contains(m.dayIndex) || !m.safe) continue;
      await s.ai.accept(
        m,
        _day(m.dayIndex),
        eaterIds: _eaters.toList(),
        sourceLabel: l10n.aiSource,
      );
      n++;
    }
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
    final meals = _meals;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.85,
          ),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            children: [
              Text(l10n.planWithAi, style: theme.textTheme.titleLarge),
              const SizedBox(height: 16),
              Text(l10n.planEaters, style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              EaterChips(
                family: _family,
                selected: _eaters,
                onChanged: (s) => setState(() => _eaters = s),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _wish,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.aiWish,
                  hintText: l10n.aiWishHint,
                ),
              ),
              const SizedBox(height: 16),
              if (_busy) ...[
                const LinearProgressIndicator(),
                const SizedBox(height: 8),
                Text(l10n.aiThinking, style: theme.textTheme.bodySmall),
              ] else
                FilledButton.tonalIcon(
                  onPressed: _eaters.isEmpty ? null : _suggest,
                  icon: const Icon(Icons.auto_awesome),
                  label: Text(l10n.aiSuggest),
                ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(_error!),
                ),
              if (meals != null)
                for (final m in meals)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _chosen.contains(m.dayIndex),
                    onChanged: m.safe
                        ? (v) => setState(
                            () => v == true
                                ? _chosen.add(m.dayIndex)
                                : _chosen.remove(m.dayIndex),
                          )
                        : null,
                    secondary: SizedBox(
                      width: 48,
                      child: Text(
                        fmt.formatShortMonthDay(_day(m.dayIndex)),
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                    title: Text(m.title),
                    subtitle: Text(
                      [
                        if (!m.safe) l10n.aiUnsafe,
                        for (final c in m.conflicts)
                          l10n.conflictFor(
                            _name(c.profileId),
                            l10n.conflictWhat(c),
                          ),
                        if (m.safe && m.isNew) l10n.aiNewRecipe,
                        if (m.reason.isNotEmpty) m.reason,
                      ].join('\n'),
                    ),
                  ),
              if (meals != null && meals.isNotEmpty) ...[
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton(
                    onPressed: _chosen.isEmpty ? null : _apply,
                    child: Text(l10n.planApply),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
