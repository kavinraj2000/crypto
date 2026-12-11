import 'package:equatable/equatable.dart';
sealed class StatisticsEvent extends Equatable { const StatisticsEvent(); @override List<Object?> get props => const []; }
final class StatisticsLoadRequested extends StatisticsEvent { const StatisticsLoadRequested(); }
