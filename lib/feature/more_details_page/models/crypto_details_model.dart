class CryptoDetailsResponseModel {
  final String status;
  final List<CryptoDetailsModel> symbols;

  CryptoDetailsResponseModel({
    required this.status,
    required this.symbols,
  });

  factory CryptoDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    return CryptoDetailsResponseModel(
      status: json['status'] ?? '',
      symbols: List<CryptoDetailsModel>.from(
        (json['symbols'] ?? []).map((x) => CryptoDetailsModel.fromJson(x)),
      ),
    );
  }
}

class CryptoDetailsModel {
  final String symbol;
  final String last;
  final String lastBtc;
  final String lowest;
  final String highest;
  final String date;
  final String dailyChangePercentage;
  final String sourceExchange;

  CryptoDetailsModel({
    required this.symbol,
    required this.last,
    required this.lastBtc,
    required this.lowest,
    required this.highest,
    required this.date,
    required this.dailyChangePercentage,
    required this.sourceExchange,
  });

  factory CryptoDetailsModel.fromJson(Map<String, dynamic> json) {
    return CryptoDetailsModel(
      symbol: json['symbol']?.toString() ?? 'N/A',
      last: json['last']?.toString() ?? '0',
      lastBtc: json['last_btc']?.toString() ?? '0',
      lowest: json['lowest']?.toString() ?? '0',
      highest: json['highest']?.toString() ?? '0',
      date: json['date']?.toString() ?? 'N/A',
      dailyChangePercentage: json['daily_change_percentage']?.toString() ?? '0',
      sourceExchange: json['source_exchange']?.toString() ?? 'N/A',
    );
  }
}