import 'dart:convert';
import 'package:cyphagenics_test/feature/more_details_page/models/crypto_details_model.dart';
import 'package:http/http.dart' as http;

class CryptoDetailsRepo {
  static const String baseUrl = 'https://api.freecryptoapi.com/v1';
  static const String apiKey = 'yiqwt0j0efo0xdhl1mwe';

  Future<CryptoDetailsModel> getCryptoData(String symbol) async {
    final url = Uri.parse('$baseUrl/getData?symbol=$symbol');

    final response = await http.get(
      url,
      headers: {
        'accept': '*/*',
        'Authorization': 'Bearer $apiKey',
      },
    );

    if (response.statusCode == 200) {
      print('Crypto Details Response: ${response.body}'); // Debug print
      final data = json.decode(response.body);

      // Parse as CryptoDetailsResponseModel first, then extract the first item
      final responseModel = CryptoDetailsResponseModel.fromJson(data);

      if (responseModel.symbols.isNotEmpty) {
        return responseModel.symbols.first;
      } else {
        throw Exception('No crypto data found for symbol: $symbol');
      }
    } else {
      throw Exception('Failed to load crypto data: ${response.statusCode}');
    }
  }
}