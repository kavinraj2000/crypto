import 'package:equatable/equatable.dart';

class CoinModel extends Equatable {
  const CoinModel({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    required this.currentPrice,
    required this.marketCap,
    required this.marketCapRank,
    required this.totalVolume,
    required this.priceChangePct24h,
    required this.circulatingSupply,
    required this.totalSupply,
    required this.maxSupply,
    required this.sparkline7d,
    required this.updatedAt,
    required this.isWatchlisted,
  });

  final String id;
  final String symbol;
  final String name;
  final String image;
  final double currentPrice;
  final double marketCap;
  final int marketCapRank;
  final double totalVolume;
  final double priceChangePct24h;
  final double circulatingSupply;
  final double? totalSupply;
  final double? maxSupply;
  final List<double> sparkline7d;
  final int updatedAt;
  final bool isWatchlisted;

  factory CoinModel.fromJson(Map<String, dynamic> json) {
    double number(dynamic value) => (value as num?)?.toDouble() ?? 0;
    double? nullableNumber(dynamic value) => value == null ? null : (value as num).toDouble();

    return CoinModel(
      id: json['id']?.toString() ?? '',
      symbol: (json['symbol']?.toString() ?? '').toUpperCase(),
      name: json['name']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      currentPrice: number(json['current_price']),
      marketCap: number(json['market_cap']),
      marketCapRank: (json['market_cap_rank'] as num?)?.toInt() ?? 0,
      totalVolume: number(json['total_volume']),
      priceChangePct24h: number(json['price_change_pct_24h'] ?? json['price_change_percentage_24h']),
      circulatingSupply: number(json['circulating_supply']),
      totalSupply: nullableNumber(json['total_supply']),
      maxSupply: nullableNumber(json['max_supply']),
      sparkline7d: ((json['sparkline_7d'] as List?) ?? const []).map((value) => number(value)).toList(),
      updatedAt: (json['updated_at'] as num?)?.toInt() ?? 0,
      isWatchlisted: json['is_watchlisted'] == true,
    );
  }

  @override
  List<Object?> get props => [id, currentPrice, priceChangePct24h, isWatchlisted];
}
