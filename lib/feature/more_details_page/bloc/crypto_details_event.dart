part of 'crypto_details_bloc.dart';

 abstract class CryptoDetailsEvent {}

class FetchCryptoDetails extends CryptoDetailsEvent {
  final String symbol;

  FetchCryptoDetails({required this.symbol});
}