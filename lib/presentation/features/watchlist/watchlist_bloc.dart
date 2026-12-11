import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/crypto_repository.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';

final class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc({required this.cryptoRepository}) : super(const WatchlistState()) {
    on<WatchlistLoadRequested>(_onLoadRequested);
    on<WatchlistToggleRequested>(_onToggleRequested);
  }

  final CryptoRepository cryptoRepository;

  Future<void> _onLoadRequested(WatchlistLoadRequested event, Emitter<WatchlistState> emit) async {
    emit(const WatchlistState(status: WatchlistStatus.loading));
    try {
      final coins = await cryptoRepository.getWatchlist();
      emit(WatchlistState(status: WatchlistStatus.success, coins: coins, ids: coins.map((coin) => coin.id).toList()));
    } catch (error) {
      emit(WatchlistState(status: WatchlistStatus.failure, error: error.toString()));
    }
  }

  Future<void> _onToggleRequested(WatchlistToggleRequested event, Emitter<WatchlistState> emit) async {
    try {
      await cryptoRepository.toggleWatchlist(event.coinId);
      add(const WatchlistLoadRequested());
    } catch (error) {
      emit(state.copyWith(error: error.toString()));
    }
  }
}
