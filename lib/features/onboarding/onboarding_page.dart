import 'dart:ui';
import 'package:flutter/material.dart';
import '../password/password_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  static const _purple = Color(0xFFA855F7);
  static const _blue = Color(0xFF2563EB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/wallet_background.png',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF020617), Color(0xFF11113A)],
                ),
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(.30)),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxHeight < 700;
                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    24,
                    compact ? 24 : 44,
                    24,
                    28,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight -
                          MediaQuery.paddingOf(context).vertical -
                          72,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 6),
                        _Logo(compact: compact),
                        SizedBox(height: compact ? 18 : 28),
                        const Text(
                          'YOUR WALLET',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 14),
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFFD7D9E3),
                              height: 1.4,
                            ),
                            children: [
                              TextSpan(text: 'Your crypto. Your keys. '),
                              TextSpan(
                                text: 'Your future.',
                                style: TextStyle(color: _purple),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: compact ? 28 : 44),
                        _ActionButton(
                          icon: Icons.account_balance_wallet_outlined,
                          label: 'Create Wallet',
                          gradient: const LinearGradient(
                            colors: [_purple, _blue],
                          ),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const PasswordPage(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        _ActionButton(
                          icon: Icons.file_download_outlined,
                          label: 'Import Wallet',
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Import flow will be added next.',
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: compact ? 30 : 48),
                        const _SecurityCard(),
                        const SizedBox(height: 24),
                        const Text(
                          'Non-custodial wallet',
                          style: TextStyle(
                            color: Color(0xFF9CA3AF),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 84.0 : 112.0;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Color(0xAA8B5CF6),
            blurRadius: 34,
            spreadRadius: 2,
          ),
        ],
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFD8B4FE), Color(0xFF7C3AED), Color(0xFF38BDF8)],
        ),
      ),
      child: Center(
        child: Container(
          width: size * .64,
          height: size * .64,
          decoration: const BoxDecoration(
            color: Color(0xFF080B24),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.account_balance_wallet_rounded,
            size: 42,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.gradient,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final child = Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.10),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const Icon(Icons.chevron_right_rounded, size: 30),
      ],
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Ink(
          height: 82,
          decoration: BoxDecoration(
            gradient: gradient,
            color: gradient == null ? const Color(0x5510172F) : null,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(.14)),
            boxShadow: gradient == null
                ? null
                : const [
                    BoxShadow(
                      color: Color(0x664F46E5),
                      blurRadius: 24,
                      offset: Offset(0, 10),
                    ),
                  ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _SecurityCard extends StatelessWidget {
  const _SecurityCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0x6610162D),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(.12)),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.verified_user_outlined,
                color: Color(0xFFA78BFA),
                size: 38,
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Non-custodial & Secure',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 7),
                    Text(
                      'You are in control of your funds.\\n'
                      'We don’t store your private keys.',
                      style: TextStyle(
                        color: Color(0xFFB9BDCA),
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
