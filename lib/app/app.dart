import 'package:crypto/app/routes.dart';
import 'package:crypto/data/crypto_repository.dart';
import 'package:crypto/presentation/bloc/history_bloc.dart';
import 'package:crypto/presentation/bloc/market_bloc.dart';
import 'package:crypto/presentation/bloc/statistics_bloc.dart';
import 'package:crypto/presentation/bloc/watchlist_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final cryptoRepository = ApiCryptoRepository();

    return RepositoryProvider<CryptoRepository>.value(
      value: cryptoRepository,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                MarketBloc(cryptoRepository: cryptoRepository)
                  ..add(const MarketLoadRequested()),
          ),
          BlocProvider(
            create: (_) =>
                StatisticsBloc(cryptoRepository: cryptoRepository)
                  ..add(const StatisticsLoadRequested()),
          ),
          BlocProvider(
            create: (_) => WatchlistBloc(
              cryptoRepository: cryptoRepository,
            )..add(const WatchlistLoadRequested()),
          ),
          BlocProvider(create: (_) => HistoryBloc(cryptoRepository: cryptoRepository)),
        ],
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF5B67F1),
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFF7F9FC),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFF7F9FC),
              surfaceTintColor: Colors.transparent,
            ),
          ),
          routerConfig: Routes().router,
        ),
      ),
    );
  }
}
