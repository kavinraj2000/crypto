import 'package:equatable/equatable.dart';
enum HistoryStatus { initial, loading, success, failure }
final class HistoryState extends Equatable {
  const HistoryState({this.status = HistoryStatus.initial, this.history = const [], this.error = ''});
  final HistoryStatus status;
  final List<double> history;
  final String error;
  @override List<Object?> get props => [status, history, error];
}
