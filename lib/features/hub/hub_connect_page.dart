import 'package:flutter/material.dart';
import 'package:mai_hub_client/mai_hub_client.dart';

import '../../app/services.dart';
import '../../hub/hub_service.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import 'hub_scan_page.dart';

enum HubConnectMode { invite, setup, link, recover }

/// Mit dem Familienserver verbinden: per Einladung (neues Konto), als
/// erstes Konto eines neuen Servers, mit einem bestehenden Konto (andere
/// Mai-App/weiteres Gerät) oder per Wiederherstellungsschlüssel.
class HubConnectPage extends StatefulWidget {
  const HubConnectPage({super.key, this.initial});

  /// Schon gescannter Link (Einladung oder Kopplung).
  final HubLink? initial;

  @override
  State<HubConnectPage> createState() => _HubConnectPageState();
}

class _HubConnectPageState extends State<HubConnectPage> {
  HubConnectMode _mode = HubConnectMode.invite;
  final _server = TextEditingController();
  final _handle = TextEditingController();
  final _code = TextEditingController();
  final _link = TextEditingController();
  bool _busy = false;
  String? _message;

  @override
  void initState() {
    super.initState();
    final l = widget.initial;
    if (l != null) _useLink(l);
  }

  @override
  void dispose() {
    _server.dispose();
    _handle.dispose();
    _code.dispose();
    _link.dispose();
    super.dispose();
  }

  void _useLink(HubLink l) {
    _link.text = l.encode();
    _server.text = l.server;
    _mode = l is DeviceLink ? HubConnectMode.link : HubConnectMode.invite;
  }

  Future<void> _scan() async {
    final l = await Navigator.of(context).push<HubLink>(
      MaterialPageRoute(builder: (_) => const HubScanPage()),
    );
    if (l != null) setState(() => _useLink(l));
  }

  Future<void> _check() async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      final info = await HubService.check(_server.text);
      setState(() => _message = l10n.hubCheckOk('${info['version'] ?? ''}'));
    } catch (_) {
      setState(() => _message = l10n.hubCheckFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _connect() async {
    final l10n = context.l10n;
    final hub = context.services.hub;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      switch (_mode) {
        case HubConnectMode.invite:
          final link = HubLink.tryParse(_link.text.trim());
          if (link is! InviteLink) throw const FormatException('invite');
          if (hub.connected) {
            await hub.acceptInvite(link);
          } else {
            await hub.register(
              server: link.server,
              handle: _handle.text,
              invite: link,
            );
          }
        case HubConnectMode.setup:
          await hub.register(
            server: _server.text,
            handle: _handle.text,
            setupCode: _code.text.trim(),
          );
        case HubConnectMode.link:
          final link = HubLink.tryParse(_link.text.trim());
          if (link is! DeviceLink) throw const FormatException('link');
          await hub.link(link);
        case HubConnectMode.recover:
          await hub.recover(
            server: _server.text,
            handle: _handle.text,
            recoveryKey: _code.text.trim(),
          );
      }
      hub.start();
      if (!mounted) return;
      showMessage(context, l10n.hubConnected);
      Navigator.pop(context, true);
    } catch (e) {
      if (mounted) setState(() => _message = l10n.hubFailed(_short(e)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  static String _short(Object e) {
    if (e is HubApiException) return '${e.status} ${e.message}';
    final s = '$e';
    return s.length > 160 ? '${s.substring(0, 160)}…' : s;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final connected = context.services.hub.connected;
    final invite = HubLink.tryParse(_link.text.trim());
    final needsHandle = !connected &&
        (_mode == HubConnectMode.invite ||
            _mode == HubConnectMode.setup ||
            _mode == HubConnectMode.recover);
    final needsServer =
        _mode == HubConnectMode.setup || _mode == HubConnectMode.recover;
    final needsLink =
        _mode == HubConnectMode.invite || _mode == HubConnectMode.link;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.hubTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.hubIntro, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          if (!connected)
            SegmentedButton<HubConnectMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: HubConnectMode.invite,
                  label: Text(l10n.hubModeInvite),
                ),
                ButtonSegment(
                  value: HubConnectMode.link,
                  label: Text(l10n.hubModeLink),
                ),
                ButtonSegment(
                  value: HubConnectMode.setup,
                  label: Text(l10n.hubModeSetup),
                ),
                ButtonSegment(
                  value: HubConnectMode.recover,
                  label: Text(l10n.hubModeRecover),
                ),
              ],
              selected: {_mode},
              onSelectionChanged: (s) => setState(() => _mode = s.first),
            ),
          const SizedBox(height: 16),
          if (needsLink) ...[
            OutlinedButton.icon(
              onPressed: _busy ? null : _scan,
              icon: const Icon(Icons.qr_code_scanner),
              label: Text(l10n.hubScan),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _link,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: _mode == HubConnectMode.invite
                    ? l10n.hubInviteCode
                    : l10n.hubLinkCode,
              ),
            ),
            if (invite is InviteLink && invite.familyName.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(l10n.hubInviteFrom(invite.familyName)),
              ),
            if (invite is InviteLink && invite.fingerprint.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '${l10n.hubSecurityCode(_groups(invite.fingerprint))}\n'
                  '${l10n.hubSecurityCodeHint}',
                  style: theme.textTheme.bodySmall,
                ),
              ),
          ],
          if (needsServer) ...[
            TextField(
              controller: _server,
              keyboardType: TextInputType.url,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: l10n.hubServer,
                hintText: l10n.hubServerHint,
                suffixIcon: IconButton(
                  tooltip: l10n.hubCheck,
                  icon: const Icon(Icons.network_check),
                  onPressed: _busy ? null : _check,
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          if (needsHandle) ...[
            TextField(
              controller: _handle,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: l10n.hubHandle,
                hintText: l10n.hubHandleHint,
              ),
            ),
            const SizedBox(height: 8),
          ],
          if (_mode == HubConnectMode.setup ||
              _mode == HubConnectMode.recover)
            TextField(
              controller: _code,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: _mode == HubConnectMode.setup
                    ? l10n.hubSetupCode
                    : l10n.hubRecoveryKey,
                helperText: _mode == HubConnectMode.setup
                    ? l10n.hubSetupCodeHint
                    : null,
              ),
            ),
          const SizedBox(height: 16),
          if (_message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(_message!),
            ),
          FilledButton(
            onPressed: _busy ? null : _connect,
            child: _busy
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.hubConnect),
          ),
          const SizedBox(height: 8),
          Text(l10n.hubNetworkNote, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }

  static String _groups(String s) {
    final b = StringBuffer();
    for (var i = 0; i < s.length; i += 4) {
      if (i > 0) b.write(' ');
      b.write(s.substring(i, i + 4 > s.length ? s.length : i + 4));
    }
    return b.toString();
  }
}
