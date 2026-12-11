class GlobalMarketModel {
  const GlobalMarketModel({required this.id, required this.totalMarketCapUsd, required this.totalVolume24hUsd, required this.btcDominance, required this.ethDominance, required this.activeCryptocurrencies, required this.marketCapChange24h, required this.updatedAt});
  final int id;
  final double totalMarketCapUsd;
  final double totalVolume24hUsd;
  final double btcDominance;
  final double ethDominance;
  final int activeCryptocurrencies;
  final double marketCapChange24h;
  final int updatedAt;

  factory GlobalMarketModel.fromJson(Map<String, dynamic> json) => GlobalMarketModel(
        id: (json['id'] as num?)?.toInt() ?? 0,
        totalMarketCapUsd: (json['total_market_cap_usd'] as num?)?.toDouble() ?? 0,
        totalVolume24hUsd: (json['total_volume_24h_usd'] as num?)?.toDouble() ?? 0,
        btcDominance: (json['btc_dominance'] as num?)?.toDouble() ?? 0,
        ethDominance: (json['eth_dominance'] as num?)?.toDouble() ?? 0,
        activeCryptocurrencies: (json['active_cryptocurrencies'] as num?)?.toInt() ?? 0,
        marketCapChange24h: (json['market_cap_change_24h'] as num?)?.toDouble() ?? 0,
        updatedAt: (json['updated_at'] as num?)?.toInt() ?? 0,
      );
}

class MarketMoverModel {
  const MarketMoverModel({required this.id, required this.symbol, required this.name, required this.priceChangePct24h, required this.currentPrice});
  final String id;
  final String symbol;
  final String name;
  final double priceChangePct24h;
  final double currentPrice;

  factory MarketMoverModel.fromJson(Map<String, dynamic> json) => MarketMoverModel(
        id: json['id']?.toString() ?? '',
        symbol: (json['symbol']?.toString() ?? '').toUpperCase(),
        name: json['name']?.toString() ?? '',
        priceChangePct24h: (json['price_change_pct_24h'] as num?)?.toDouble() ?? 0,
        currentPrice: (json['current_price'] as num?)?.toDouble() ?? 0,
      );
}

class MarketStatsModel {
  const MarketStatsModel({required this.global, required this.topGainers, required this.topLosers});
  final GlobalMarketModel global;
  final List<MarketMoverModel> topGainers;
  final List<MarketMoverModel> topLosers;

  factory MarketStatsModel.fromJson(Map<String, dynamic> json) => MarketStatsModel(
        global: GlobalMarketModel.fromJson(json['global'] as Map<String, dynamic>),
        topGainers: ((json['top_gainers'] as List?) ?? const []).map((value) => MarketMoverModel.fromJson(value as Map<String, dynamic>)).toList(),
        topLosers: ((json['top_losers'] as List?) ?? const []).map((value) => MarketMoverModel.fromJson(value as Map<String, dynamic>)).toList(),
      );
}
