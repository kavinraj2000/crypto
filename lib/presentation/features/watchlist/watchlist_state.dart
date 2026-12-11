import 'package:equatable/equatable.dart';
import '../../../../data/models/coin_model.dart';

enum WatchlistStatus { initial, loading, success, failure }

final class WatchlistState extends Equatable {
  const WatchlistState({this.status = WatchlistStatus.initial, this.coins = const [], this.ids = const [], this.error = ''});
  final WatchlistStatus status;
  final List<CoinModel> coins;
  final List<String> ids;
  final String error;
  List<CoinModel> get watchedCoins => coins.where((coin) => ids.contains(coin.id)).toList();

  WatchlistState copyWith({WatchlistStatus? status, List<CoinModel>? coins, List<String>? ids, String? error}) => WatchlistState(status: status ?? this.status, coins: coins ?? this.coins, ids: ids ?? this.ids, error: error ?? this.error);

  @override
  List<Object?> get props => [status, coins, ids, error];
}
