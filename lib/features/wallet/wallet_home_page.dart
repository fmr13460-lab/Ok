import 'package:flutter/material.dart';
import 'receive_page.dart';

class WalletHomePage extends StatefulWidget {
  const WalletHomePage({super.key});

  @override
  State<WalletHomePage> createState() => _WalletHomePageState();
}

class _WalletHomePageState extends State<WalletHomePage> {
  int tab = 0;

  static const coins = [
    _Coin('Bitcoin', 'BTC', '₿', '0.00000000', '\$0.00'),
    _Coin('Ethereum', 'ETH', 'Ξ', '0.00000000', '\$0.00'),
    _Coin('Tether', 'USDT', '₮', '0.00', '\$0.00'),
    _Coin('USD Coin', 'USDC', '\$', '0.00', '\$0.00'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030817),
      body: SafeArea(
        child: IndexedStack(
          index: tab,
          children: [
            _home(),
            _placeholder('Activity', Icons.receipt_long_outlined),
            _placeholder('Settings', Icons.settings_outlined),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        backgroundColor: const Color(0xFF070D20),
        indicatorColor: const Color(0x4434D399),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(Icons.account_balance_wallet),
            label: 'Wallet',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Activity',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _home() {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Your Wallet',
                    style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none_rounded),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
          sliver: SliverToBoxAdapter(child: _balanceCard()),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                Expanded(
                  child: _quickAction(Icons.arrow_upward_rounded, 'Send'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _quickAction(
                    Icons.arrow_downward_rounded,
                    'Receive',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ReceivePage()),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: _quickAction(Icons.qr_code_2_rounded, 'Scan')),
              ],
            ),
          ),
        ),
        const SliverPadding(
          padding: EdgeInsets.fromLTRB(20, 28, 20, 12),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Assets',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemCount: coins.length,
            itemBuilder: (_, index) => _coinTile(coins[index]),
            separatorBuilder: (_, __) => const SizedBox(height: 10),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  Widget _balanceCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF7C3AED), Color(0xFF2563EB)],
        ),
        boxShadow: const [
          BoxShadow(color: Color(0x554F46E5), blurRadius: 28, offset: Offset(0, 12)),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total balance', style: TextStyle(color: Color(0xFFE9D5FF))),
          SizedBox(height: 10),
          Text('\$0.00', style: TextStyle(fontSize: 38, fontWeight: FontWeight.w800)),
          SizedBox(height: 7),
          Text('Portfolio value', style: TextStyle(color: Color(0xFFDCE4FF))),
        ],
      ),
    );
  }

  Widget _quickAction(IconData icon, String label, {VoidCallback? onTap}) {
    return Material(
      color: const Color(0xFF10172F),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap ?? () => _comingSoon(label),
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Icon(icon, color: const Color(0xFFA78BFA)),
              const SizedBox(height: 8),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }

  Widget _coinTile(_Coin coin) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1228),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF8B5CF6), Color(0xFF2563EB)],
              ),
            ),
            child: Text(
              coin.symbol,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(coin.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(coin.ticker, style: const TextStyle(color: Color(0xFF8E96A8))),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(coin.amount, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(coin.usd, style: const TextStyle(color: Color(0xFF8E96A8))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _placeholder(String title, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: const Color(0xFFA78BFA)),
          const SizedBox(height: 18),
          Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text(
            'This section is coming next.',
            style: TextStyle(color: Color(0xFF9CA3AF)),
          ),
        ],
      ),
    );
  }

  void _comingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature will be connected to the blockchain layer next.')),
    );
  }
}

class _Coin {
  const _Coin(this.name, this.ticker, this.symbol, this.amount, this.usd);
  final String name;
  final String ticker;
  final String symbol;
  final String amount;
  final String usd;
}
