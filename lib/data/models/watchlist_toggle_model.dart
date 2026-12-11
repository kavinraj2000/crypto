class WatchlistToggleModel {
  const WatchlistToggleModel({required this.coinId, required this.isWatchlisted});
  final String coinId;
  final bool isWatchlisted;

  factory WatchlistToggleModel.fromJson(Map<String, dynamic> json) => WatchlistToggleModel(
        coinId: json['coin_id']?.toString() ?? '',
        isWatchlisted: json['is_watchlisted'] == true,
      );
}
