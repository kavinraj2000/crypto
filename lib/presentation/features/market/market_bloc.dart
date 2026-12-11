import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/crypto_repository.dart';
import 'market_event.dart';
import 'market_state.dart';

final class MarketBloc extends Bloc<MarketEvent, MarketState> {
  MarketBloc({required this.cryptoRepository}) : super(const MarketState()) {
    on<MarketLoadRequested>(_onLoadRequested);
    on<MarketSearchChanged>(_onSearchChanged);
    on<MarketSortChanged>(_onSortChanged);
    on<MarketFilterChanged>(_onFilterChanged);
  }

  final CryptoRepository cryptoRepository;

  Future<void> _onLoadRequested(MarketLoadRequested event, Emitter<MarketState> emit) async {
    emit(state.copyWith(status: MarketStatus.loading, error: ''));
    try {
      final coins = await cryptoRepository.getCoins(search: state.query, filter: state.gainersOnly ? 'gainers' : 'all', sort: _sortName(state.sort), order: 'desc');
      emit(state.copyWith(status: MarketStatus.success, coins: coins, visibleCoins: coins));
    } catch (error) {
      emit(state.copyWith(status: MarketStatus.failure, error: error.toString()));
    }
  }

  void _onSearchChanged(MarketSearchChanged event, Emitter<MarketState> emit) {
    emit(state.copyWith(query: event.query));
    _applyFilters(emit);
  }

  void _onSortChanged(MarketSortChanged event, Emitter<MarketState> emit) {
    emit(state.copyWith(sort: event.sort));
    _applyFilters(emit);
  }

  void _onFilterChanged(MarketFilterChanged event, Emitter<MarketState> emit) {
    emit(state.copyWith(gainersOnly: event.gainersOnly));
    _applyFilters(emit);
  }

  void _applyFilters(Emitter<MarketState> emit) {
    final query = state.query.toLowerCase();
    var visible = state.coins.where((coin) {
      final matchesQuery = coin.name.toLowerCase().contains(query) || coin.symbol.toLowerCase().contains(query);
      return matchesQuery && (!state.gainersOnly || coin.priceChangePct24h >= 0);
    }).toList();

    visible.sort((a, b) {
      switch (state.sort) {
        case CoinSort.price:
          return b.currentPrice.compareTo(a.currentPrice);
        case CoinSort.change:
          return b.priceChangePct24h.compareTo(a.priceChangePct24h);
        case CoinSort.marketCap:
          return b.marketCap.compareTo(a.marketCap);
      }
    });

    emit(state.copyWith(visibleCoins: visible));
  }

  String _sortName(CoinSort sort) {
    switch (sort) {
      case CoinSort.price:
        return 'current_price';
      case CoinSort.change:
        return 'price_change_pct_24h';
      case CoinSort.marketCap:
        return 'market_cap_rank';
    }
  }
}
