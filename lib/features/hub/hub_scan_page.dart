import 'package:flutter/material.dart';
import 'package:mai_hub_client/mai_hub_client.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../l10n/l10n.dart';

/// Scannt einen `maihub:1/…`-Link (Einladung oder Kopplung).
class HubScanPage extends StatefulWidget {
  const HubScanPage({super.key});

  @override
  State<HubScanPage> createState() => _HubScanPageState();
}

class _HubScanPageState extends State<HubScanPage> {
  final _controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
  );
  bool _done = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_done) return;
    for (final code in capture.barcodes) {
      final link = HubLink.tryParse(code.rawValue ?? '');
      if (link != null) {
        _done = true;
        Navigator.pop(context, link);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.hubScan)),
      body: Stack(
        children: [
          MobileScanner(controller: _controller, onDetect: _onDetect),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              color: Colors.black54,
              padding: const EdgeInsets.all(16),
              child: Text(
                l10n.hubScanHint,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
