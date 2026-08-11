import 'package:flutter/material.dart';
import '../wallet/wallet_home_page.dart';

class RecoveryPage extends StatelessWidget {
  const RecoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Recovery phrase'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Icon(Icons.key_outlined, size: 64, color: Color(0xFFA855F7)),
            const SizedBox(height: 24),
            const Text(
              'Back up your recovery phrase',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            const Text(
              'The next step will generate a real recovery phrase using a '
              'reviewed wallet library. For now, this project intentionally '
              'does not display or generate real private-key material.',
              style: TextStyle(
                color: Color(0xFFB7BBC8),
                fontSize: 16,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0x3310172F),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Row(icon: Icons.shield_outlined, text: 'Never screenshot a recovery phrase.'),
                  SizedBox(height: 14),
                  _Row(icon: Icons.person_off_outlined, text: 'Never share it with another person.'),
                  SizedBox(height: 14),
                  _Row(icon: Icons.cloud_off_outlined, text: 'Do not put it in ordinary cloud notes or chat.'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const WalletHomePage()),
                  (_) => false,
                );
              },
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(58),
                backgroundColor: const Color(0xFF7C3AED),
              ),
              child: const Text(
                'Continue to Wallet Preview',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFFA78BFA)),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: const TextStyle(color: Color(0xFFD1D5DB)))),
      ],
    );
  }
}
