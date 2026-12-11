import 'package:crypto/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/helper/formatters.dart';
import '../../data/models/coin_model.dart';
import '../bloc/market_bloc.dart';
import '../bloc/watchlist_bloc.dart';
import '../widgets/change_pill.dart';
import 'coin_detail_screen.dart';

class MarketScreen extends StatelessWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketBloc, MarketState>(
      builder: (context, state) {
        if (state.status == MarketStatus.loading) {
          return const Center(child: CircularProgressIndicator(color: AppStyle.accent));
        }
        if (state.status == MarketStatus.failure) {
          return Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.cloud_off_outlined, size: 48, color: AppStyle.muted),
              const SizedBox(height: 12),
              Text('Could not load market data', style: AppStyle.text(14)),
              const SizedBox(height: 14),
              _AccentButton('Try again', () => context.read<MarketBloc>().add(const MarketLoadRequested())),
            ]),
          );
        }

        final bloc = context.read<MarketBloc>();
        final growing = [...state.visibleCoins]
          ..sort((a, b) => b.priceChangePct24h.compareTo(a.priceChangePct24h));

        return RefreshIndicator(
          color: AppStyle.accent,
          backgroundColor: Colors.white,
          onRefresh: () async {
            bloc.add(const MarketLoadRequested());
            await bloc.stream.firstWhere((s) => s.status != MarketStatus.loading);
          },
          child: CustomScrollView(slivers: [
            const SliverToBoxAdapter(child: _PortfolioCard()),
            const SliverToBoxAdapter(child: _MiniStats()),
            const SliverToBoxAdapter(child: _Title('Top Growing')),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 132,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: growing.take(6).length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (_, i) => _GrowCard(coin: growing[i]),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: _Title('Coins')),
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(children: [
                  _Chip('Hot', state.sort == CoinSort.marketCap && !state.gainersOnly, () {
                    bloc.add(const MarketFilterChanged(false));
                    bloc.add(const MarketSortChanged(CoinSort.marketCap));
                  }),
                  _Chip('Price', state.sort == CoinSort.price, () => bloc.add(const MarketSortChanged(CoinSort.price))),
                  _Chip('24h', state.sort == CoinSort.change, () => bloc.add(const MarketSortChanged(CoinSort.change))),
                  _Chip('Gainers', state.gainersOnly, () => bloc.add(MarketFilterChanged(!state.gainersOnly))),
                ]),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 12)),
            if (state.visibleCoins.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: Text('No coins match your filters', style: AppStyle.text(14, color: AppStyle.muted))),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 110),
                sliver: DecoratedSliver(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: AppStyle.softShadow,
                  ),
                  sliver: SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    sliver: SliverList.separated(
                      itemCount: state.visibleCoins.length,
                      separatorBuilder: (_, _) => const Divider(height: 1, color: AppStyle.stroke),
                      itemBuilder: (context, i) {
                        final coin = state.visibleCoins[i];
                        return BlocBuilder<WatchlistBloc, WatchlistState>(
                          builder: (_, ws) => _CoinRow(coin: coin, watched: ws.ids.contains(coin.id)),
                        );
                      },
                    ),
                  ),
                ),
              ),
          ]),
        );
      },
    );
  }
}

// ───────────────────────── Portfolio card ─────────────────────────

class _PortfolioCard extends StatelessWidget {
  const _PortfolioCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppStyle.blackGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text('Portfolio Value', style: AppStyle.text(14, color: Colors.white70))),
   
        ]),
        const SizedBox(height: 14),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('56,893.30', style: AppStyle.text(36, w: FontWeight.w700, color: Colors.white)),
          const SizedBox(width: 6),
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text('USD', style: AppStyle.text(12, color: AppStyle.mutedDark)),
          ),
        ]),
        const SizedBox(height: 8),
        Row(children: [
          Text('+20,837.90', style: AppStyle.text(12, color: AppStyle.mutedDark)),
          const SizedBox(width: 10),
          Container(width: 1, height: 12, color: AppStyle.strokeDark),
          const SizedBox(width: 10),
          const ChangePill(14.56),
        ]),
        const SizedBox(height: 20),
      
      ]),
    );
  }
}




class _MiniStats extends StatelessWidget {
  const _MiniStats();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: Row(children: const [
          Expanded(child: _MiniCard('Wallets', '10,125.50', '+218.27', 8.6, Icons.account_balance_wallet_outlined)),
          SizedBox(width: 8),
          Expanded(child: _MiniCard('Earnings', '2,220.17', '+274.29', 7.0, Icons.stacked_line_chart_rounded)),
        ]),
      );
}

class _MiniCard extends StatelessWidget {
  const _MiniCard(this.label, this.value, this.delta, this.pct, this.icon);
  final String label, value, delta;
  final double pct;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: AppStyle.softShadow,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(label, style: AppStyle.text(13, color: AppStyle.muted))),
            Icon(icon, size: 20, color: AppStyle.ink),
          ]),
          const SizedBox(height: 10),
          Text(value, style: AppStyle.text(20, w: FontWeight.w700, color: AppStyle.accent)),
          const SizedBox(height: 8),
          Row(children: [
            Text(delta, style: AppStyle.text(10, color: AppStyle.muted)),
            const SizedBox(width: 6),
            ChangePill(pct, fontSize: 10),
          ]),
        ]),
      );
}

// ───────────────────────── Shared bits ─────────────────────────

class _Title extends StatelessWidget {
  const _Title(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
        child: Text(text, style: AppStyle.text(17, w: FontWeight.w700)),
      );
}

class _Chip extends StatelessWidget {
  const _Chip(this.label, this.selected, this.onTap);
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppStyle.accentSoft : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: selected ? Colors.transparent : AppStyle.stroke),
          ),
          child: Text(
            label,
            style: AppStyle.text(12, w: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? AppStyle.accent : AppStyle.muted),
          ),
        ),
      );
}

class _CoinImage extends StatelessWidget {
  const _CoinImage(this.url, this.size);
  final String url;
  final double size;
  @override
  Widget build(BuildContext context) => ClipOval(
        child: Image.network(
          url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            width: size,
            height: size,
            color: AppStyle.chip,
            child: Icon(Icons.currency_bitcoin, size: size * 0.6, color: AppStyle.muted),
          ),
        ),
      );
}

class _GrowCard extends StatelessWidget {
  const _GrowCard({required this.coin});
  final CoinModel coin;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CoinDetailScreen(coin: coin))),
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: AppStyle.softShadow,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            _CoinImage(coin.image, 28),
            const SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(coin.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppStyle.text(12, w: FontWeight.w700)),
                Text(coin.symbol.toUpperCase(), style: AppStyle.text(9, color: AppStyle.muted)),
              ]),
            ),
          ]),
          const SizedBox(height: 12),
          Text(Formatters.money(coin.currentPrice), style: AppStyle.text(16, w: FontWeight.w700)),
          const SizedBox(height: 4),
          ChangePill(coin.priceChangePct24h, fontSize: 10),
        ]),
      ),
    );
  }
}

class _CoinRow extends StatelessWidget {
  const _CoinRow({required this.coin, required this.watched});
  final CoinModel coin;
  final bool watched;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CoinDetailScreen(coin: coin))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(children: [
          _CoinImage(coin.image, 38),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(coin.name, style: AppStyle.text(14, w: FontWeight.w700)),
              Text(coin.symbol.toUpperCase(), style: AppStyle.text(11, color: AppStyle.muted)),
            ]),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(Formatters.money(coin.currentPrice), style: AppStyle.text(14, w: FontWeight.w700)),
            const SizedBox(height: 2),
            ChangePill(coin.priceChangePct24h, fontSize: 10),
          ]),
          IconButton(
            onPressed: () => context.read<WatchlistBloc>().add(WatchlistToggleRequested(coin.id)),
            icon: Icon(
              watched ? Icons.star_rounded : Icons.star_outline_rounded,
              color: watched ? AppStyle.accent : AppStyle.muted,
              size: 22,
            ),
          ),
        ]),
      ),
    );
  }
}

class _AccentButton extends StatelessWidget {
  const _AccentButton(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
          decoration: BoxDecoration(gradient: AppStyle.accentGradient, borderRadius: BorderRadius.circular(24)),
          child: Text(label, style: AppStyle.text(14, w: FontWeight.w700, color: Colors.white)),
        ),
      );
}