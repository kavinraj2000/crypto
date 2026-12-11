import 'package:crypto/core/helper/formatters.dart';
import 'package:crypto/core/theme/app_theme.dart';
import 'package:crypto/data/models/coin_model.dart';
import 'package:crypto/presentation/widgets/app_scafold.dart';
import 'package:crypto/presentation/widgets/custom_appbar.dart';
import 'package:crypto/presentation/widgets/price_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/history_bloc.dart';
import '../bloc/watchlist_bloc.dart';

// ─── Range tab config ──────────────────────────────────────────────────────
class _Range {
  const _Range(this.label, this.days);
  final String label;
  final int days;
}

const _ranges = [
  _Range('1D', 1),
  _Range('1W', 7),
  _Range('1M', 30),
  _Range('6M', 180),
  _Range('1Y', 365),
  _Range('All', 2000),
];

// ─── Screen ────────────────────────────────────────────────────────────────
class CoinDetailScreen extends StatefulWidget {
  const CoinDetailScreen({super.key, required this.coin});
  final CoinModel coin;

  @override
  State<CoinDetailScreen> createState() => _CoinDetailScreenState();
}

class _CoinDetailScreenState extends State<CoinDetailScreen> {
  int _selectedRange = 1; // default: 1 Week

  @override
  void initState() {
    super.initState();
    _fetchChart();
  }

  void _fetchChart() {
    context.read<HistoryBloc>().add(
          HistoryLoadRequested(widget.coin.id, _ranges[_selectedRange].days),
        );
  }

  @override
  Widget build(BuildContext context) {
    final coin = widget.coin;
    final pct = coin.priceChangePct24h;
    final chartHeight =
        (MediaQuery.sizeOf(context).height * 0.35).clamp(220.0, 280.0);

    return AppScaffold(
      glow: false,
      appBar: CommonAppBar.detail(title: coin.name),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // ── Current price ──────────────────────────────────────────────
          Row(children: [
            Expanded(
              child: Text(
                '${coin.symbol} = ${Formatters.money(coin.currentPrice)}',
                style: AppStyle.text(26, w: FontWeight.w700),
              ),
            ),
            // Watchlist toggle
            BlocBuilder<WatchlistBloc, WatchlistState>(
              builder: (context, ws) {
                final watched = ws.ids.contains(coin.id);
                return GestureDetector(
                  onTap: () => context
                      .read<WatchlistBloc>()
                      .add(WatchlistToggleRequested(coin.id)),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: watched ? AppStyle.accentSoft : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: watched ? AppStyle.accent : AppStyle.stroke),
                    ),
                    child: Icon(
                      watched ? Icons.star_rounded : Icons.star_outline_rounded,
                      color: watched ? AppStyle.accent : AppStyle.muted,
                      size: 22,
                    ),
                  ),
                );
              },
            ),
          ]),
          const SizedBox(height: 6),
          Row(children: [
            Icon(pct >= 0 ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                color: AppStyle.change(pct)),
            Text(
              Formatters.percent(pct),
              style: AppStyle.text(13, color: AppStyle.change(pct),
                  w: FontWeight.w600),
            ),
            const SizedBox(width: 10),
            Text('24h', style: AppStyle.text(11, color: AppStyle.muted)),
          ]),

          const SizedBox(height: 20),

          // ── Range tabs ─────────────────────────────────────────────────
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(_ranges.length, (i) {
                final sel = i == _selectedRange;
                return GestureDetector(
                  onTap: () {
                    if (_selectedRange == i) return;
                    setState(() => _selectedRange = i);
                    _fetchChart();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: sel ? AppStyle.accent : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: sel ? Colors.transparent : AppStyle.stroke),
                    ),
                    child: Text(
                      _ranges[i].label,
                      style: AppStyle.text(12,
                          w: sel ? FontWeight.w700 : FontWeight.w500,
                          color: sel ? Colors.white : AppStyle.muted),
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 16),

          // ── Chart ──────────────────────────────────────────────────────
          BlocBuilder<HistoryBloc, HistoryState>(
            builder: (context, state) {
              if (state.status == HistoryStatus.loading) {
                return SizedBox(
                  height: chartHeight,
                  child: const Center(
                    child: CircularProgressIndicator(color: AppStyle.accent),
                  ),
                );
              }
              if (state.status == HistoryStatus.failure) {
                return SizedBox(
                  height: chartHeight,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.cloud_off_outlined,
                            size: 36, color: AppStyle.muted),
                        const SizedBox(height: 8),
                        Text('Chart unavailable',
                            style: AppStyle.text(13, color: AppStyle.muted)),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: _fetchChart,
                          child: Text('Retry',
                              style: AppStyle.text(13,
                                  color: AppStyle.accent,
                                  w: FontWeight.w700)),
                        ),
                      ],
                    ),
                  ),
                );
              }

              final points = state.history.isNotEmpty
                  ? state.history
                  : coin.sparkline7d; // fallback to sparkline

              return SizedBox(
                height: chartHeight,
                child: PriceChart(points: points, color: AppStyle.change(pct)),
              );
            },
          ),

          const SizedBox(height: 20),

          // ── Buy / Sell ─────────────────────────────────────────────────
          Row(children: [
            Expanded(
                child: _PillBtn('Buy', AppStyle.accent, Colors.white)),
            const SizedBox(width: 12),
            Expanded(
                child: _PillBtn('Sell', AppStyle.red, Colors.white)),
          ]),

          const SizedBox(height: 28),

          // ── Stats grid ─────────────────────────────────────────────────
          _SectionTitle('Market Stats'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _StatTile('Market Cap', Formatters.money(coin.marketCap)),
              _StatTile('24h Volume', Formatters.money(coin.totalVolume)),
              _StatTile('Rank', '#${coin.marketCapRank}'),
              _StatTile(
                  'Circulating Supply',
                  '${Formatters.supply(coin.circulatingSupply)} '
                      '${coin.symbol}'),
              if (coin.totalSupply != null)
                _StatTile('Total Supply',
                    '${Formatters.supply(coin.totalSupply!)} ${coin.symbol}'),
              if (coin.maxSupply != null)
                _StatTile('Max Supply',
                    '${Formatters.supply(coin.maxSupply!)} ${coin.symbol}'),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Helpers ───────────────────────────────────────────────────────────────

class _PillBtn extends StatelessWidget {
  const _PillBtn(this.label, this.bg, this.fg);
  final String label;
  final Color bg, fg;

  @override
  Widget build(BuildContext context) => Container(
        height: 52,
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(26)),
        child: Center(
            child:
                Text(label, style: AppStyle.text(16, w: FontWeight.w700, color: fg))),
      );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(text,
      style: AppStyle.text(16, w: FontWeight.w700));
}

class _StatTile extends StatelessWidget {
  const _StatTile(this.label, this.value);
  final String label, value;

  @override
  Widget build(BuildContext context) {
    final w = (MediaQuery.sizeOf(context).width - 42) / 2;
    return Container(
      width: w,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppStyle.stroke),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: AppStyle.text(11, color: AppStyle.muted),
            maxLines: 1,
            overflow: TextOverflow.ellipsis),
        const SizedBox(height: 4),
        Text(value,
            style: AppStyle.text(14, w: FontWeight.w700),
            maxLines: 1,
            overflow: TextOverflow.ellipsis),
      ]),
    );
  }
}
