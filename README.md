# CoinScope

CoinGecko-style Flutter crypto research app connected to the supplied Node.js REST API.

## Features

- Typed Dart API models
- Search, gainers/losers filtering, and sorting
- Coin details and market statistics
- Interactive 1D, 7D, 30D, and 365D charts
- Server-backed watchlist
- Loading, error, retry, and empty states

## Run

Start the Node API:

```sh
cd server
npm install
npm start
```

Start Flutter in another terminal:

```sh
flutter pub get
flutter run
```

Android emulator API base: `http://10.0.2.2:3000`.
For a physical device, set the computer LAN IP in `ApiCryptoRepository.baseUrl`.

## Architecture

- `lib/data/models` — REST response models
- `lib/data/crypto_repository.dart` — API contract implementation
- `lib/presentation/features` — separated event/state/BLoC classes
- `lib/presentation/screens` — UI screens
- `lib/presentation/widgets` — chart widgets
- `server` — Node.js mock REST API
