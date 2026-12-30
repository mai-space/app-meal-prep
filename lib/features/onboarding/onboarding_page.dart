import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/data_context.dart';
import '../../data/seed.dart';
import '../../domain/diet/diet.dart';
import '../../domain/shopping/departments.dart';
import '../../l10n/l10n.dart';
import '../family/backup_section.dart';
import '../family/diet_editor.dart';
import '../hub/hub_connect_page.dart';

/// Einrichten in drei kurzen Schritten — antippen statt ausfüllen:
/// Name, Läden, eigene Ernährung.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _name = TextEditingController();
  final _pages = PageController();
  int _step = 0;
  final _stores = BuiltinStore.values.toSet();
  DietProfile _diet = const DietProfile();
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _pages.dispose();
    super.dispose();
  }

  void _next() {
    FocusScope.of(context).unfocus();
    _pages.nextPage(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  Future<void> _base() async {
    final s = context.services;
    await seedBuiltins(s.ctx, stores: _stores);
    await s.ctx.setSetting(SettingKeys.myName, _name.text.trim());
    await s.profiles.setMyName(_name.text.trim());
  }

  Future<void> _finish() async {
    if (_busy) return;
    setState(() => _busy = true);
    final s = context.services;
    await _base();
    if (!_diet.isEmpty) await s.profiles.saveDiet(s.ctx.profileId, _diet);
    await s.ctx.setSetting(SettingKeys.onboarded, '1');
    widget.onDone();
  }

  Future<void> _joinExisting() async {
    if (_busy) return;
    setState(() => _busy = true);
    final s = context.services;
    await _base();
    await s.ctx.setSetting(SettingKeys.onboarded, '1');
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const HubConnectPage()),
    );
    widget.onDone();
  }

  /// Neues Handy: alles aus einer Sicherung übernehmen statt neu einrichten.
  Future<void> _restore() async {
    if (_busy) return;
    setState(() => _busy = true);
    final ctx = context.services.ctx;
    try {
      if (!await restoreBackup(context)) return;
      await ctx.setSetting(SettingKeys.onboarded, '1');
      widget.onDone();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final nameOk = _name.text.trim().isNotEmpty;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            LinearProgressIndicator(value: (_step + 1) / 3),
            Expanded(
              child: PageView(
                controller: _pages,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _step = i),
                children: [
                  ListView(
                    padding: const EdgeInsets.all(24),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Image.asset(
                          'assets/branding/logo.png',
                          width: 72,
                          height: 72,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.onboardingWelcome,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(l10n.onboardingIntro, style: theme.textTheme.bodyLarge),
                      const SizedBox(height: 24),
                      TextField(
                        controller: _name,
                        autofocus: true,
                        textCapitalization: TextCapitalization.words,
                        onChanged: (_) => setState(() {}),
                        onSubmitted: (_) => nameOk ? _next() : null,
                        decoration: InputDecoration(
                          labelText: l10n.onboardingName,
                        ),
                      ),
                      const SizedBox(height: 24),
                      FilledButton(
                        onPressed: nameOk ? _next : null,
                        child: Text(l10n.onboardingStart),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: nameOk && !_busy ? _joinExisting : null,
                        icon: const Icon(Icons.qr_code_scanner),
                        label: Text(l10n.onboardingJoin),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.onboardingJoinHint,
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 16),
                      TextButton.icon(
                        onPressed: _busy ? null : _restore,
                        icon: const Icon(Icons.restore),
                        label: Text(l10n.onboardingRestore),
                      ),
                    ],
                  ),
                  ListView(
                    padding: const EdgeInsets.all(24),
                    children: [
                      Text(
                        l10n.onboardingStores,
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(l10n.onboardingStoresHint),
                      const SizedBox(height: 16),
                      for (final s in BuiltinStore.values)
                        CheckboxListTile(
                          value: _stores.contains(s),
                          onChanged: (v) => setState(
                            () => v == true ? _stores.add(s) : _stores.remove(s),
                          ),
                          secondary: CircleAvatar(
                            backgroundColor: Color(s.color),
                          ),
                          title: Text(s.label),
                        ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.onboardingStoresMore,
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 24),
                      FilledButton(onPressed: _next, child: Text(l10n.commonNext)),
                    ],
                  ),
                  ListView(
                    padding: const EdgeInsets.all(24),
                    children: [
                      Text(
                        l10n.onboardingDiet,
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(l10n.onboardingDietHint),
                      const SizedBox(height: 16),
                      DietEditor(
                        value: _diet,
                        onChanged: (d) => setState(() => _diet = d),
                      ),
                      const SizedBox(height: 24),
                      FilledButton(
                        onPressed: _busy ? null : _finish,
                        child: Text(l10n.onboardingFinish),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
