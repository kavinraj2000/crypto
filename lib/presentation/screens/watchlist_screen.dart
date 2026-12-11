import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/helper/formatters.dart';
import '../bloc/watchlist_bloc.dart';
import 'coin_detail_screen.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(builder: (context, state) {
      if (state.status == WatchlistStatus.loading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (state.status == WatchlistStatus.failure) {
        return Center(child: ElevatedButton(onPressed: () => context.read<WatchlistBloc>().add(const WatchlistLoadRequested()), child: const Text('Try again')));
      }

      final coins = state.watchedCoins;
      if (coins.isEmpty) return const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.star_border_rounded, size: 54, color: Colors.grey), SizedBox(height: 12), Text('Your watchlist is empty'), Text('Tap the star beside a coin to save it.', style: TextStyle(color: Colors.grey))]));
      return ListView.separated(padding: const EdgeInsets.all(16), itemCount: coins.length, separatorBuilder: (context, index) => const SizedBox(height: 8), itemBuilder: (context, index) { final coin = coins[index]; return ListTile(tileColor: Colors.white, shape: RoundedRectangleBorder(side: const BorderSide(color: Color(0xFFE8EDF2)), borderRadius: BorderRadius.circular(16)), leading: ClipRRect(borderRadius: BorderRadius.circular(18), child: Image.network(coin.image, width: 36, height: 36)), title: Text(coin.name, style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: Text(coin.symbol), trailing: Row(mainAxisSize: MainAxisSize.min, children: [Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [Text(Formatters.money(coin.currentPrice), style: const TextStyle(fontWeight: FontWeight.w800)), Text(Formatters.percent(coin.priceChangePct24h), style: TextStyle(color: coin.priceChangePct24h >= 0 ? const Color(0xFF12A66A) : const Color(0xFFE5484D)))]), IconButton(onPressed: () => context.read<WatchlistBloc>().add(WatchlistToggleRequested(coin.id)), icon: const Icon(Icons.star_rounded, color: Color(0xFFF2A900)))]), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CoinDetailScreen(coin: coin)))); });
    });
  }
}
