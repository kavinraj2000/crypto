import 'package:crypto/app/route_name.dart';
import 'package:crypto/presentation/screens/market_screen.dart';
import 'package:crypto/presentation/screens/statistics_screen.dart';
import 'package:crypto/presentation/screens/watchlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Routes {
  Routes() {
    router = GoRouter(
      initialLocation: RouteName.market,
      routes: [
        ShellRoute(
          builder: (context, state, child) => RootNavigationShell(child: child),
          routes: [
            GoRoute(path: RouteName.market, pageBuilder: (context, state) => const NoTransitionPage(child: MarketScreen())),
            GoRoute(path: RouteName.statistics, pageBuilder: (context, state) => const NoTransitionPage(child: StatisticsScreen())),
            GoRoute(path: RouteName.watchlist, pageBuilder: (context, state) => const NoTransitionPage(child: WatchlistScreen())),
          ],
        ),
      ],
    );
  }

  late final GoRouter router;
}

class RootNavigationShell extends StatelessWidget {
  const RootNavigationShell({super.key, required this.child});

  final Widget child;

  int _selectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location == RouteName.statistics) return 1;
    if (location == RouteName.watchlist) return 2;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text('CoinScope', style: TextStyle(fontWeight: FontWeight.w900))),
      body: child,
      bottomNavigationBar: SafeArea(
        top: false,
        child: NavigationBar(
          height: 64,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          selectedIndex: _selectedIndex(context),
          onDestinationSelected: (index) {
            if (index == 1) {
              context.go(RouteName.statistics);
            } else if (index == 2) {
              context.go(RouteName.watchlist);
            } else {
              context.go(RouteName.market);
            }
          },
          destinations: const [
            NavigationDestination(icon: Icon(Icons.currency_exchange_outlined), selectedIcon: Icon(Icons.currency_exchange), label: 'Market'),
            NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart), label: 'Statistics'),
            NavigationDestination(icon: Icon(Icons.star_outline), selectedIcon: Icon(Icons.star), label: 'Watchlist'),
          ],
        ),
      ),
    );
  }
}