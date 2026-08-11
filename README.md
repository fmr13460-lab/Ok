# Your Wallet — Flutter starter

This is the first UI slice of the wallet project.

## Included

- Cosmic welcome screen using the generated background
- Create Wallet flow
- Password setup UI
- Recovery phrase placeholder UI
- Secure-storage wrapper
- No Testnet label in the release-facing welcome screen

## Run

```bash
flutter pub get
flutter run
```

## Important security note

The recovery words in this starter are placeholders and are NOT a real wallet seed.
Do not send real funds to anything built from this starter.

The next implementation stage should add a reviewed HD-wallet/BIP-39/BIP-32/SLIP-44-compatible
key-management layer, secure local encryption, address derivation, and transaction signing,
with testnet-only integration before any mainnet release.


## Version 0.2

Added:
- Wallet dashboard preview
- Portfolio balance card
- BTC / ETH / USDT / USDC asset list
- Send / Receive / Scan UI entry points
- Activity and Settings navigation placeholders

These balances are display-only placeholders. No blockchain calls or transaction
signing are implemented yet.


## Version 0.3

Added:
- Receive screen
- BTC / ETH / USDT / USDC selector
- QR rendering with `qr_flutter`
- Copy-address interaction
- Development-only placeholder address
- Receive button connected from the wallet dashboard

The QR/address is intentionally non-functional. Real addresses must come from
the wallet's cryptographic key-derivation layer before funds are supported.
