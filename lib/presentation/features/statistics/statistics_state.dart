import 'package:equatable/equatable.dart';
import '../../../../data/models/market_stats_model.dart';
enum StatisticsStatus { initial, loading, success, failure }
final class StatisticsState extends Equatable {
  const StatisticsState({this.status = StatisticsStatus.initial, this.stats, this.error = ''});
  final StatisticsStatus status;
  final MarketStatsModel? stats;
  final String error;
  StatisticsState copyWith({StatisticsStatus? status, MarketStatsModel? stats, String? error}) => StatisticsState(status: status ?? this.status, stats: stats ?? this.stats, error: error ?? this.error);
  @override List<Object?> get props => [status, stats, error];
}
