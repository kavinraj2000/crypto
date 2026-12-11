class ChartPointModel {
  const ChartPointModel({required this.timestamp, required this.price});
  final int timestamp;
  final double price;

  factory ChartPointModel.fromJson(Map<String, dynamic> json) => ChartPointModel(
        timestamp: (json['timestamp'] as num).toInt(),
        price: (json['price'] as num).toDouble(),
      );
}

class ChartModel {
  const ChartModel({required this.id, required this.days, required this.points});
  final String id;
  final String days;
  final List<ChartPointModel> points;

  factory ChartModel.fromJson(Map<String, dynamic> json) => ChartModel(
        id: json['id']?.toString() ?? '',
        days: json['days']?.toString() ?? '7',
        points: ((json['points'] as List?) ?? const [])
            .map((value) => ChartPointModel.fromJson(value as Map<String, dynamic>))
            .toList(),
      );
}
