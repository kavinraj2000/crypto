import 'package:equatable/equatable.dart';
import 'market_event.dart';
import '../../../../data/models/coin_model.dart';

enum MarketStatus { initial, loading, success, failure }

final class MarketState extends Equatable {
  const MarketState({
    this.status = MarketStatus.initial,
    this.coins = const [],
    this.visibleCoins = const [],
    this.query = '',
    this.sort = CoinSort.marketCap,
    this.gainersOnly = false,
    this.error = '',
  });

  final MarketStatus status;
  final List<CoinModel> coins;
  final List<CoinModel> visibleCoins;
  final String query;
  final CoinSort sort;
  final bool gainersOnly;
  final String error;

  MarketState copyWith({
    MarketStatus? status,
    List<CoinModel>? coins,
    List<CoinModel>? visibleCoins,
    String? query,
    CoinSort? sort,
    bool? gainersOnly,
    String? error,
  }) {
    return MarketState(
      status: status ?? this.status,
      coins: coins ?? this.coins,
      visibleCoins: visibleCoins ?? this.visibleCoins,
      query: query ?? this.query,
      sort: sort ?? this.sort,
      gainersOnly: gainersOnly ?? this.gainersOnly,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, coins, visibleCoins, query, sort, gainersOnly, error];
}
