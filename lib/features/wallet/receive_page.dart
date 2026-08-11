import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ReceivePage extends StatefulWidget {
  const ReceivePage({super.key});

  @override
  State<ReceivePage> createState() => _ReceivePageState();
}

class _ReceivePageState extends State<ReceivePage> {
  String coin = 'BTC';

  // Demo-only address. This is intentionally not a real wallet address.
  static const demoAddress =
      'DEMO_ADDRESS_REPLACE_WITH_REAL_DERIVED_ADDRESS';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030817),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Receive'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            const Text(
              'Receive crypto',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose an asset to generate its receiving address.',
              style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 15),
            ),
            const SizedBox(height: 24),
            _coinSelector(),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                children: [
                  QrImageView(
                    data: '$coin:$demoAddress',
                    version: QrVersions.auto,
                    size: 220,
                    backgroundColor: Colors.white,
                    eyeStyle: const QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: Color(0xFF050816),
                    ),
                    dataModuleStyle: const QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: Color(0xFF050816),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Demo $coin address',
                    style: const TextStyle(
                      color: Color(0xFF111827),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    demoAddress,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF4B5563),
                      fontSize: 12,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: _copyAddress,
                    icon: const Icon(Icons.copy_rounded),
                    label: const Text('Copy address'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0x331F2937),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded, color: Color(0xFFFBBF24)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Development preview: this address is not connected to '
                      'a blockchain wallet. Do not send funds to it.',
                      style: TextStyle(
                        color: Color(0xFFD1D5DB),
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _coinSelector() {
    const assets = ['BTC', 'ETH', 'USDT', 'USDC'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: assets.map((asset) {
          final selected = asset == coin;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(asset),
              selected: selected,
              onSelected: (_) => setState(() => coin = asset),
              selectedColor: const Color(0xFF7C3AED),
              backgroundColor: const Color(0xFF10172F),
              labelStyle: TextStyle(
                color: selected ? Colors.white : const Color(0xFFB8BFCE),
                fontWeight: FontWeight.w700,
              ),
              side: BorderSide(
                color: selected ? Colors.transparent : Colors.white12,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Future<void> _copyAddress() async {
    await Clipboard.setData(const ClipboardData(text: demoAddress));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo address copied')),
    );
  }
}
