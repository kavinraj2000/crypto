import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/helper/formatters.dart';
import '../bloc/statistics_bloc.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StatisticsBloc, StatisticsState>(builder: (context, state) {
      if (state.status == StatisticsStatus.loading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (state.status == StatisticsStatus.failure) {
        return Center(child: ElevatedButton(onPressed: () => context.read<StatisticsBloc>().add(const StatisticsLoadRequested()), child: const Text('Try again')));
      }
      final stats = state.stats;
      if (stats == null) return const Center(child: Text('No market statistics available'));
      final global = stats.global;
      final gainers = stats.topGainers;
      final losers = stats.topLosers;
      final marketLeader = gainers.isEmpty ? null : gainers.first;

      return ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Market statistics', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.15,
          children: [
            _MetricCard(title: 'Active assets', value: '${global.activeCryptocurrencies}', icon: Icons.token),
            _MetricCard(title: 'Market cap', value: Formatters.money(global.totalMarketCapUsd), icon: Icons.account_balance),
            _MetricCard(title: '24h volume', value: Formatters.money(global.totalVolume24hUsd), icon: Icons.swap_horiz),
            _MetricCard(title: 'Market change', value: Formatters.percent(global.marketCapChange24h), icon: Icons.trending_up),
          ],
        ),
        const SizedBox(height: 16),
        if (marketLeader != null)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF18233A), borderRadius: BorderRadius.circular(18)),
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Top gainer', style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 6),
                Text(marketLeader.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                Text(Formatters.percent(marketLeader.priceChangePct24h), style: const TextStyle(color: Color(0xFF12A66A))),
              ])),
              const Icon(Icons.emoji_events, color: Color(0xFFF2A900), size: 36),
            ]),
          ),
        const SizedBox(height: 16),
        Text('Top losers', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        ...losers.map((coin) => ListTile(
          tileColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(coin.name),
          subtitle: Text(coin.symbol),
          trailing: Text(Formatters.percent(coin.priceChangePct24h)),
        )),
      ]);
    });
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.title, required this.value, required this.icon});
  final String title; final String value; final IconData icon;
  @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE8EDF2))), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: const Color(0xFF5B67F1)), const SizedBox(height: 8), Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.grey, fontSize: 12)), const SizedBox(height: 4), Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800))]));
}
