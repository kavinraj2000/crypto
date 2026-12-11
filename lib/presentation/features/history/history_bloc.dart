import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/crypto_repository.dart';
import 'history_event.dart';
import 'history_state.dart';
final class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  HistoryBloc({required this.cryptoRepository}) : super(const HistoryState()) { on<HistoryLoadRequested>(_onLoadRequested); }
  final CryptoRepository cryptoRepository;
  Future<void> _onLoadRequested(HistoryLoadRequested event, Emitter<HistoryState> emit) async {
    emit(const HistoryState(status: HistoryStatus.loading));
    try {
      final chart = await cryptoRepository.getChart(event.coinId, event.days);
      emit(HistoryState(status: HistoryStatus.success, history: chart.points.map((point) => point.price).toList()));
    } catch (error) { emit(HistoryState(status: HistoryStatus.failure, error: error.toString())); }
  }
}
