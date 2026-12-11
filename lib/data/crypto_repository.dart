import 'dart:convert';

import 'package:http/http.dart' as http;

import 'models/models.dart';

abstract class CryptoRepository {
  Future<List<CoinModel>> getCoins({String search = '', String filter = 'all', String sort = 'market_cap_rank', String order = 'asc'});
  Future<CoinDetailModel> getCoinDetail(String coinId);
  Future<ChartModel> getChart(String coinId, int days);
  Future<MarketStatsModel> getMarketStats();
  Future<List<CoinModel>> getWatchlist();
  Future<WatchlistToggleModel> toggleWatchlist(String coinId);
}

class ApiCryptoRepository implements CryptoRepository {
  ApiCryptoRepository({http.Client? client, this.baseUrl}) : _client = client ?? http.Client();

  final http.Client _client;
  final String? baseUrl;

  String get _apiBase {
    if (baseUrl != null) return baseUrl!;
    // Android emulator: 10.0.2.2 | Web/Desktop: localhost
    // Physical device: use your LAN IP, e.g. http://192.168.1.x:3000
    if (identical(0, 0.0)) return 'http://10.0.2.2:3000'; // never true; kept for reference
    return 'http://localhost:3000';
  }

  Uri _uri(String path, [Map<String, dynamic>? query]) {
    return Uri.parse('$_apiBase$path').replace(queryParameters: query?.map((key, value) => MapEntry(key, value.toString())));
  }

  Future<Map<String, dynamic>> _getJson(Uri uri) async {
    final response = await _client.get(uri);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Request failed (${response.statusCode})');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  @override
  Future<List<CoinModel>> getCoins({String search = '', String filter = 'all', String sort = 'market_cap_rank', String order = 'asc'}) async {
    final response = await _client.get(_uri('/api/coins', {'search': search, 'filter': filter, 'sort': sort, 'order': order}));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Unable to load coins (${response.statusCode})');
    }
    final data = jsonDecode(response.body) as List;
    return data.map((json) => CoinModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<CoinDetailModel> getCoinDetail(String coinId) async {
    final json = await _getJson(_uri('/api/coins/$coinId'));
    return CoinDetailModel.fromJson(json);
  }

  @override
  Future<ChartModel> getChart(String coinId, int days) async {
    final json = await _getJson(_uri('/api/coins/$coinId/chart', {'days': days}));
    return ChartModel.fromJson(json);
  }

  @override
  Future<MarketStatsModel> getMarketStats() async {
    final json = await _getJson(_uri('/api/market/stats'));
    return MarketStatsModel.fromJson(json);
  }

  @override
  Future<List<CoinModel>> getWatchlist() async {
    final response = await _client.get(_uri('/api/watchlist'));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Unable to load watchlist (${response.statusCode})');
    }
    final data = jsonDecode(response.body) as List;
    return data.map((json) => CoinModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<WatchlistToggleModel> toggleWatchlist(String coinId) async {
    final response = await _client.post(_uri('/api/watchlist/toggle'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'coin_id': coinId}));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Unable to update watchlist (${response.statusCode})');
    }
    return WatchlistToggleModel.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }
}
