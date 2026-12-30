import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/repositories/profile_repository.dart';
import '../../l10n/l10n.dart';
import '../../services/meal_ai.dart';
import '../../widgets/common.dart';
import '../../widgets/diet_labels.dart';
import '../hub/hub_section.dart';
import '../shopping/shopping_data.dart';
import '../shopping/stores_page.dart';
import 'backup_section.dart';
import 'profile_page.dart';

/// Familie & Einstellungen: Profile mit Ernährung, Familienserver, KI,
/// Läden, Sicherung.
class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});

  @override
  State<FamilyPage> createState() => _FamilyPageState();
}

class _FamilyPageState extends State<FamilyPage> {
  bool _ai = false;
  AiAvailability? _aiState;
  String _aiModel = 'gemma4';

  @override
  void initState() {
    super.initState();
    _loadAi();
  }

  Future<void> _loadAi() async {
    final s = context.services;
    final on = await s.ai.enabled();
    if (!mounted) return;
    setState(() => _ai = on);
    if (!on) return;
    final state = await s.ai.availability();
    String model = _aiModel;
    if (state == AiAvailability.ready) {
      model = (await s.hub.aiInfo())?.model ?? model;
    }
    if (mounted) {
      setState(() {
        _aiState = state;
        _aiModel = model;
      });
    }
  }

  Future<void> _addMember() async {
    final l10n = context.l10n;
    final repo = context.services.profiles;
    final name = await askText(
      context,
      title: l10n.memberAdd,
      hint: l10n.memberAddHint,
      confirm: l10n.commonAdd,
      cancel: l10n.commonCancel,
    );
    if (name == null || name.isEmpty) return;
    final id = await repo.add(name);
    final family = await repo.family();
    final p = family.where((e) => e.id == id).firstOrNull;
    if (p != null && mounted) await openProfile(context, p);
  }

  Future<void> _toggleAi(bool on) async {
    final s = context.services;
    final l10n = context.l10n;
    if (on && !await s.ai.consented()) {
      if (!mounted) return;
      final ok = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          icon: const Icon(Icons.auto_awesome_outlined),
          title: Text(l10n.aiConsentTitle),
          content: Text(l10n.aiConsentText),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.aiConsentOk),
            ),
          ],
        ),
      );
      if (ok != true) return;
      await s.ai.setConsented();
    }
    await s.ai.setEnabled(on);
    await _loadAi();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final services = context.services;
    final me = services.ctx.profileId;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.familyTitle)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          SectionHeader(l10n.familyProfiles, icon: Icons.people_outline),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              l10n.familyProfilesHint,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          StreamBuilder<List<ProfileWithDiet>>(
            stream: services.profiles.watchFamily(),
            builder: (context, snap) {
              final family = snap.data ?? const <ProfileWithDiet>[];
              return Column(
                children: [
                  for (final p in family)
                    ListTile(
                      leading: MemberAvatar(p.profile),
                      title: Text(
                        p.id == me ? l10n.memberMe(p.profile.name) : p.profile.name,
                      ),
                      subtitle: Text(l10n.dietSummary(p.diet)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => openProfile(context, p),
                    ),
                  ListTile(
                    leading: const Icon(Icons.person_add_alt),
                    title: Text(l10n.memberAdd),
                    subtitle: Text(l10n.memberAddHint),
                    onTap: _addMember,
                  ),
                ],
              );
            },
          ),
          SectionHeader(l10n.hubTitle, icon: Icons.dns_outlined),
          HubSection(onChanged: _loadAi),
          SectionHeader(l10n.aiTitle, icon: Icons.auto_awesome_outlined),
          SwitchListTile(
            title: Text(l10n.aiSwitch),
            subtitle: Text(l10n.aiSwitchHint),
            value: _ai,
            onChanged: _toggleAi,
          ),
          if (_ai && _aiState != null)
            ListTile(
              leading: Icon(
                _aiState == AiAvailability.ready
                    ? Icons.check_circle_outline
                    : Icons.info_outline,
              ),
              title: Text(switch (_aiState!) {
                AiAvailability.ready => l10n.aiReady(_aiModel),
                AiAvailability.noServer => l10n.aiNeedsServer,
                AiAvailability.notAllowed || AiAvailability.off =>
                  l10n.aiNotAllowed,
              }),
            ),
          SectionHeader(l10n.familyStores, icon: Icons.storefront_outlined),
          ListTile(
            leading: const Icon(Icons.store_outlined),
            title: Text(l10n.shopManageStores),
            onTap: () async {
              final data = ShoppingData(services.shopping);
              await Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => StoresPage(data: data)),
              );
              data.dispose();
            },
          ),
          SectionHeader(l10n.backupTitle, icon: Icons.backup_outlined),
          const BackupSection(),
          SectionHeader(l10n.familyAbout, icon: Icons.info_outline),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(l10n.familyPrivacy),
          ),
        ],
      ),
    );
  }
}
