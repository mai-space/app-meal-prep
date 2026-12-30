import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/app_database.dart';
import '../../data/repositories/profile_repository.dart';
import '../../domain/diet/diet.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import 'diet_editor.dart';

/// Ein Profil bearbeiten: Name, Art, isst mit, Ernährung.
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.profile, required this.diet});

  final Profile profile;
  final DietProfile diet;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final _name = TextEditingController(text: widget.profile.name);
  late final _notes = TextEditingController(text: widget.diet.notes);
  late DietProfile _diet = widget.diet;
  late String _kind = widget.profile.kind;
  late bool _eats = widget.profile.eatsWithFamily;

  @override
  void dispose() {
    _name.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final repo = context.services.profiles;
    final id = widget.profile.id;
    final name = _name.text.trim();
    if (name.isNotEmpty && name != widget.profile.name) {
      if (id == context.services.ctx.profileId) {
        await repo.setMyName(name);
      } else {
        await repo.update(id, name: name);
      }
    }
    if (_kind != widget.profile.kind || _eats != widget.profile.eatsWithFamily) {
      await repo.update(id, kind: _kind, eatsWithFamily: _eats);
    }
    await repo.saveDiet(id, _diet.copyWith(notes: _notes.text.trim()));
    if (mounted) Navigator.pop(context);
  }

  Future<void> _remove() async {
    await context.services.profiles.update(widget.profile.id, deleted: true);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isMe = widget.profile.id == context.services.ctx.profileId;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profileTitle),
        actions: [
          TextButton(onPressed: _save, child: Text(l10n.commonSave)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              MemberAvatar(widget.profile, size: 48),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(labelText: l10n.profileName),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SegmentedButton<String>(
            segments: [
              ButtonSegment(value: 'adult', label: Text(l10n.profileKindAdult)),
              ButtonSegment(value: 'child', label: Text(l10n.profileKindChild)),
              ButtonSegment(value: 'pet', label: Text(l10n.profileKindPet)),
            ],
            selected: {_kind},
            onSelectionChanged: (s) => setState(() => _kind = s.first),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.profileEatsWithFamily),
            subtitle: Text(l10n.profileEatsWithFamilyHint),
            value: _eats,
            onChanged: (v) => setState(() => _eats = v),
          ),
          const Divider(height: 32),
          DietEditor(
            value: _diet,
            onChanged: (d) => setState(() => _diet = d),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _notes,
            minLines: 1,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.dietNotes),
          ),
          if (!isMe) ...[
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: _remove,
              icon: const Icon(Icons.person_remove_outlined),
              label: Text(l10n.memberRemove),
            ),
          ],
        ],
      ),
    );
  }
}

/// Profil öffnen (lädt die aktuelle Ernährung).
Future<void> openProfile(BuildContext context, ProfileWithDiet p) =>
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProfilePage(profile: p.profile, diet: p.diet),
      ),
    );
