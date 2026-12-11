import 'package:equatable/equatable.dart';

enum CoinSort { marketCap, price, change }

sealed class MarketEvent extends Equatable {
  const MarketEvent();

  @override
  List<Object?> get props => const [];
}

final class MarketLoadRequested extends MarketEvent {
  const MarketLoadRequested();
}

final class MarketSearchChanged extends MarketEvent {
  const MarketSearchChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

final class MarketSortChanged extends MarketEvent {
  const MarketSortChanged(this.sort);

  final CoinSort sort;

  @override
  List<Object?> get props => [sort];
}

final class MarketFilterChanged extends MarketEvent {
  const MarketFilterChanged(this.gainersOnly);

  final bool gainersOnly;

  @override
  List<Object?> get props => [gainersOnly];
}
