import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cyphagenics_test/feature/more_details_page/models/crypto_details_model.dart';

import '../repo/crypto_details_repo.dart';

part 'crypto_details_event.dart';
part 'crypto_details_state.dart';

// crypto_details_bloc.dart
class CryptoDetailsBloc extends Bloc<CryptoDetailsEvent, CryptoDetailsState> {
  CryptoDetailsBloc() : super(CryptoDetailsInitial()) {
    on<FetchCryptoDetails>(_onFetchCryptoDetails);
  }

  final CryptoDetailsRepo _cryptoDetailsRepo = CryptoDetailsRepo();

  Future<void> _onFetchCryptoDetails(
      FetchCryptoDetails event,
      Emitter<CryptoDetailsState> emit,
      ) async {
    emit(CryptoDetailsLoading());

    try {
      final cryptoDetails = await _cryptoDetailsRepo.getCryptoData(event.symbol);
      emit(CryptoDetailsLoaded(cryptoDetails: cryptoDetails));
    } catch (e) {
      emit(CryptoDetailsError(message: e.toString()));
    }
  }
}