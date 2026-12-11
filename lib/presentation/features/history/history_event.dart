import 'package:equatable/equatable.dart';
sealed class HistoryEvent extends Equatable { const HistoryEvent(); @override List<Object?> get props => const []; }
final class HistoryLoadRequested extends HistoryEvent {
  const HistoryLoadRequested(this.coinId, this.days);
  final String coinId;
  final int days;
  @override List<Object?> get props => [coinId, days];
}
