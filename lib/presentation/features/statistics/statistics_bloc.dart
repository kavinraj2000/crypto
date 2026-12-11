import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/crypto_repository.dart';
import 'statistics_event.dart';
import 'statistics_state.dart';
final class StatisticsBloc extends Bloc<StatisticsEvent, StatisticsState> {
  StatisticsBloc({required this.cryptoRepository}) : super(const StatisticsState()) { on<StatisticsLoadRequested>(_onLoadRequested); }
  final CryptoRepository cryptoRepository;
  Future<void> _onLoadRequested(StatisticsLoadRequested event, Emitter<StatisticsState> emit) async {
    emit(const StatisticsState(status: StatisticsStatus.loading));
    try {
      final stats = await cryptoRepository.getMarketStats();
      emit(StatisticsState(status: StatisticsStatus.success, stats: stats));
    } catch (error) {
      emit(StatisticsState(status: StatisticsStatus.failure, error: error.toString()));
    }
  }
}
