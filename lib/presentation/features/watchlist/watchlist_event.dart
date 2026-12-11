import 'package:equatable/equatable.dart';

sealed class WatchlistEvent extends Equatable {
  const WatchlistEvent();
  @override
  List<Object?> get props => const [];
}

final class WatchlistLoadRequested extends WatchlistEvent { const WatchlistLoadRequested(); }
final class WatchlistToggleRequested extends WatchlistEvent {
  const WatchlistToggleRequested(this.coinId);
  final String coinId;
  @override
  List<Object?> get props => [coinId];
}
