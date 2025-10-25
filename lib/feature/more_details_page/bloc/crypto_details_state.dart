part of 'crypto_details_bloc.dart';

 abstract class CryptoDetailsState {}

class CryptoDetailsInitial extends CryptoDetailsState {}

class CryptoDetailsLoading extends CryptoDetailsState {}

class CryptoDetailsLoaded extends CryptoDetailsState {
  final CryptoDetailsModel cryptoDetails;

  CryptoDetailsLoaded({required this.cryptoDetails});
}

class CryptoDetailsError extends CryptoDetailsState {
  final String message;

  CryptoDetailsError({required this.message});
}