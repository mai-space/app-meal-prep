import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../l10n/l10n.dart';
import '../../widgets/common.dart';

/// Zeigt einen Link als QR-Code (Einladung, Kopplung) oder einen Text zum
/// Aufschreiben (Wiederherstellungsschlüssel).
class QrPage extends StatelessWidget {
  const QrPage({
    super.key,
    required this.title,
    required this.intro,
    required this.data,
    this.footer,
    this.showQr = true,
  });

  final String title;
  final String intro;
  final String data;
  final String? footer;
  final bool showQr;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(intro, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 24),
          if (showQr)
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                color: Colors.white,
                child: QrImageView(
                  data: data,
                  size: 260,
                  backgroundColor: Colors.white,
                ),
              ),
            )
          else
            SelectableText(
              data,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontFamily: 'monospace',
                letterSpacing: 1.5,
              ),
            ),
          if (footer != null) ...[
            const SizedBox(height: 24),
            Text(footer!, textAlign: TextAlign.center),
          ],
          const SizedBox(height: 16),
          Center(
            child: TextButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: data));
                if (context.mounted) showMessage(context, l10n.commonCopied);
              },
              icon: const Icon(Icons.copy),
              label: Text(l10n.commonCopy),
            ),
          ),
        ],
      ),
    );
  }
}
