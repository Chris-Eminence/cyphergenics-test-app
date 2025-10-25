import 'dart:convert';

class CryptoListResponseModel {
  final bool status;
  final int resultsetSize;
  final List<Crypto> result;

  CryptoListResponseModel({
    required this.status,
    required this.resultsetSize,
    required this.result,
  });

  factory CryptoListResponseModel.fromJson(Map<String, dynamic> json) {
    return CryptoListResponseModel(
      status: json['status'] ?? false,
      resultsetSize: json['resultset_size'] ?? 0,
      result: (json['result'] as List<dynamic>?)
          ?.map((item) => Crypto.fromJson(item))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'resultset_size': resultsetSize,
      'result': result.map((crypto) => crypto.toJson()).toList(),
    };
  }

  static CryptoListResponseModel fromRawJson(String str) =>
      CryptoListResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());
}

class Crypto {
  final String id;
  final String symbol;
  final String name;
  final String source;
  final String ohlcAvailableFrom;
  final String historyAvailableFrom;

  Crypto({
    required this.id,
    required this.symbol,
    required this.name,
    required this.source,
    required this.ohlcAvailableFrom,
    required this.historyAvailableFrom,
  });

  factory Crypto.fromJson(Map<String, dynamic> json) {
    return Crypto(
      id: json['id'] ?? '',
      symbol: json['symbol'] ?? '',
      name: json['name'] ?? '',
      source: json['source'] ?? '',
      ohlcAvailableFrom: json['ohlc_available_from'] ?? '',
      historyAvailableFrom: json['history_available_from'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'symbol': symbol,
      'name': name,
      'source': source,
      'ohlc_available_from': ohlcAvailableFrom,
      'history_available_from': historyAvailableFrom,
    };
  }
}
