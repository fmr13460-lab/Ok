import 'package:flutter/material.dart';
import '../recovery/recovery_page.dart';

class PasswordPage extends StatefulWidget {
  const PasswordPage({super.key});

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _continue() {
    final password = _password.text;
    final confirm = _confirm.text;

    if (password.length < 8) {
      _error('Use at least 8 characters for the wallet password.');
      return;
    }
    if (password != confirm) {
      _error('The passwords do not match.');
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const RecoveryPage(),
      ),
    );
  }

  void _error(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Secure your wallet'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 24),
            const Icon(
              Icons.lock_outline_rounded,
              size: 64,
              color: Color(0xFFA855F7),
            ),
            const SizedBox(height: 28),
            const Text(
              'Create a wallet password',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            const Text(
              'This password will protect the wallet stored on this device. '
              'It is not your recovery phrase.',
              style: TextStyle(
                color: Color(0xFFB7BBC8),
                fontSize: 16,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 36),
            _field(
              controller: _password,
              label: 'Password',
            ),
            const SizedBox(height: 16),
            _field(
              controller: _confirm,
              label: 'Confirm password',
            ),
            const SizedBox(height: 28),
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
                  Icon(Icons.info_outline, color: Color(0xFFA78BFA)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Never share your password or recovery phrase with anyone.',
                      style: TextStyle(color: Color(0xFFD1D5DB), height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            FilledButton(
              onPressed: _continue,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(58),
                backgroundColor: const Color(0xFF7C3AED),
              ),
              child: const Text(
                'Continue',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
  }) {
    return TextField(
      controller: controller,
      obscureText: _obscure,
      autofillHints: const [],
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: const Color(0x3310172F),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.white12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.white12),
        ),
        suffixIcon: IconButton(
          onPressed: () => setState(() => _obscure = !_obscure),
          icon: Icon(
            _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          ),
        ),
      ),
    );
  }
}
