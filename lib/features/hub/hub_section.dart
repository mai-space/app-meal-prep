import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/services.dart';
import '../../hub/hub_service.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import 'hub_connect_page.dart';
import 'qr_page.dart';

/// Familie → Familienserver: Status und Aktionen.
class HubSection extends StatelessWidget {
  const HubSection({super.key, this.onChanged});

  /// Nach Verbinden/Trennen (z. B. KI-Status neu laden).
  final VoidCallback? onChanged;

  Future<void> _run(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    final l10n = context.l10n;
    try {
      await action();
    } catch (e) {
      if (context.mounted) showMessage(context, l10n.hubFailed('$e'));
    }
  }

  Future<void> _createFamily(BuildContext context) async {
    final l10n = context.l10n;
    final hub = context.services.hub;
    final name = await askText(
      context,
      title: l10n.hubCreateFamily,
      hint: l10n.hubFamilyName,
      confirm: l10n.commonAdd,
      cancel: l10n.commonCancel,
    );
    if (name == null || name.isEmpty || !context.mounted) return;
    await _run(context, () => hub.createFamily(name));
  }

  Future<void> _invite(BuildContext context) async {
    final l10n = context.l10n;
    final hub = context.services.hub;
    await _run(context, () async {
      final link = await hub.invite();
      final fp = await hub.account!.identity.public.fingerprint();
      if (!context.mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => QrPage(
            title: l10n.hubInvite,
            intro: l10n.hubInviteIntro,
            data: link.encode(),
            footer: '${l10n.hubSecurityCode(fp)}\n${l10n.hubSecurityCodeHint}',
          ),
        ),
      );
    });
  }

  Future<void> _linkApp(BuildContext context) async {
    final l10n = context.l10n;
    final hub = context.services.hub;
    await _run(context, () async {
      final link = await hub.deviceLink();
      if (!context.mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => QrPage(
            title: l10n.hubLinkApp,
            intro: l10n.hubLinkAppIntro,
            data: link.encode(),
          ),
        ),
      );
    });
  }

  Future<void> _recovery(BuildContext context) async {
    final l10n = context.l10n;
    final hub = context.services.hub;
    await _run(context, () async {
      final key = await hub.setupRecovery();
      if (!context.mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => QrPage(
            title: l10n.hubRecovery,
            intro: l10n.hubRecoveryIntro,
            data: key,
            showQr: false,
          ),
        ),
      );
    });
  }

  Future<void> _disconnect(BuildContext context) async {
    final l10n = context.l10n;
    final hub = context.services.hub;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.hubDisconnect),
        content: Text(l10n.hubDisconnectConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.hubDisconnect),
          ),
        ],
      ),
    );
    if (ok == true) {
      await hub.disconnect();
      onChanged?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hub = context.services.hub;
    return ValueListenableBuilder<HubStatus>(
      valueListenable: hub.status,
      builder: (context, s, _) {
        if (!s.connected) {
          return Column(
            children: [
              ListTile(
                leading: const Icon(Icons.cloud_off_outlined),
                title: Text(l10n.hubNotConnected),
                subtitle: Text(l10n.hubIntro),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FilledButton.tonalIcon(
                    onPressed: () async {
                      final done = await Navigator.of(context).push<bool>(
                        MaterialPageRoute(
                          builder: (_) => const HubConnectPage(),
                        ),
                      );
                      if (done == true) onChanged?.call();
                    },
                    icon: const Icon(Icons.link),
                    label: Text(l10n.hubConnect),
                  ),
                ),
              ),
            ],
          );
        }
        final last = s.lastSync;
        return Column(
          children: [
            ListTile(
              leading: const Icon(Icons.cloud_done_outlined),
              title: Text(l10n.hubConnectedAs(s.handle ?? '')),
              subtitle: Text(
                [
                  Uri.tryParse(s.server ?? '')?.host ?? '',
                  if (s.familyId != null)
                    l10n.hubFamily(s.familyName ?? '–')
                  else
                    l10n.hubNoFamily,
                ].join(' · '),
              ),
            ),
            ListTile(
              leading: s.syncing
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.sync),
              title: Text(s.syncing ? l10n.hubSyncing : l10n.hubSyncNow),
              subtitle: Text(
                s.error != null
                    ? (s.error!.startsWith('identity_changed')
                          ? l10n.hubIdentityChanged
                          : l10n.hubError(s.error!))
                    : s.waitingForKeys
                    ? l10n.hubWaitingForKeys
                    : last == null
                    ? l10n.hubNeverSynced
                    : l10n.hubLastSync(
                        DateFormat.yMd(
                          l10n.localeName,
                        ).add_Hm().format(last),
                      ),
              ),
              onTap: s.syncing ? null : hub.sync,
            ),
            if (s.familyId == null)
              ListTile(
                leading: const Icon(Icons.family_restroom),
                title: Text(l10n.hubCreateFamily),
                onTap: () => _createFamily(context),
              )
            else
              ListTile(
                leading: const Icon(Icons.qr_code_2),
                title: Text(l10n.hubInvite),
                onTap: () => _invite(context),
              ),
            ListTile(
              leading: const Icon(Icons.qr_code_scanner),
              title: Text(l10n.hubScanInvite),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const HubConnectPage()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.apps_outlined),
              title: Text(l10n.hubLinkApp),
              onTap: () => _linkApp(context),
            ),
            ListTile(
              leading: const Icon(Icons.key_outlined),
              title: Text(l10n.hubRecovery),
              onTap: () => _recovery(context),
            ),
            ListTile(
              leading: const Icon(Icons.link_off),
              title: Text(l10n.hubDisconnect),
              onTap: () => _disconnect(context),
            ),
          ],
        );
      },
    );
  }
}
