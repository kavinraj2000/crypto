import 'coin_model.dart';

class CoinDetailModel extends CoinModel {
  const CoinDetailModel({
    required super.id,
    required super.symbol,
    required super.name,
    required super.image,
    required super.currentPrice,
    required super.marketCap,
    required super.marketCapRank,
    required super.totalVolume,
    required super.priceChangePct24h,
    required super.circulatingSupply,
    required super.totalSupply,
    required super.maxSupply,
    required super.sparkline7d,
    required super.updatedAt,
    required super.isWatchlisted,
    required this.description,
    required this.high24h,
    required this.low24h,
    required this.ath,
    required this.atl,
  });

  final String description;
  final double high24h;
  final double low24h;
  final double ath;
  final double atl;

  factory CoinDetailModel.fromJson(Map<String, dynamic> json) {
    final coin = CoinModel.fromJson(json);
    double number(dynamic value) => (value as num?)?.toDouble() ?? 0;

    return CoinDetailModel(
      id: coin.id,
      symbol: coin.symbol,
      name: coin.name,
      image: coin.image,
      currentPrice: coin.currentPrice,
      marketCap: coin.marketCap,
      marketCapRank: coin.marketCapRank,
      totalVolume: coin.totalVolume,
      priceChangePct24h: coin.priceChangePct24h,
      circulatingSupply: coin.circulatingSupply,
      totalSupply: coin.totalSupply,
      maxSupply: coin.maxSupply,
      sparkline7d: coin.sparkline7d,
      updatedAt: coin.updatedAt,
      isWatchlisted: coin.isWatchlisted,
      description: json['description']?.toString() ?? '',
      high24h: number(json['high_24h']),
      low24h: number(json['low_24h']),
      ath: number(json['ath']),
      atl: number(json['atl']),
    );
  }
}
