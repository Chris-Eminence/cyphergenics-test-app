import 'dart:convert';
 import 'package:http/http.dart' as http;

import '../models/crypto_model.dart';

class CryptoService {
  static Future<CryptoListResponseModel> fetchCryptos() async {

    final String baseUrl =
        'https://api.freecryptoapi.com/v1/getCryptoList';
    final apiKey = "yiqwt0j0efo0xdhl1mwe";

    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return CryptoListResponseModel.fromJson(jsonData);
    } else {
      throw Exception(
        'Failed to load cryptos. Status code: ${response.statusCode}',
      );
    }
  }
}
